module AWS::IAM::Paginators
  class GetAccountAuthorizationDetails
    include ::Iterator(::AWS::IAM::GetAccountAuthorizationDetailsResponse)

    @input : ::AWS::IAM::GetAccountAuthorizationDetailsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::GetAccountAuthorizationDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_account_authorization_details(@input)
      next_token = output.marker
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

  class GetGroup
    include ::Iterator(::AWS::IAM::GetGroupResponse)

    @input : ::AWS::IAM::GetGroupRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::GetGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_group(@input)
      next_token = output.marker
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

  class ListAccessKeys
    include ::Iterator(::AWS::IAM::ListAccessKeysResponse)

    @input : ::AWS::IAM::ListAccessKeysRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListAccessKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_access_keys(@input)
      next_token = output.marker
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

  class ListAccountAliases
    include ::Iterator(::AWS::IAM::ListAccountAliasesResponse)

    @input : ::AWS::IAM::ListAccountAliasesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListAccountAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_account_aliases(@input)
      next_token = output.marker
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

  class ListAttachedGroupPolicies
    include ::Iterator(::AWS::IAM::ListAttachedGroupPoliciesResponse)

    @input : ::AWS::IAM::ListAttachedGroupPoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListAttachedGroupPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_attached_group_policies(@input)
      next_token = output.marker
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

  class ListAttachedRolePolicies
    include ::Iterator(::AWS::IAM::ListAttachedRolePoliciesResponse)

    @input : ::AWS::IAM::ListAttachedRolePoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListAttachedRolePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_attached_role_policies(@input)
      next_token = output.marker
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

  class ListAttachedUserPolicies
    include ::Iterator(::AWS::IAM::ListAttachedUserPoliciesResponse)

    @input : ::AWS::IAM::ListAttachedUserPoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListAttachedUserPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_attached_user_policies(@input)
      next_token = output.marker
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

  class ListEntitiesForPolicy
    include ::Iterator(::AWS::IAM::ListEntitiesForPolicyResponse)

    @input : ::AWS::IAM::ListEntitiesForPolicyRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListEntitiesForPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_entities_for_policy(@input)
      next_token = output.marker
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

  class ListGroupPolicies
    include ::Iterator(::AWS::IAM::ListGroupPoliciesResponse)

    @input : ::AWS::IAM::ListGroupPoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListGroupPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_group_policies(@input)
      next_token = output.marker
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

  class ListGroups
    include ::Iterator(::AWS::IAM::ListGroupsResponse)

    @input : ::AWS::IAM::ListGroupsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_groups(@input)
      next_token = output.marker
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

  class ListGroupsForUser
    include ::Iterator(::AWS::IAM::ListGroupsForUserResponse)

    @input : ::AWS::IAM::ListGroupsForUserRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListGroupsForUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_groups_for_user(@input)
      next_token = output.marker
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

  class ListInstanceProfiles
    include ::Iterator(::AWS::IAM::ListInstanceProfilesResponse)

    @input : ::AWS::IAM::ListInstanceProfilesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListInstanceProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instance_profiles(@input)
      next_token = output.marker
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

  class ListInstanceProfilesForRole
    include ::Iterator(::AWS::IAM::ListInstanceProfilesForRoleResponse)

    @input : ::AWS::IAM::ListInstanceProfilesForRoleRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListInstanceProfilesForRoleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instance_profiles_for_role(@input)
      next_token = output.marker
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

  class ListInstanceProfileTags
    include ::Iterator(::AWS::IAM::ListInstanceProfileTagsResponse)

    @input : ::AWS::IAM::ListInstanceProfileTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListInstanceProfileTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_instance_profile_tags(@input)
      next_token = output.marker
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

  class ListMFADevices
    include ::Iterator(::AWS::IAM::ListMFADevicesResponse)

    @input : ::AWS::IAM::ListMFADevicesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListMFADevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_mfa_devices(@input)
      next_token = output.marker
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

  class ListMFADeviceTags
    include ::Iterator(::AWS::IAM::ListMFADeviceTagsResponse)

    @input : ::AWS::IAM::ListMFADeviceTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListMFADeviceTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_mfa_device_tags(@input)
      next_token = output.marker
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

  class ListOpenIDConnectProviderTags
    include ::Iterator(::AWS::IAM::ListOpenIDConnectProviderTagsResponse)

    @input : ::AWS::IAM::ListOpenIDConnectProviderTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListOpenIDConnectProviderTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_open_id_connect_provider_tags(@input)
      next_token = output.marker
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

  class ListPolicies
    include ::Iterator(::AWS::IAM::ListPoliciesResponse)

    @input : ::AWS::IAM::ListPoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_policies(@input)
      next_token = output.marker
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

  class ListPolicyTags
    include ::Iterator(::AWS::IAM::ListPolicyTagsResponse)

    @input : ::AWS::IAM::ListPolicyTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListPolicyTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_policy_tags(@input)
      next_token = output.marker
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

  class ListPolicyVersions
    include ::Iterator(::AWS::IAM::ListPolicyVersionsResponse)

    @input : ::AWS::IAM::ListPolicyVersionsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListPolicyVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_policy_versions(@input)
      next_token = output.marker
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

  class ListRolePolicies
    include ::Iterator(::AWS::IAM::ListRolePoliciesResponse)

    @input : ::AWS::IAM::ListRolePoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListRolePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_role_policies(@input)
      next_token = output.marker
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

  class ListRoles
    include ::Iterator(::AWS::IAM::ListRolesResponse)

    @input : ::AWS::IAM::ListRolesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListRolesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_roles(@input)
      next_token = output.marker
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

  class ListRoleTags
    include ::Iterator(::AWS::IAM::ListRoleTagsResponse)

    @input : ::AWS::IAM::ListRoleTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListRoleTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_role_tags(@input)
      next_token = output.marker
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

  class ListSAMLProviderTags
    include ::Iterator(::AWS::IAM::ListSAMLProviderTagsResponse)

    @input : ::AWS::IAM::ListSAMLProviderTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListSAMLProviderTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_saml_provider_tags(@input)
      next_token = output.marker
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

  class ListServerCertificates
    include ::Iterator(::AWS::IAM::ListServerCertificatesResponse)

    @input : ::AWS::IAM::ListServerCertificatesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListServerCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_server_certificates(@input)
      next_token = output.marker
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

  class ListServerCertificateTags
    include ::Iterator(::AWS::IAM::ListServerCertificateTagsResponse)

    @input : ::AWS::IAM::ListServerCertificateTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListServerCertificateTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_server_certificate_tags(@input)
      next_token = output.marker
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

  class ListSigningCertificates
    include ::Iterator(::AWS::IAM::ListSigningCertificatesResponse)

    @input : ::AWS::IAM::ListSigningCertificatesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListSigningCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_signing_certificates(@input)
      next_token = output.marker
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

  class ListSSHPublicKeys
    include ::Iterator(::AWS::IAM::ListSSHPublicKeysResponse)

    @input : ::AWS::IAM::ListSSHPublicKeysRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListSSHPublicKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_ssh_public_keys(@input)
      next_token = output.marker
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

  class ListUserPolicies
    include ::Iterator(::AWS::IAM::ListUserPoliciesResponse)

    @input : ::AWS::IAM::ListUserPoliciesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListUserPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_user_policies(@input)
      next_token = output.marker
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

  class ListUsers
    include ::Iterator(::AWS::IAM::ListUsersResponse)

    @input : ::AWS::IAM::ListUsersRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_users(@input)
      next_token = output.marker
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

  class ListUserTags
    include ::Iterator(::AWS::IAM::ListUserTagsResponse)

    @input : ::AWS::IAM::ListUserTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListUserTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_user_tags(@input)
      next_token = output.marker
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

  class ListVirtualMFADevices
    include ::Iterator(::AWS::IAM::ListVirtualMFADevicesResponse)

    @input : ::AWS::IAM::ListVirtualMFADevicesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListVirtualMFADevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_virtual_mfa_devices(@input)
      next_token = output.marker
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

  class ListWorkloadIdentityProviderOutboundSigners
    include ::Iterator(::AWS::IAM::ListWorkloadIdentityProviderOutboundSignersResponse)

    @input : ::AWS::IAM::ListWorkloadIdentityProviderOutboundSignersRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListWorkloadIdentityProviderOutboundSignersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_workload_identity_provider_outbound_signers(@input)
      next_token = output.marker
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

  class ListWorkloadIdentityProviders
    include ::Iterator(::AWS::IAM::ListWorkloadIdentityProvidersResponse)

    @input : ::AWS::IAM::ListWorkloadIdentityProvidersRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListWorkloadIdentityProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_workload_identity_providers(@input)
      next_token = output.marker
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

  class ListWorkloadIdentityProviderTags
    include ::Iterator(::AWS::IAM::ListWorkloadIdentityProviderTagsResponse)

    @input : ::AWS::IAM::ListWorkloadIdentityProviderTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListWorkloadIdentityProviderTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_workload_identity_provider_tags(@input)
      next_token = output.marker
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

  class ListWorkloadIdentityTemplates
    include ::Iterator(::AWS::IAM::ListWorkloadIdentityTemplatesResponse)

    @input : ::AWS::IAM::ListWorkloadIdentityTemplatesRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListWorkloadIdentityTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_workload_identity_templates(@input)
      next_token = output.marker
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

  class ListWorkloadIdentityTemplateTags
    include ::Iterator(::AWS::IAM::ListWorkloadIdentityTemplateTagsResponse)

    @input : ::AWS::IAM::ListWorkloadIdentityTemplateTagsRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::ListWorkloadIdentityTemplateTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_workload_identity_template_tags(@input)
      next_token = output.marker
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

  class SimulateCustomPolicy
    include ::Iterator(::AWS::IAM::SimulatePolicyResponse)

    @input : ::AWS::IAM::SimulateCustomPolicyRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::SimulateCustomPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.simulate_custom_policy(@input)
      next_token = output.marker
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

  class SimulatePrincipalPolicy
    include ::Iterator(::AWS::IAM::SimulatePolicyResponse)

    @input : ::AWS::IAM::SimulatePrincipalPolicyRequest

    def initialize(@client : ::AWS::IAM::Client, input : ::AWS::IAM::SimulatePrincipalPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.simulate_principal_policy(@input)
      next_token = output.marker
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

class AWS::IAM::GetAccountAuthorizationDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::GetGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListAccessKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListAccountAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListAttachedGroupPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListAttachedRolePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListAttachedUserPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListEntitiesForPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListGroupPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListGroupsForUserRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListInstanceProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListInstanceProfilesForRoleRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListInstanceProfileTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListMFADevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListMFADeviceTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListOpenIDConnectProviderTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListPolicyTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListPolicyVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListRolePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListRolesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListRoleTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListSAMLProviderTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListServerCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListServerCertificateTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListSigningCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListSSHPublicKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListUserPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListUserTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListVirtualMFADevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListWorkloadIdentityProviderOutboundSignersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListWorkloadIdentityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListWorkloadIdentityProviderTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListWorkloadIdentityTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::ListWorkloadIdentityTemplateTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::SimulateCustomPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IAM::SimulatePrincipalPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
