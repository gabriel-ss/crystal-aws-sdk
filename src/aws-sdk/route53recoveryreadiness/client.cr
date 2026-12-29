require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53RecoveryReadiness
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("route53-recovery-readiness", config, sdk_id: "Route53 Recovery Readiness")
    end

    # Creates a cell in an account.
    rest_operation create_cell, "CreateCell", ::AWS::Route53RecoveryReadiness::CreateCellRequest, ::AWS::Route53RecoveryReadiness::CreateCellResponse, "POST", "/cells",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a cross-account readiness authorization. This lets you
    # authorize another account to work with Route 53 Application Recovery
    # Controller, for example, to check the readiness status of resources in
    # a separate account.
    rest_operation create_cross_account_authorization, "CreateCrossAccountAuthorization", ::AWS::Route53RecoveryReadiness::CreateCrossAccountAuthorizationRequest, ::AWS::Route53RecoveryReadiness::CreateCrossAccountAuthorizationResponse, "POST", "/crossaccountauthorizations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a readiness check in an account. A readiness check monitors a
    # resource set in your application, such as a set of Amazon Aurora
    # instances, that Application Recovery Controller is auditing recovery
    # readiness for. The audits run once every minute on every resource
    # that's associated with a readiness check.
    rest_operation create_readiness_check, "CreateReadinessCheck", ::AWS::Route53RecoveryReadiness::CreateReadinessCheckRequest, ::AWS::Route53RecoveryReadiness::CreateReadinessCheckResponse, "POST", "/readinesschecks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a recovery group in an account. A recovery group corresponds
    # to an application and includes a list of the cells that make up the
    # application.
    rest_operation create_recovery_group, "CreateRecoveryGroup", ::AWS::Route53RecoveryReadiness::CreateRecoveryGroupRequest, ::AWS::Route53RecoveryReadiness::CreateRecoveryGroupResponse, "POST", "/recoverygroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a resource set. A resource set is a set of resources of one
    # type that span multiple cells. You can associate a resource set with a
    # readiness check to monitor the resources for failover readiness.
    rest_operation create_resource_set, "CreateResourceSet", ::AWS::Route53RecoveryReadiness::CreateResourceSetRequest, ::AWS::Route53RecoveryReadiness::CreateResourceSetResponse, "POST", "/resourcesets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Delete a cell. When successful, the response code is 204, with no
    # response body.
    rest_operation delete_cell, "DeleteCell", ::AWS::Route53RecoveryReadiness::DeleteCellRequest, nil, "DELETE", "/cells/{CellName}", return_type: Nil, path_shape: "DeleteCellRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes cross account readiness authorization.
    rest_operation delete_cross_account_authorization, "DeleteCrossAccountAuthorization", ::AWS::Route53RecoveryReadiness::DeleteCrossAccountAuthorizationRequest, ::AWS::Route53RecoveryReadiness::DeleteCrossAccountAuthorizationResponse, "DELETE", "/crossaccountauthorizations/{CrossAccountAuthorization}", path_shape: "DeleteCrossAccountAuthorizationRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a readiness check.
    rest_operation delete_readiness_check, "DeleteReadinessCheck", ::AWS::Route53RecoveryReadiness::DeleteReadinessCheckRequest, nil, "DELETE", "/readinesschecks/{ReadinessCheckName}", return_type: Nil, path_shape: "DeleteReadinessCheckRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a recovery group.
    rest_operation delete_recovery_group, "DeleteRecoveryGroup", ::AWS::Route53RecoveryReadiness::DeleteRecoveryGroupRequest, nil, "DELETE", "/recoverygroups/{RecoveryGroupName}", return_type: Nil, path_shape: "DeleteRecoveryGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a resource set.
    rest_operation delete_resource_set, "DeleteResourceSet", ::AWS::Route53RecoveryReadiness::DeleteResourceSetRequest, nil, "DELETE", "/resourcesets/{ResourceSetName}", return_type: Nil, path_shape: "DeleteResourceSetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets recommendations about architecture designs for improving
    # resiliency for an application, based on a recovery group.
    rest_operation get_architecture_recommendations, "GetArchitectureRecommendations", ::AWS::Route53RecoveryReadiness::GetArchitectureRecommendationsRequest, ::AWS::Route53RecoveryReadiness::GetArchitectureRecommendationsResponse, "GET", "/recoverygroups/{RecoveryGroupName}/architectureRecommendations", path_shape: "GetArchitectureRecommendationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a cell including cell name, cell Amazon
    # Resource Name (ARN), ARNs of nested cells for this cell, and a list of
    # those cell ARNs with their associated recovery group ARNs.
    rest_operation get_cell, "GetCell", ::AWS::Route53RecoveryReadiness::GetCellRequest, ::AWS::Route53RecoveryReadiness::GetCellResponse, "GET", "/cells/{CellName}", path_shape: "GetCellRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets readiness for a cell. Aggregates the readiness of all the
    # resources that are associated with the cell into a single value.
    rest_operation get_cell_readiness_summary, "GetCellReadinessSummary", ::AWS::Route53RecoveryReadiness::GetCellReadinessSummaryRequest, ::AWS::Route53RecoveryReadiness::GetCellReadinessSummaryResponse, "GET", "/cellreadiness/{CellName}", path_shape: "GetCellReadinessSummaryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets details about a readiness check.
    rest_operation get_readiness_check, "GetReadinessCheck", ::AWS::Route53RecoveryReadiness::GetReadinessCheckRequest, ::AWS::Route53RecoveryReadiness::GetReadinessCheckResponse, "GET", "/readinesschecks/{ReadinessCheckName}", path_shape: "GetReadinessCheckRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets individual readiness status for a readiness check. To see the
    # overall readiness status for a recovery group, that considers the
    # readiness status for all the readiness checks in the recovery group,
    # use GetRecoveryGroupReadinessSummary.
    rest_operation get_readiness_check_resource_status, "GetReadinessCheckResourceStatus", ::AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusRequest, ::AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusResponse, "GET", "/readinesschecks/{ReadinessCheckName}/resource/{ResourceIdentifier}/status", path_shape: "GetReadinessCheckResourceStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the readiness status for an individual readiness check. To see
    # the overall readiness status for a recovery group, that considers the
    # readiness status for all the readiness checks in a recovery group, use
    # GetRecoveryGroupReadinessSummary.
    rest_operation get_readiness_check_status, "GetReadinessCheckStatus", ::AWS::Route53RecoveryReadiness::GetReadinessCheckStatusRequest, ::AWS::Route53RecoveryReadiness::GetReadinessCheckStatusResponse, "GET", "/readinesschecks/{ReadinessCheckName}/status", path_shape: "GetReadinessCheckStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets details about a recovery group, including a list of the cells
    # that are included in it.
    rest_operation get_recovery_group, "GetRecoveryGroup", ::AWS::Route53RecoveryReadiness::GetRecoveryGroupRequest, ::AWS::Route53RecoveryReadiness::GetRecoveryGroupResponse, "GET", "/recoverygroups/{RecoveryGroupName}", path_shape: "GetRecoveryGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Displays a summary of information about a recovery group's readiness
    # status. Includes the readiness checks for resources in the recovery
    # group and the readiness status of each one.
    rest_operation get_recovery_group_readiness_summary, "GetRecoveryGroupReadinessSummary", ::AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryRequest, ::AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryResponse, "GET", "/recoverygroupreadiness/{RecoveryGroupName}", path_shape: "GetRecoveryGroupReadinessSummaryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Displays the details about a resource set, including a list of the
    # resources in the set.
    rest_operation get_resource_set, "GetResourceSet", ::AWS::Route53RecoveryReadiness::GetResourceSetRequest, ::AWS::Route53RecoveryReadiness::GetResourceSetResponse, "GET", "/resourcesets/{ResourceSetName}", path_shape: "GetResourceSetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the cells for an account.
    rest_operation list_cells, "ListCells", ::AWS::Route53RecoveryReadiness::ListCellsRequest, ::AWS::Route53RecoveryReadiness::ListCellsResponse, "GET", "/cells",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the cross-account readiness authorizations that are in place for
    # an account.
    rest_operation list_cross_account_authorizations, "ListCrossAccountAuthorizations", ::AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsRequest, ::AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsResponse, "GET", "/crossaccountauthorizations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the readiness checks for an account.
    rest_operation list_readiness_checks, "ListReadinessChecks", ::AWS::Route53RecoveryReadiness::ListReadinessChecksRequest, ::AWS::Route53RecoveryReadiness::ListReadinessChecksResponse, "GET", "/readinesschecks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the recovery groups in an account.
    rest_operation list_recovery_groups, "ListRecoveryGroups", ::AWS::Route53RecoveryReadiness::ListRecoveryGroupsRequest, ::AWS::Route53RecoveryReadiness::ListRecoveryGroupsResponse, "GET", "/recoverygroups",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the resource sets in an account.
    rest_operation list_resource_sets, "ListResourceSets", ::AWS::Route53RecoveryReadiness::ListResourceSetsRequest, ::AWS::Route53RecoveryReadiness::ListResourceSetsResponse, "GET", "/resourcesets",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all readiness rules, or lists the readiness rules for a specific
    # resource type.
    rest_operation list_rules, "ListRules", ::AWS::Route53RecoveryReadiness::ListRulesRequest, ::AWS::Route53RecoveryReadiness::ListRulesResponse, "GET", "/rules",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags for a resource.
    rest_operation list_tags_for_resources, "ListTagsForResources", ::AWS::Route53RecoveryReadiness::ListTagsForResourcesRequest, ::AWS::Route53RecoveryReadiness::ListTagsForResourcesResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourcesRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Route53RecoveryReadiness::TagResourceRequest, ::AWS::Route53RecoveryReadiness::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Route53RecoveryReadiness::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a cell to replace the list of nested cells with a new list of
    # nested cells.
    rest_operation update_cell, "UpdateCell", ::AWS::Route53RecoveryReadiness::UpdateCellRequest, ::AWS::Route53RecoveryReadiness::UpdateCellResponse, "PUT", "/cells/{CellName}", path_shape: "UpdateCellRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a readiness check.
    rest_operation update_readiness_check, "UpdateReadinessCheck", ::AWS::Route53RecoveryReadiness::UpdateReadinessCheckRequest, ::AWS::Route53RecoveryReadiness::UpdateReadinessCheckResponse, "PUT", "/readinesschecks/{ReadinessCheckName}", path_shape: "UpdateReadinessCheckRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a recovery group.
    rest_operation update_recovery_group, "UpdateRecoveryGroup", ::AWS::Route53RecoveryReadiness::UpdateRecoveryGroupRequest, ::AWS::Route53RecoveryReadiness::UpdateRecoveryGroupResponse, "PUT", "/recoverygroups/{RecoveryGroupName}", path_shape: "UpdateRecoveryGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a resource set.
    rest_operation update_resource_set, "UpdateResourceSet", ::AWS::Route53RecoveryReadiness::UpdateResourceSetRequest, ::AWS::Route53RecoveryReadiness::UpdateResourceSetResponse, "PUT", "/resourcesets/{ResourceSetName}", path_shape: "UpdateResourceSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_cell_readiness_summary_pages(input : GetCellReadinessSummaryRequest) : ::Iterator(GetCellReadinessSummaryResponse)
      Paginators::GetCellReadinessSummary.new(self, input)
    end

    define_kwargs_overload(:get_cell_readiness_summary_pages, GetCellReadinessSummaryRequest, ::Iterator(GetCellReadinessSummaryResponse))

    def get_cell_readiness_summary_each_item(input : GetCellReadinessSummaryRequest) : ::Iterator(ReadinessCheckSummary)
      get_cell_readiness_summary_pages(input).flat_map do |page|
        page.readiness_checks || ::Array(ReadinessCheckSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_cell_readiness_summary_each_item, GetCellReadinessSummaryRequest, ::Iterator(ReadinessCheckSummary))

    def get_readiness_check_resource_status_pages(input : GetReadinessCheckResourceStatusRequest) : ::Iterator(GetReadinessCheckResourceStatusResponse)
      Paginators::GetReadinessCheckResourceStatus.new(self, input)
    end

    define_kwargs_overload(:get_readiness_check_resource_status_pages, GetReadinessCheckResourceStatusRequest, ::Iterator(GetReadinessCheckResourceStatusResponse))

    def get_readiness_check_resource_status_each_item(input : GetReadinessCheckResourceStatusRequest) : ::Iterator(RuleResult)
      get_readiness_check_resource_status_pages(input).flat_map do |page|
        page.rules || ::Array(RuleResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_readiness_check_resource_status_each_item, GetReadinessCheckResourceStatusRequest, ::Iterator(RuleResult))

    def get_readiness_check_status_pages(input : GetReadinessCheckStatusRequest) : ::Iterator(GetReadinessCheckStatusResponse)
      Paginators::GetReadinessCheckStatus.new(self, input)
    end

    define_kwargs_overload(:get_readiness_check_status_pages, GetReadinessCheckStatusRequest, ::Iterator(GetReadinessCheckStatusResponse))

    def get_readiness_check_status_each_item(input : GetReadinessCheckStatusRequest) : ::Iterator(ResourceResult)
      get_readiness_check_status_pages(input).flat_map do |page|
        page.resources || ::Array(ResourceResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_readiness_check_status_each_item, GetReadinessCheckStatusRequest, ::Iterator(ResourceResult))

    def get_recovery_group_readiness_summary_pages(input : GetRecoveryGroupReadinessSummaryRequest) : ::Iterator(GetRecoveryGroupReadinessSummaryResponse)
      Paginators::GetRecoveryGroupReadinessSummary.new(self, input)
    end

    define_kwargs_overload(:get_recovery_group_readiness_summary_pages, GetRecoveryGroupReadinessSummaryRequest, ::Iterator(GetRecoveryGroupReadinessSummaryResponse))

    def get_recovery_group_readiness_summary_each_item(input : GetRecoveryGroupReadinessSummaryRequest) : ::Iterator(ReadinessCheckSummary)
      get_recovery_group_readiness_summary_pages(input).flat_map do |page|
        page.readiness_checks || ::Array(ReadinessCheckSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_recovery_group_readiness_summary_each_item, GetRecoveryGroupReadinessSummaryRequest, ::Iterator(ReadinessCheckSummary))

    def list_cells_pages(input : ListCellsRequest) : ::Iterator(ListCellsResponse)
      Paginators::ListCells.new(self, input)
    end

    define_kwargs_overload(:list_cells_pages, ListCellsRequest, ::Iterator(ListCellsResponse))

    def list_cells_each_item(input : ListCellsRequest) : ::Iterator(CellOutput)
      list_cells_pages(input).flat_map do |page|
        page.cells || ::Array(CellOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cells_each_item, ListCellsRequest, ::Iterator(CellOutput))

    def list_cross_account_authorizations_pages(input : ListCrossAccountAuthorizationsRequest) : ::Iterator(ListCrossAccountAuthorizationsResponse)
      Paginators::ListCrossAccountAuthorizations.new(self, input)
    end

    define_kwargs_overload(:list_cross_account_authorizations_pages, ListCrossAccountAuthorizationsRequest, ::Iterator(ListCrossAccountAuthorizationsResponse))

    def list_cross_account_authorizations_each_item(input : ListCrossAccountAuthorizationsRequest) : ::Iterator(::String)
      list_cross_account_authorizations_pages(input).flat_map do |page|
        page.cross_account_authorizations || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cross_account_authorizations_each_item, ListCrossAccountAuthorizationsRequest, ::Iterator(::String))

    def list_readiness_checks_pages(input : ListReadinessChecksRequest) : ::Iterator(ListReadinessChecksResponse)
      Paginators::ListReadinessChecks.new(self, input)
    end

    define_kwargs_overload(:list_readiness_checks_pages, ListReadinessChecksRequest, ::Iterator(ListReadinessChecksResponse))

    def list_readiness_checks_each_item(input : ListReadinessChecksRequest) : ::Iterator(ReadinessCheckOutput)
      list_readiness_checks_pages(input).flat_map do |page|
        page.readiness_checks || ::Array(ReadinessCheckOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_readiness_checks_each_item, ListReadinessChecksRequest, ::Iterator(ReadinessCheckOutput))

    def list_recovery_groups_pages(input : ListRecoveryGroupsRequest) : ::Iterator(ListRecoveryGroupsResponse)
      Paginators::ListRecoveryGroups.new(self, input)
    end

    define_kwargs_overload(:list_recovery_groups_pages, ListRecoveryGroupsRequest, ::Iterator(ListRecoveryGroupsResponse))

    def list_recovery_groups_each_item(input : ListRecoveryGroupsRequest) : ::Iterator(RecoveryGroupOutput)
      list_recovery_groups_pages(input).flat_map do |page|
        page.recovery_groups || ::Array(RecoveryGroupOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_groups_each_item, ListRecoveryGroupsRequest, ::Iterator(RecoveryGroupOutput))

    def list_resource_sets_pages(input : ListResourceSetsRequest) : ::Iterator(ListResourceSetsResponse)
      Paginators::ListResourceSets.new(self, input)
    end

    define_kwargs_overload(:list_resource_sets_pages, ListResourceSetsRequest, ::Iterator(ListResourceSetsResponse))

    def list_resource_sets_each_item(input : ListResourceSetsRequest) : ::Iterator(ResourceSetOutput)
      list_resource_sets_pages(input).flat_map do |page|
        page.resource_sets || ::Array(ResourceSetOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_sets_each_item, ListResourceSetsRequest, ::Iterator(ResourceSetOutput))

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(ListRulesOutput)
      list_rules_pages(input).flat_map do |page|
        page.rules || ::Array(ListRulesOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(ListRulesOutput))
    OPERATIONS = {
      {name: :create_cell, input: CreateCellRequest, output: CreateCellResponse, kind: :request},
      {name: :create_cross_account_authorization, input: CreateCrossAccountAuthorizationRequest, output: CreateCrossAccountAuthorizationResponse, kind: :request},
      {name: :create_readiness_check, input: CreateReadinessCheckRequest, output: CreateReadinessCheckResponse, kind: :request},
      {name: :create_recovery_group, input: CreateRecoveryGroupRequest, output: CreateRecoveryGroupResponse, kind: :request},
      {name: :create_resource_set, input: CreateResourceSetRequest, output: CreateResourceSetResponse, kind: :request},
      {name: :delete_cell, input: DeleteCellRequest, output: Nil, kind: :request},
      {name: :delete_cross_account_authorization, input: DeleteCrossAccountAuthorizationRequest, output: DeleteCrossAccountAuthorizationResponse, kind: :request},
      {name: :delete_readiness_check, input: DeleteReadinessCheckRequest, output: Nil, kind: :request},
      {name: :delete_recovery_group, input: DeleteRecoveryGroupRequest, output: Nil, kind: :request},
      {name: :delete_resource_set, input: DeleteResourceSetRequest, output: Nil, kind: :request},
      {name: :get_architecture_recommendations, input: GetArchitectureRecommendationsRequest, output: GetArchitectureRecommendationsResponse, kind: :request},
      {name: :get_cell, input: GetCellRequest, output: GetCellResponse, kind: :request},
      {name: :get_cell_readiness_summary, input: GetCellReadinessSummaryRequest, output: GetCellReadinessSummaryResponse, kind: :request},
      {name: :get_readiness_check, input: GetReadinessCheckRequest, output: GetReadinessCheckResponse, kind: :request},
      {name: :get_readiness_check_resource_status, input: GetReadinessCheckResourceStatusRequest, output: GetReadinessCheckResourceStatusResponse, kind: :request},
      {name: :get_readiness_check_status, input: GetReadinessCheckStatusRequest, output: GetReadinessCheckStatusResponse, kind: :request},
      {name: :get_recovery_group, input: GetRecoveryGroupRequest, output: GetRecoveryGroupResponse, kind: :request},
      {name: :get_recovery_group_readiness_summary, input: GetRecoveryGroupReadinessSummaryRequest, output: GetRecoveryGroupReadinessSummaryResponse, kind: :request},
      {name: :get_resource_set, input: GetResourceSetRequest, output: GetResourceSetResponse, kind: :request},
      {name: :list_cells, input: ListCellsRequest, output: ListCellsResponse, kind: :request},
      {name: :list_cross_account_authorizations, input: ListCrossAccountAuthorizationsRequest, output: ListCrossAccountAuthorizationsResponse, kind: :request},
      {name: :list_readiness_checks, input: ListReadinessChecksRequest, output: ListReadinessChecksResponse, kind: :request},
      {name: :list_recovery_groups, input: ListRecoveryGroupsRequest, output: ListRecoveryGroupsResponse, kind: :request},
      {name: :list_resource_sets, input: ListResourceSetsRequest, output: ListResourceSetsResponse, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
      {name: :list_tags_for_resources, input: ListTagsForResourcesRequest, output: ListTagsForResourcesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_cell, input: UpdateCellRequest, output: UpdateCellResponse, kind: :request},
      {name: :update_readiness_check, input: UpdateReadinessCheckRequest, output: UpdateReadinessCheckResponse, kind: :request},
      {name: :update_recovery_group, input: UpdateRecoveryGroupRequest, output: UpdateRecoveryGroupResponse, kind: :request},
      {name: :update_resource_set, input: UpdateResourceSetRequest, output: UpdateResourceSetResponse, kind: :request},
    }
  end
end
