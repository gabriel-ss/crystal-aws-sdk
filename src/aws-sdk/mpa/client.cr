require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MPA
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "mpa", sdk_id: "MPA")
    end

    private RETRYABLE_ERRORS_GETPOLICYVERSION                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTPOLICIES                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTPOLICYVERSIONS                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTRESOURCEPOLICIES              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEAPPROVALTEAM                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETAPPROVALTEAM                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEAPPROVALTEAM                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEINACTIVEAPPROVALTEAMVERSION = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAPPROVALTEAMS                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTACTIVEAPPROVALTEAMDELETION   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTAPPROVALTEAMBASELINE         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEIDENTITYSOURCE              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETIDENTITYSOURCE                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEIDENTITYSOURCE              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTIDENTITYSOURCES               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETSESSION                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CANCELSESSION                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTSESSIONS                      = ::Set(::String){"InternalServerException"}
    # Returns details for the version of a policy. Policies define the
    # permissions for team resources.
    rest_operation get_policy_version, "GetPolicyVersion", ::AWS::MPA::GetPolicyVersionRequest, ::AWS::MPA::GetPolicyVersionResponse, "GET", "/policy-versions/{PolicyVersionArn}", path_shape: "GetPolicyVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPOLICYVERSION}

    # Returns details about a policy for a resource.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::MPA::GetResourcePolicyRequest, ::AWS::MPA::GetResourcePolicyResponse, "POST", "/GetResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of policies. Policies define the permissions for team
    # resources.
    rest_operation list_policies, "ListPolicies", ::AWS::MPA::ListPoliciesRequest, ::AWS::MPA::ListPoliciesResponse, "POST", "/policies/?List",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICIES}

    # Returns a list of the versions for policies. Policies define the
    # permissions for team resources.
    rest_operation list_policy_versions, "ListPolicyVersions", ::AWS::MPA::ListPolicyVersionsRequest, ::AWS::MPA::ListPolicyVersionsResponse, "POST", "/policies/{PolicyArn}/?List", path_shape: "ListPolicyVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYVERSIONS}

    # Returns a list of policies for a resource.
    rest_operation list_resource_policies, "ListResourcePolicies", ::AWS::MPA::ListResourcePoliciesRequest, ::AWS::MPA::ListResourcePoliciesResponse, "POST", "/resource-policies/{ResourceArn}/?List", path_shape: "ListResourcePoliciesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEPOLICIES}

    # Returns a list of the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MPA::ListTagsForResourceRequest, ::AWS::MPA::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Creates or updates a resource tag. Each tag is a label consisting of a
    # user-defined key and value. Tags can help you manage, identify,
    # organize, search for, and filter resources.
    rest_operation tag_resource, "TagResource", ::AWS::MPA::TagResourceRequest, ::AWS::MPA::TagResourceResponse, "PUT", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes a resource tag. Each tag is a label consisting of a
    # user-defined key and value. Tags can help you manage, identify,
    # organize, search for, and filter resources.
    rest_operation untag_resource, "UntagResource", ::AWS::MPA::UntagResourceRequest, ::AWS::MPA::UntagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a new approval team. For more information, see [Approval
    # team](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation create_approval_team, "CreateApprovalTeam", ::AWS::MPA::CreateApprovalTeamRequest, ::AWS::MPA::CreateApprovalTeamResponse, "POST", "/approval-teams",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPROVALTEAM},
      idempotency_token: true

    # Returns details for an approval team.
    rest_operation get_approval_team, "GetApprovalTeam", ::AWS::MPA::GetApprovalTeamRequest, ::AWS::MPA::GetApprovalTeamResponse, "GET", "/approval-teams/{Arn}", path_shape: "GetApprovalTeamRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAPPROVALTEAM}

    # Updates an approval team. You can request to update the team
    # description, approval threshold, and approvers in the team.
    #
    # **Note:**
    #
    # **Updates require team approval**
    #
    # Updates to an active team must be approved by the team.
    rest_operation update_approval_team, "UpdateApprovalTeam", ::AWS::MPA::UpdateApprovalTeamRequest, ::AWS::MPA::UpdateApprovalTeamResponse, "PATCH", "/approval-teams/{Arn}", path_shape: "UpdateApprovalTeamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPROVALTEAM}

    # Deletes an inactive approval team. For more information, see [Team
    # health](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-health.html)
    # in the *Multi-party approval User Guide*.
    #
    # You can also use this operation to delete a team draft. For more
    # information, see [Interacting with
    # drafts](https://docs.aws.amazon.com/mpa/latest/userguide/update-team.html#update-team-draft-status)
    # in the *Multi-party approval User Guide*.
    rest_operation delete_inactive_approval_team_version, "DeleteInactiveApprovalTeamVersion", ::AWS::MPA::DeleteInactiveApprovalTeamVersionRequest, ::AWS::MPA::DeleteInactiveApprovalTeamVersionResponse, "DELETE", "/approval-teams/{Arn}/{VersionId}", path_shape: "DeleteInactiveApprovalTeamVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINACTIVEAPPROVALTEAMVERSION}

    # Returns a list of approval teams.
    rest_operation list_approval_teams, "ListApprovalTeams", ::AWS::MPA::ListApprovalTeamsRequest, ::AWS::MPA::ListApprovalTeamsResponse, "POST", "/approval-teams/?List",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAPPROVALTEAMS}

    # Starts the deletion process for an active approval team.
    #
    # **Note:**
    #
    # **Deletions require team approval**
    #
    # Requests to delete an active team must be approved by the team.
    rest_operation start_active_approval_team_deletion, "StartActiveApprovalTeamDeletion", ::AWS::MPA::StartActiveApprovalTeamDeletionRequest, ::AWS::MPA::StartActiveApprovalTeamDeletionResponse, "POST", "/approval-teams/{Arn}?Delete", path_shape: "StartActiveApprovalTeamDeletionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTACTIVEAPPROVALTEAMDELETION}

    # Starts a baseline session for specified approvers on an `ACTIVE`
    # approval team.
    rest_operation start_approval_team_baseline, "StartApprovalTeamBaseline", ::AWS::MPA::StartApprovalTeamBaselineRequest, ::AWS::MPA::StartApprovalTeamBaselineResponse, "POST", "/approval-teams/{Arn}/baseline", path_shape: "StartApprovalTeamBaselineRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTAPPROVALTEAMBASELINE}

    # Creates a new identity source. For more information, see [Identity
    # Source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation create_identity_source, "CreateIdentitySource", ::AWS::MPA::CreateIdentitySourceRequest, ::AWS::MPA::CreateIdentitySourceResponse, "POST", "/identity-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEIDENTITYSOURCE},
      idempotency_token: true

    # Returns details for an identity source. For more information, see
    # [Identity
    # Source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation get_identity_source, "GetIdentitySource", ::AWS::MPA::GetIdentitySourceRequest, ::AWS::MPA::GetIdentitySourceResponse, "GET", "/identity-sources/{IdentitySourceArn}", path_shape: "GetIdentitySourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIDENTITYSOURCE}

    # Deletes an identity source. For more information, see [Identity
    # Source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation delete_identity_source, "DeleteIdentitySource", ::AWS::MPA::DeleteIdentitySourceRequest, nil, "DELETE", "/identity-sources/{IdentitySourceArn}", return_type: Nil, path_shape: "DeleteIdentitySourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEIDENTITYSOURCE}

    # Returns a list of identity sources. For more information, see
    # [Identity
    # Source](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation list_identity_sources, "ListIdentitySources", ::AWS::MPA::ListIdentitySourcesRequest, ::AWS::MPA::ListIdentitySourcesResponse, "POST", "/identity-sources/?List",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIDENTITYSOURCES}

    # Returns details for an approval session. For more information, see
    # [Session](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation get_session, "GetSession", ::AWS::MPA::GetSessionRequest, ::AWS::MPA::GetSessionResponse, "GET", "/sessions/{SessionArn}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSESSION}

    # Cancels an approval session. For more information, see
    # [Session](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation cancel_session, "CancelSession", ::AWS::MPA::CancelSessionRequest, ::AWS::MPA::CancelSessionResponse, "PUT", "/sessions/{SessionArn}", path_shape: "CancelSessionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELSESSION}

    # Returns a list of approval sessions. For more information, see
    # [Session](https://docs.aws.amazon.com/mpa/latest/userguide/mpa-concepts.html)
    # in the *Multi-party approval User Guide*.
    rest_operation list_sessions, "ListSessions", ::AWS::MPA::ListSessionsRequest, ::AWS::MPA::ListSessionsResponse, "POST", "/approval-teams/{ApprovalTeamArn}/sessions/?List", path_shape: "ListSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSESSIONS}

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(Policy)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(Policy))

    def list_policy_versions_pages(input : ListPolicyVersionsRequest) : ::Iterator(ListPolicyVersionsResponse)
      Paginators::ListPolicyVersions.new(self, input)
    end

    define_kwargs_overload(:list_policy_versions_pages, ListPolicyVersionsRequest, ::Iterator(ListPolicyVersionsResponse))

    def list_policy_versions_each_item(input : ListPolicyVersionsRequest) : ::Iterator(PolicyVersionSummary)
      list_policy_versions_pages(input).flat_map do |page|
        page.policy_versions || ::Array(PolicyVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_versions_each_item, ListPolicyVersionsRequest, ::Iterator(PolicyVersionSummary))

    def list_resource_policies_pages(input : ListResourcePoliciesRequest) : ::Iterator(ListResourcePoliciesResponse)
      Paginators::ListResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:list_resource_policies_pages, ListResourcePoliciesRequest, ::Iterator(ListResourcePoliciesResponse))

    def list_resource_policies_each_item(input : ListResourcePoliciesRequest) : ::Iterator(ListResourcePoliciesResponseResourcePolicy)
      list_resource_policies_pages(input).flat_map do |page|
        page.resource_policies || ::Array(ListResourcePoliciesResponseResourcePolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_policies_each_item, ListResourcePoliciesRequest, ::Iterator(ListResourcePoliciesResponseResourcePolicy))

    def list_approval_teams_pages(input : ListApprovalTeamsRequest) : ::Iterator(ListApprovalTeamsResponse)
      Paginators::ListApprovalTeams.new(self, input)
    end

    define_kwargs_overload(:list_approval_teams_pages, ListApprovalTeamsRequest, ::Iterator(ListApprovalTeamsResponse))

    def list_approval_teams_each_item(input : ListApprovalTeamsRequest) : ::Iterator(ListApprovalTeamsResponseApprovalTeam)
      list_approval_teams_pages(input).flat_map do |page|
        page.approval_teams || ::Array(ListApprovalTeamsResponseApprovalTeam?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_approval_teams_each_item, ListApprovalTeamsRequest, ::Iterator(ListApprovalTeamsResponseApprovalTeam))

    def list_identity_sources_pages(input : ListIdentitySourcesRequest) : ::Iterator(ListIdentitySourcesResponse)
      Paginators::ListIdentitySources.new(self, input)
    end

    define_kwargs_overload(:list_identity_sources_pages, ListIdentitySourcesRequest, ::Iterator(ListIdentitySourcesResponse))

    def list_identity_sources_each_item(input : ListIdentitySourcesRequest) : ::Iterator(IdentitySourceForList)
      list_identity_sources_pages(input).flat_map do |page|
        page.identity_sources || ::Array(IdentitySourceForList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_sources_each_item, ListIdentitySourcesRequest, ::Iterator(IdentitySourceForList))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(ListSessionsResponseSession)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(ListSessionsResponseSession?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(ListSessionsResponseSession))
    OPERATIONS = {
      {name: :get_policy_version, input: GetPolicyVersionRequest, output: GetPolicyVersionResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_policy_versions, input: ListPolicyVersionsRequest, output: ListPolicyVersionsResponse, kind: :request},
      {name: :list_resource_policies, input: ListResourcePoliciesRequest, output: ListResourcePoliciesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_approval_team, input: CreateApprovalTeamRequest, output: CreateApprovalTeamResponse, kind: :request},
      {name: :get_approval_team, input: GetApprovalTeamRequest, output: GetApprovalTeamResponse, kind: :request},
      {name: :update_approval_team, input: UpdateApprovalTeamRequest, output: UpdateApprovalTeamResponse, kind: :request},
      {name: :delete_inactive_approval_team_version, input: DeleteInactiveApprovalTeamVersionRequest, output: DeleteInactiveApprovalTeamVersionResponse, kind: :request},
      {name: :list_approval_teams, input: ListApprovalTeamsRequest, output: ListApprovalTeamsResponse, kind: :request},
      {name: :start_active_approval_team_deletion, input: StartActiveApprovalTeamDeletionRequest, output: StartActiveApprovalTeamDeletionResponse, kind: :request},
      {name: :start_approval_team_baseline, input: StartApprovalTeamBaselineRequest, output: StartApprovalTeamBaselineResponse, kind: :request},
      {name: :create_identity_source, input: CreateIdentitySourceRequest, output: CreateIdentitySourceResponse, kind: :request},
      {name: :get_identity_source, input: GetIdentitySourceRequest, output: GetIdentitySourceResponse, kind: :request},
      {name: :delete_identity_source, input: DeleteIdentitySourceRequest, output: Nil, kind: :request},
      {name: :list_identity_sources, input: ListIdentitySourcesRequest, output: ListIdentitySourcesResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :cancel_session, input: CancelSessionRequest, output: CancelSessionResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
    }
  end
end
