module AWS::EKS::Paginators
  class DescribeAddonVersions
    include ::Iterator(::AWS::EKS::DescribeAddonVersionsResponse)

    @input : ::AWS::EKS::DescribeAddonVersionsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::DescribeAddonVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_addon_versions(@input)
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

  class DescribeClusterVersions
    include ::Iterator(::AWS::EKS::DescribeClusterVersionsResponse)

    @input : ::AWS::EKS::DescribeClusterVersionsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::DescribeClusterVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_cluster_versions(@input)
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

  class ListAccessEntries
    include ::Iterator(::AWS::EKS::ListAccessEntriesResponse)

    @input : ::AWS::EKS::ListAccessEntriesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListAccessEntriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_entries(@input)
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

  class ListAccessPolicies
    include ::Iterator(::AWS::EKS::ListAccessPoliciesResponse)

    @input : ::AWS::EKS::ListAccessPoliciesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListAccessPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_policies(@input)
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

  class ListAddons
    include ::Iterator(::AWS::EKS::ListAddonsResponse)

    @input : ::AWS::EKS::ListAddonsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListAddonsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_addons(@input)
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

  class ListAssociatedAccessPolicies
    include ::Iterator(::AWS::EKS::ListAssociatedAccessPoliciesResponse)

    @input : ::AWS::EKS::ListAssociatedAccessPoliciesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListAssociatedAccessPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_access_policies(@input)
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

  class ListCapabilities
    include ::Iterator(::AWS::EKS::ListCapabilitiesResponse)

    @input : ::AWS::EKS::ListCapabilitiesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListCapabilitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capabilities(@input)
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

  class ListCertificateAuthorities
    include ::Iterator(::AWS::EKS::ListCertificateAuthoritiesResponse)

    @input : ::AWS::EKS::ListCertificateAuthoritiesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListCertificateAuthoritiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_authorities(@input)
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

  class ListClusters
    include ::Iterator(::AWS::EKS::ListClustersResponse)

    @input : ::AWS::EKS::ListClustersRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListEksAnywhereSubscriptions
    include ::Iterator(::AWS::EKS::ListEksAnywhereSubscriptionsResponse)

    @input : ::AWS::EKS::ListEksAnywhereSubscriptionsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListEksAnywhereSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_eks_anywhere_subscriptions(@input)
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

  class ListFargateProfiles
    include ::Iterator(::AWS::EKS::ListFargateProfilesResponse)

    @input : ::AWS::EKS::ListFargateProfilesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListFargateProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fargate_profiles(@input)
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

  class ListIdentityProviderConfigs
    include ::Iterator(::AWS::EKS::ListIdentityProviderConfigsResponse)

    @input : ::AWS::EKS::ListIdentityProviderConfigsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListIdentityProviderConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_provider_configs(@input)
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

  class ListInsights
    include ::Iterator(::AWS::EKS::ListInsightsResponse)

    @input : ::AWS::EKS::ListInsightsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_insights(@input)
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

  class ListNodegroups
    include ::Iterator(::AWS::EKS::ListNodegroupsResponse)

    @input : ::AWS::EKS::ListNodegroupsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListNodegroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_nodegroups(@input)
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

  class ListPodIdentityAssociations
    include ::Iterator(::AWS::EKS::ListPodIdentityAssociationsResponse)

    @input : ::AWS::EKS::ListPodIdentityAssociationsRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListPodIdentityAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pod_identity_associations(@input)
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

  class ListUpdates
    include ::Iterator(::AWS::EKS::ListUpdatesResponse)

    @input : ::AWS::EKS::ListUpdatesRequest

    def initialize(@client : ::AWS::EKS::Client, input : ::AWS::EKS::ListUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_updates(@input)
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

class AWS::EKS::DescribeAddonVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::DescribeClusterVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListAccessEntriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListAccessPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListAddonsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListAssociatedAccessPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListCapabilitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListCertificateAuthoritiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListEksAnywhereSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListFargateProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListIdentityProviderConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListNodegroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListPodIdentityAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EKS::ListUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
