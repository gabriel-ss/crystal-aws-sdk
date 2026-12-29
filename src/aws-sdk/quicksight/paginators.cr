module AWS::QuickSight::Paginators
  class DescribeFolderPermissions
    include ::Iterator(::AWS::QuickSight::DescribeFolderPermissionsResponse)

    @input : ::AWS::QuickSight::DescribeFolderPermissionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::DescribeFolderPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_folder_permissions(@input)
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

  class DescribeFolderResolvedPermissions
    include ::Iterator(::AWS::QuickSight::DescribeFolderResolvedPermissionsResponse)

    @input : ::AWS::QuickSight::DescribeFolderResolvedPermissionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::DescribeFolderResolvedPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_folder_resolved_permissions(@input)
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

  class ListAccessControlApplications
    include ::Iterator(::AWS::QuickSight::ListAccessControlApplicationsResponse)

    @input : ::AWS::QuickSight::ListAccessControlApplicationsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListAccessControlApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_control_applications(@input)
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

  class ListActionConnectors
    include ::Iterator(::AWS::QuickSight::ListActionConnectorsResponse)

    @input : ::AWS::QuickSight::ListActionConnectorsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListActionConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_action_connectors(@input)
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

  class ListAnalyses
    include ::Iterator(::AWS::QuickSight::ListAnalysesResponse)

    @input : ::AWS::QuickSight::ListAnalysesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analyses(@input)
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

  class ListApprovalPolicies
    include ::Iterator(::AWS::QuickSight::ListApprovalPoliciesResponse)

    @input : ::AWS::QuickSight::ListApprovalPoliciesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListApprovalPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_approval_policies(@input)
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

  class ListApps
    include ::Iterator(::AWS::QuickSight::ListAppsResponse)

    @input : ::AWS::QuickSight::ListAppsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps(@input)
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

  class ListAssetBundleExportJobs
    include ::Iterator(::AWS::QuickSight::ListAssetBundleExportJobsResponse)

    @input : ::AWS::QuickSight::ListAssetBundleExportJobsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListAssetBundleExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_bundle_export_jobs(@input)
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

  class ListAssetBundleImportJobs
    include ::Iterator(::AWS::QuickSight::ListAssetBundleImportJobsResponse)

    @input : ::AWS::QuickSight::ListAssetBundleImportJobsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListAssetBundleImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_bundle_import_jobs(@input)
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

  class ListBrands
    include ::Iterator(::AWS::QuickSight::ListBrandsResponse)

    @input : ::AWS::QuickSight::ListBrandsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListBrandsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_brands(@input)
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

  class ListCustomPermissions
    include ::Iterator(::AWS::QuickSight::ListCustomPermissionsResponse)

    @input : ::AWS::QuickSight::ListCustomPermissionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListCustomPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_permissions(@input)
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

  class ListDashboards
    include ::Iterator(::AWS::QuickSight::ListDashboardsResponse)

    @input : ::AWS::QuickSight::ListDashboardsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dashboards(@input)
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

  class ListDashboardVersions
    include ::Iterator(::AWS::QuickSight::ListDashboardVersionsResponse)

    @input : ::AWS::QuickSight::ListDashboardVersionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListDashboardVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dashboard_versions(@input)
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

  class ListDataSets
    include ::Iterator(::AWS::QuickSight::ListDataSetsResponse)

    @input : ::AWS::QuickSight::ListDataSetsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListDataSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sets(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::QuickSight::ListDataSourcesResponse)

    @input : ::AWS::QuickSight::ListDataSourcesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListDlpSettings
    include ::Iterator(::AWS::QuickSight::ListDlpSettingsResponse)

    @input : ::AWS::QuickSight::ListDlpSettingsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListDlpSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dlp_settings(@input)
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

  class ListFlows
    include ::Iterator(::AWS::QuickSight::ListFlowsResponse)

    @input : ::AWS::QuickSight::ListFlowsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flows(@input)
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

  class ListFolderMembers
    include ::Iterator(::AWS::QuickSight::ListFolderMembersResponse)

    @input : ::AWS::QuickSight::ListFolderMembersRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListFolderMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_folder_members(@input)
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

  class ListFolders
    include ::Iterator(::AWS::QuickSight::ListFoldersResponse)

    @input : ::AWS::QuickSight::ListFoldersRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListFoldersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_folders(@input)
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

  class ListFoldersForResource
    include ::Iterator(::AWS::QuickSight::ListFoldersForResourceResponse)

    @input : ::AWS::QuickSight::ListFoldersForResourceRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListFoldersForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_folders_for_resource(@input)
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

  class ListGroupMemberships
    include ::Iterator(::AWS::QuickSight::ListGroupMembershipsResponse)

    @input : ::AWS::QuickSight::ListGroupMembershipsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListGroupMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_memberships(@input)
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

  class ListGroups
    include ::Iterator(::AWS::QuickSight::ListGroupsResponse)

    @input : ::AWS::QuickSight::ListGroupsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

  class ListIAMPolicyAssignments
    include ::Iterator(::AWS::QuickSight::ListIAMPolicyAssignmentsResponse)

    @input : ::AWS::QuickSight::ListIAMPolicyAssignmentsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListIAMPolicyAssignmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_iam_policy_assignments(@input)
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

  class ListIAMPolicyAssignmentsForUser
    include ::Iterator(::AWS::QuickSight::ListIAMPolicyAssignmentsForUserResponse)

    @input : ::AWS::QuickSight::ListIAMPolicyAssignmentsForUserRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListIAMPolicyAssignmentsForUserRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_iam_policy_assignments_for_user(@input)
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

  class ListInboundConnectorApplicationAssociations
    include ::Iterator(::AWS::QuickSight::ListInboundConnectorApplicationAssociationsResponse)

    @input : ::AWS::QuickSight::ListInboundConnectorApplicationAssociationsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListInboundConnectorApplicationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inbound_connector_application_associations(@input)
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

  class ListInboundConnectors
    include ::Iterator(::AWS::QuickSight::ListInboundConnectorsResponse)

    @input : ::AWS::QuickSight::ListInboundConnectorsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListInboundConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inbound_connectors(@input)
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

  class ListIngestions
    include ::Iterator(::AWS::QuickSight::ListIngestionsResponse)

    @input : ::AWS::QuickSight::ListIngestionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListIngestionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestions(@input)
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

  class ListKnowledgeBaseRefreshSchedules
    include ::Iterator(::AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesResponse)

    @input : ::AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_knowledge_base_refresh_schedules(@input)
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

  class ListKnowledgeBases
    include ::Iterator(::AWS::QuickSight::ListKnowledgeBasesResponse)

    @input : ::AWS::QuickSight::ListKnowledgeBasesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListKnowledgeBasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_knowledge_bases(@input)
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

  class ListLimitsProfiles
    include ::Iterator(::AWS::QuickSight::ListLimitsProfilesResponse)

    @input : ::AWS::QuickSight::ListLimitsProfilesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListLimitsProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_limits_profiles(@input)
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

  class ListNamespaces
    include ::Iterator(::AWS::QuickSight::ListNamespacesResponse)

    @input : ::AWS::QuickSight::ListNamespacesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_namespaces(@input)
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

  class ListOAuthClientApplications
    include ::Iterator(::AWS::QuickSight::ListOAuthClientApplicationsResponse)

    @input : ::AWS::QuickSight::ListOAuthClientApplicationsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListOAuthClientApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_o_auth_client_applications(@input)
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

  class ListPrincipalsForPolicy
    include ::Iterator(::AWS::QuickSight::ListPrincipalsForPolicyResponse)

    @input : ::AWS::QuickSight::ListPrincipalsForPolicyRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListPrincipalsForPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_principals_for_policy(@input)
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

  class ListRoleMemberships
    include ::Iterator(::AWS::QuickSight::ListRoleMembershipsResponse)

    @input : ::AWS::QuickSight::ListRoleMembershipsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListRoleMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_role_memberships(@input)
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

  class ListTemplateAliases
    include ::Iterator(::AWS::QuickSight::ListTemplateAliasesResponse)

    @input : ::AWS::QuickSight::ListTemplateAliasesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListTemplateAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_aliases(@input)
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

  class ListTemplates
    include ::Iterator(::AWS::QuickSight::ListTemplatesResponse)

    @input : ::AWS::QuickSight::ListTemplatesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_templates(@input)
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

  class ListTemplateVersions
    include ::Iterator(::AWS::QuickSight::ListTemplateVersionsResponse)

    @input : ::AWS::QuickSight::ListTemplateVersionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_versions(@input)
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

  class ListThemes
    include ::Iterator(::AWS::QuickSight::ListThemesResponse)

    @input : ::AWS::QuickSight::ListThemesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListThemesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_themes(@input)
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

  class ListThemeVersions
    include ::Iterator(::AWS::QuickSight::ListThemeVersionsResponse)

    @input : ::AWS::QuickSight::ListThemeVersionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListThemeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_theme_versions(@input)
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

  class ListTopics
    include ::Iterator(::AWS::QuickSight::ListTopicsResponse)

    @input : ::AWS::QuickSight::ListTopicsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListTopicsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topics(@input)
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

  class ListTopicsV2
    include ::Iterator(::AWS::QuickSight::ListTopicsV2Response)

    @input : ::AWS::QuickSight::ListTopicsV2Request

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListTopicsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topics_v2(@input)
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

  class ListUserGroups
    include ::Iterator(::AWS::QuickSight::ListUserGroupsResponse)

    @input : ::AWS::QuickSight::ListUserGroupsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListUserGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_groups(@input)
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

  class ListUsers
    include ::Iterator(::AWS::QuickSight::ListUsersResponse)

    @input : ::AWS::QuickSight::ListUsersRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

  class ListVPCConnections
    include ::Iterator(::AWS::QuickSight::ListVPCConnectionsResponse)

    @input : ::AWS::QuickSight::ListVPCConnectionsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::ListVPCConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_connections(@input)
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

  class SearchActionConnectors
    include ::Iterator(::AWS::QuickSight::SearchActionConnectorsResponse)

    @input : ::AWS::QuickSight::SearchActionConnectorsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchActionConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_action_connectors(@input)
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

  class SearchAnalyses
    include ::Iterator(::AWS::QuickSight::SearchAnalysesResponse)

    @input : ::AWS::QuickSight::SearchAnalysesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_analyses(@input)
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

  class SearchApps
    include ::Iterator(::AWS::QuickSight::SearchAppsResponse)

    @input : ::AWS::QuickSight::SearchAppsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_apps(@input)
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

  class SearchDashboards
    include ::Iterator(::AWS::QuickSight::SearchDashboardsResponse)

    @input : ::AWS::QuickSight::SearchDashboardsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_dashboards(@input)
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

  class SearchDataSets
    include ::Iterator(::AWS::QuickSight::SearchDataSetsResponse)

    @input : ::AWS::QuickSight::SearchDataSetsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchDataSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_data_sets(@input)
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

  class SearchDataSources
    include ::Iterator(::AWS::QuickSight::SearchDataSourcesResponse)

    @input : ::AWS::QuickSight::SearchDataSourcesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_data_sources(@input)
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

  class SearchFlows
    include ::Iterator(::AWS::QuickSight::SearchFlowsResponse)

    @input : ::AWS::QuickSight::SearchFlowsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_flows(@input)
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

  class SearchFolders
    include ::Iterator(::AWS::QuickSight::SearchFoldersResponse)

    @input : ::AWS::QuickSight::SearchFoldersRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchFoldersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_folders(@input)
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

  class SearchGroups
    include ::Iterator(::AWS::QuickSight::SearchGroupsResponse)

    @input : ::AWS::QuickSight::SearchGroupsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_groups(@input)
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

  class SearchKnowledgeBases
    include ::Iterator(::AWS::QuickSight::SearchKnowledgeBasesResponse)

    @input : ::AWS::QuickSight::SearchKnowledgeBasesRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchKnowledgeBasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_knowledge_bases(@input)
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

  class SearchTopics
    include ::Iterator(::AWS::QuickSight::SearchTopicsResponse)

    @input : ::AWS::QuickSight::SearchTopicsRequest

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchTopicsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_topics(@input)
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

  class SearchTopicsV2
    include ::Iterator(::AWS::QuickSight::SearchTopicsV2Response)

    @input : ::AWS::QuickSight::SearchTopicsV2Request

    def initialize(@client : ::AWS::QuickSight::Client, input : ::AWS::QuickSight::SearchTopicsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_topics_v2(@input)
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

class AWS::QuickSight::DescribeFolderPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::DescribeFolderResolvedPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListAccessControlApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListActionConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListApprovalPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListAssetBundleExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListAssetBundleImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListBrandsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListCustomPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListDashboardVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListDataSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListDlpSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListFolderMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListFoldersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListFoldersForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListGroupMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListIAMPolicyAssignmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListIAMPolicyAssignmentsForUserRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListInboundConnectorApplicationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListInboundConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListIngestionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListLimitsProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListOAuthClientApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListPrincipalsForPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListRoleMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListTemplateAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListThemesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListThemeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListTopicsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListTopicsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListUserGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::ListVPCConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchActionConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchDataSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchFoldersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchTopicsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QuickSight::SearchTopicsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
