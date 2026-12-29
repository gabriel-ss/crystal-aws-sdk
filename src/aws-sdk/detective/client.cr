require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Detective
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("api.detective", config, signing_name: "detective", sdk_id: "Detective")
    end

    # Accepts an invitation for the member account to contribute data to a
    # behavior graph. This operation can only be called by an invited member
    # account.
    #
    # The request provides the ARN of behavior graph.
    #
    # The member account status in the graph must be `INVITED`.
    rest_operation accept_invitation, "AcceptInvitation", ::AWS::Detective::AcceptInvitationRequest, nil, "PUT", "/invitation", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets data source package information for the behavior graph.
    rest_operation batch_get_graph_member_datasources, "BatchGetGraphMemberDatasources", ::AWS::Detective::BatchGetGraphMemberDatasourcesRequest, ::AWS::Detective::BatchGetGraphMemberDatasourcesResponse, "POST", "/graph/datasources/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information on the data source package history for an account.
    rest_operation batch_get_membership_datasources, "BatchGetMembershipDatasources", ::AWS::Detective::BatchGetMembershipDatasourcesRequest, ::AWS::Detective::BatchGetMembershipDatasourcesResponse, "POST", "/membership/datasources/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates a new behavior graph for the calling account, and sets that
    # account as the administrator account. This operation is called by the
    # account that is enabling Detective.
    #
    # The operation also enables Detective for the calling account in the
    # currently selected Region. It returns the ARN of the new behavior
    # graph.
    #
    # `CreateGraph` triggers a process to create the corresponding data
    # tables for the new behavior graph.
    #
    # An account can only be the administrator account for one behavior
    # graph within a Region. If the same account calls `CreateGraph` with
    # the same administrator account, it always returns the same behavior
    # graph ARN. It does not create a new behavior graph.
    rest_operation create_graph, "CreateGraph", ::AWS::Detective::CreateGraphRequest, ::AWS::Detective::CreateGraphResponse, "POST", "/graph",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException]

    # `CreateMembers` is used to send invitations to accounts. For the
    # organization behavior graph, the Detective administrator account uses
    # `CreateMembers` to enable organization accounts as member accounts.
    #
    # For invited accounts, `CreateMembers` sends a request to invite the
    # specified Amazon Web Services accounts to be member accounts in the
    # behavior graph. This operation can only be called by the administrator
    # account for a behavior graph.
    #
    # `CreateMembers` verifies the accounts and then invites the verified
    # accounts. The administrator can optionally specify to not send
    # invitation emails to the member accounts. This would be used when the
    # administrator manages their member accounts centrally.
    #
    # For organization accounts in the organization behavior graph,
    # `CreateMembers` attempts to enable the accounts. The organization
    # accounts do not receive invitations.
    #
    # The request provides the behavior graph ARN and the list of accounts
    # to invite or to enable.
    #
    # The response separates the requested accounts into two lists:
    #
    # - The accounts that `CreateMembers` was able to process. For invited
    #   accounts, includes member accounts that are being verified, that
    #   have passed verification and are to be invited, and that have failed
    #   verification. For organization accounts in the organization behavior
    #   graph, includes accounts that can be enabled and that cannot be
    #   enabled.
    # - The accounts that `CreateMembers` was unable to process. This list
    #   includes accounts that were already invited to be member accounts in
    #   the behavior graph.
    rest_operation create_members, "CreateMembers", ::AWS::Detective::CreateMembersRequest, ::AWS::Detective::CreateMembersResponse, "POST", "/graph/members",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Disables the specified behavior graph and queues it to be deleted.
    # This operation removes the behavior graph from each member account's
    # list of behavior graphs.
    #
    # `DeleteGraph` can only be called by the administrator account for a
    # behavior graph.
    rest_operation delete_graph, "DeleteGraph", ::AWS::Detective::DeleteGraphRequest, nil, "POST", "/graph/removal", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes the specified member accounts from the behavior graph. The
    # removed accounts no longer contribute data to the behavior graph. This
    # operation can only be called by the administrator account for the
    # behavior graph.
    #
    # For invited accounts, the removed accounts are deleted from the list
    # of accounts in the behavior graph. To restore the account, the
    # administrator account must send another invitation.
    #
    # For organization accounts in the organization behavior graph, the
    # Detective administrator account can always enable the organization
    # account again. Organization accounts that are not enabled as member
    # accounts are not included in the `ListMembers` results for the
    # organization behavior graph.
    #
    # An administrator account cannot use `DeleteMembers` to remove their
    # own account from the behavior graph. To disable a behavior graph, the
    # administrator account uses the `DeleteGraph` API method.
    rest_operation delete_members, "DeleteMembers", ::AWS::Detective::DeleteMembersRequest, ::AWS::Detective::DeleteMembersResponse, "POST", "/graph/members/removal",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns information about the configuration for the organization
    # behavior graph. Currently indicates whether to automatically enable
    # new organization accounts as member accounts.
    #
    # Can only be called by the Detective administrator account for the
    # organization.
    rest_operation describe_organization_configuration, "DescribeOrganizationConfiguration", ::AWS::Detective::DescribeOrganizationConfigurationRequest, ::AWS::Detective::DescribeOrganizationConfigurationResponse, "POST", "/orgs/describeOrganizationConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Removes the Detective administrator account in the current Region.
    # Deletes the organization behavior graph.
    #
    # Can only be called by the organization management account.
    #
    # Removing the Detective administrator account does not affect the
    # delegated administrator account for Detective in Organizations.
    #
    # To remove the delegated administrator account in Organizations, use
    # the Organizations API. Removing the delegated administrator account
    # also removes the Detective administrator account in all Regions,
    # except for Regions where the Detective administrator account is the
    # organization management account.
    rest_operation disable_organization_admin_account, "DisableOrganizationAdminAccount", nil, nil, "POST", "/orgs/disableAdminAccount", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Removes the member account from the specified behavior graph. This
    # operation can only be called by an invited member account that has the
    # `ENABLED` status.
    #
    # `DisassociateMembership` cannot be called by an organization account
    # in the organization behavior graph. For the organization behavior
    # graph, the Detective administrator account determines which
    # organization accounts to enable or disable as member accounts.
    rest_operation disassociate_membership, "DisassociateMembership", ::AWS::Detective::DisassociateMembershipRequest, nil, "POST", "/membership/removal", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Designates the Detective administrator account for the organization in
    # the current Region.
    #
    # If the account does not have Detective enabled, then enables Detective
    # for that account and creates a new behavior graph.
    #
    # Can only be called by the organization management account.
    #
    # If the organization has a delegated administrator account in
    # Organizations, then the Detective administrator account must be either
    # the delegated administrator account or the organization management
    # account.
    #
    # If the organization does not have a delegated administrator account in
    # Organizations, then you can choose any account in the organization. If
    # you choose an account other than the organization management account,
    # Detective calls Organizations to make that account the delegated
    # administrator account for Detective. The organization management
    # account cannot be the delegated administrator account.
    rest_operation enable_organization_admin_account, "EnableOrganizationAdminAccount", ::AWS::Detective::EnableOrganizationAdminAccountRequest, nil, "POST", "/orgs/enableAdminAccount", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Detective investigations lets you investigate IAM users and IAM roles
    # using indicators of compromise. An indicator of compromise (IOC) is an
    # artifact observed in or on a network, system, or environment that can
    # (with a high level of confidence) identify malicious activity or a
    # security incident. `GetInvestigation` returns the investigation
    # results of an investigation for a behavior graph.
    rest_operation get_investigation, "GetInvestigation", ::AWS::Detective::GetInvestigationRequest, ::AWS::Detective::GetInvestigationResponse, "POST", "/investigations/getInvestigation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Returns the membership details for specified member accounts for a
    # behavior graph.
    rest_operation get_members, "GetMembers", ::AWS::Detective::GetMembersRequest, ::AWS::Detective::GetMembersResponse, "POST", "/graph/members/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists data source packages in the behavior graph.
    rest_operation list_datasource_packages, "ListDatasourcePackages", ::AWS::Detective::ListDatasourcePackagesRequest, ::AWS::Detective::ListDatasourcePackagesResponse, "POST", "/graph/datasources/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns the list of behavior graphs that the calling account is an
    # administrator account of. This operation can only be called by an
    # administrator account.
    #
    # Because an account can currently only be the administrator of one
    # behavior graph within a Region, the results always contain a single
    # behavior graph.
    rest_operation list_graphs, "ListGraphs", ::AWS::Detective::ListGraphsRequest, ::AWS::Detective::ListGraphsResponse, "POST", "/graphs/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Gets the indicators from an investigation. You can use the information
    # from the indicators to determine if an IAM user and/or IAM role is
    # involved in an unusual activity that could indicate malicious behavior
    # and its impact.
    rest_operation list_indicators, "ListIndicators", ::AWS::Detective::ListIndicatorsRequest, ::AWS::Detective::ListIndicatorsResponse, "POST", "/investigations/listIndicators",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Detective investigations lets you investigate IAM users and IAM roles
    # using indicators of compromise. An indicator of compromise (IOC) is an
    # artifact observed in or on a network, system, or environment that can
    # (with a high level of confidence) identify malicious activity or a
    # security incident. `ListInvestigations` lists all active Detective
    # investigations.
    rest_operation list_investigations, "ListInvestigations", ::AWS::Detective::ListInvestigationsRequest, ::AWS::Detective::ListInvestigationsResponse, "POST", "/investigations/listInvestigations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves the list of open and accepted behavior graph invitations for
    # the member account. This operation can only be called by an invited
    # member account.
    #
    # Open invitations are invitations that the member account has not
    # responded to.
    #
    # The results do not include behavior graphs for which the member
    # account declined the invitation. The results also do not include
    # behavior graphs that the member account resigned from or was removed
    # from.
    rest_operation list_invitations, "ListInvitations", ::AWS::Detective::ListInvitationsRequest, ::AWS::Detective::ListInvitationsResponse, "POST", "/invitations/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the list of member accounts for a behavior graph.
    #
    # For invited accounts, the results do not include member accounts that
    # were removed from the behavior graph.
    #
    # For the organization behavior graph, the results do not include
    # organization accounts that the Detective administrator account has not
    # enabled as member accounts.
    rest_operation list_members, "ListMembers", ::AWS::Detective::ListMembersRequest, ::AWS::Detective::ListMembersResponse, "POST", "/graph/members/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about the Detective administrator account for an
    # organization. Can only be called by the organization management
    # account.
    #
    # ListOrganizationAdminAccounts is authorized on the
    # `detective:ListOrganizationAdminAccount` identity-based action.
    rest_operation list_organization_admin_accounts, "ListOrganizationAdminAccounts", ::AWS::Detective::ListOrganizationAdminAccountsRequest, ::AWS::Detective::ListOrganizationAdminAccountsResponse, "POST", "/orgs/adminAccountslist",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Returns the tag values that are assigned to a behavior graph.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Detective::ListTagsForResourceRequest, ::AWS::Detective::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Rejects an invitation to contribute the account data to a behavior
    # graph. This operation must be called by an invited member account that
    # has the `INVITED` status.
    #
    # `RejectInvitation` cannot be called by an organization account in the
    # organization behavior graph. In the organization behavior graph,
    # organization accounts do not receive an invitation.
    rest_operation reject_invitation, "RejectInvitation", ::AWS::Detective::RejectInvitationRequest, nil, "POST", "/invitation/removal", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Detective investigations lets you investigate IAM users and IAM roles
    # using indicators of compromise. An indicator of compromise (IOC) is an
    # artifact observed in or on a network, system, or environment that can
    # (with a high level of confidence) identify malicious activity or a
    # security incident. `StartInvestigation` initiates an investigation on
    # an entity in a behavior graph.
    rest_operation start_investigation, "StartInvestigation", ::AWS::Detective::StartInvestigationRequest, ::AWS::Detective::StartInvestigationResponse, "POST", "/investigations/startInvestigation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Sends a request to enable data ingest for a member account that has a
    # status of `ACCEPTED_BUT_DISABLED`.
    #
    # For valid member accounts, the status is updated as follows.
    #
    # - If Detective enabled the member account, then the new status is
    #   `ENABLED`.
    # - If Detective cannot enable the member account, the status remains
    #   `ACCEPTED_BUT_DISABLED`.
    rest_operation start_monitoring_member, "StartMonitoringMember", ::AWS::Detective::StartMonitoringMemberRequest, nil, "POST", "/graph/member/monitoringstate", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Applies tag values to a behavior graph.
    rest_operation tag_resource, "TagResource", ::AWS::Detective::TagResourceRequest, ::AWS::Detective::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from a behavior graph.
    rest_operation untag_resource, "UntagResource", ::AWS::Detective::UntagResourceRequest, ::AWS::Detective::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Starts a data source package for the Detective behavior graph.
    rest_operation update_datasource_packages, "UpdateDatasourcePackages", ::AWS::Detective::UpdateDatasourcePackagesRequest, nil, "POST", "/graph/datasources/update", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Updates the state of an investigation.
    rest_operation update_investigation_state, "UpdateInvestigationState", ::AWS::Detective::UpdateInvestigationStateRequest, nil, "POST", "/investigations/updateInvestigationState", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Updates the configuration for the Organizations integration in the
    # current Region. Can only be called by the Detective administrator
    # account for the organization.
    rest_operation update_organization_configuration, "UpdateOrganizationConfiguration", ::AWS::Detective::UpdateOrganizationConfigurationRequest, nil, "POST", "/orgs/updateOrganizationConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    def list_datasource_packages_pages(input : ListDatasourcePackagesRequest) : ::Iterator(ListDatasourcePackagesResponse)
      Paginators::ListDatasourcePackages.new(self, input)
    end

    define_kwargs_overload(:list_datasource_packages_pages, ListDatasourcePackagesRequest, ::Iterator(ListDatasourcePackagesResponse))

    def list_graphs_pages(input : ListGraphsRequest) : ::Iterator(ListGraphsResponse)
      Paginators::ListGraphs.new(self, input)
    end

    define_kwargs_overload(:list_graphs_pages, ListGraphsRequest, ::Iterator(ListGraphsResponse))

    def list_graphs_each_item(input : ListGraphsRequest) : ::Iterator(Graph)
      list_graphs_pages(input).flat_map do |page|
        page.graph_list || ::Array(Graph?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_graphs_each_item, ListGraphsRequest, ::Iterator(Graph))

    def list_invitations_pages(input : ListInvitationsRequest) : ::Iterator(ListInvitationsResponse)
      Paginators::ListInvitations.new(self, input)
    end

    define_kwargs_overload(:list_invitations_pages, ListInvitationsRequest, ::Iterator(ListInvitationsResponse))

    def list_invitations_each_item(input : ListInvitationsRequest) : ::Iterator(MemberDetail)
      list_invitations_pages(input).flat_map do |page|
        page.invitations || ::Array(MemberDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invitations_each_item, ListInvitationsRequest, ::Iterator(MemberDetail))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(MemberDetail)
      list_members_pages(input).flat_map do |page|
        page.member_details || ::Array(MemberDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(MemberDetail))

    def list_organization_admin_accounts_pages(input : ListOrganizationAdminAccountsRequest) : ::Iterator(ListOrganizationAdminAccountsResponse)
      Paginators::ListOrganizationAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_organization_admin_accounts_pages, ListOrganizationAdminAccountsRequest, ::Iterator(ListOrganizationAdminAccountsResponse))

    def list_organization_admin_accounts_each_item(input : ListOrganizationAdminAccountsRequest) : ::Iterator(Administrator)
      list_organization_admin_accounts_pages(input).flat_map do |page|
        page.administrators || ::Array(Administrator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_admin_accounts_each_item, ListOrganizationAdminAccountsRequest, ::Iterator(Administrator))
    OPERATIONS = {
      {name: :accept_invitation, input: AcceptInvitationRequest, output: Nil, kind: :request},
      {name: :batch_get_graph_member_datasources, input: BatchGetGraphMemberDatasourcesRequest, output: BatchGetGraphMemberDatasourcesResponse, kind: :request},
      {name: :batch_get_membership_datasources, input: BatchGetMembershipDatasourcesRequest, output: BatchGetMembershipDatasourcesResponse, kind: :request},
      {name: :create_graph, input: CreateGraphRequest, output: CreateGraphResponse, kind: :request},
      {name: :create_members, input: CreateMembersRequest, output: CreateMembersResponse, kind: :request},
      {name: :delete_graph, input: DeleteGraphRequest, output: Nil, kind: :request},
      {name: :delete_members, input: DeleteMembersRequest, output: DeleteMembersResponse, kind: :request},
      {name: :describe_organization_configuration, input: DescribeOrganizationConfigurationRequest, output: DescribeOrganizationConfigurationResponse, kind: :request},
      {name: :disable_organization_admin_account, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :disassociate_membership, input: DisassociateMembershipRequest, output: Nil, kind: :request},
      {name: :enable_organization_admin_account, input: EnableOrganizationAdminAccountRequest, output: Nil, kind: :request},
      {name: :get_investigation, input: GetInvestigationRequest, output: GetInvestigationResponse, kind: :request},
      {name: :get_members, input: GetMembersRequest, output: GetMembersResponse, kind: :request},
      {name: :list_datasource_packages, input: ListDatasourcePackagesRequest, output: ListDatasourcePackagesResponse, kind: :request},
      {name: :list_graphs, input: ListGraphsRequest, output: ListGraphsResponse, kind: :request},
      {name: :list_indicators, input: ListIndicatorsRequest, output: ListIndicatorsResponse, kind: :request},
      {name: :list_investigations, input: ListInvestigationsRequest, output: ListInvestigationsResponse, kind: :request},
      {name: :list_invitations, input: ListInvitationsRequest, output: ListInvitationsResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_organization_admin_accounts, input: ListOrganizationAdminAccountsRequest, output: ListOrganizationAdminAccountsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :reject_invitation, input: RejectInvitationRequest, output: Nil, kind: :request},
      {name: :start_investigation, input: StartInvestigationRequest, output: StartInvestigationResponse, kind: :request},
      {name: :start_monitoring_member, input: StartMonitoringMemberRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_datasource_packages, input: UpdateDatasourcePackagesRequest, output: Nil, kind: :request},
      {name: :update_investigation_state, input: UpdateInvestigationStateRequest, output: Nil, kind: :request},
      {name: :update_organization_configuration, input: UpdateOrganizationConfigurationRequest, output: Nil, kind: :request},
    }
  end
end
