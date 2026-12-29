module AWS::CloudFront::Paginators
  class ListCloudFrontOriginAccessIdentities
    include ::Iterator(::AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesResponse)

    @input : ::AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_cloud_front_origin_access_identities(@input)
      next_token = output.cloud_front_origin_access_identity_list.try(&.next_marker)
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

  class ListConnectionFunctions
    include ::Iterator(::AWS::CloudFront::ListConnectionFunctionsResponse)

    @input : ::AWS::CloudFront::ListConnectionFunctionsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListConnectionFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_connection_functions(@input)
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

  class ListConnectionGroups
    include ::Iterator(::AWS::CloudFront::ListConnectionGroupsResponse)

    @input : ::AWS::CloudFront::ListConnectionGroupsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListConnectionGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_connection_groups(@input)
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

  class ListDistributions
    include ::Iterator(::AWS::CloudFront::ListDistributionsResponse)

    @input : ::AWS::CloudFront::ListDistributionsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distributions(@input)
      next_token = output.distribution_list.try(&.next_marker)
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

  class ListDistributionsByConnectionFunction
    include ::Iterator(::AWS::CloudFront::ListDistributionsByConnectionFunctionResponse)

    @input : ::AWS::CloudFront::ListDistributionsByConnectionFunctionRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionsByConnectionFunctionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distributions_by_connection_function(@input)
      next_token = output.distribution_list.try(&.next_marker)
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

  class ListDistributionsByConnectionMode
    include ::Iterator(::AWS::CloudFront::ListDistributionsByConnectionModeResponse)

    @input : ::AWS::CloudFront::ListDistributionsByConnectionModeRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionsByConnectionModeRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distributions_by_connection_mode(@input)
      next_token = output.distribution_list.try(&.next_marker)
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

  class ListDistributionsByTrustStore
    include ::Iterator(::AWS::CloudFront::ListDistributionsByTrustStoreResponse)

    @input : ::AWS::CloudFront::ListDistributionsByTrustStoreRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionsByTrustStoreRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distributions_by_trust_store(@input)
      next_token = output.distribution_list.try(&.next_marker)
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

  class ListDistributionTenants
    include ::Iterator(::AWS::CloudFront::ListDistributionTenantsResponse)

    @input : ::AWS::CloudFront::ListDistributionTenantsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionTenantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distribution_tenants(@input)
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

  class ListDistributionTenantsByCustomization
    include ::Iterator(::AWS::CloudFront::ListDistributionTenantsByCustomizationResponse)

    @input : ::AWS::CloudFront::ListDistributionTenantsByCustomizationRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDistributionTenantsByCustomizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_distribution_tenants_by_customization(@input)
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

  class ListDomainConflicts
    include ::Iterator(::AWS::CloudFront::ListDomainConflictsResponse)

    @input : ::AWS::CloudFront::ListDomainConflictsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListDomainConflictsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_domain_conflicts(@input)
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

  class ListInvalidations
    include ::Iterator(::AWS::CloudFront::ListInvalidationsResponse)

    @input : ::AWS::CloudFront::ListInvalidationsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListInvalidationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_invalidations(@input)
      next_token = output.invalidation_list.try(&.next_marker)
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

  class ListInvalidationsForDistributionTenant
    include ::Iterator(::AWS::CloudFront::ListInvalidationsForDistributionTenantResponse)

    @input : ::AWS::CloudFront::ListInvalidationsForDistributionTenantRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListInvalidationsForDistributionTenantRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_invalidations_for_distribution_tenant(@input)
      next_token = output.invalidation_list.try(&.next_marker)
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

  class ListKeyValueStores
    include ::Iterator(::AWS::CloudFront::ListKeyValueStoresResponse)

    @input : ::AWS::CloudFront::ListKeyValueStoresRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListKeyValueStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_key_value_stores(@input)
      next_token = output.key_value_store_list.try(&.next_marker)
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

  class ListOriginAccessControls
    include ::Iterator(::AWS::CloudFront::ListOriginAccessControlsResponse)

    @input : ::AWS::CloudFront::ListOriginAccessControlsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListOriginAccessControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_origin_access_controls(@input)
      next_token = output.origin_access_control_list.try(&.next_marker)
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

  class ListPublicKeys
    include ::Iterator(::AWS::CloudFront::ListPublicKeysResponse)

    @input : ::AWS::CloudFront::ListPublicKeysRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListPublicKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_public_keys(@input)
      next_token = output.public_key_list.try(&.next_marker)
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

  class ListStreamingDistributions
    include ::Iterator(::AWS::CloudFront::ListStreamingDistributionsResponse)

    @input : ::AWS::CloudFront::ListStreamingDistributionsRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListStreamingDistributionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_streaming_distributions(@input)
      next_token = output.streaming_distribution_list.try(&.next_marker)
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

  class ListTrustStores
    include ::Iterator(::AWS::CloudFront::ListTrustStoresResponse)

    @input : ::AWS::CloudFront::ListTrustStoresRequest

    def initialize(@client : ::AWS::CloudFront::Client, input : ::AWS::CloudFront::ListTrustStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_trust_stores(@input)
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

class AWS::CloudFront::ListCloudFrontOriginAccessIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListConnectionFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListConnectionGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionsByConnectionFunctionRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionsByConnectionModeRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionsByTrustStoreRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionTenantsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDistributionTenantsByCustomizationRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListDomainConflictsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListInvalidationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListInvalidationsForDistributionTenantRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListKeyValueStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListOriginAccessControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListPublicKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListStreamingDistributionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::CloudFront::ListTrustStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
