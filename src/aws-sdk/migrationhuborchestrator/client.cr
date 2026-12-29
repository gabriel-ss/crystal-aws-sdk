require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MigrationHubOrchestrator
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("migrationhub-orchestrator", config, sdk_id: "MigrationHubOrchestrator")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE     = ::Set(::String){"ValidationException"}
    private RETRYABLE_ERRORS_TAGRESOURCE             = ::Set(::String){"ValidationException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE           = ::Set(::String){"ValidationException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOW          = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_GETWORKFLOW             = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOW          = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOW          = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWS           = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_STARTWORKFLOW           = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_STOPWORKFLOW            = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_CREATETEMPLATE          = ::Set(::String){"AccessDeniedException", "ConflictException", "ValidationException"}
    private RETRYABLE_ERRORS_GETTEMPLATE             = ::Set(::String){"AccessDeniedException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATE          = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_DELETETEMPLATE          = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTTEMPLATES           = ::Set(::String){"AccessDeniedException"}
    private RETRYABLE_ERRORS_LISTPLUGINS             = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_GETTEMPLATESTEP         = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTTEMPLATESTEPS       = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_GETTEMPLATESTEPGROUP    = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTTEMPLATESTEPGROUPS  = ::Set(::String){"AccessDeniedException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOWSTEP      = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_GETWORKFLOWSTEP         = ::Set(::String){"AccessDeniedException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOWSTEP      = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOWSTEP      = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWSTEPS       = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_RETRYWORKFLOWSTEP       = ::Set(::String){"AccessDeniedException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOWSTEPGROUP = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_GETWORKFLOWSTEPGROUP    = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOWSTEPGROUP = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOWSTEPGROUP = ::Set(::String){"AccessDeniedException", "ValidationException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWSTEPGROUPS  = ::Set(::String){"AccessDeniedException", "ValidationException"}
    # List the tags added to a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MigrationHubOrchestrator::ListTagsForResourceRequest, ::AWS::MigrationHubOrchestrator::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Tag a resource by specifying its Amazon Resource Name (ARN).
    rest_operation tag_resource, "TagResource", ::AWS::MigrationHubOrchestrator::TagResourceRequest, ::AWS::MigrationHubOrchestrator::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Deletes the tags for a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::MigrationHubOrchestrator::UntagResourceRequest, ::AWS::MigrationHubOrchestrator::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Create a workflow to orchestrate your migrations.
    rest_operation create_workflow, "CreateWorkflow", ::AWS::MigrationHubOrchestrator::CreateMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::CreateMigrationWorkflowResponse, "POST", "/migrationworkflow/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOW}

    # Get migration workflow.
    rest_operation get_workflow, "GetWorkflow", ::AWS::MigrationHubOrchestrator::GetMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::GetMigrationWorkflowResponse, "GET", "/migrationworkflow/{id}", path_shape: "GetMigrationWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOW}

    # Update a migration workflow.
    rest_operation update_workflow, "UpdateWorkflow", ::AWS::MigrationHubOrchestrator::UpdateMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::UpdateMigrationWorkflowResponse, "POST", "/migrationworkflow/{id}", path_shape: "UpdateMigrationWorkflowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOW}

    # Delete a migration workflow. You must pause a running workflow in
    # Migration Hub Orchestrator console to delete it.
    rest_operation delete_workflow, "DeleteWorkflow", ::AWS::MigrationHubOrchestrator::DeleteMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::DeleteMigrationWorkflowResponse, "DELETE", "/migrationworkflow/{id}", path_shape: "DeleteMigrationWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOW}

    # List the migration workflows.
    rest_operation list_workflows, "ListWorkflows", ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowsRequest, ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowsResponse, "GET", "/migrationworkflows",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWS}

    # Start a migration workflow.
    rest_operation start_workflow, "StartWorkflow", ::AWS::MigrationHubOrchestrator::StartMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::StartMigrationWorkflowResponse, "POST", "/migrationworkflow/{id}/start", path_shape: "StartMigrationWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTWORKFLOW}

    # Stop an ongoing migration workflow.
    rest_operation stop_workflow, "StopWorkflow", ::AWS::MigrationHubOrchestrator::StopMigrationWorkflowRequest, ::AWS::MigrationHubOrchestrator::StopMigrationWorkflowResponse, "POST", "/migrationworkflow/{id}/stop", path_shape: "StopMigrationWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPWORKFLOW}

    # Creates a migration workflow template.
    rest_operation create_template, "CreateTemplate", ::AWS::MigrationHubOrchestrator::CreateTemplateRequest, ::AWS::MigrationHubOrchestrator::CreateTemplateResponse, "POST", "/template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATE},
      idempotency_token: true

    # Get the template you want to use for creating a migration workflow.
    rest_operation get_template, "GetTemplate", ::AWS::MigrationHubOrchestrator::GetMigrationWorkflowTemplateRequest, ::AWS::MigrationHubOrchestrator::GetMigrationWorkflowTemplateResponse, "GET", "/migrationworkflowtemplate/{id}", path_shape: "GetMigrationWorkflowTemplateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATE}

    # Updates a migration workflow template.
    rest_operation update_template, "UpdateTemplate", ::AWS::MigrationHubOrchestrator::UpdateTemplateRequest, ::AWS::MigrationHubOrchestrator::UpdateTemplateResponse, "POST", "/template/{id}", path_shape: "UpdateTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATE},
      idempotency_token: true

    # Deletes a migration workflow template.
    rest_operation delete_template, "DeleteTemplate", ::AWS::MigrationHubOrchestrator::DeleteTemplateRequest, ::AWS::MigrationHubOrchestrator::DeleteTemplateResponse, "DELETE", "/template/{id}", path_shape: "DeleteTemplateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATE}

    # List the templates available in Migration Hub Orchestrator to create a
    # migration workflow.
    rest_operation list_templates, "ListTemplates", ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesRequest, ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesResponse, "GET", "/migrationworkflowtemplates",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATES}

    # List AWS Migration Hub Orchestrator plugins.
    rest_operation list_plugins, "ListPlugins", ::AWS::MigrationHubOrchestrator::ListPluginsRequest, ::AWS::MigrationHubOrchestrator::ListPluginsResponse, "GET", "/plugins",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPLUGINS}

    # Get a specific step in a template.
    rest_operation get_template_step, "GetTemplateStep", ::AWS::MigrationHubOrchestrator::GetTemplateStepRequest, ::AWS::MigrationHubOrchestrator::GetTemplateStepResponse, "GET", "/templatestep/{id}", path_shape: "GetTemplateStepRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATESTEP}

    # List the steps in a template.
    rest_operation list_template_steps, "ListTemplateSteps", ::AWS::MigrationHubOrchestrator::ListTemplateStepsRequest, ::AWS::MigrationHubOrchestrator::ListTemplateStepsResponse, "GET", "/templatesteps",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATESTEPS}

    # Get a step group in a template.
    rest_operation get_template_step_group, "GetTemplateStepGroup", ::AWS::MigrationHubOrchestrator::GetTemplateStepGroupRequest, ::AWS::MigrationHubOrchestrator::GetTemplateStepGroupResponse, "GET", "/templates/{templateId}/stepgroups/{id}", path_shape: "GetTemplateStepGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATESTEPGROUP}

    # List the step groups in a template.
    rest_operation list_template_step_groups, "ListTemplateStepGroups", ::AWS::MigrationHubOrchestrator::ListTemplateStepGroupsRequest, ::AWS::MigrationHubOrchestrator::ListTemplateStepGroupsResponse, "GET", "/templatestepgroups/{templateId}", path_shape: "ListTemplateStepGroupsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATESTEPGROUPS}

    # Create a step in the migration workflow.
    rest_operation create_workflow_step, "CreateWorkflowStep", ::AWS::MigrationHubOrchestrator::CreateWorkflowStepRequest, ::AWS::MigrationHubOrchestrator::CreateWorkflowStepResponse, "POST", "/workflowstep",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOWSTEP}

    # Get a step in the migration workflow.
    rest_operation get_workflow_step, "GetWorkflowStep", ::AWS::MigrationHubOrchestrator::GetWorkflowStepRequest, ::AWS::MigrationHubOrchestrator::GetWorkflowStepResponse, "GET", "/workflowstep/{id}", path_shape: "GetWorkflowStepRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWSTEP}

    # Update a step in a migration workflow.
    rest_operation update_workflow_step, "UpdateWorkflowStep", ::AWS::MigrationHubOrchestrator::UpdateWorkflowStepRequest, ::AWS::MigrationHubOrchestrator::UpdateWorkflowStepResponse, "POST", "/workflowstep/{id}", path_shape: "UpdateWorkflowStepRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOWSTEP}

    # Delete a step in a migration workflow. Pause the workflow to delete a
    # running step.
    rest_operation delete_workflow_step, "DeleteWorkflowStep", ::AWS::MigrationHubOrchestrator::DeleteWorkflowStepRequest, ::AWS::MigrationHubOrchestrator::DeleteWorkflowStepResponse, "DELETE", "/workflowstep/{id}", path_shape: "DeleteWorkflowStepRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOWSTEP}

    # List the steps in a workflow.
    rest_operation list_workflow_steps, "ListWorkflowSteps", ::AWS::MigrationHubOrchestrator::ListWorkflowStepsRequest, ::AWS::MigrationHubOrchestrator::ListWorkflowStepsResponse, "GET", "/workflow/{workflowId}/workflowstepgroups/{stepGroupId}/workflowsteps", path_shape: "ListWorkflowStepsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWSTEPS}

    # Retry a failed step in a migration workflow.
    rest_operation retry_workflow_step, "RetryWorkflowStep", ::AWS::MigrationHubOrchestrator::RetryWorkflowStepRequest, ::AWS::MigrationHubOrchestrator::RetryWorkflowStepResponse, "POST", "/retryworkflowstep/{id}", path_shape: "RetryWorkflowStepRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RETRYWORKFLOWSTEP}

    # Create a step group in a migration workflow.
    rest_operation create_workflow_step_group, "CreateWorkflowStepGroup", ::AWS::MigrationHubOrchestrator::CreateWorkflowStepGroupRequest, ::AWS::MigrationHubOrchestrator::CreateWorkflowStepGroupResponse, "POST", "/workflowstepgroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOWSTEPGROUP}

    # Get the step group of a migration workflow.
    rest_operation get_workflow_step_group, "GetWorkflowStepGroup", ::AWS::MigrationHubOrchestrator::GetWorkflowStepGroupRequest, ::AWS::MigrationHubOrchestrator::GetWorkflowStepGroupResponse, "GET", "/workflowstepgroup/{id}", path_shape: "GetWorkflowStepGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWSTEPGROUP}

    # Update the step group in a migration workflow.
    rest_operation update_workflow_step_group, "UpdateWorkflowStepGroup", ::AWS::MigrationHubOrchestrator::UpdateWorkflowStepGroupRequest, ::AWS::MigrationHubOrchestrator::UpdateWorkflowStepGroupResponse, "POST", "/workflowstepgroup/{id}", path_shape: "UpdateWorkflowStepGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOWSTEPGROUP}

    # Delete a step group in a migration workflow.
    rest_operation delete_workflow_step_group, "DeleteWorkflowStepGroup", ::AWS::MigrationHubOrchestrator::DeleteWorkflowStepGroupRequest, ::AWS::MigrationHubOrchestrator::DeleteWorkflowStepGroupResponse, "DELETE", "/workflowstepgroup/{id}", path_shape: "DeleteWorkflowStepGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOWSTEPGROUP}

    # List the step groups in a migration workflow.
    rest_operation list_workflow_step_groups, "ListWorkflowStepGroups", ::AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsRequest, ::AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsResponse, "GET", "/workflowstepgroups",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWSTEPGROUPS}

    def list_workflows_pages(input : ListMigrationWorkflowsRequest) : ::Iterator(ListMigrationWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListMigrationWorkflowsRequest, ::Iterator(ListMigrationWorkflowsResponse))

    def list_workflows_each_item(input : ListMigrationWorkflowsRequest) : ::Iterator(MigrationWorkflowSummary)
      list_workflows_pages(input).flat_map do |page|
        page.migration_workflow_summary || ::Array(MigrationWorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListMigrationWorkflowsRequest, ::Iterator(MigrationWorkflowSummary))

    def list_templates_pages(input : ListMigrationWorkflowTemplatesRequest) : ::Iterator(ListMigrationWorkflowTemplatesResponse)
      Paginators::ListTemplates.new(self, input)
    end

    define_kwargs_overload(:list_templates_pages, ListMigrationWorkflowTemplatesRequest, ::Iterator(ListMigrationWorkflowTemplatesResponse))

    def list_templates_each_item(input : ListMigrationWorkflowTemplatesRequest) : ::Iterator(TemplateSummary)
      list_templates_pages(input).flat_map do |page|
        page.template_summary || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_templates_each_item, ListMigrationWorkflowTemplatesRequest, ::Iterator(TemplateSummary))

    def list_plugins_pages(input : ListPluginsRequest) : ::Iterator(ListPluginsResponse)
      Paginators::ListPlugins.new(self, input)
    end

    define_kwargs_overload(:list_plugins_pages, ListPluginsRequest, ::Iterator(ListPluginsResponse))

    def list_plugins_each_item(input : ListPluginsRequest) : ::Iterator(PluginSummary)
      list_plugins_pages(input).flat_map do |page|
        page.plugins || ::Array(PluginSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plugins_each_item, ListPluginsRequest, ::Iterator(PluginSummary))

    def list_template_steps_pages(input : ListTemplateStepsRequest) : ::Iterator(ListTemplateStepsResponse)
      Paginators::ListTemplateSteps.new(self, input)
    end

    define_kwargs_overload(:list_template_steps_pages, ListTemplateStepsRequest, ::Iterator(ListTemplateStepsResponse))

    def list_template_steps_each_item(input : ListTemplateStepsRequest) : ::Iterator(TemplateStepSummary)
      list_template_steps_pages(input).flat_map do |page|
        page.template_step_summary_list || ::Array(TemplateStepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_steps_each_item, ListTemplateStepsRequest, ::Iterator(TemplateStepSummary))

    def list_template_step_groups_pages(input : ListTemplateStepGroupsRequest) : ::Iterator(ListTemplateStepGroupsResponse)
      Paginators::ListTemplateStepGroups.new(self, input)
    end

    define_kwargs_overload(:list_template_step_groups_pages, ListTemplateStepGroupsRequest, ::Iterator(ListTemplateStepGroupsResponse))

    def list_template_step_groups_each_item(input : ListTemplateStepGroupsRequest) : ::Iterator(TemplateStepGroupSummary)
      list_template_step_groups_pages(input).flat_map do |page|
        page.template_step_group_summary || ::Array(TemplateStepGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_step_groups_each_item, ListTemplateStepGroupsRequest, ::Iterator(TemplateStepGroupSummary))

    def list_workflow_steps_pages(input : ListWorkflowStepsRequest) : ::Iterator(ListWorkflowStepsResponse)
      Paginators::ListWorkflowSteps.new(self, input)
    end

    define_kwargs_overload(:list_workflow_steps_pages, ListWorkflowStepsRequest, ::Iterator(ListWorkflowStepsResponse))

    def list_workflow_steps_each_item(input : ListWorkflowStepsRequest) : ::Iterator(WorkflowStepSummary)
      list_workflow_steps_pages(input).flat_map do |page|
        page.workflow_steps_summary || ::Array(WorkflowStepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_steps_each_item, ListWorkflowStepsRequest, ::Iterator(WorkflowStepSummary))

    def list_workflow_step_groups_pages(input : ListWorkflowStepGroupsRequest) : ::Iterator(ListWorkflowStepGroupsResponse)
      Paginators::ListWorkflowStepGroups.new(self, input)
    end

    define_kwargs_overload(:list_workflow_step_groups_pages, ListWorkflowStepGroupsRequest, ::Iterator(ListWorkflowStepGroupsResponse))

    def list_workflow_step_groups_each_item(input : ListWorkflowStepGroupsRequest) : ::Iterator(WorkflowStepGroupSummary)
      list_workflow_step_groups_pages(input).flat_map do |page|
        page.workflow_step_groups_summary || ::Array(WorkflowStepGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_step_groups_each_item, ListWorkflowStepGroupsRequest, ::Iterator(WorkflowStepGroupSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_workflow, input: CreateMigrationWorkflowRequest, output: CreateMigrationWorkflowResponse, kind: :request},
      {name: :get_workflow, input: GetMigrationWorkflowRequest, output: GetMigrationWorkflowResponse, kind: :request},
      {name: :update_workflow, input: UpdateMigrationWorkflowRequest, output: UpdateMigrationWorkflowResponse, kind: :request},
      {name: :delete_workflow, input: DeleteMigrationWorkflowRequest, output: DeleteMigrationWorkflowResponse, kind: :request},
      {name: :list_workflows, input: ListMigrationWorkflowsRequest, output: ListMigrationWorkflowsResponse, kind: :request},
      {name: :start_workflow, input: StartMigrationWorkflowRequest, output: StartMigrationWorkflowResponse, kind: :request},
      {name: :stop_workflow, input: StopMigrationWorkflowRequest, output: StopMigrationWorkflowResponse, kind: :request},
      {name: :create_template, input: CreateTemplateRequest, output: CreateTemplateResponse, kind: :request},
      {name: :get_template, input: GetMigrationWorkflowTemplateRequest, output: GetMigrationWorkflowTemplateResponse, kind: :request},
      {name: :update_template, input: UpdateTemplateRequest, output: UpdateTemplateResponse, kind: :request},
      {name: :delete_template, input: DeleteTemplateRequest, output: DeleteTemplateResponse, kind: :request},
      {name: :list_templates, input: ListMigrationWorkflowTemplatesRequest, output: ListMigrationWorkflowTemplatesResponse, kind: :request},
      {name: :list_plugins, input: ListPluginsRequest, output: ListPluginsResponse, kind: :request},
      {name: :get_template_step, input: GetTemplateStepRequest, output: GetTemplateStepResponse, kind: :request},
      {name: :list_template_steps, input: ListTemplateStepsRequest, output: ListTemplateStepsResponse, kind: :request},
      {name: :get_template_step_group, input: GetTemplateStepGroupRequest, output: GetTemplateStepGroupResponse, kind: :request},
      {name: :list_template_step_groups, input: ListTemplateStepGroupsRequest, output: ListTemplateStepGroupsResponse, kind: :request},
      {name: :create_workflow_step, input: CreateWorkflowStepRequest, output: CreateWorkflowStepResponse, kind: :request},
      {name: :get_workflow_step, input: GetWorkflowStepRequest, output: GetWorkflowStepResponse, kind: :request},
      {name: :update_workflow_step, input: UpdateWorkflowStepRequest, output: UpdateWorkflowStepResponse, kind: :request},
      {name: :delete_workflow_step, input: DeleteWorkflowStepRequest, output: DeleteWorkflowStepResponse, kind: :request},
      {name: :list_workflow_steps, input: ListWorkflowStepsRequest, output: ListWorkflowStepsResponse, kind: :request},
      {name: :retry_workflow_step, input: RetryWorkflowStepRequest, output: RetryWorkflowStepResponse, kind: :request},
      {name: :create_workflow_step_group, input: CreateWorkflowStepGroupRequest, output: CreateWorkflowStepGroupResponse, kind: :request},
      {name: :get_workflow_step_group, input: GetWorkflowStepGroupRequest, output: GetWorkflowStepGroupResponse, kind: :request},
      {name: :update_workflow_step_group, input: UpdateWorkflowStepGroupRequest, output: UpdateWorkflowStepGroupResponse, kind: :request},
      {name: :delete_workflow_step_group, input: DeleteWorkflowStepGroupRequest, output: DeleteWorkflowStepGroupResponse, kind: :request},
      {name: :list_workflow_step_groups, input: ListWorkflowStepGroupsRequest, output: ListWorkflowStepGroupsResponse, kind: :request},
    }
  end
end
