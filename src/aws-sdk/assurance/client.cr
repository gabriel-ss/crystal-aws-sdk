require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Assurance
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Assurance", "assurance", config, sdk_id: "Assurance")
    end

    # Accepts a pending invitation to connect your account to an
    # environment. To use this operation, you must have permission to call
    # `iam:CreateServiceLinkedRole`.
    #
    # The invitation becomes ACTIVE when AWS Assurance can assume its
    # service-linked role in your account. If AWS Assurance can't create or
    # assume the role, the request fails and the invitation stays PENDING.
    cbor_operation accept_invitation, "AcceptInvitation", ::AWS::Assurance::AcceptInvitationRequest, ::AWS::Assurance::AcceptInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns a permission set to a principal with optional scopes.
    cbor_operation assign_permission_set, "AssignPermissionSet", ::AWS::Assurance::AssignPermissionSetRequest, ::AWS::Assurance::AssignPermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves multiple comments in a single request. Use it instead of
    # calling `GetComment` for each comment. If the operation can't return a
    # comment, it lists the comment in `errors` and still succeeds.
    cbor_operation batch_get_comment, "BatchGetComment", ::AWS::Assurance::BatchGetCommentRequest, ::AWS::Assurance::BatchGetCommentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves multiple controls in a single request. Use it instead of
    # calling `GetControl` for each control. If the operation can't return a
    # control, it lists the control in `errors` and still succeeds.
    cbor_operation batch_get_control, "BatchGetControl", ::AWS::Assurance::BatchGetControlRequest, ::AWS::Assurance::BatchGetControlResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves multiple tasks in a single request. Use it instead of
    # calling `GetTask` for each task. If the operation can't return a task,
    # it lists the task in `errors` and still succeeds.
    cbor_operation batch_get_task, "BatchGetTask", ::AWS::Assurance::BatchGetTaskRequest, ::AWS::Assurance::BatchGetTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds a new comment to a specific control.
    cbor_operation create_comment, "CreateComment", ::AWS::Assurance::CreateCommentRequest, ::AWS::Assurance::CreateCommentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a leaf control, which is a control with no child controls, in
    # a custom framework.
    cbor_operation create_control, "CreateControl", ::AWS::Assurance::CreateControlRequest, ::AWS::Assurance::CreateControlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a control group within a custom framework.
    cbor_operation create_control_group, "CreateControlGroup", ::AWS::Assurance::CreateControlGroupRequest, ::AWS::Assurance::CreateControlGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new governance environment with the specified name and
    # service role. If you provide `identityStore`, AWS Assurance creates an
    # IAM Identity Center managed application for the environment.
    cbor_operation create_environment, "CreateEnvironment", ::AWS::Assurance::CreateEnvironmentRequest, ::AWS::Assurance::CreateEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a connection between a governance environment and an evidence
    # source. Specify the source in `providerConfig`.
    #
    # If you call this operation again for a source that is already
    # connected, AWS Assurance returns the current status of the connection
    # and doesn't create a second one.
    cbor_operation create_environment_connection, "CreateEnvironmentConnection", ::AWS::Assurance::CreateEnvironmentConnectionRequest, ::AWS::Assurance::CreateEnvironmentConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a custom framework. The framework name must not start with
    # `AWS:`. New frameworks are created in `PENDING` status. Use
    # `PublishFramework` to make them `ACTIVE`.
    cbor_operation create_framework, "CreateFramework", ::AWS::Assurance::CreateFrameworkRequest, ::AWS::Assurance::CreateFrameworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a pending invitation for a customer account to connect to an
    # environment. Call this operation from the account that owns the
    # environment.
    #
    # At most one non-terminal (PENDING or ACTIVE) invitation can exist per
    # `(environment, inviteeAccountId)` pair. If you call this operation
    # when a non-terminal invitation already exists, the service returns
    # `ConflictException`.
    cbor_operation create_invitation, "CreateInvitation", ::AWS::Assurance::CreateInvitationRequest, ::AWS::Assurance::CreateInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new permission set in the environment. Returns the
    # identifier the service assigned to it; retrieve its attributes with
    # GetPermissionSet.
    cbor_operation create_permission_set, "CreatePermissionSet", ::AWS::Assurance::CreatePermissionSetRequest, ::AWS::Assurance::CreatePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new project with a list of resources in a governance
    # environment.
    cbor_operation create_project, "CreateProject", ::AWS::Assurance::CreateProjectRequest, ::AWS::Assurance::CreateProjectResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a specific comment by its identifying fields.
    cbor_operation delete_comment, "DeleteComment", ::AWS::Assurance::DeleteCommentRequest, ::AWS::Assurance::DeleteCommentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a custom control. The operation also removes any associated
    # evaluation metadata (control intents and workflow type).
    cbor_operation delete_control, "DeleteControl", ::AWS::Assurance::DeleteControlRequest, ::AWS::Assurance::DeleteControlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a control group. The group must be empty (no child controls)
    # before you delete it.
    cbor_operation delete_control_group, "DeleteControlGroup", ::AWS::Assurance::DeleteControlGroupRequest, ::AWS::Assurance::DeleteControlGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a governance environment.
    cbor_operation delete_environment, "DeleteEnvironment", ::AWS::Assurance::DeleteEnvironmentRequest, ::AWS::Assurance::DeleteEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a connection from a governance environment. Specify the
    # connection in `providerConfig`. Deleting a connection doesn't delete
    # any evidence.
    #
    # If the connection doesn't exist, the operation succeeds without
    # returning an error.
    cbor_operation delete_environment_connection, "DeleteEnvironmentConnection", ::AWS::Assurance::DeleteEnvironmentConnectionRequest, ::AWS::Assurance::DeleteEnvironmentConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes an evidence item.
    cbor_operation delete_evidence, "DeleteEvidence", ::AWS::Assurance::DeleteEvidenceRequest, ::AWS::Assurance::DeleteEvidenceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a custom framework that you no longer need. You can delete
    # only custom frameworks. Managed frameworks are read-only. Before you
    # delete a framework, you must disable it in every project where it is
    # enabled. Otherwise, you receive a `ConflictException`.
    #
    # A framework in `PENDING` status must be empty (no control groups or
    # controls) before you delete it. Otherwise, you receive a
    # `ConflictException`. When you delete an `ACTIVE` (published)
    # framework, AWS Assurance also deletes its control groups and controls.
    #
    # In every project, AWS Assurance also deletes your data for this
    # framework version:
    #
    # - Assessments and their results
    # - Annotations
    # - Tasks, task history, and comments
    # - Decisions that mark a control or requirement as not applicable, and
    #   their justifications
    #
    # Consider this data permanently deleted as soon as the operation
    # succeeds. Your evidence remains available, but it is no longer linked
    # to the framework's controls.
    #
    # To keep an assessment report, export it before you disable the
    # framework. First, call `StartAssessmentReportExport`. Then wait until
    # `GetAssessmentReportExport` reports `COMPLETED`. Finally, get the
    # report with `GetAssessmentReportContent`.
    #
    # The deletion can continue after the operation returns and might take
    # some time. For example, the deletion might take longer while an
    # assessment that uses the framework is still running. Until the
    # deletion completes, creating a framework with the same name and
    # version returns a `ConflictException`.
    cbor_operation delete_framework, "DeleteFramework", ::AWS::Assurance::DeleteFrameworkRequest, ::AWS::Assurance::DeleteFrameworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an invitation or unlinks a connected account for an
    # environment. Call this operation from the environment owner account.
    # This operation is idempotent—deleting an already-removed invitation
    # or connection has no effect.
    #
    # Withdraws a pending invitation or removes an active connection, in any
    # state. After you remove the connection, AWS Assurance no longer
    # evaluates that account.
    cbor_operation delete_invitation, "DeleteInvitation", ::AWS::Assurance::DeleteInvitationRequest, ::AWS::Assurance::DeleteInvitationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a permission set.
    cbor_operation delete_permission_set, "DeletePermissionSet", ::AWS::Assurance::DeletePermissionSetRequest, ::AWS::Assurance::DeletePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a project and all its associated resources.
    cbor_operation delete_project, "DeleteProject", ::AWS::Assurance::DeleteProjectRequest, ::AWS::Assurance::DeleteProjectResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the delegated administrator for AWS Assurance from your
    # organization. The account that was the delegated administrator can no
    # longer manage organization-scoped environments. The management account
    # keeps ownership of any resources that the delegated administrator
    # created.
    #
    # Only the management account of the organization can call this
    # operation.
    cbor_operation deregister_organization_delegated_admin, "DeregisterOrganizationDelegatedAdmin", ::AWS::Assurance::DeregisterOrganizationDelegatedAdminRequest, ::AWS::Assurance::DeregisterOrganizationDelegatedAdminResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disables a previously enabled framework for a specific project.
    cbor_operation disable_framework, "DisableFramework", ::AWS::Assurance::DisableFrameworkRequest, ::AWS::Assurance::DisableFrameworkResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables a compliance framework for a project in a governance
    # environment. AWS Assurance then assesses the project's resources
    # against the framework's controls.
    cbor_operation enable_framework, "EnableFramework", ::AWS::Assurance::EnableFrameworkRequest, ::AWS::Assurance::EnableFrameworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the annotation for a specific piece of evidence.
    cbor_operation get_annotation, "GetAnnotation", ::AWS::Assurance::GetAnnotationRequest, ::AWS::Assurance::GetAnnotationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a single assessment.
    cbor_operation get_assessment, "GetAssessment", ::AWS::Assurance::GetAssessmentRequest, ::AWS::Assurance::GetAssessmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns an assessment report. The export must have the status
    # `COMPLETED`.
    #
    # A completed report stays available for at least 12 hours after the
    # export starts. If the report is no longer available, start a new
    # export.
    cbor_operation get_assessment_report_content, "GetAssessmentReportContent", ::AWS::Assurance::GetAssessmentReportContentRequest, ::AWS::Assurance::GetAssessmentReportContentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the status of an assessment report export.
    cbor_operation get_assessment_report_export, "GetAssessmentReportExport", ::AWS::Assurance::GetAssessmentReportExportRequest, ::AWS::Assurance::GetAssessmentReportExportResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets messages for a chat session in chronological order.
    cbor_operation get_chat_messages, "GetChatMessages", ::AWS::Assurance::GetChatMessagesRequest, ::AWS::Assurance::GetChatMessagesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a specific comment by its identifying fields.
    cbor_operation get_comment, "GetComment", ::AWS::Assurance::GetCommentRequest, ::AWS::Assurance::GetCommentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a single leaf control within a framework version, including
    # its title, description, and requirements.
    cbor_operation get_control, "GetControl", ::AWS::Assurance::GetControlRequest, ::AWS::Assurance::GetControlResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a single control group's own attributes (title, description,
    # status) within a framework version. Use ListControls with the group's
    # controlId to retrieve the leaf controls within it.
    cbor_operation get_control_group, "GetControlGroup", ::AWS::Assurance::GetControlGroupRequest, ::AWS::Assurance::GetControlGroupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the effective compliance status of a control in a project.
    # The status combines the most recent assessment of the control with the
    # not-applicable decisions that you declare on the control or its
    # requirements. The framework version must be enabled in the project.
    cbor_operation get_control_status, "GetControlStatus", ::AWS::Assurance::GetControlStatusRequest, ::AWS::Assurance::GetControlStatusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a governance environment by ARN or domain. Provide exactly
    # one of `environmentArn` or `domain`.
    cbor_operation get_environment, "GetEnvironment", ::AWS::Assurance::GetEnvironmentRequest, ::AWS::Assurance::GetEnvironmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves metadata for an evidence item.
    cbor_operation get_evidence, "GetEvidence", ::AWS::Assurance::GetEvidenceRequest, ::AWS::Assurance::GetEvidenceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the content of an evidence item.
    cbor_operation get_evidence_content, "GetEvidenceContent", ::AWS::Assurance::GetEvidenceContentRequest, ::AWS::Assurance::GetEvidenceContentResponse,
      errors: [AccessDeniedException, IntegrityException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a framework resource by type and key fields.
    cbor_operation get_framework, "GetFramework", ::AWS::Assurance::GetFrameworkRequest, ::AWS::Assurance::GetFrameworkResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a single invitation, identified by `environmentArn` and
    # `inviteeAccountId`. You can call this operation from the account that
    # owns the environment or from the invited account.
    cbor_operation get_invitation, "GetInvitation", ::AWS::Assurance::GetInvitationRequest, ::AWS::Assurance::GetInvitationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a permission set by ID.
    cbor_operation get_permission_set, "GetPermissionSet", ::AWS::Assurance::GetPermissionSetRequest, ::AWS::Assurance::GetPermissionSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a project and all its associated resources.
    cbor_operation get_project, "GetProject", ::AWS::Assurance::GetProjectRequest, ::AWS::Assurance::GetProjectResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the status of a query that `StartResourceActivitiesQuery`
    # started, and one page of its results. To get the next page, pass the
    # `nextToken` value from the response in your next request.
    #
    # Call this operation until `status` is `COMPLETE`, `FAILED`, or
    # `EXPIRED`. The response includes results and a pagination token only
    # when `status` is `COMPLETE`.
    cbor_operation get_resource_activities_query_results, "GetResourceActivitiesQueryResults", ::AWS::Assurance::GetResourceActivitiesQueryResultsRequest, ::AWS::Assurance::GetResourceActivitiesQueryResultsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a specific task by its identifying fields.
    cbor_operation get_task, "GetTask", ::AWS::Assurance::GetTaskRequest, ::AWS::Assurance::GetTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the annotations on one assessment, paginated.
    cbor_operation list_assessment_annotations, "ListAssessmentAnnotations", ::AWS::Assurance::ListAssessmentAnnotationsRequest, ::AWS::Assurance::ListAssessmentAnnotationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists assessment journal records, paginated.
    cbor_operation list_assessment_journal_records, "ListAssessmentJournalRecords", ::AWS::Assurance::ListAssessmentJournalRecordsRequest, ::AWS::Assurance::ListAssessmentJournalRecordsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the compliance score of a framework in a project over a time
    # range. You can narrow the score to one control, one resource, or one
    # control on one resource. You can also get one score per control for a
    # resource.
    #
    # The operation returns either the current score or a history of scores,
    # depending on whether you specify a time range.
    #
    # - Current score. If you don't specify `startTime` or `endTime`, and
    #   you use the default `LAST` statistic, the operation returns the most
    #   recent score as a single data point. Its `timestamp` is the time of
    #   the assessment that produced the score. This option isn't available
    #   when you get one score per control.
    # - History. If you specify `startTime`, `endTime`, or both, or you
    #   specify the `MAX`, `MIN`, or `AVG` statistic, the operation divides
    #   the time range into buckets of one hour or one day (set by
    #   `period`). It returns one data point for each bucket that has a
    #   score, newest first. Buckets with no score are left out, so match
    #   each data point to its bucket by `timestamp`.
    #
    # Specify times in UTC. The time range includes `startTime` and excludes
    # `endTime`.
    cbor_operation list_assessment_outcomes, "ListAssessmentOutcomes", ::AWS::Assurance::ListAssessmentOutcomesRequest, ::AWS::Assurance::ListAssessmentOutcomesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists assessments, paginated.
    cbor_operation list_assessments, "ListAssessments", ::AWS::Assurance::ListAssessmentsRequest, ::AWS::Assurance::ListAssessmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists chat sessions for you in a governance environment.
    cbor_operation list_chat_sessions, "ListChatSessions", ::AWS::Assurance::ListChatSessionsRequest, ::AWS::Assurance::ListChatSessionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the comments on a specific control, optionally narrowed to a
    # task.
    cbor_operation list_comments, "ListComments", ::AWS::Assurance::ListCommentsRequest, ::AWS::Assurance::ListCommentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the items that a connection can access, one level at a time, to
    # help you find a document without knowing its URL. The list contains
    # only items that the connection is authorized to access. If more
    # results are available, the response includes `nextToken`. To get the
    # next page, call this operation again with that token.
    #
    # To list the top level, omit `parentId`. To list the contents of an
    # item, such as a repository, site, library, or folder, specify its
    # `id`. You can't list the contents of a `FILE`.
    cbor_operation list_connection_items, "ListConnectionItems", ::AWS::Assurance::ListConnectionItemsRequest, ::AWS::Assurance::ListConnectionItemsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the control groups in a framework version. Each entry is a
    # summary without the group's child controls. To get the controls in a
    # group, call `ListControls` with the group's `controlId`.
    cbor_operation list_control_groups, "ListControlGroups", ::AWS::Assurance::ListControlGroupsRequest, ::AWS::Assurance::ListControlGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the resources that are in scope for the automated evaluation of
    # a control. If no resource types apply to the control, the list is
    # empty.
    cbor_operation list_control_resources, "ListControlResources", ::AWS::Assurance::ListControlResourcesRequest, ::AWS::Assurance::ListControlResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the leaf controls within a single control group in a framework
    # version. Supports pagination through maxResults and nextToken.
    cbor_operation list_controls, "ListControls", ::AWS::Assurance::ListControlsRequest, ::AWS::Assurance::ListControlsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the resources that are in scope for an environment or project.
    # Results are paginated. If more results are available, use the
    # `nextToken` value returned in the response to retrieve the next page.
    cbor_operation list_discovered_resources, "ListDiscoveredResources", ::AWS::Assurance::ListDiscoveredResourcesRequest, ::AWS::Assurance::ListDiscoveredResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the frameworks enabled in a governance environment, optionally
    # narrowed by `filters`.
    cbor_operation list_enabled_frameworks, "ListEnabledFrameworks", ::AWS::Assurance::ListEnabledFrameworksRequest, ::AWS::Assurance::ListEnabledFrameworksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the connections for a governance environment. To return only
    # some connections, specify `filters`.
    cbor_operation list_environment_connections, "ListEnvironmentConnections", ::AWS::Assurance::ListEnvironmentConnectionsRequest, ::AWS::Assurance::ListEnvironmentConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists your governance environments. If more results are available, the
    # response includes a `nextToken` value. To get the next page, pass that
    # value in your next request.
    cbor_operation list_environments, "ListEnvironments", ::AWS::Assurance::ListEnvironmentsRequest, ::AWS::Assurance::ListEnvironmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists evidence items (paginated).
    cbor_operation list_evidence, "ListEvidence", ::AWS::Assurance::ListEvidenceRequest, ::AWS::Assurance::ListEvidenceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the annotations on one version of a piece of evidence within a
    # project, paginated.
    cbor_operation list_evidence_annotations, "ListEvidenceAnnotations", ::AWS::Assurance::ListEvidenceAnnotationsRequest, ::AWS::Assurance::ListEvidenceAnnotationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists frameworks by type, with optional pagination. When `type` is
    # omitted, the operation returns both MANAGED and CUSTOM frameworks.
    cbor_operation list_frameworks, "ListFrameworks", ::AWS::Assurance::ListFrameworksRequest, ::AWS::Assurance::ListFrameworksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the invitations addressed to your account, across all
    # environments. This operation returns only the invitations sent to you.
    # You can optionally filter by status.
    cbor_operation list_inbound_invitations, "ListInboundInvitations", ::AWS::Assurance::ListInboundInvitationsRequest, ::AWS::Assurance::ListInboundInvitationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the invitations that you extended from an environment you own.
    # Supports pagination and an optional status filter.
    cbor_operation list_outbound_invitations, "ListOutboundInvitations", ::AWS::Assurance::ListOutboundInvitationsRequest, ::AWS::Assurance::ListOutboundInvitationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists permission set assignments for an environment.
    cbor_operation list_permission_set_assignments, "ListPermissionSetAssignments", ::AWS::Assurance::ListPermissionSetAssignmentsRequest, ::AWS::Assurance::ListPermissionSetAssignmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists permission sets for an environment.
    cbor_operation list_permission_sets, "ListPermissionSets", ::AWS::Assurance::ListPermissionSetsRequest, ::AWS::Assurance::ListPermissionSetsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all projects within a governance environment.
    cbor_operation list_projects, "ListProjects", ::AWS::Assurance::ListProjectsRequest, ::AWS::Assurance::ListProjectsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists tags for a resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Assurance::ListTagsForResourceRequest, ::AWS::Assurance::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists task history across assessments for a given task, ordered by
    # most recent first.
    cbor_operation list_task_history, "ListTaskHistory", ::AWS::Assurance::ListTaskHistoryRequest, ::AWS::Assurance::ListTaskHistoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all tasks within a governance environment.
    cbor_operation list_tasks, "ListTasks", ::AWS::Assurance::ListTasksRequest, ::AWS::Assurance::ListTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Publishes a custom framework, transitioning its status from PENDING to
    # ACTIVE. You can enable only ACTIVE frameworks on an environment.
    cbor_operation publish_framework, "PublishFramework", ::AWS::Assurance::PublishFrameworkRequest, ::AWS::Assurance::PublishFrameworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Marks a control, or one of its requirements, as not applicable to a
    # project, or makes it applicable again. The decision applies only to
    # the specified project and framework version, which must be enabled in
    # the project.
    #
    # **Note:**
    #
    # Marking a control or requirement not applicable cancels its open
    # remediation tasks. Making it applicable again doesn't reopen them.
    #
    # If another request changes the same control at the same time, you
    # receive a `ConflictException`. Call `GetControlStatus` before you
    # retry.
    cbor_operation put_control_status_override, "PutControlStatusOverride", ::AWS::Assurance::PutControlStatusOverrideRequest, ::AWS::Assurance::PutControlStatusOverrideResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds evidence to support a compliance assessment. To add a new version
    # of existing evidence, specify `evidenceId`.
    #
    # Provide either the file content in `content` or a link to the document
    # in `reference`, but not both.
    cbor_operation put_evidence, "PutEvidence", ::AWS::Assurance::PutEvidenceRequest, ::AWS::Assurance::PutEvidenceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Registers a member account of your organization as the delegated
    # administrator for AWS Assurance. The delegated administrator can then
    # manage organization-scoped environments together with the management
    # account.
    #
    # Only the management account of the organization can call this
    # operation.
    cbor_operation register_organization_delegated_admin, "RegisterOrganizationDelegatedAdmin", ::AWS::Assurance::RegisterOrganizationDelegatedAdminRequest, ::AWS::Assurance::RegisterOrganizationDelegatedAdminResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Rejects (declines) a pending invitation. Call this operation from the
    # invited account. This operation is idempotent—re-rejecting an
    # already REJECTED invitation has no effect.
    cbor_operation reject_invitation, "RejectInvitation", ::AWS::Assurance::RejectInvitationRequest, ::AWS::Assurance::RejectInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Revokes a permission set assignment.
    cbor_operation revoke_permission_set, "RevokePermissionSet", ::AWS::Assurance::RevokePermissionSetRequest, ::AWS::Assurance::RevokePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Begins a new assessment for a control or framework.
    cbor_operation start_assessment, "StartAssessment", ::AWS::Assurance::StartAssessmentRequest, ::AWS::Assurance::StartAssessmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts preparing an assessment report for a framework in a project. To
    # check progress, call `GetAssessmentReportExport` until the export
    # status is `COMPLETED`. Then call `GetAssessmentReportContent` to get
    # the report.
    #
    # If an export for the same scope is already in progress, this operation
    # returns the identifier of that export instead of starting a new one.
    cbor_operation start_assessment_report_export, "StartAssessmentReportExport", ::AWS::Assurance::StartAssessmentReportExportRequest, ::AWS::Assurance::StartAssessmentReportExportResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a query of the AWS API calls that an artificial intelligence
    # (AI) agent on Amazon Bedrock AgentCore Runtime made. Use the results
    # to audit which resources the agent touched in your account. Returns a
    # query ID. To check the status of the query and get its results, call
    # `GetResourceActivitiesQueryResults`.
    #
    # The agent runtime that you query must be in your AWS account.
    cbor_operation start_resource_activities_query, "StartResourceActivitiesQuery", ::AWS::Assurance::StartResourceActivitiesQueryRequest, ::AWS::Assurance::StartResourceActivitiesQueryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or overwrites tags on a resource.
    cbor_operation tag_resource, "TagResource", ::AWS::Assurance::TagResourceRequest, ::AWS::Assurance::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from a resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::Assurance::UntagResourceRequest, ::AWS::Assurance::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Modifies the content of an existing comment.
    cbor_operation update_comment, "UpdateComment", ::AWS::Assurance::UpdateCommentRequest, ::AWS::Assurance::UpdateCommentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a custom control. Supply only the fields you want to change;
    # the operation leaves omitted fields unchanged.
    cbor_operation update_control, "UpdateControl", ::AWS::Assurance::UpdateControlRequest, ::AWS::Assurance::UpdateControlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a control group.
    cbor_operation update_control_group, "UpdateControlGroup", ::AWS::Assurance::UpdateControlGroupRequest, ::AWS::Assurance::UpdateControlGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a governance environment.
    cbor_operation update_environment, "UpdateEnvironment", ::AWS::Assurance::UpdateEnvironmentRequest, ::AWS::Assurance::UpdateEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates evidence metadata and manages control links (add or remove)
    # and re-analysis without creating a new evidence version.
    cbor_operation update_evidence, "UpdateEvidence", ::AWS::Assurance::UpdateEvidenceRequest, ::AWS::Assurance::UpdateEvidenceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the title or description of a custom framework. You cannot
    # change its name or version. You can update only custom frameworks;
    # managed frameworks are read-only.
    cbor_operation update_framework, "UpdateFramework", ::AWS::Assurance::UpdateFrameworkRequest, ::AWS::Assurance::UpdateFrameworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing permission set. Omitted fields are left unchanged.
    # Returns no content; retrieve the updated attributes with
    # GetPermissionSet.
    cbor_operation update_permission_set, "UpdatePermissionSet", ::AWS::Assurance::UpdatePermissionSetRequest, ::AWS::Assurance::UpdatePermissionSetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing project. Omit any field to leave it unchanged.
    cbor_operation update_project, "UpdateProject", ::AWS::Assurance::UpdateProjectRequest, ::AWS::Assurance::UpdateProjectResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing task.
    cbor_operation update_task, "UpdateTask", ::AWS::Assurance::UpdateTaskRequest, ::AWS::Assurance::UpdateTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def get_chat_messages_pages(input : GetChatMessagesRequest) : ::Iterator(GetChatMessagesResponse)
      Paginators::GetChatMessages.new(self, input)
    end

    define_kwargs_overload(:get_chat_messages_pages, GetChatMessagesRequest, ::Iterator(GetChatMessagesResponse))

    def get_chat_messages_each_item(input : GetChatMessagesRequest) : ::Iterator(ChatMessage)
      get_chat_messages_pages(input).flat_map do |page|
        page.messages || ::Array(ChatMessage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_chat_messages_each_item, GetChatMessagesRequest, ::Iterator(ChatMessage))

    def get_resource_activities_query_results_pages(input : GetResourceActivitiesQueryResultsRequest) : ::Iterator(GetResourceActivitiesQueryResultsResponse)
      Paginators::GetResourceActivitiesQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_resource_activities_query_results_pages, GetResourceActivitiesQueryResultsRequest, ::Iterator(GetResourceActivitiesQueryResultsResponse))

    def get_resource_activities_query_results_each_item(input : GetResourceActivitiesQueryResultsRequest) : ::Iterator(ResourceActivitiesEntry::Type)
      get_resource_activities_query_results_pages(input).flat_map do |page|
        page.entries || ::Array(ResourceActivitiesEntry::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_activities_query_results_each_item, GetResourceActivitiesQueryResultsRequest, ::Iterator(ResourceActivitiesEntry::Type))

    def list_assessment_annotations_pages(input : ListAssessmentAnnotationsRequest) : ::Iterator(ListAssessmentAnnotationsResponse)
      Paginators::ListAssessmentAnnotations.new(self, input)
    end

    define_kwargs_overload(:list_assessment_annotations_pages, ListAssessmentAnnotationsRequest, ::Iterator(ListAssessmentAnnotationsResponse))

    def list_assessment_annotations_each_item(input : ListAssessmentAnnotationsRequest) : ::Iterator(AnnotationSummary)
      list_assessment_annotations_pages(input).flat_map do |page|
        page.annotations || ::Array(AnnotationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_annotations_each_item, ListAssessmentAnnotationsRequest, ::Iterator(AnnotationSummary))

    def list_assessment_journal_records_pages(input : ListAssessmentJournalRecordsRequest) : ::Iterator(ListAssessmentJournalRecordsResponse)
      Paginators::ListAssessmentJournalRecords.new(self, input)
    end

    define_kwargs_overload(:list_assessment_journal_records_pages, ListAssessmentJournalRecordsRequest, ::Iterator(ListAssessmentJournalRecordsResponse))

    def list_assessment_journal_records_each_item(input : ListAssessmentJournalRecordsRequest) : ::Iterator(AssessmentJournalRecord)
      list_assessment_journal_records_pages(input).flat_map do |page|
        page.records || ::Array(AssessmentJournalRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_journal_records_each_item, ListAssessmentJournalRecordsRequest, ::Iterator(AssessmentJournalRecord))

    def list_assessment_outcomes_pages(input : ListAssessmentOutcomesRequest) : ::Iterator(ListAssessmentOutcomesResponse)
      Paginators::ListAssessmentOutcomes.new(self, input)
    end

    define_kwargs_overload(:list_assessment_outcomes_pages, ListAssessmentOutcomesRequest, ::Iterator(ListAssessmentOutcomesResponse))

    def list_assessment_outcomes_each_item(input : ListAssessmentOutcomesRequest) : ::Iterator(AssessmentOutcomeDataPoint)
      list_assessment_outcomes_pages(input).flat_map do |page|
        page.assessment_outcomes || ::Array(AssessmentOutcomeDataPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_outcomes_each_item, ListAssessmentOutcomesRequest, ::Iterator(AssessmentOutcomeDataPoint))

    def list_assessments_pages(input : ListAssessmentsRequest) : ::Iterator(ListAssessmentsResponse)
      Paginators::ListAssessments.new(self, input)
    end

    define_kwargs_overload(:list_assessments_pages, ListAssessmentsRequest, ::Iterator(ListAssessmentsResponse))

    def list_assessments_each_item(input : ListAssessmentsRequest) : ::Iterator(AssessmentSummary)
      list_assessments_pages(input).flat_map do |page|
        page.assessments || ::Array(AssessmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessments_each_item, ListAssessmentsRequest, ::Iterator(AssessmentSummary))

    def list_chat_sessions_pages(input : ListChatSessionsRequest) : ::Iterator(ListChatSessionsResponse)
      Paginators::ListChatSessions.new(self, input)
    end

    define_kwargs_overload(:list_chat_sessions_pages, ListChatSessionsRequest, ::Iterator(ListChatSessionsResponse))

    def list_chat_sessions_each_item(input : ListChatSessionsRequest) : ::Iterator(ChatSessionSummary)
      list_chat_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(ChatSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_chat_sessions_each_item, ListChatSessionsRequest, ::Iterator(ChatSessionSummary))

    def list_comments_pages(input : ListCommentsRequest) : ::Iterator(ListCommentsResponse)
      Paginators::ListComments.new(self, input)
    end

    define_kwargs_overload(:list_comments_pages, ListCommentsRequest, ::Iterator(ListCommentsResponse))

    def list_comments_each_item(input : ListCommentsRequest) : ::Iterator(CommentSummary)
      list_comments_pages(input).flat_map do |page|
        page.comments || ::Array(CommentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_comments_each_item, ListCommentsRequest, ::Iterator(CommentSummary))

    def list_connection_items_pages(input : ListConnectionItemsRequest) : ::Iterator(ListConnectionItemsResponse)
      Paginators::ListConnectionItems.new(self, input)
    end

    define_kwargs_overload(:list_connection_items_pages, ListConnectionItemsRequest, ::Iterator(ListConnectionItemsResponse))

    def list_connection_items_each_item(input : ListConnectionItemsRequest) : ::Iterator(ConnectionItem)
      list_connection_items_pages(input).flat_map do |page|
        page.items || ::Array(ConnectionItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connection_items_each_item, ListConnectionItemsRequest, ::Iterator(ConnectionItem))

    def list_control_groups_pages(input : ListControlGroupsRequest) : ::Iterator(ListControlGroupsResponse)
      Paginators::ListControlGroups.new(self, input)
    end

    define_kwargs_overload(:list_control_groups_pages, ListControlGroupsRequest, ::Iterator(ListControlGroupsResponse))

    def list_control_groups_each_item(input : ListControlGroupsRequest) : ::Iterator(ControlGroupSummary)
      list_control_groups_pages(input).flat_map do |page|
        page.control_groups || ::Array(ControlGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_groups_each_item, ListControlGroupsRequest, ::Iterator(ControlGroupSummary))

    def list_control_resources_pages(input : ListControlResourcesRequest) : ::Iterator(ListControlResourcesResponse)
      Paginators::ListControlResources.new(self, input)
    end

    define_kwargs_overload(:list_control_resources_pages, ListControlResourcesRequest, ::Iterator(ListControlResourcesResponse))

    def list_control_resources_each_item(input : ListControlResourcesRequest) : ::Iterator(DiscoveredResource)
      list_control_resources_pages(input).flat_map do |page|
        page.resources || ::Array(DiscoveredResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_resources_each_item, ListControlResourcesRequest, ::Iterator(DiscoveredResource))

    def list_controls_pages(input : ListControlsRequest) : ::Iterator(ListControlsResponse)
      Paginators::ListControls.new(self, input)
    end

    define_kwargs_overload(:list_controls_pages, ListControlsRequest, ::Iterator(ListControlsResponse))

    def list_controls_each_item(input : ListControlsRequest) : ::Iterator(ControlSummary)
      list_controls_pages(input).flat_map do |page|
        page.controls || ::Array(ControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_controls_each_item, ListControlsRequest, ::Iterator(ControlSummary))

    def list_discovered_resources_pages(input : ListDiscoveredResourcesRequest) : ::Iterator(ListDiscoveredResourcesResponse)
      Paginators::ListDiscoveredResources.new(self, input)
    end

    define_kwargs_overload(:list_discovered_resources_pages, ListDiscoveredResourcesRequest, ::Iterator(ListDiscoveredResourcesResponse))

    def list_discovered_resources_each_item(input : ListDiscoveredResourcesRequest) : ::Iterator(DiscoveredResource)
      list_discovered_resources_pages(input).flat_map do |page|
        page.resource_identifiers || ::Array(DiscoveredResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovered_resources_each_item, ListDiscoveredResourcesRequest, ::Iterator(DiscoveredResource))

    def list_enabled_frameworks_pages(input : ListEnabledFrameworksRequest) : ::Iterator(ListEnabledFrameworksResponse)
      Paginators::ListEnabledFrameworks.new(self, input)
    end

    define_kwargs_overload(:list_enabled_frameworks_pages, ListEnabledFrameworksRequest, ::Iterator(ListEnabledFrameworksResponse))

    def list_enabled_frameworks_each_item(input : ListEnabledFrameworksRequest) : ::Iterator(EnabledFrameworkSummary)
      list_enabled_frameworks_pages(input).flat_map do |page|
        page.enabled_frameworks || ::Array(EnabledFrameworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enabled_frameworks_each_item, ListEnabledFrameworksRequest, ::Iterator(EnabledFrameworkSummary))

    def list_environment_connections_pages(input : ListEnvironmentConnectionsRequest) : ::Iterator(ListEnvironmentConnectionsResponse)
      Paginators::ListEnvironmentConnections.new(self, input)
    end

    define_kwargs_overload(:list_environment_connections_pages, ListEnvironmentConnectionsRequest, ::Iterator(ListEnvironmentConnectionsResponse))

    def list_environment_connections_each_item(input : ListEnvironmentConnectionsRequest) : ::Iterator(EnvironmentConnectionSummary)
      list_environment_connections_pages(input).flat_map do |page|
        page.items || ::Array(EnvironmentConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_connections_each_item, ListEnvironmentConnectionsRequest, ::Iterator(EnvironmentConnectionSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_evidence_pages(input : ListEvidenceRequest) : ::Iterator(ListEvidenceResponse)
      Paginators::ListEvidence.new(self, input)
    end

    define_kwargs_overload(:list_evidence_pages, ListEvidenceRequest, ::Iterator(ListEvidenceResponse))

    def list_evidence_each_item(input : ListEvidenceRequest) : ::Iterator(EvidenceSummary)
      list_evidence_pages(input).flat_map do |page|
        page.evidence || ::Array(EvidenceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evidence_each_item, ListEvidenceRequest, ::Iterator(EvidenceSummary))

    def list_evidence_annotations_pages(input : ListEvidenceAnnotationsRequest) : ::Iterator(ListEvidenceAnnotationsResponse)
      Paginators::ListEvidenceAnnotations.new(self, input)
    end

    define_kwargs_overload(:list_evidence_annotations_pages, ListEvidenceAnnotationsRequest, ::Iterator(ListEvidenceAnnotationsResponse))

    def list_evidence_annotations_each_item(input : ListEvidenceAnnotationsRequest) : ::Iterator(AnnotationSummary)
      list_evidence_annotations_pages(input).flat_map do |page|
        page.annotations || ::Array(AnnotationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evidence_annotations_each_item, ListEvidenceAnnotationsRequest, ::Iterator(AnnotationSummary))

    def list_frameworks_pages(input : ListFrameworksRequest) : ::Iterator(ListFrameworksResponse)
      Paginators::ListFrameworks.new(self, input)
    end

    define_kwargs_overload(:list_frameworks_pages, ListFrameworksRequest, ::Iterator(ListFrameworksResponse))

    def list_frameworks_each_item(input : ListFrameworksRequest) : ::Iterator(FrameworkSummary)
      list_frameworks_pages(input).flat_map do |page|
        page.frameworks || ::Array(FrameworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_frameworks_each_item, ListFrameworksRequest, ::Iterator(FrameworkSummary))

    def list_inbound_invitations_pages(input : ListInboundInvitationsRequest) : ::Iterator(ListInboundInvitationsResponse)
      Paginators::ListInboundInvitations.new(self, input)
    end

    define_kwargs_overload(:list_inbound_invitations_pages, ListInboundInvitationsRequest, ::Iterator(ListInboundInvitationsResponse))

    def list_inbound_invitations_each_item(input : ListInboundInvitationsRequest) : ::Iterator(InboundInvitationSummary)
      list_inbound_invitations_pages(input).flat_map do |page|
        page.invitation_summaries || ::Array(InboundInvitationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inbound_invitations_each_item, ListInboundInvitationsRequest, ::Iterator(InboundInvitationSummary))

    def list_outbound_invitations_pages(input : ListOutboundInvitationsRequest) : ::Iterator(ListOutboundInvitationsResponse)
      Paginators::ListOutboundInvitations.new(self, input)
    end

    define_kwargs_overload(:list_outbound_invitations_pages, ListOutboundInvitationsRequest, ::Iterator(ListOutboundInvitationsResponse))

    def list_outbound_invitations_each_item(input : ListOutboundInvitationsRequest) : ::Iterator(InvitationSummary)
      list_outbound_invitations_pages(input).flat_map do |page|
        page.invitation_summaries || ::Array(InvitationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_outbound_invitations_each_item, ListOutboundInvitationsRequest, ::Iterator(InvitationSummary))

    def list_permission_set_assignments_pages(input : ListPermissionSetAssignmentsRequest) : ::Iterator(ListPermissionSetAssignmentsResponse)
      Paginators::ListPermissionSetAssignments.new(self, input)
    end

    define_kwargs_overload(:list_permission_set_assignments_pages, ListPermissionSetAssignmentsRequest, ::Iterator(ListPermissionSetAssignmentsResponse))

    def list_permission_set_assignments_each_item(input : ListPermissionSetAssignmentsRequest) : ::Iterator(PermissionSetAssignment)
      list_permission_set_assignments_pages(input).flat_map do |page|
        page.assignments || ::Array(PermissionSetAssignment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_set_assignments_each_item, ListPermissionSetAssignmentsRequest, ::Iterator(PermissionSetAssignment))

    def list_permission_sets_pages(input : ListPermissionSetsRequest) : ::Iterator(ListPermissionSetsResponse)
      Paginators::ListPermissionSets.new(self, input)
    end

    define_kwargs_overload(:list_permission_sets_pages, ListPermissionSetsRequest, ::Iterator(ListPermissionSetsResponse))

    def list_permission_sets_each_item(input : ListPermissionSetsRequest) : ::Iterator(PermissionSetSummary)
      list_permission_sets_pages(input).flat_map do |page|
        page.permission_sets || ::Array(PermissionSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_sets_each_item, ListPermissionSetsRequest, ::Iterator(PermissionSetSummary))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.projects || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_task_history_pages(input : ListTaskHistoryRequest) : ::Iterator(ListTaskHistoryResponse)
      Paginators::ListTaskHistory.new(self, input)
    end

    define_kwargs_overload(:list_task_history_pages, ListTaskHistoryRequest, ::Iterator(ListTaskHistoryResponse))

    def list_task_history_each_item(input : ListTaskHistoryRequest) : ::Iterator(TaskHistoryEntry)
      list_task_history_pages(input).flat_map do |page|
        page.history || ::Array(TaskHistoryEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_history_each_item, ListTaskHistoryRequest, ::Iterator(TaskHistoryEntry))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskSummary)
      list_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskSummary))
    OPERATIONS = {
      {name: :accept_invitation, input: AcceptInvitationRequest, output: AcceptInvitationResponse, kind: :request},
      {name: :assign_permission_set, input: AssignPermissionSetRequest, output: AssignPermissionSetResponse, kind: :request},
      {name: :batch_get_comment, input: BatchGetCommentRequest, output: BatchGetCommentResponse, kind: :request},
      {name: :batch_get_control, input: BatchGetControlRequest, output: BatchGetControlResponse, kind: :request},
      {name: :batch_get_task, input: BatchGetTaskRequest, output: BatchGetTaskResponse, kind: :request},
      {name: :create_comment, input: CreateCommentRequest, output: CreateCommentResponse, kind: :request},
      {name: :create_control, input: CreateControlRequest, output: CreateControlResponse, kind: :request},
      {name: :create_control_group, input: CreateControlGroupRequest, output: CreateControlGroupResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :create_environment_connection, input: CreateEnvironmentConnectionRequest, output: CreateEnvironmentConnectionResponse, kind: :request},
      {name: :create_framework, input: CreateFrameworkRequest, output: CreateFrameworkResponse, kind: :request},
      {name: :create_invitation, input: CreateInvitationRequest, output: CreateInvitationResponse, kind: :request},
      {name: :create_permission_set, input: CreatePermissionSetRequest, output: CreatePermissionSetResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :delete_comment, input: DeleteCommentRequest, output: DeleteCommentResponse, kind: :request},
      {name: :delete_control, input: DeleteControlRequest, output: DeleteControlResponse, kind: :request},
      {name: :delete_control_group, input: DeleteControlGroupRequest, output: DeleteControlGroupResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :delete_environment_connection, input: DeleteEnvironmentConnectionRequest, output: DeleteEnvironmentConnectionResponse, kind: :request},
      {name: :delete_evidence, input: DeleteEvidenceRequest, output: DeleteEvidenceResponse, kind: :request},
      {name: :delete_framework, input: DeleteFrameworkRequest, output: DeleteFrameworkResponse, kind: :request},
      {name: :delete_invitation, input: DeleteInvitationRequest, output: DeleteInvitationResponse, kind: :request},
      {name: :delete_permission_set, input: DeletePermissionSetRequest, output: DeletePermissionSetResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :deregister_organization_delegated_admin, input: DeregisterOrganizationDelegatedAdminRequest, output: DeregisterOrganizationDelegatedAdminResponse, kind: :request},
      {name: :disable_framework, input: DisableFrameworkRequest, output: DisableFrameworkResponse, kind: :request},
      {name: :enable_framework, input: EnableFrameworkRequest, output: EnableFrameworkResponse, kind: :request},
      {name: :get_annotation, input: GetAnnotationRequest, output: GetAnnotationResponse, kind: :request},
      {name: :get_assessment, input: GetAssessmentRequest, output: GetAssessmentResponse, kind: :request},
      {name: :get_assessment_report_content, input: GetAssessmentReportContentRequest, output: GetAssessmentReportContentResponse, kind: :request},
      {name: :get_assessment_report_export, input: GetAssessmentReportExportRequest, output: GetAssessmentReportExportResponse, kind: :request},
      {name: :get_chat_messages, input: GetChatMessagesRequest, output: GetChatMessagesResponse, kind: :request},
      {name: :get_comment, input: GetCommentRequest, output: GetCommentResponse, kind: :request},
      {name: :get_control, input: GetControlRequest, output: GetControlResponse, kind: :request},
      {name: :get_control_group, input: GetControlGroupRequest, output: GetControlGroupResponse, kind: :request},
      {name: :get_control_status, input: GetControlStatusRequest, output: GetControlStatusResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :get_evidence, input: GetEvidenceRequest, output: GetEvidenceResponse, kind: :request},
      {name: :get_evidence_content, input: GetEvidenceContentRequest, output: GetEvidenceContentResponse, kind: :request},
      {name: :get_framework, input: GetFrameworkRequest, output: GetFrameworkResponse, kind: :request},
      {name: :get_invitation, input: GetInvitationRequest, output: GetInvitationResponse, kind: :request},
      {name: :get_permission_set, input: GetPermissionSetRequest, output: GetPermissionSetResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :get_resource_activities_query_results, input: GetResourceActivitiesQueryResultsRequest, output: GetResourceActivitiesQueryResultsResponse, kind: :request},
      {name: :get_task, input: GetTaskRequest, output: GetTaskResponse, kind: :request},
      {name: :list_assessment_annotations, input: ListAssessmentAnnotationsRequest, output: ListAssessmentAnnotationsResponse, kind: :request},
      {name: :list_assessment_journal_records, input: ListAssessmentJournalRecordsRequest, output: ListAssessmentJournalRecordsResponse, kind: :request},
      {name: :list_assessment_outcomes, input: ListAssessmentOutcomesRequest, output: ListAssessmentOutcomesResponse, kind: :request},
      {name: :list_assessments, input: ListAssessmentsRequest, output: ListAssessmentsResponse, kind: :request},
      {name: :list_chat_sessions, input: ListChatSessionsRequest, output: ListChatSessionsResponse, kind: :request},
      {name: :list_comments, input: ListCommentsRequest, output: ListCommentsResponse, kind: :request},
      {name: :list_connection_items, input: ListConnectionItemsRequest, output: ListConnectionItemsResponse, kind: :request},
      {name: :list_control_groups, input: ListControlGroupsRequest, output: ListControlGroupsResponse, kind: :request},
      {name: :list_control_resources, input: ListControlResourcesRequest, output: ListControlResourcesResponse, kind: :request},
      {name: :list_controls, input: ListControlsRequest, output: ListControlsResponse, kind: :request},
      {name: :list_discovered_resources, input: ListDiscoveredResourcesRequest, output: ListDiscoveredResourcesResponse, kind: :request},
      {name: :list_enabled_frameworks, input: ListEnabledFrameworksRequest, output: ListEnabledFrameworksResponse, kind: :request},
      {name: :list_environment_connections, input: ListEnvironmentConnectionsRequest, output: ListEnvironmentConnectionsResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_evidence, input: ListEvidenceRequest, output: ListEvidenceResponse, kind: :request},
      {name: :list_evidence_annotations, input: ListEvidenceAnnotationsRequest, output: ListEvidenceAnnotationsResponse, kind: :request},
      {name: :list_frameworks, input: ListFrameworksRequest, output: ListFrameworksResponse, kind: :request},
      {name: :list_inbound_invitations, input: ListInboundInvitationsRequest, output: ListInboundInvitationsResponse, kind: :request},
      {name: :list_outbound_invitations, input: ListOutboundInvitationsRequest, output: ListOutboundInvitationsResponse, kind: :request},
      {name: :list_permission_set_assignments, input: ListPermissionSetAssignmentsRequest, output: ListPermissionSetAssignmentsResponse, kind: :request},
      {name: :list_permission_sets, input: ListPermissionSetsRequest, output: ListPermissionSetsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_task_history, input: ListTaskHistoryRequest, output: ListTaskHistoryResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :publish_framework, input: PublishFrameworkRequest, output: PublishFrameworkResponse, kind: :request},
      {name: :put_control_status_override, input: PutControlStatusOverrideRequest, output: PutControlStatusOverrideResponse, kind: :request},
      {name: :put_evidence, input: PutEvidenceRequest, output: PutEvidenceResponse, kind: :request},
      {name: :register_organization_delegated_admin, input: RegisterOrganizationDelegatedAdminRequest, output: RegisterOrganizationDelegatedAdminResponse, kind: :request},
      {name: :reject_invitation, input: RejectInvitationRequest, output: RejectInvitationResponse, kind: :request},
      {name: :revoke_permission_set, input: RevokePermissionSetRequest, output: RevokePermissionSetResponse, kind: :request},
      {name: :start_assessment, input: StartAssessmentRequest, output: StartAssessmentResponse, kind: :request},
      {name: :start_assessment_report_export, input: StartAssessmentReportExportRequest, output: StartAssessmentReportExportResponse, kind: :request},
      {name: :start_resource_activities_query, input: StartResourceActivitiesQueryRequest, output: StartResourceActivitiesQueryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_comment, input: UpdateCommentRequest, output: UpdateCommentResponse, kind: :request},
      {name: :update_control, input: UpdateControlRequest, output: UpdateControlResponse, kind: :request},
      {name: :update_control_group, input: UpdateControlGroupRequest, output: UpdateControlGroupResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :update_evidence, input: UpdateEvidenceRequest, output: UpdateEvidenceResponse, kind: :request},
      {name: :update_framework, input: UpdateFrameworkRequest, output: UpdateFrameworkResponse, kind: :request},
      {name: :update_permission_set, input: UpdatePermissionSetRequest, output: UpdatePermissionSetResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_task, input: UpdateTaskRequest, output: UpdateTaskResponse, kind: :request},
    }
  end
end
