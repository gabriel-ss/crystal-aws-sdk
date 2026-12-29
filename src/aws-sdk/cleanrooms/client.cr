require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CleanRooms
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "cleanrooms", sdk_id: "CleanRooms")
    end

    # Lists all of the tags that have been added to a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CleanRooms::ListTagsForResourceRequest, ::AWS::CleanRooms::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [ResourceNotFoundException, ValidationException]

    # Tags a resource.
    rest_operation tag_resource, "TagResource", ::AWS::CleanRooms::TagResourceRequest, ::AWS::CleanRooms::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    # Removes a tag or list of tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::CleanRooms::UntagResourceRequest, ::AWS::CleanRooms::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [ResourceNotFoundException, ValidationException]

    # Creates a new analysis template.
    rest_operation create_analysis_template, "CreateAnalysisTemplate", ::AWS::CleanRooms::CreateAnalysisTemplateRequest, ::AWS::CleanRooms::CreateAnalysisTemplateResponse, "POST", "/memberships/{membershipIdentifier}/analysistemplates", path_shape: "CreateAnalysisTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves an analysis template.
    rest_operation get_analysis_template, "GetAnalysisTemplate", ::AWS::CleanRooms::GetAnalysisTemplateRequest, ::AWS::CleanRooms::GetAnalysisTemplateResponse, "GET", "/memberships/{membershipIdentifier}/analysistemplates/{analysisTemplateIdentifier}", path_shape: "GetAnalysisTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the analysis template metadata.
    rest_operation update_analysis_template, "UpdateAnalysisTemplate", ::AWS::CleanRooms::UpdateAnalysisTemplateRequest, ::AWS::CleanRooms::UpdateAnalysisTemplateResponse, "PATCH", "/memberships/{membershipIdentifier}/analysistemplates/{analysisTemplateIdentifier}", path_shape: "UpdateAnalysisTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an analysis template.
    rest_operation delete_analysis_template, "DeleteAnalysisTemplate", ::AWS::CleanRooms::DeleteAnalysisTemplateRequest, ::AWS::CleanRooms::DeleteAnalysisTemplateResponse, "DELETE", "/memberships/{membershipIdentifier}/analysistemplates/{analysisTemplateIdentifier}", path_shape: "DeleteAnalysisTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists analysis templates that the caller owns.
    rest_operation list_analysis_templates, "ListAnalysisTemplates", ::AWS::CleanRooms::ListAnalysisTemplatesRequest, ::AWS::CleanRooms::ListAnalysisTemplatesResponse, "GET", "/memberships/{membershipIdentifier}/analysistemplates", path_shape: "ListAnalysisTemplatesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new collaboration.
    rest_operation create_collaboration, "CreateCollaboration", ::AWS::CleanRooms::CreateCollaborationRequest, ::AWS::CleanRooms::CreateCollaborationResponse, "POST", "/collaborations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns metadata about a collaboration.
    rest_operation get_collaboration, "GetCollaboration", ::AWS::CleanRooms::GetCollaborationRequest, ::AWS::CleanRooms::GetCollaborationResponse, "GET", "/collaborations/{collaborationIdentifier}", path_shape: "GetCollaborationInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates collaboration metadata and can only be called by the
    # collaboration owner.
    rest_operation update_collaboration, "UpdateCollaboration", ::AWS::CleanRooms::UpdateCollaborationRequest, ::AWS::CleanRooms::UpdateCollaborationResponse, "PATCH", "/collaborations/{collaborationIdentifier}", path_shape: "UpdateCollaborationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a collaboration. It can only be called by the collaboration
    # owner.
    rest_operation delete_collaboration, "DeleteCollaboration", ::AWS::CleanRooms::DeleteCollaborationRequest, ::AWS::CleanRooms::DeleteCollaborationResponse, "DELETE", "/collaborations/{collaborationIdentifier}", path_shape: "DeleteCollaborationInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists collaborations the caller owns, is active in, or has been
    # invited to.
    rest_operation list_collaborations, "ListCollaborations", ::AWS::CleanRooms::ListCollaborationsRequest, ::AWS::CleanRooms::ListCollaborationsResponse, "GET", "/collaborations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves multiple analysis templates within a collaboration by their
    # Amazon Resource Names (ARNs).
    rest_operation batch_get_collaboration_analysis_template, "BatchGetCollaborationAnalysisTemplate", ::AWS::CleanRooms::BatchGetCollaborationAnalysisTemplateRequest, ::AWS::CleanRooms::BatchGetCollaborationAnalysisTemplateResponse, "POST", "/collaborations/{collaborationIdentifier}/batch-analysistemplates", path_shape: "BatchGetCollaborationAnalysisTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves multiple schemas by their identifiers.
    rest_operation batch_get_schema, "BatchGetSchema", ::AWS::CleanRooms::BatchGetSchemaRequest, ::AWS::CleanRooms::BatchGetSchemaResponse, "POST", "/collaborations/{collaborationIdentifier}/batch-schema", path_shape: "BatchGetSchemaInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves multiple analysis rule schemas.
    rest_operation batch_get_schema_analysis_rule, "BatchGetSchemaAnalysisRule", ::AWS::CleanRooms::BatchGetSchemaAnalysisRuleRequest, ::AWS::CleanRooms::BatchGetSchemaAnalysisRuleResponse, "POST", "/collaborations/{collaborationIdentifier}/batch-schema-analysis-rule", path_shape: "BatchGetSchemaAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new change request to modify an existing collaboration. This
    # enables post-creation modifications to collaborations through a
    # structured API-driven approach.
    rest_operation create_collaboration_change_request, "CreateCollaborationChangeRequest", ::AWS::CleanRooms::CreateCollaborationChangeRequestRequest, ::AWS::CleanRooms::CreateCollaborationChangeRequestResponse, "POST", "/collaborations/{collaborationIdentifier}/changeRequests", path_shape: "CreateCollaborationChangeRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes the specified member from a collaboration. The removed member
    # is placed in the Removed status and can't interact with the
    # collaboration. The removed member's data is inaccessible to active
    # members of the collaboration.
    rest_operation delete_member, "DeleteMember", ::AWS::CleanRooms::DeleteMemberRequest, ::AWS::CleanRooms::DeleteMemberResponse, "DELETE", "/collaborations/{collaborationIdentifier}/member/{accountId}", path_shape: "DeleteMemberInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves an analysis template within a collaboration.
    rest_operation get_collaboration_analysis_template, "GetCollaborationAnalysisTemplate", ::AWS::CleanRooms::GetCollaborationAnalysisTemplateRequest, ::AWS::CleanRooms::GetCollaborationAnalysisTemplateResponse, "GET", "/collaborations/{collaborationIdentifier}/analysistemplates/{analysisTemplateArn}", path_shape: "GetCollaborationAnalysisTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific collaboration change
    # request.
    rest_operation get_collaboration_change_request, "GetCollaborationChangeRequest", ::AWS::CleanRooms::GetCollaborationChangeRequestRequest, ::AWS::CleanRooms::GetCollaborationChangeRequestResponse, "GET", "/collaborations/{collaborationIdentifier}/changeRequests/{changeRequestIdentifier}", path_shape: "GetCollaborationChangeRequestInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a configured audience model association within a
    # collaboration.
    rest_operation get_collaboration_configured_audience_model_association, "GetCollaborationConfiguredAudienceModelAssociation", ::AWS::CleanRooms::GetCollaborationConfiguredAudienceModelAssociationRequest, ::AWS::CleanRooms::GetCollaborationConfiguredAudienceModelAssociationResponse, "GET", "/collaborations/{collaborationIdentifier}/configuredaudiencemodelassociations/{configuredAudienceModelAssociationIdentifier}", path_shape: "GetCollaborationConfiguredAudienceModelAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves an ID namespace association from a specific collaboration.
    rest_operation get_collaboration_id_namespace_association, "GetCollaborationIdNamespaceAssociation", ::AWS::CleanRooms::GetCollaborationIdNamespaceAssociationRequest, ::AWS::CleanRooms::GetCollaborationIdNamespaceAssociationResponse, "GET", "/collaborations/{collaborationIdentifier}/idnamespaceassociations/{idNamespaceAssociationIdentifier}", path_shape: "GetCollaborationIdNamespaceAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns details about a specified privacy budget template.
    rest_operation get_collaboration_privacy_budget_template, "GetCollaborationPrivacyBudgetTemplate", ::AWS::CleanRooms::GetCollaborationPrivacyBudgetTemplateRequest, ::AWS::CleanRooms::GetCollaborationPrivacyBudgetTemplateResponse, "GET", "/collaborations/{collaborationIdentifier}/privacybudgettemplates/{privacyBudgetTemplateIdentifier}", path_shape: "GetCollaborationPrivacyBudgetTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the schema for a relation within a collaboration.
    rest_operation get_schema, "GetSchema", ::AWS::CleanRooms::GetSchemaRequest, ::AWS::CleanRooms::GetSchemaResponse, "GET", "/collaborations/{collaborationIdentifier}/schemas/{name}", path_shape: "GetSchemaInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a schema analysis rule.
    rest_operation get_schema_analysis_rule, "GetSchemaAnalysisRule", ::AWS::CleanRooms::GetSchemaAnalysisRuleRequest, ::AWS::CleanRooms::GetSchemaAnalysisRuleResponse, "GET", "/collaborations/{collaborationIdentifier}/schemas/{name}/analysisRule/{type}", path_shape: "GetSchemaAnalysisRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists analysis templates within a collaboration.
    rest_operation list_collaboration_analysis_templates, "ListCollaborationAnalysisTemplates", ::AWS::CleanRooms::ListCollaborationAnalysisTemplatesRequest, ::AWS::CleanRooms::ListCollaborationAnalysisTemplatesResponse, "GET", "/collaborations/{collaborationIdentifier}/analysistemplates", path_shape: "ListCollaborationAnalysisTemplatesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all change requests for a collaboration with pagination support.
    # Returns change requests sorted by creation time.
    rest_operation list_collaboration_change_requests, "ListCollaborationChangeRequests", ::AWS::CleanRooms::ListCollaborationChangeRequestsRequest, ::AWS::CleanRooms::ListCollaborationChangeRequestsResponse, "GET", "/collaborations/{collaborationIdentifier}/changeRequests", path_shape: "ListCollaborationChangeRequestsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured audience model associations within a collaboration.
    rest_operation list_collaboration_configured_audience_model_associations, "ListCollaborationConfiguredAudienceModelAssociations", ::AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsRequest, ::AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsResponse, "GET", "/collaborations/{collaborationIdentifier}/configuredaudiencemodelassociations", path_shape: "ListCollaborationConfiguredAudienceModelAssociationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the ID namespace associations in a collaboration.
    rest_operation list_collaboration_id_namespace_associations, "ListCollaborationIdNamespaceAssociations", ::AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsRequest, ::AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsResponse, "GET", "/collaborations/{collaborationIdentifier}/idnamespaceassociations", path_shape: "ListCollaborationIdNamespaceAssociationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an array that summarizes each privacy budget in a specified
    # collaboration. The summary includes the collaboration ARN, creation
    # time, creating account, and privacy budget details.
    rest_operation list_collaboration_privacy_budgets, "ListCollaborationPrivacyBudgets", ::AWS::CleanRooms::ListCollaborationPrivacyBudgetsRequest, ::AWS::CleanRooms::ListCollaborationPrivacyBudgetsResponse, "GET", "/collaborations/{collaborationIdentifier}/privacybudgets", path_shape: "ListCollaborationPrivacyBudgetsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an array that summarizes each privacy budget template in a
    # specified collaboration.
    rest_operation list_collaboration_privacy_budget_templates, "ListCollaborationPrivacyBudgetTemplates", ::AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesRequest, ::AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesResponse, "GET", "/collaborations/{collaborationIdentifier}/privacybudgettemplates", path_shape: "ListCollaborationPrivacyBudgetTemplatesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all members within a collaboration.
    rest_operation list_members, "ListMembers", ::AWS::CleanRooms::ListMembersRequest, ::AWS::CleanRooms::ListMembersResponse, "GET", "/collaborations/{collaborationIdentifier}/members", path_shape: "ListMembersInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the schemas for relations within a collaboration.
    rest_operation list_schemas, "ListSchemas", ::AWS::CleanRooms::ListSchemasRequest, ::AWS::CleanRooms::ListSchemasResponse, "GET", "/collaborations/{collaborationIdentifier}/schemas", path_shape: "ListSchemasInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing collaboration change request. This operation
    # allows approval actions for pending change requests in collaborations
    # (APPROVE, DENY, CANCEL, COMMIT).
    #
    # For change requests without automatic approval, a member in the
    # collaboration can manually APPROVE or DENY a change request. The
    # collaboration owner can manually CANCEL or COMMIT a change request.
    rest_operation update_collaboration_change_request, "UpdateCollaborationChangeRequest", ::AWS::CleanRooms::UpdateCollaborationChangeRequestRequest, ::AWS::CleanRooms::UpdateCollaborationChangeRequestResponse, "PATCH", "/collaborations/{collaborationIdentifier}/changeRequests/{changeRequestIdentifier}", path_shape: "UpdateCollaborationChangeRequestInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the details necessary to create a configured audience model
    # association.
    rest_operation create_configured_audience_model_association, "CreateConfiguredAudienceModelAssociation", ::AWS::CleanRooms::CreateConfiguredAudienceModelAssociationRequest, ::AWS::CleanRooms::CreateConfiguredAudienceModelAssociationResponse, "POST", "/memberships/{membershipIdentifier}/configuredaudiencemodelassociations", path_shape: "CreateConfiguredAudienceModelAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a configured audience model association.
    rest_operation get_configured_audience_model_association, "GetConfiguredAudienceModelAssociation", ::AWS::CleanRooms::GetConfiguredAudienceModelAssociationRequest, ::AWS::CleanRooms::GetConfiguredAudienceModelAssociationResponse, "GET", "/memberships/{membershipIdentifier}/configuredaudiencemodelassociations/{configuredAudienceModelAssociationIdentifier}", path_shape: "GetConfiguredAudienceModelAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the details necessary to update a configured audience model
    # association.
    rest_operation update_configured_audience_model_association, "UpdateConfiguredAudienceModelAssociation", ::AWS::CleanRooms::UpdateConfiguredAudienceModelAssociationRequest, ::AWS::CleanRooms::UpdateConfiguredAudienceModelAssociationResponse, "PATCH", "/memberships/{membershipIdentifier}/configuredaudiencemodelassociations/{configuredAudienceModelAssociationIdentifier}", path_shape: "UpdateConfiguredAudienceModelAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the information necessary to delete a configured audience
    # model association.
    rest_operation delete_configured_audience_model_association, "DeleteConfiguredAudienceModelAssociation", ::AWS::CleanRooms::DeleteConfiguredAudienceModelAssociationRequest, ::AWS::CleanRooms::DeleteConfiguredAudienceModelAssociationResponse, "DELETE", "/memberships/{membershipIdentifier}/configuredaudiencemodelassociations/{configuredAudienceModelAssociationIdentifier}", path_shape: "DeleteConfiguredAudienceModelAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists information about requested configured audience model
    # associations.
    rest_operation list_configured_audience_model_associations, "ListConfiguredAudienceModelAssociations", ::AWS::CleanRooms::ListConfiguredAudienceModelAssociationsRequest, ::AWS::CleanRooms::ListConfiguredAudienceModelAssociationsResponse, "GET", "/memberships/{membershipIdentifier}/configuredaudiencemodelassociations", path_shape: "ListConfiguredAudienceModelAssociationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a configured table association. A configured table association
    # links a configured table with a collaboration.
    rest_operation create_configured_table_association, "CreateConfiguredTableAssociation", ::AWS::CleanRooms::CreateConfiguredTableAssociationRequest, ::AWS::CleanRooms::CreateConfiguredTableAssociationResponse, "POST", "/memberships/{membershipIdentifier}/configuredTableAssociations", path_shape: "CreateConfiguredTableAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a configured table association.
    rest_operation get_configured_table_association, "GetConfiguredTableAssociation", ::AWS::CleanRooms::GetConfiguredTableAssociationRequest, ::AWS::CleanRooms::GetConfiguredTableAssociationResponse, "GET", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}", path_shape: "GetConfiguredTableAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a configured table association.
    rest_operation update_configured_table_association, "UpdateConfiguredTableAssociation", ::AWS::CleanRooms::UpdateConfiguredTableAssociationRequest, ::AWS::CleanRooms::UpdateConfiguredTableAssociationResponse, "PATCH", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}", path_shape: "UpdateConfiguredTableAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a configured table association.
    rest_operation delete_configured_table_association, "DeleteConfiguredTableAssociation", ::AWS::CleanRooms::DeleteConfiguredTableAssociationRequest, ::AWS::CleanRooms::DeleteConfiguredTableAssociationResponse, "DELETE", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}", path_shape: "DeleteConfiguredTableAssociationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured table associations for a membership.
    rest_operation list_configured_table_associations, "ListConfiguredTableAssociations", ::AWS::CleanRooms::ListConfiguredTableAssociationsRequest, ::AWS::CleanRooms::ListConfiguredTableAssociationsResponse, "GET", "/memberships/{membershipIdentifier}/configuredTableAssociations", path_shape: "ListConfiguredTableAssociationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new analysis rule for an associated configured table.
    rest_operation create_configured_table_association_analysis_rule, "CreateConfiguredTableAssociationAnalysisRule", ::AWS::CleanRooms::CreateConfiguredTableAssociationAnalysisRuleRequest, ::AWS::CleanRooms::CreateConfiguredTableAssociationAnalysisRuleResponse, "POST", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}/analysisRule", path_shape: "CreateConfiguredTableAssociationAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an analysis rule for a configured table association.
    rest_operation delete_configured_table_association_analysis_rule, "DeleteConfiguredTableAssociationAnalysisRule", ::AWS::CleanRooms::DeleteConfiguredTableAssociationAnalysisRuleRequest, ::AWS::CleanRooms::DeleteConfiguredTableAssociationAnalysisRuleResponse, "DELETE", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}/analysisRule/{analysisRuleType}", path_shape: "DeleteConfiguredTableAssociationAnalysisRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the analysis rule for a configured table association.
    rest_operation get_configured_table_association_analysis_rule, "GetConfiguredTableAssociationAnalysisRule", ::AWS::CleanRooms::GetConfiguredTableAssociationAnalysisRuleRequest, ::AWS::CleanRooms::GetConfiguredTableAssociationAnalysisRuleResponse, "GET", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}/analysisRule/{analysisRuleType}", path_shape: "GetConfiguredTableAssociationAnalysisRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the analysis rule for a configured table association.
    rest_operation update_configured_table_association_analysis_rule, "UpdateConfiguredTableAssociationAnalysisRule", ::AWS::CleanRooms::UpdateConfiguredTableAssociationAnalysisRuleRequest, ::AWS::CleanRooms::UpdateConfiguredTableAssociationAnalysisRuleResponse, "PATCH", "/memberships/{membershipIdentifier}/configuredTableAssociations/{configuredTableAssociationIdentifier}/analysisRule/{analysisRuleType}", path_shape: "UpdateConfiguredTableAssociationAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new configured table resource.
    rest_operation create_configured_table, "CreateConfiguredTable", ::AWS::CleanRooms::CreateConfiguredTableRequest, ::AWS::CleanRooms::CreateConfiguredTableResponse, "POST", "/configuredTables",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a configured table.
    rest_operation get_configured_table, "GetConfiguredTable", ::AWS::CleanRooms::GetConfiguredTableRequest, ::AWS::CleanRooms::GetConfiguredTableResponse, "GET", "/configuredTables/{configuredTableIdentifier}", path_shape: "GetConfiguredTableInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a configured table.
    rest_operation update_configured_table, "UpdateConfiguredTable", ::AWS::CleanRooms::UpdateConfiguredTableRequest, ::AWS::CleanRooms::UpdateConfiguredTableResponse, "PATCH", "/configuredTables/{configuredTableIdentifier}", path_shape: "UpdateConfiguredTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a configured table.
    rest_operation delete_configured_table, "DeleteConfiguredTable", ::AWS::CleanRooms::DeleteConfiguredTableRequest, ::AWS::CleanRooms::DeleteConfiguredTableResponse, "DELETE", "/configuredTables/{configuredTableIdentifier}", path_shape: "DeleteConfiguredTableInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured tables.
    rest_operation list_configured_tables, "ListConfiguredTables", ::AWS::CleanRooms::ListConfiguredTablesRequest, ::AWS::CleanRooms::ListConfiguredTablesResponse, "GET", "/configuredTables",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new analysis rule for a configured table. Currently, only
    # one analysis rule can be created for a given configured table.
    rest_operation create_configured_table_analysis_rule, "CreateConfiguredTableAnalysisRule", ::AWS::CleanRooms::CreateConfiguredTableAnalysisRuleRequest, ::AWS::CleanRooms::CreateConfiguredTableAnalysisRuleResponse, "POST", "/configuredTables/{configuredTableIdentifier}/analysisRule", path_shape: "CreateConfiguredTableAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a configured table analysis rule.
    rest_operation delete_configured_table_analysis_rule, "DeleteConfiguredTableAnalysisRule", ::AWS::CleanRooms::DeleteConfiguredTableAnalysisRuleRequest, ::AWS::CleanRooms::DeleteConfiguredTableAnalysisRuleResponse, "DELETE", "/configuredTables/{configuredTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "DeleteConfiguredTableAnalysisRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a configured table analysis rule.
    rest_operation get_configured_table_analysis_rule, "GetConfiguredTableAnalysisRule", ::AWS::CleanRooms::GetConfiguredTableAnalysisRuleRequest, ::AWS::CleanRooms::GetConfiguredTableAnalysisRuleResponse, "GET", "/configuredTables/{configuredTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "GetConfiguredTableAnalysisRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a configured table analysis rule.
    rest_operation update_configured_table_analysis_rule, "UpdateConfiguredTableAnalysisRule", ::AWS::CleanRooms::UpdateConfiguredTableAnalysisRuleRequest, ::AWS::CleanRooms::UpdateConfiguredTableAnalysisRuleResponse, "PATCH", "/configuredTables/{configuredTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "UpdateConfiguredTableAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an ID mapping table.
    rest_operation create_id_mapping_table, "CreateIdMappingTable", ::AWS::CleanRooms::CreateIdMappingTableRequest, ::AWS::CleanRooms::CreateIdMappingTableResponse, "POST", "/memberships/{membershipIdentifier}/idmappingtables", path_shape: "CreateIdMappingTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves an ID mapping table.
    rest_operation get_id_mapping_table, "GetIdMappingTable", ::AWS::CleanRooms::GetIdMappingTableRequest, ::AWS::CleanRooms::GetIdMappingTableResponse, "GET", "/memberships/{membershipIdentifier}/idmappingtables/{idMappingTableIdentifier}", path_shape: "GetIdMappingTableInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the details that are necessary to update an ID mapping table.
    rest_operation update_id_mapping_table, "UpdateIdMappingTable", ::AWS::CleanRooms::UpdateIdMappingTableRequest, ::AWS::CleanRooms::UpdateIdMappingTableResponse, "PATCH", "/memberships/{membershipIdentifier}/idmappingtables/{idMappingTableIdentifier}", path_shape: "UpdateIdMappingTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an ID mapping table.
    rest_operation delete_id_mapping_table, "DeleteIdMappingTable", ::AWS::CleanRooms::DeleteIdMappingTableRequest, ::AWS::CleanRooms::DeleteIdMappingTableResponse, "DELETE", "/memberships/{membershipIdentifier}/idmappingtables/{idMappingTableIdentifier}", path_shape: "DeleteIdMappingTableInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of ID mapping tables.
    rest_operation list_id_mapping_tables, "ListIdMappingTables", ::AWS::CleanRooms::ListIdMappingTablesRequest, ::AWS::CleanRooms::ListIdMappingTablesResponse, "GET", "/memberships/{membershipIdentifier}/idmappingtables", path_shape: "ListIdMappingTablesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Defines the information that's necessary to populate an ID mapping
    # table.
    rest_operation populate_id_mapping_table, "PopulateIdMappingTable", ::AWS::CleanRooms::PopulateIdMappingTableRequest, ::AWS::CleanRooms::PopulateIdMappingTableResponse, "POST", "/memberships/{membershipIdentifier}/idmappingtables/{idMappingTableIdentifier}/populate", path_shape: "PopulateIdMappingTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an ID namespace association.
    rest_operation create_id_namespace_association, "CreateIdNamespaceAssociation", ::AWS::CleanRooms::CreateIdNamespaceAssociationRequest, ::AWS::CleanRooms::CreateIdNamespaceAssociationResponse, "POST", "/memberships/{membershipIdentifier}/idnamespaceassociations", path_shape: "CreateIdNamespaceAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves an ID namespace association.
    rest_operation get_id_namespace_association, "GetIdNamespaceAssociation", ::AWS::CleanRooms::GetIdNamespaceAssociationRequest, ::AWS::CleanRooms::GetIdNamespaceAssociationResponse, "GET", "/memberships/{membershipIdentifier}/idnamespaceassociations/{idNamespaceAssociationIdentifier}", path_shape: "GetIdNamespaceAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the details that are necessary to update an ID namespace
    # association.
    rest_operation update_id_namespace_association, "UpdateIdNamespaceAssociation", ::AWS::CleanRooms::UpdateIdNamespaceAssociationRequest, ::AWS::CleanRooms::UpdateIdNamespaceAssociationResponse, "PATCH", "/memberships/{membershipIdentifier}/idnamespaceassociations/{idNamespaceAssociationIdentifier}", path_shape: "UpdateIdNamespaceAssociationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an ID namespace association.
    rest_operation delete_id_namespace_association, "DeleteIdNamespaceAssociation", ::AWS::CleanRooms::DeleteIdNamespaceAssociationRequest, ::AWS::CleanRooms::DeleteIdNamespaceAssociationResponse, "DELETE", "/memberships/{membershipIdentifier}/idnamespaceassociations/{idNamespaceAssociationIdentifier}", path_shape: "DeleteIdNamespaceAssociationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of ID namespace associations.
    rest_operation list_id_namespace_associations, "ListIdNamespaceAssociations", ::AWS::CleanRooms::ListIdNamespaceAssociationsRequest, ::AWS::CleanRooms::ListIdNamespaceAssociationsResponse, "GET", "/memberships/{membershipIdentifier}/idnamespaceassociations", path_shape: "ListIdNamespaceAssociationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an intermediate table in a membership. The intermediate table
    # is owned by the member with the CAN_QUERY ability. To populate the
    # table with results, use `PopulateIntermediateTable`.
    rest_operation create_intermediate_table, "CreateIntermediateTable", ::AWS::CleanRooms::CreateIntermediateTableRequest, ::AWS::CleanRooms::CreateIntermediateTableResponse, "POST", "/memberships/{membershipIdentifier}/intermediateTables", path_shape: "CreateIntermediateTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves an intermediate table. Returns the full details of the
    # intermediate table, including schema, table dependencies, inherited
    # constraints, child resources, and status. Only the intermediate table
    # owner can call this operation.
    rest_operation get_intermediate_table, "GetIntermediateTable", ::AWS::CleanRooms::GetIntermediateTableRequest, ::AWS::CleanRooms::GetIntermediateTableResponse, "GET", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}", path_shape: "GetIntermediateTableInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an intermediate table. You can update the description, KMS key
    # ARN, and column types of existing columns. Only the intermediate table
    # owner can call this operation.
    rest_operation update_intermediate_table, "UpdateIntermediateTable", ::AWS::CleanRooms::UpdateIntermediateTableRequest, ::AWS::CleanRooms::UpdateIntermediateTableResponse, "PATCH", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}", path_shape: "UpdateIntermediateTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an intermediate table. The delete is idempotent. Only the
    # intermediate table owner can call this operation.
    rest_operation delete_intermediate_table, "DeleteIntermediateTable", ::AWS::CleanRooms::DeleteIntermediateTableRequest, ::AWS::CleanRooms::DeleteIntermediateTableResponse, "DELETE", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}", path_shape: "DeleteIntermediateTableInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists intermediate tables owned by the caller in a membership. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    rest_operation list_intermediate_tables, "ListIntermediateTables", ::AWS::CleanRooms::ListIntermediateTablesRequest, ::AWS::CleanRooms::ListIntermediateTablesResponse, "GET", "/memberships/{membershipIdentifier}/intermediateTables", path_shape: "ListIntermediateTablesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an analysis rule for an intermediate table. Only the CUSTOM
    # analysis rule type is supported. Only the intermediate table owner can
    # call this operation.
    rest_operation create_intermediate_table_analysis_rule, "CreateIntermediateTableAnalysisRule", ::AWS::CleanRooms::CreateIntermediateTableAnalysisRuleRequest, ::AWS::CleanRooms::CreateIntermediateTableAnalysisRuleResponse, "POST", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/analysisRule", path_shape: "CreateIntermediateTableAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an analysis rule from an intermediate table. After the
    # analysis rule is deleted, the intermediate table becomes unqueryable
    # until a new analysis rule is attached. Only the intermediate table
    # owner can call this operation.
    rest_operation delete_intermediate_table_analysis_rule, "DeleteIntermediateTableAnalysisRule", ::AWS::CleanRooms::DeleteIntermediateTableAnalysisRuleRequest, ::AWS::CleanRooms::DeleteIntermediateTableAnalysisRuleResponse, "DELETE", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "DeleteIntermediateTableAnalysisRuleInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the analysis rule for an intermediate table.
    rest_operation get_intermediate_table_analysis_rule, "GetIntermediateTableAnalysisRule", ::AWS::CleanRooms::GetIntermediateTableAnalysisRuleRequest, ::AWS::CleanRooms::GetIntermediateTableAnalysisRuleResponse, "GET", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "GetIntermediateTableAnalysisRuleInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the version history of an intermediate table. Each call to
    # `PopulateIntermediateTable` creates a new version. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_intermediate_table_versions, "ListIntermediateTableVersions", ::AWS::CleanRooms::ListIntermediateTableVersionsRequest, ::AWS::CleanRooms::ListIntermediateTableVersionsResponse, "GET", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/versions", path_shape: "ListIntermediateTableVersionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Runs the stored query of an intermediate table and makes the results
    # available for querying. Each call creates a new version. Use
    # `GetProtectedQuery` with the returned analysis ID to track progress.
    # Only the intermediate table owner can call this operation.
    rest_operation populate_intermediate_table, "PopulateIntermediateTable", ::AWS::CleanRooms::PopulateIntermediateTableRequest, ::AWS::CleanRooms::PopulateIntermediateTableResponse, "POST", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/populate", path_shape: "PopulateIntermediateTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the analysis rule policy for an intermediate table. Only the
    # intermediate table owner can call this operation.
    rest_operation update_intermediate_table_analysis_rule, "UpdateIntermediateTableAnalysisRule", ::AWS::CleanRooms::UpdateIntermediateTableAnalysisRuleRequest, ::AWS::CleanRooms::UpdateIntermediateTableAnalysisRuleResponse, "PATCH", "/memberships/{membershipIdentifier}/intermediateTables/{intermediateTableIdentifier}/analysisRule/{analysisRuleType}", path_shape: "UpdateIntermediateTableAnalysisRuleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a membership for a specific collaboration identifier and joins
    # the collaboration.
    rest_operation create_membership, "CreateMembership", ::AWS::CleanRooms::CreateMembershipRequest, ::AWS::CleanRooms::CreateMembershipResponse, "POST", "/memberships",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a specified membership for an identifier.
    rest_operation get_membership, "GetMembership", ::AWS::CleanRooms::GetMembershipRequest, ::AWS::CleanRooms::GetMembershipResponse, "GET", "/memberships/{membershipIdentifier}", path_shape: "GetMembershipInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a membership.
    rest_operation update_membership, "UpdateMembership", ::AWS::CleanRooms::UpdateMembershipRequest, ::AWS::CleanRooms::UpdateMembershipResponse, "PATCH", "/memberships/{membershipIdentifier}", path_shape: "UpdateMembershipInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a specified membership. All resources under a membership must
    # be deleted.
    rest_operation delete_membership, "DeleteMembership", ::AWS::CleanRooms::DeleteMembershipRequest, ::AWS::CleanRooms::DeleteMembershipResponse, "DELETE", "/memberships/{membershipIdentifier}", path_shape: "DeleteMembershipInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all memberships resources within the caller's account.
    rest_operation list_memberships, "ListMemberships", ::AWS::CleanRooms::ListMembershipsRequest, ::AWS::CleanRooms::ListMembershipsResponse, "GET", "/memberships",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Marks an intermediate table as invalid when it references the caller's
    # base table. The data provider (base table owner) calls this operation,
    # not the intermediate table owner. By default, the operation also marks
    # all descendant intermediate tables as invalid.
    rest_operation disallow_intermediate_table, "DisallowIntermediateTable", ::AWS::CleanRooms::DisallowIntermediateTableRequest, ::AWS::CleanRooms::DisallowIntermediateTableResponse, "POST", "/memberships/{membershipIdentifier}/disallowIntermediateTable", path_shape: "DisallowIntermediateTableInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an analysis log export, including its
    # current status and, if the export failed, the reason for the failure.
    #
    # Poll this operation until the `status` is `SUCCESS` or `FAILED`. An
    # export can't be canceled after it starts.
    rest_operation get_analysis_log_export, "GetAnalysisLogExport", ::AWS::CleanRooms::GetAnalysisLogExportRequest, ::AWS::CleanRooms::GetAnalysisLogExportResponse, "GET", "/memberships/{membershipIdentifier}/analysislogexports/{analysisLogExportIdentifier}", path_shape: "GetAnalysisLogExportInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns job processing metadata.
    rest_operation get_protected_job, "GetProtectedJob", ::AWS::CleanRooms::GetProtectedJobRequest, ::AWS::CleanRooms::GetProtectedJobResponse, "GET", "/memberships/{membershipIdentifier}/protectedJobs/{protectedJobIdentifier}", path_shape: "GetProtectedJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns query processing metadata.
    rest_operation get_protected_query, "GetProtectedQuery", ::AWS::CleanRooms::GetProtectedQueryRequest, ::AWS::CleanRooms::GetProtectedQueryResponse, "GET", "/memberships/{membershipIdentifier}/protectedQueries/{protectedQueryIdentifier}", path_shape: "GetProtectedQueryInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists analysis log exports, sorted by the most recent export. Results
    # are paginated. Use the `nextToken` parameter to retrieve additional
    # results.
    rest_operation list_analysis_log_exports, "ListAnalysisLogExports", ::AWS::CleanRooms::ListAnalysisLogExportsRequest, ::AWS::CleanRooms::ListAnalysisLogExportsResponse, "GET", "/memberships/{membershipIdentifier}/analysislogexports", path_shape: "ListAnalysisLogExportsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns detailed information about the privacy budgets in a specified
    # membership.
    rest_operation list_privacy_budgets, "ListPrivacyBudgets", ::AWS::CleanRooms::ListPrivacyBudgetsRequest, ::AWS::CleanRooms::ListPrivacyBudgetsResponse, "GET", "/memberships/{membershipIdentifier}/privacybudgets", path_shape: "ListPrivacyBudgetsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists protected jobs, sorted by most recent job.
    rest_operation list_protected_jobs, "ListProtectedJobs", ::AWS::CleanRooms::ListProtectedJobsRequest, ::AWS::CleanRooms::ListProtectedJobsResponse, "GET", "/memberships/{membershipIdentifier}/protectedJobs", path_shape: "ListProtectedJobsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists protected queries, sorted by the most recent query.
    rest_operation list_protected_queries, "ListProtectedQueries", ::AWS::CleanRooms::ListProtectedQueriesRequest, ::AWS::CleanRooms::ListProtectedQueriesResponse, "GET", "/memberships/{membershipIdentifier}/protectedQueries", path_shape: "ListProtectedQueriesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # An estimate of the number of aggregation functions that the member who
    # can query can run given epsilon and noise parameters.
    rest_operation preview_privacy_impact, "PreviewPrivacyImpact", ::AWS::CleanRooms::PreviewPrivacyImpactRequest, ::AWS::CleanRooms::PreviewPrivacyImpactResponse, "POST", "/memberships/{membershipIdentifier}/previewprivacyimpact", path_shape: "PreviewPrivacyImpactInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts an export of the Apache Spark logs for a protected query to an
    # Amazon S3 bucket that you own. Use the exported logs to diagnose a
    # query that failed or that ran more slowly than you expected.
    #
    # Clean Rooms exports a redacted copy of the Spark logs instead of the
    # raw logs. Analyze the exported logs with the tooling of your choice,
    # such as Spark History Server. For details about what the exported logs
    # contain, see
    # [https://docs.aws.amazon.com/clean-rooms/latest/userguide/export-analysis-logs-contents.html](https://docs.aws.amazon.com/clean-rooms/latest/userguide/export-analysis-logs-contents.html).
    #
    # The export runs asynchronously and returns with a `status` of
    # `IN_PROGRESS`. Call `GetAnalysisLogExport` to poll for the final
    # status.
    #
    # **Important:**
    #
    # To use this operation, you must have the
    # `CAN_EXPORT_QUERY_ANALYSIS_LOG` ability for your membership. You must
    # also be the query runner or the query payer. Having the ability alone
    # is not sufficient.
    #
    # The query must have reached a terminal state, and it must have reached
    # the execution stage. A query that failed validation or that was
    # canceled before it started produces no Spark logs.
    #
    # Log export isn't supported for queries that use differential privacy,
    # and isn't supported for PySpark jobs.
    #
    # The destination bucket must be in the same Amazon Web Services Region
    # as the collaboration. Cross-Region export isn't supported.
    #
    # For more information, see
    # [https://docs.aws.amazon.com/clean-rooms/latest/userguide/export-analysis-logs.html](https://docs.aws.amazon.com/clean-rooms/latest/userguide/export-analysis-logs.html).
    rest_operation start_analysis_log_export, "StartAnalysisLogExport", ::AWS::CleanRooms::StartAnalysisLogExportRequest, ::AWS::CleanRooms::StartAnalysisLogExportResponse, "POST", "/memberships/{membershipIdentifier}/analysislogexports", path_shape: "StartAnalysisLogExportInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a protected job that is started by Clean Rooms.
    rest_operation start_protected_job, "StartProtectedJob", ::AWS::CleanRooms::StartProtectedJobRequest, ::AWS::CleanRooms::StartProtectedJobResponse, "POST", "/memberships/{membershipIdentifier}/protectedJobs", path_shape: "StartProtectedJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a protected query that is started by Clean Rooms.
    rest_operation start_protected_query, "StartProtectedQuery", ::AWS::CleanRooms::StartProtectedQueryRequest, ::AWS::CleanRooms::StartProtectedQueryResponse, "POST", "/memberships/{membershipIdentifier}/protectedQueries", path_shape: "StartProtectedQueryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the processing of a currently running job.
    rest_operation update_protected_job, "UpdateProtectedJob", ::AWS::CleanRooms::UpdateProtectedJobRequest, ::AWS::CleanRooms::UpdateProtectedJobResponse, "PATCH", "/memberships/{membershipIdentifier}/protectedJobs/{protectedJobIdentifier}", path_shape: "UpdateProtectedJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the processing of a currently running query.
    rest_operation update_protected_query, "UpdateProtectedQuery", ::AWS::CleanRooms::UpdateProtectedQueryRequest, ::AWS::CleanRooms::UpdateProtectedQueryResponse, "PATCH", "/memberships/{membershipIdentifier}/protectedQueries/{protectedQueryIdentifier}", path_shape: "UpdateProtectedQueryInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a privacy budget template for a specified collaboration. Each
    # collaboration can have only one privacy budget template. If you need
    # to change the privacy budget template, use the
    # UpdatePrivacyBudgetTemplate operation.
    rest_operation create_privacy_budget_template, "CreatePrivacyBudgetTemplate", ::AWS::CleanRooms::CreatePrivacyBudgetTemplateRequest, ::AWS::CleanRooms::CreatePrivacyBudgetTemplateResponse, "POST", "/memberships/{membershipIdentifier}/privacybudgettemplates", path_shape: "CreatePrivacyBudgetTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns details for a specified privacy budget template.
    rest_operation get_privacy_budget_template, "GetPrivacyBudgetTemplate", ::AWS::CleanRooms::GetPrivacyBudgetTemplateRequest, ::AWS::CleanRooms::GetPrivacyBudgetTemplateResponse, "GET", "/memberships/{membershipIdentifier}/privacybudgettemplates/{privacyBudgetTemplateIdentifier}", path_shape: "GetPrivacyBudgetTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the privacy budget template for the specified collaboration.
    rest_operation update_privacy_budget_template, "UpdatePrivacyBudgetTemplate", ::AWS::CleanRooms::UpdatePrivacyBudgetTemplateRequest, ::AWS::CleanRooms::UpdatePrivacyBudgetTemplateResponse, "PATCH", "/memberships/{membershipIdentifier}/privacybudgettemplates/{privacyBudgetTemplateIdentifier}", path_shape: "UpdatePrivacyBudgetTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a privacy budget template for a specified collaboration.
    rest_operation delete_privacy_budget_template, "DeletePrivacyBudgetTemplate", ::AWS::CleanRooms::DeletePrivacyBudgetTemplateRequest, ::AWS::CleanRooms::DeletePrivacyBudgetTemplateResponse, "DELETE", "/memberships/{membershipIdentifier}/privacybudgettemplates/{privacyBudgetTemplateIdentifier}", path_shape: "DeletePrivacyBudgetTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns detailed information about the privacy budget templates in a
    # specified membership.
    rest_operation list_privacy_budget_templates, "ListPrivacyBudgetTemplates", ::AWS::CleanRooms::ListPrivacyBudgetTemplatesRequest, ::AWS::CleanRooms::ListPrivacyBudgetTemplatesResponse, "GET", "/memberships/{membershipIdentifier}/privacybudgettemplates", path_shape: "ListPrivacyBudgetTemplatesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_analysis_templates_pages(input : ListAnalysisTemplatesRequest) : ::Iterator(ListAnalysisTemplatesResponse)
      Paginators::ListAnalysisTemplates.new(self, input)
    end

    define_kwargs_overload(:list_analysis_templates_pages, ListAnalysisTemplatesRequest, ::Iterator(ListAnalysisTemplatesResponse))

    def list_analysis_templates_each_item(input : ListAnalysisTemplatesRequest) : ::Iterator(AnalysisTemplateSummary)
      list_analysis_templates_pages(input).flat_map do |page|
        page.analysis_template_summaries || ::Array(AnalysisTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analysis_templates_each_item, ListAnalysisTemplatesRequest, ::Iterator(AnalysisTemplateSummary))

    def list_collaborations_pages(input : ListCollaborationsRequest) : ::Iterator(ListCollaborationsResponse)
      Paginators::ListCollaborations.new(self, input)
    end

    define_kwargs_overload(:list_collaborations_pages, ListCollaborationsRequest, ::Iterator(ListCollaborationsResponse))

    def list_collaborations_each_item(input : ListCollaborationsRequest) : ::Iterator(CollaborationSummary)
      list_collaborations_pages(input).flat_map do |page|
        page.collaboration_list || ::Array(CollaborationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaborations_each_item, ListCollaborationsRequest, ::Iterator(CollaborationSummary))

    def list_collaboration_analysis_templates_pages(input : ListCollaborationAnalysisTemplatesRequest) : ::Iterator(ListCollaborationAnalysisTemplatesResponse)
      Paginators::ListCollaborationAnalysisTemplates.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_analysis_templates_pages, ListCollaborationAnalysisTemplatesRequest, ::Iterator(ListCollaborationAnalysisTemplatesResponse))

    def list_collaboration_analysis_templates_each_item(input : ListCollaborationAnalysisTemplatesRequest) : ::Iterator(CollaborationAnalysisTemplateSummary)
      list_collaboration_analysis_templates_pages(input).flat_map do |page|
        page.collaboration_analysis_template_summaries || ::Array(CollaborationAnalysisTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_analysis_templates_each_item, ListCollaborationAnalysisTemplatesRequest, ::Iterator(CollaborationAnalysisTemplateSummary))

    def list_collaboration_change_requests_pages(input : ListCollaborationChangeRequestsRequest) : ::Iterator(ListCollaborationChangeRequestsResponse)
      Paginators::ListCollaborationChangeRequests.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_change_requests_pages, ListCollaborationChangeRequestsRequest, ::Iterator(ListCollaborationChangeRequestsResponse))

    def list_collaboration_change_requests_each_item(input : ListCollaborationChangeRequestsRequest) : ::Iterator(CollaborationChangeRequestSummary)
      list_collaboration_change_requests_pages(input).flat_map do |page|
        page.collaboration_change_request_summaries || ::Array(CollaborationChangeRequestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_change_requests_each_item, ListCollaborationChangeRequestsRequest, ::Iterator(CollaborationChangeRequestSummary))

    def list_collaboration_configured_audience_model_associations_pages(input : ListCollaborationConfiguredAudienceModelAssociationsRequest) : ::Iterator(ListCollaborationConfiguredAudienceModelAssociationsResponse)
      Paginators::ListCollaborationConfiguredAudienceModelAssociations.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_configured_audience_model_associations_pages, ListCollaborationConfiguredAudienceModelAssociationsRequest, ::Iterator(ListCollaborationConfiguredAudienceModelAssociationsResponse))

    def list_collaboration_configured_audience_model_associations_each_item(input : ListCollaborationConfiguredAudienceModelAssociationsRequest) : ::Iterator(CollaborationConfiguredAudienceModelAssociationSummary)
      list_collaboration_configured_audience_model_associations_pages(input).flat_map do |page|
        page.collaboration_configured_audience_model_association_summaries || ::Array(CollaborationConfiguredAudienceModelAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_configured_audience_model_associations_each_item, ListCollaborationConfiguredAudienceModelAssociationsRequest, ::Iterator(CollaborationConfiguredAudienceModelAssociationSummary))

    def list_collaboration_id_namespace_associations_pages(input : ListCollaborationIdNamespaceAssociationsRequest) : ::Iterator(ListCollaborationIdNamespaceAssociationsResponse)
      Paginators::ListCollaborationIdNamespaceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_id_namespace_associations_pages, ListCollaborationIdNamespaceAssociationsRequest, ::Iterator(ListCollaborationIdNamespaceAssociationsResponse))

    def list_collaboration_id_namespace_associations_each_item(input : ListCollaborationIdNamespaceAssociationsRequest) : ::Iterator(CollaborationIdNamespaceAssociationSummary)
      list_collaboration_id_namespace_associations_pages(input).flat_map do |page|
        page.collaboration_id_namespace_association_summaries || ::Array(CollaborationIdNamespaceAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_id_namespace_associations_each_item, ListCollaborationIdNamespaceAssociationsRequest, ::Iterator(CollaborationIdNamespaceAssociationSummary))

    def list_collaboration_privacy_budgets_pages(input : ListCollaborationPrivacyBudgetsRequest) : ::Iterator(ListCollaborationPrivacyBudgetsResponse)
      Paginators::ListCollaborationPrivacyBudgets.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_privacy_budgets_pages, ListCollaborationPrivacyBudgetsRequest, ::Iterator(ListCollaborationPrivacyBudgetsResponse))

    def list_collaboration_privacy_budgets_each_item(input : ListCollaborationPrivacyBudgetsRequest) : ::Iterator(CollaborationPrivacyBudgetSummary)
      list_collaboration_privacy_budgets_pages(input).flat_map do |page|
        page.collaboration_privacy_budget_summaries || ::Array(CollaborationPrivacyBudgetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_privacy_budgets_each_item, ListCollaborationPrivacyBudgetsRequest, ::Iterator(CollaborationPrivacyBudgetSummary))

    def list_collaboration_privacy_budget_templates_pages(input : ListCollaborationPrivacyBudgetTemplatesRequest) : ::Iterator(ListCollaborationPrivacyBudgetTemplatesResponse)
      Paginators::ListCollaborationPrivacyBudgetTemplates.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_privacy_budget_templates_pages, ListCollaborationPrivacyBudgetTemplatesRequest, ::Iterator(ListCollaborationPrivacyBudgetTemplatesResponse))

    def list_collaboration_privacy_budget_templates_each_item(input : ListCollaborationPrivacyBudgetTemplatesRequest) : ::Iterator(CollaborationPrivacyBudgetTemplateSummary)
      list_collaboration_privacy_budget_templates_pages(input).flat_map do |page|
        page.collaboration_privacy_budget_template_summaries || ::Array(CollaborationPrivacyBudgetTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_privacy_budget_templates_each_item, ListCollaborationPrivacyBudgetTemplatesRequest, ::Iterator(CollaborationPrivacyBudgetTemplateSummary))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(MemberSummary)
      list_members_pages(input).flat_map do |page|
        page.member_summaries || ::Array(MemberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(MemberSummary))

    def list_schemas_pages(input : ListSchemasRequest) : ::Iterator(ListSchemasResponse)
      Paginators::ListSchemas.new(self, input)
    end

    define_kwargs_overload(:list_schemas_pages, ListSchemasRequest, ::Iterator(ListSchemasResponse))

    def list_schemas_each_item(input : ListSchemasRequest) : ::Iterator(SchemaSummary)
      list_schemas_pages(input).flat_map do |page|
        page.schema_summaries || ::Array(SchemaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schemas_each_item, ListSchemasRequest, ::Iterator(SchemaSummary))

    def list_configured_audience_model_associations_pages(input : ListConfiguredAudienceModelAssociationsRequest) : ::Iterator(ListConfiguredAudienceModelAssociationsResponse)
      Paginators::ListConfiguredAudienceModelAssociations.new(self, input)
    end

    define_kwargs_overload(:list_configured_audience_model_associations_pages, ListConfiguredAudienceModelAssociationsRequest, ::Iterator(ListConfiguredAudienceModelAssociationsResponse))

    def list_configured_audience_model_associations_each_item(input : ListConfiguredAudienceModelAssociationsRequest) : ::Iterator(ConfiguredAudienceModelAssociationSummary)
      list_configured_audience_model_associations_pages(input).flat_map do |page|
        page.configured_audience_model_association_summaries || ::Array(ConfiguredAudienceModelAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_audience_model_associations_each_item, ListConfiguredAudienceModelAssociationsRequest, ::Iterator(ConfiguredAudienceModelAssociationSummary))

    def list_configured_table_associations_pages(input : ListConfiguredTableAssociationsRequest) : ::Iterator(ListConfiguredTableAssociationsResponse)
      Paginators::ListConfiguredTableAssociations.new(self, input)
    end

    define_kwargs_overload(:list_configured_table_associations_pages, ListConfiguredTableAssociationsRequest, ::Iterator(ListConfiguredTableAssociationsResponse))

    def list_configured_table_associations_each_item(input : ListConfiguredTableAssociationsRequest) : ::Iterator(ConfiguredTableAssociationSummary)
      list_configured_table_associations_pages(input).flat_map do |page|
        page.configured_table_association_summaries || ::Array(ConfiguredTableAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_table_associations_each_item, ListConfiguredTableAssociationsRequest, ::Iterator(ConfiguredTableAssociationSummary))

    def list_configured_tables_pages(input : ListConfiguredTablesRequest) : ::Iterator(ListConfiguredTablesResponse)
      Paginators::ListConfiguredTables.new(self, input)
    end

    define_kwargs_overload(:list_configured_tables_pages, ListConfiguredTablesRequest, ::Iterator(ListConfiguredTablesResponse))

    def list_configured_tables_each_item(input : ListConfiguredTablesRequest) : ::Iterator(ConfiguredTableSummary)
      list_configured_tables_pages(input).flat_map do |page|
        page.configured_table_summaries || ::Array(ConfiguredTableSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_tables_each_item, ListConfiguredTablesRequest, ::Iterator(ConfiguredTableSummary))

    def list_id_mapping_tables_pages(input : ListIdMappingTablesRequest) : ::Iterator(ListIdMappingTablesResponse)
      Paginators::ListIdMappingTables.new(self, input)
    end

    define_kwargs_overload(:list_id_mapping_tables_pages, ListIdMappingTablesRequest, ::Iterator(ListIdMappingTablesResponse))

    def list_id_mapping_tables_each_item(input : ListIdMappingTablesRequest) : ::Iterator(IdMappingTableSummary)
      list_id_mapping_tables_pages(input).flat_map do |page|
        page.id_mapping_table_summaries || ::Array(IdMappingTableSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_id_mapping_tables_each_item, ListIdMappingTablesRequest, ::Iterator(IdMappingTableSummary))

    def list_id_namespace_associations_pages(input : ListIdNamespaceAssociationsRequest) : ::Iterator(ListIdNamespaceAssociationsResponse)
      Paginators::ListIdNamespaceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_id_namespace_associations_pages, ListIdNamespaceAssociationsRequest, ::Iterator(ListIdNamespaceAssociationsResponse))

    def list_id_namespace_associations_each_item(input : ListIdNamespaceAssociationsRequest) : ::Iterator(IdNamespaceAssociationSummary)
      list_id_namespace_associations_pages(input).flat_map do |page|
        page.id_namespace_association_summaries || ::Array(IdNamespaceAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_id_namespace_associations_each_item, ListIdNamespaceAssociationsRequest, ::Iterator(IdNamespaceAssociationSummary))

    def list_intermediate_tables_pages(input : ListIntermediateTablesRequest) : ::Iterator(ListIntermediateTablesResponse)
      Paginators::ListIntermediateTables.new(self, input)
    end

    define_kwargs_overload(:list_intermediate_tables_pages, ListIntermediateTablesRequest, ::Iterator(ListIntermediateTablesResponse))

    def list_intermediate_tables_each_item(input : ListIntermediateTablesRequest) : ::Iterator(IntermediateTableSummary)
      list_intermediate_tables_pages(input).flat_map do |page|
        page.intermediate_table_summaries || ::Array(IntermediateTableSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intermediate_tables_each_item, ListIntermediateTablesRequest, ::Iterator(IntermediateTableSummary))

    def list_intermediate_table_versions_pages(input : ListIntermediateTableVersionsRequest) : ::Iterator(ListIntermediateTableVersionsResponse)
      Paginators::ListIntermediateTableVersions.new(self, input)
    end

    define_kwargs_overload(:list_intermediate_table_versions_pages, ListIntermediateTableVersionsRequest, ::Iterator(ListIntermediateTableVersionsResponse))

    def list_intermediate_table_versions_each_item(input : ListIntermediateTableVersionsRequest) : ::Iterator(IntermediateTableVersionSummary)
      list_intermediate_table_versions_pages(input).flat_map do |page|
        page.intermediate_table_version_summaries || ::Array(IntermediateTableVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intermediate_table_versions_each_item, ListIntermediateTableVersionsRequest, ::Iterator(IntermediateTableVersionSummary))

    def list_memberships_pages(input : ListMembershipsRequest) : ::Iterator(ListMembershipsResponse)
      Paginators::ListMemberships.new(self, input)
    end

    define_kwargs_overload(:list_memberships_pages, ListMembershipsRequest, ::Iterator(ListMembershipsResponse))

    def list_memberships_each_item(input : ListMembershipsRequest) : ::Iterator(MembershipSummary)
      list_memberships_pages(input).flat_map do |page|
        page.membership_summaries || ::Array(MembershipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memberships_each_item, ListMembershipsRequest, ::Iterator(MembershipSummary))

    def list_analysis_log_exports_pages(input : ListAnalysisLogExportsRequest) : ::Iterator(ListAnalysisLogExportsResponse)
      Paginators::ListAnalysisLogExports.new(self, input)
    end

    define_kwargs_overload(:list_analysis_log_exports_pages, ListAnalysisLogExportsRequest, ::Iterator(ListAnalysisLogExportsResponse))

    def list_analysis_log_exports_each_item(input : ListAnalysisLogExportsRequest) : ::Iterator(AnalysisLogExportSummary)
      list_analysis_log_exports_pages(input).flat_map do |page|
        page.analysis_log_exports || ::Array(AnalysisLogExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analysis_log_exports_each_item, ListAnalysisLogExportsRequest, ::Iterator(AnalysisLogExportSummary))

    def list_privacy_budgets_pages(input : ListPrivacyBudgetsRequest) : ::Iterator(ListPrivacyBudgetsResponse)
      Paginators::ListPrivacyBudgets.new(self, input)
    end

    define_kwargs_overload(:list_privacy_budgets_pages, ListPrivacyBudgetsRequest, ::Iterator(ListPrivacyBudgetsResponse))

    def list_privacy_budgets_each_item(input : ListPrivacyBudgetsRequest) : ::Iterator(PrivacyBudgetSummary)
      list_privacy_budgets_pages(input).flat_map do |page|
        page.privacy_budget_summaries || ::Array(PrivacyBudgetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_privacy_budgets_each_item, ListPrivacyBudgetsRequest, ::Iterator(PrivacyBudgetSummary))

    def list_protected_jobs_pages(input : ListProtectedJobsRequest) : ::Iterator(ListProtectedJobsResponse)
      Paginators::ListProtectedJobs.new(self, input)
    end

    define_kwargs_overload(:list_protected_jobs_pages, ListProtectedJobsRequest, ::Iterator(ListProtectedJobsResponse))

    def list_protected_jobs_each_item(input : ListProtectedJobsRequest) : ::Iterator(ProtectedJobSummary)
      list_protected_jobs_pages(input).flat_map do |page|
        page.protected_jobs || ::Array(ProtectedJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protected_jobs_each_item, ListProtectedJobsRequest, ::Iterator(ProtectedJobSummary))

    def list_protected_queries_pages(input : ListProtectedQueriesRequest) : ::Iterator(ListProtectedQueriesResponse)
      Paginators::ListProtectedQueries.new(self, input)
    end

    define_kwargs_overload(:list_protected_queries_pages, ListProtectedQueriesRequest, ::Iterator(ListProtectedQueriesResponse))

    def list_protected_queries_each_item(input : ListProtectedQueriesRequest) : ::Iterator(ProtectedQuerySummary)
      list_protected_queries_pages(input).flat_map do |page|
        page.protected_queries || ::Array(ProtectedQuerySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protected_queries_each_item, ListProtectedQueriesRequest, ::Iterator(ProtectedQuerySummary))

    def list_privacy_budget_templates_pages(input : ListPrivacyBudgetTemplatesRequest) : ::Iterator(ListPrivacyBudgetTemplatesResponse)
      Paginators::ListPrivacyBudgetTemplates.new(self, input)
    end

    define_kwargs_overload(:list_privacy_budget_templates_pages, ListPrivacyBudgetTemplatesRequest, ::Iterator(ListPrivacyBudgetTemplatesResponse))

    def list_privacy_budget_templates_each_item(input : ListPrivacyBudgetTemplatesRequest) : ::Iterator(PrivacyBudgetTemplateSummary)
      list_privacy_budget_templates_pages(input).flat_map do |page|
        page.privacy_budget_template_summaries || ::Array(PrivacyBudgetTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_privacy_budget_templates_each_item, ListPrivacyBudgetTemplatesRequest, ::Iterator(PrivacyBudgetTemplateSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_analysis_template, input: CreateAnalysisTemplateRequest, output: CreateAnalysisTemplateResponse, kind: :request},
      {name: :get_analysis_template, input: GetAnalysisTemplateRequest, output: GetAnalysisTemplateResponse, kind: :request},
      {name: :update_analysis_template, input: UpdateAnalysisTemplateRequest, output: UpdateAnalysisTemplateResponse, kind: :request},
      {name: :delete_analysis_template, input: DeleteAnalysisTemplateRequest, output: DeleteAnalysisTemplateResponse, kind: :request},
      {name: :list_analysis_templates, input: ListAnalysisTemplatesRequest, output: ListAnalysisTemplatesResponse, kind: :request},
      {name: :create_collaboration, input: CreateCollaborationRequest, output: CreateCollaborationResponse, kind: :request},
      {name: :get_collaboration, input: GetCollaborationRequest, output: GetCollaborationResponse, kind: :request},
      {name: :update_collaboration, input: UpdateCollaborationRequest, output: UpdateCollaborationResponse, kind: :request},
      {name: :delete_collaboration, input: DeleteCollaborationRequest, output: DeleteCollaborationResponse, kind: :request},
      {name: :list_collaborations, input: ListCollaborationsRequest, output: ListCollaborationsResponse, kind: :request},
      {name: :batch_get_collaboration_analysis_template, input: BatchGetCollaborationAnalysisTemplateRequest, output: BatchGetCollaborationAnalysisTemplateResponse, kind: :request},
      {name: :batch_get_schema, input: BatchGetSchemaRequest, output: BatchGetSchemaResponse, kind: :request},
      {name: :batch_get_schema_analysis_rule, input: BatchGetSchemaAnalysisRuleRequest, output: BatchGetSchemaAnalysisRuleResponse, kind: :request},
      {name: :create_collaboration_change_request, input: CreateCollaborationChangeRequestRequest, output: CreateCollaborationChangeRequestResponse, kind: :request},
      {name: :delete_member, input: DeleteMemberRequest, output: DeleteMemberResponse, kind: :request},
      {name: :get_collaboration_analysis_template, input: GetCollaborationAnalysisTemplateRequest, output: GetCollaborationAnalysisTemplateResponse, kind: :request},
      {name: :get_collaboration_change_request, input: GetCollaborationChangeRequestRequest, output: GetCollaborationChangeRequestResponse, kind: :request},
      {name: :get_collaboration_configured_audience_model_association, input: GetCollaborationConfiguredAudienceModelAssociationRequest, output: GetCollaborationConfiguredAudienceModelAssociationResponse, kind: :request},
      {name: :get_collaboration_id_namespace_association, input: GetCollaborationIdNamespaceAssociationRequest, output: GetCollaborationIdNamespaceAssociationResponse, kind: :request},
      {name: :get_collaboration_privacy_budget_template, input: GetCollaborationPrivacyBudgetTemplateRequest, output: GetCollaborationPrivacyBudgetTemplateResponse, kind: :request},
      {name: :get_schema, input: GetSchemaRequest, output: GetSchemaResponse, kind: :request},
      {name: :get_schema_analysis_rule, input: GetSchemaAnalysisRuleRequest, output: GetSchemaAnalysisRuleResponse, kind: :request},
      {name: :list_collaboration_analysis_templates, input: ListCollaborationAnalysisTemplatesRequest, output: ListCollaborationAnalysisTemplatesResponse, kind: :request},
      {name: :list_collaboration_change_requests, input: ListCollaborationChangeRequestsRequest, output: ListCollaborationChangeRequestsResponse, kind: :request},
      {name: :list_collaboration_configured_audience_model_associations, input: ListCollaborationConfiguredAudienceModelAssociationsRequest, output: ListCollaborationConfiguredAudienceModelAssociationsResponse, kind: :request},
      {name: :list_collaboration_id_namespace_associations, input: ListCollaborationIdNamespaceAssociationsRequest, output: ListCollaborationIdNamespaceAssociationsResponse, kind: :request},
      {name: :list_collaboration_privacy_budgets, input: ListCollaborationPrivacyBudgetsRequest, output: ListCollaborationPrivacyBudgetsResponse, kind: :request},
      {name: :list_collaboration_privacy_budget_templates, input: ListCollaborationPrivacyBudgetTemplatesRequest, output: ListCollaborationPrivacyBudgetTemplatesResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_schemas, input: ListSchemasRequest, output: ListSchemasResponse, kind: :request},
      {name: :update_collaboration_change_request, input: UpdateCollaborationChangeRequestRequest, output: UpdateCollaborationChangeRequestResponse, kind: :request},
      {name: :create_configured_audience_model_association, input: CreateConfiguredAudienceModelAssociationRequest, output: CreateConfiguredAudienceModelAssociationResponse, kind: :request},
      {name: :get_configured_audience_model_association, input: GetConfiguredAudienceModelAssociationRequest, output: GetConfiguredAudienceModelAssociationResponse, kind: :request},
      {name: :update_configured_audience_model_association, input: UpdateConfiguredAudienceModelAssociationRequest, output: UpdateConfiguredAudienceModelAssociationResponse, kind: :request},
      {name: :delete_configured_audience_model_association, input: DeleteConfiguredAudienceModelAssociationRequest, output: DeleteConfiguredAudienceModelAssociationResponse, kind: :request},
      {name: :list_configured_audience_model_associations, input: ListConfiguredAudienceModelAssociationsRequest, output: ListConfiguredAudienceModelAssociationsResponse, kind: :request},
      {name: :create_configured_table_association, input: CreateConfiguredTableAssociationRequest, output: CreateConfiguredTableAssociationResponse, kind: :request},
      {name: :get_configured_table_association, input: GetConfiguredTableAssociationRequest, output: GetConfiguredTableAssociationResponse, kind: :request},
      {name: :update_configured_table_association, input: UpdateConfiguredTableAssociationRequest, output: UpdateConfiguredTableAssociationResponse, kind: :request},
      {name: :delete_configured_table_association, input: DeleteConfiguredTableAssociationRequest, output: DeleteConfiguredTableAssociationResponse, kind: :request},
      {name: :list_configured_table_associations, input: ListConfiguredTableAssociationsRequest, output: ListConfiguredTableAssociationsResponse, kind: :request},
      {name: :create_configured_table_association_analysis_rule, input: CreateConfiguredTableAssociationAnalysisRuleRequest, output: CreateConfiguredTableAssociationAnalysisRuleResponse, kind: :request},
      {name: :delete_configured_table_association_analysis_rule, input: DeleteConfiguredTableAssociationAnalysisRuleRequest, output: DeleteConfiguredTableAssociationAnalysisRuleResponse, kind: :request},
      {name: :get_configured_table_association_analysis_rule, input: GetConfiguredTableAssociationAnalysisRuleRequest, output: GetConfiguredTableAssociationAnalysisRuleResponse, kind: :request},
      {name: :update_configured_table_association_analysis_rule, input: UpdateConfiguredTableAssociationAnalysisRuleRequest, output: UpdateConfiguredTableAssociationAnalysisRuleResponse, kind: :request},
      {name: :create_configured_table, input: CreateConfiguredTableRequest, output: CreateConfiguredTableResponse, kind: :request},
      {name: :get_configured_table, input: GetConfiguredTableRequest, output: GetConfiguredTableResponse, kind: :request},
      {name: :update_configured_table, input: UpdateConfiguredTableRequest, output: UpdateConfiguredTableResponse, kind: :request},
      {name: :delete_configured_table, input: DeleteConfiguredTableRequest, output: DeleteConfiguredTableResponse, kind: :request},
      {name: :list_configured_tables, input: ListConfiguredTablesRequest, output: ListConfiguredTablesResponse, kind: :request},
      {name: :create_configured_table_analysis_rule, input: CreateConfiguredTableAnalysisRuleRequest, output: CreateConfiguredTableAnalysisRuleResponse, kind: :request},
      {name: :delete_configured_table_analysis_rule, input: DeleteConfiguredTableAnalysisRuleRequest, output: DeleteConfiguredTableAnalysisRuleResponse, kind: :request},
      {name: :get_configured_table_analysis_rule, input: GetConfiguredTableAnalysisRuleRequest, output: GetConfiguredTableAnalysisRuleResponse, kind: :request},
      {name: :update_configured_table_analysis_rule, input: UpdateConfiguredTableAnalysisRuleRequest, output: UpdateConfiguredTableAnalysisRuleResponse, kind: :request},
      {name: :create_id_mapping_table, input: CreateIdMappingTableRequest, output: CreateIdMappingTableResponse, kind: :request},
      {name: :get_id_mapping_table, input: GetIdMappingTableRequest, output: GetIdMappingTableResponse, kind: :request},
      {name: :update_id_mapping_table, input: UpdateIdMappingTableRequest, output: UpdateIdMappingTableResponse, kind: :request},
      {name: :delete_id_mapping_table, input: DeleteIdMappingTableRequest, output: DeleteIdMappingTableResponse, kind: :request},
      {name: :list_id_mapping_tables, input: ListIdMappingTablesRequest, output: ListIdMappingTablesResponse, kind: :request},
      {name: :populate_id_mapping_table, input: PopulateIdMappingTableRequest, output: PopulateIdMappingTableResponse, kind: :request},
      {name: :create_id_namespace_association, input: CreateIdNamespaceAssociationRequest, output: CreateIdNamespaceAssociationResponse, kind: :request},
      {name: :get_id_namespace_association, input: GetIdNamespaceAssociationRequest, output: GetIdNamespaceAssociationResponse, kind: :request},
      {name: :update_id_namespace_association, input: UpdateIdNamespaceAssociationRequest, output: UpdateIdNamespaceAssociationResponse, kind: :request},
      {name: :delete_id_namespace_association, input: DeleteIdNamespaceAssociationRequest, output: DeleteIdNamespaceAssociationResponse, kind: :request},
      {name: :list_id_namespace_associations, input: ListIdNamespaceAssociationsRequest, output: ListIdNamespaceAssociationsResponse, kind: :request},
      {name: :create_intermediate_table, input: CreateIntermediateTableRequest, output: CreateIntermediateTableResponse, kind: :request},
      {name: :get_intermediate_table, input: GetIntermediateTableRequest, output: GetIntermediateTableResponse, kind: :request},
      {name: :update_intermediate_table, input: UpdateIntermediateTableRequest, output: UpdateIntermediateTableResponse, kind: :request},
      {name: :delete_intermediate_table, input: DeleteIntermediateTableRequest, output: DeleteIntermediateTableResponse, kind: :request},
      {name: :list_intermediate_tables, input: ListIntermediateTablesRequest, output: ListIntermediateTablesResponse, kind: :request},
      {name: :create_intermediate_table_analysis_rule, input: CreateIntermediateTableAnalysisRuleRequest, output: CreateIntermediateTableAnalysisRuleResponse, kind: :request},
      {name: :delete_intermediate_table_analysis_rule, input: DeleteIntermediateTableAnalysisRuleRequest, output: DeleteIntermediateTableAnalysisRuleResponse, kind: :request},
      {name: :get_intermediate_table_analysis_rule, input: GetIntermediateTableAnalysisRuleRequest, output: GetIntermediateTableAnalysisRuleResponse, kind: :request},
      {name: :list_intermediate_table_versions, input: ListIntermediateTableVersionsRequest, output: ListIntermediateTableVersionsResponse, kind: :request},
      {name: :populate_intermediate_table, input: PopulateIntermediateTableRequest, output: PopulateIntermediateTableResponse, kind: :request},
      {name: :update_intermediate_table_analysis_rule, input: UpdateIntermediateTableAnalysisRuleRequest, output: UpdateIntermediateTableAnalysisRuleResponse, kind: :request},
      {name: :create_membership, input: CreateMembershipRequest, output: CreateMembershipResponse, kind: :request},
      {name: :get_membership, input: GetMembershipRequest, output: GetMembershipResponse, kind: :request},
      {name: :update_membership, input: UpdateMembershipRequest, output: UpdateMembershipResponse, kind: :request},
      {name: :delete_membership, input: DeleteMembershipRequest, output: DeleteMembershipResponse, kind: :request},
      {name: :list_memberships, input: ListMembershipsRequest, output: ListMembershipsResponse, kind: :request},
      {name: :disallow_intermediate_table, input: DisallowIntermediateTableRequest, output: DisallowIntermediateTableResponse, kind: :request},
      {name: :get_analysis_log_export, input: GetAnalysisLogExportRequest, output: GetAnalysisLogExportResponse, kind: :request},
      {name: :get_protected_job, input: GetProtectedJobRequest, output: GetProtectedJobResponse, kind: :request},
      {name: :get_protected_query, input: GetProtectedQueryRequest, output: GetProtectedQueryResponse, kind: :request},
      {name: :list_analysis_log_exports, input: ListAnalysisLogExportsRequest, output: ListAnalysisLogExportsResponse, kind: :request},
      {name: :list_privacy_budgets, input: ListPrivacyBudgetsRequest, output: ListPrivacyBudgetsResponse, kind: :request},
      {name: :list_protected_jobs, input: ListProtectedJobsRequest, output: ListProtectedJobsResponse, kind: :request},
      {name: :list_protected_queries, input: ListProtectedQueriesRequest, output: ListProtectedQueriesResponse, kind: :request},
      {name: :preview_privacy_impact, input: PreviewPrivacyImpactRequest, output: PreviewPrivacyImpactResponse, kind: :request},
      {name: :start_analysis_log_export, input: StartAnalysisLogExportRequest, output: StartAnalysisLogExportResponse, kind: :request},
      {name: :start_protected_job, input: StartProtectedJobRequest, output: StartProtectedJobResponse, kind: :request},
      {name: :start_protected_query, input: StartProtectedQueryRequest, output: StartProtectedQueryResponse, kind: :request},
      {name: :update_protected_job, input: UpdateProtectedJobRequest, output: UpdateProtectedJobResponse, kind: :request},
      {name: :update_protected_query, input: UpdateProtectedQueryRequest, output: UpdateProtectedQueryResponse, kind: :request},
      {name: :create_privacy_budget_template, input: CreatePrivacyBudgetTemplateRequest, output: CreatePrivacyBudgetTemplateResponse, kind: :request},
      {name: :get_privacy_budget_template, input: GetPrivacyBudgetTemplateRequest, output: GetPrivacyBudgetTemplateResponse, kind: :request},
      {name: :update_privacy_budget_template, input: UpdatePrivacyBudgetTemplateRequest, output: UpdatePrivacyBudgetTemplateResponse, kind: :request},
      {name: :delete_privacy_budget_template, input: DeletePrivacyBudgetTemplateRequest, output: DeletePrivacyBudgetTemplateResponse, kind: :request},
      {name: :list_privacy_budget_templates, input: ListPrivacyBudgetTemplatesRequest, output: ListPrivacyBudgetTemplatesResponse, kind: :request},
    }
  end
end
