require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::FIS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("fis", config, sdk_id: "fis")
    end

    # Creates an experiment template.
    #
    # An experiment template includes the following components:
    #
    # - **Targets**: A target can be a specific resource in your Amazon Web
    #   Services environment, or one or more resources that match criteria
    #   that you specify, for example, resources that have specific tags.
    # - **Actions**: The actions to carry out on the target. You can specify
    #   multiple actions, the duration of each action, and when to start
    #   each action during an experiment.
    # - **Stop conditions**: If a stop condition is triggered while an
    #   experiment is running, the experiment is automatically stopped. You
    #   can define a stop condition as a CloudWatch alarm.
    #
    # For more information, see [experiment
    # templates](https://docs.aws.amazon.com/fis/latest/userguide/experiment-templates.html)
    # in the *Fault Injection Service User Guide*.
    rest_operation create_experiment_template, "CreateExperimentTemplate", ::AWS::FIS::CreateExperimentTemplateRequest, ::AWS::FIS::CreateExperimentTemplateResponse, "POST", "/experimentTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Creates a target account configuration for the experiment template. A
    # target account configuration is required when `accountTargeting` of
    # `experimentOptions` is set to `multi-account`. For more information,
    # see [experiment
    # options](https://docs.aws.amazon.com/fis/latest/userguide/experiment-options.html)
    # in the *Fault Injection Service User Guide*.
    rest_operation create_target_account_configuration, "CreateTargetAccountConfiguration", ::AWS::FIS::CreateTargetAccountConfigurationRequest, ::AWS::FIS::CreateTargetAccountConfigurationResponse, "POST", "/experimentTemplates/{experimentTemplateId}/targetAccountConfigurations/{accountId}", path_shape: "CreateTargetAccountConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes the specified experiment template.
    rest_operation delete_experiment_template, "DeleteExperimentTemplate", ::AWS::FIS::DeleteExperimentTemplateRequest, ::AWS::FIS::DeleteExperimentTemplateResponse, "DELETE", "/experimentTemplates/{id}", path_shape: "DeleteExperimentTemplateRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Deletes the specified target account configuration of the experiment
    # template.
    rest_operation delete_target_account_configuration, "DeleteTargetAccountConfiguration", ::AWS::FIS::DeleteTargetAccountConfigurationRequest, ::AWS::FIS::DeleteTargetAccountConfigurationResponse, "DELETE", "/experimentTemplates/{experimentTemplateId}/targetAccountConfigurations/{accountId}", path_shape: "DeleteTargetAccountConfigurationRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified FIS action.
    rest_operation get_action, "GetAction", ::AWS::FIS::GetActionRequest, ::AWS::FIS::GetActionResponse, "GET", "/actions/{id}", path_shape: "GetActionRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified experiment.
    rest_operation get_experiment, "GetExperiment", ::AWS::FIS::GetExperimentRequest, ::AWS::FIS::GetExperimentResponse, "GET", "/experiments/{id}", path_shape: "GetExperimentRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified target account configuration of
    # the experiment.
    rest_operation get_experiment_target_account_configuration, "GetExperimentTargetAccountConfiguration", ::AWS::FIS::GetExperimentTargetAccountConfigurationRequest, ::AWS::FIS::GetExperimentTargetAccountConfigurationResponse, "GET", "/experiments/{experimentId}/targetAccountConfigurations/{accountId}", path_shape: "GetExperimentTargetAccountConfigurationRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified experiment template.
    rest_operation get_experiment_template, "GetExperimentTemplate", ::AWS::FIS::GetExperimentTemplateRequest, ::AWS::FIS::GetExperimentTemplateResponse, "GET", "/experimentTemplates/{id}", path_shape: "GetExperimentTemplateRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified safety lever.
    rest_operation get_safety_lever, "GetSafetyLever", ::AWS::FIS::GetSafetyLeverRequest, ::AWS::FIS::GetSafetyLeverResponse, "GET", "/safetyLevers/{id}", path_shape: "GetSafetyLeverRequest",
      errors: [ResourceNotFoundException]

    # Gets information about the specified target account configuration of
    # the experiment template.
    rest_operation get_target_account_configuration, "GetTargetAccountConfiguration", ::AWS::FIS::GetTargetAccountConfigurationRequest, ::AWS::FIS::GetTargetAccountConfigurationResponse, "GET", "/experimentTemplates/{experimentTemplateId}/targetAccountConfigurations/{accountId}", path_shape: "GetTargetAccountConfigurationRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Gets information about the specified resource type.
    rest_operation get_target_resource_type, "GetTargetResourceType", ::AWS::FIS::GetTargetResourceTypeRequest, ::AWS::FIS::GetTargetResourceTypeResponse, "GET", "/targetResourceTypes/{resourceType}", path_shape: "GetTargetResourceTypeRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists the available FIS actions.
    rest_operation list_actions, "ListActions", ::AWS::FIS::ListActionsRequest, ::AWS::FIS::ListActionsResponse, "GET", "/actions",
      errors: [ValidationException]

    # Lists the resolved targets information of the specified experiment.
    rest_operation list_experiment_resolved_targets, "ListExperimentResolvedTargets", ::AWS::FIS::ListExperimentResolvedTargetsRequest, ::AWS::FIS::ListExperimentResolvedTargetsResponse, "GET", "/experiments/{experimentId}/resolvedTargets", path_shape: "ListExperimentResolvedTargetsRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists your experiments.
    rest_operation list_experiments, "ListExperiments", ::AWS::FIS::ListExperimentsRequest, ::AWS::FIS::ListExperimentsResponse, "GET", "/experiments",
      errors: [ValidationException]

    # Lists the target account configurations of the specified experiment.
    rest_operation list_experiment_target_account_configurations, "ListExperimentTargetAccountConfigurations", ::AWS::FIS::ListExperimentTargetAccountConfigurationsRequest, ::AWS::FIS::ListExperimentTargetAccountConfigurationsResponse, "GET", "/experiments/{experimentId}/targetAccountConfigurations", path_shape: "ListExperimentTargetAccountConfigurationsRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists your experiment templates.
    rest_operation list_experiment_templates, "ListExperimentTemplates", ::AWS::FIS::ListExperimentTemplatesRequest, ::AWS::FIS::ListExperimentTemplatesResponse, "GET", "/experimentTemplates",
      errors: [ValidationException]

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::FIS::ListTagsForResourceRequest, ::AWS::FIS::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest"

    # Lists the target account configurations of the specified experiment
    # template.
    rest_operation list_target_account_configurations, "ListTargetAccountConfigurations", ::AWS::FIS::ListTargetAccountConfigurationsRequest, ::AWS::FIS::ListTargetAccountConfigurationsResponse, "GET", "/experimentTemplates/{experimentTemplateId}/targetAccountConfigurations", path_shape: "ListTargetAccountConfigurationsRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists the target resource types.
    rest_operation list_target_resource_types, "ListTargetResourceTypes", ::AWS::FIS::ListTargetResourceTypesRequest, ::AWS::FIS::ListTargetResourceTypesResponse, "GET", "/targetResourceTypes",
      errors: [ValidationException]

    # Starts running an experiment from the specified experiment template.
    rest_operation start_experiment, "StartExperiment", ::AWS::FIS::StartExperimentRequest, ::AWS::FIS::StartExperimentResponse, "POST", "/experiments",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Stops the specified experiment.
    rest_operation stop_experiment, "StopExperiment", ::AWS::FIS::StopExperimentRequest, ::AWS::FIS::StopExperimentResponse, "DELETE", "/experiments/{id}", path_shape: "StopExperimentRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Applies the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::FIS::TagResourceRequest, ::AWS::FIS::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json"

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::FIS::UntagResourceRequest, ::AWS::FIS::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest"

    # Updates the specified experiment template.
    rest_operation update_experiment_template, "UpdateExperimentTemplate", ::AWS::FIS::UpdateExperimentTemplateRequest, ::AWS::FIS::UpdateExperimentTemplateResponse, "PATCH", "/experimentTemplates/{id}", path_shape: "UpdateExperimentTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Updates the specified safety lever state.
    rest_operation update_safety_lever_state, "UpdateSafetyLeverState", ::AWS::FIS::UpdateSafetyLeverStateRequest, ::AWS::FIS::UpdateSafetyLeverStateResponse, "PATCH", "/safetyLevers/{id}/state", path_shape: "UpdateSafetyLeverStateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Updates the target account configuration for the specified experiment
    # template.
    rest_operation update_target_account_configuration, "UpdateTargetAccountConfiguration", ::AWS::FIS::UpdateTargetAccountConfigurationRequest, ::AWS::FIS::UpdateTargetAccountConfigurationResponse, "PATCH", "/experimentTemplates/{experimentTemplateId}/targetAccountConfigurations/{accountId}", path_shape: "UpdateTargetAccountConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    def list_actions_pages(input : ListActionsRequest) : ::Iterator(ListActionsResponse)
      Paginators::ListActions.new(self, input)
    end

    define_kwargs_overload(:list_actions_pages, ListActionsRequest, ::Iterator(ListActionsResponse))

    def list_actions_each_item(input : ListActionsRequest) : ::Iterator(ActionSummary)
      list_actions_pages(input).flat_map do |page|
        page.actions || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actions_each_item, ListActionsRequest, ::Iterator(ActionSummary))

    def list_experiment_resolved_targets_pages(input : ListExperimentResolvedTargetsRequest) : ::Iterator(ListExperimentResolvedTargetsResponse)
      Paginators::ListExperimentResolvedTargets.new(self, input)
    end

    define_kwargs_overload(:list_experiment_resolved_targets_pages, ListExperimentResolvedTargetsRequest, ::Iterator(ListExperimentResolvedTargetsResponse))

    def list_experiment_resolved_targets_each_item(input : ListExperimentResolvedTargetsRequest) : ::Iterator(ResolvedTarget)
      list_experiment_resolved_targets_pages(input).flat_map do |page|
        page.resolved_targets || ::Array(ResolvedTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_resolved_targets_each_item, ListExperimentResolvedTargetsRequest, ::Iterator(ResolvedTarget))

    def list_experiments_pages(input : ListExperimentsRequest) : ::Iterator(ListExperimentsResponse)
      Paginators::ListExperiments.new(self, input)
    end

    define_kwargs_overload(:list_experiments_pages, ListExperimentsRequest, ::Iterator(ListExperimentsResponse))

    def list_experiments_each_item(input : ListExperimentsRequest) : ::Iterator(ExperimentSummary)
      list_experiments_pages(input).flat_map do |page|
        page.experiments || ::Array(ExperimentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiments_each_item, ListExperimentsRequest, ::Iterator(ExperimentSummary))

    def list_experiment_templates_pages(input : ListExperimentTemplatesRequest) : ::Iterator(ListExperimentTemplatesResponse)
      Paginators::ListExperimentTemplates.new(self, input)
    end

    define_kwargs_overload(:list_experiment_templates_pages, ListExperimentTemplatesRequest, ::Iterator(ListExperimentTemplatesResponse))

    def list_experiment_templates_each_item(input : ListExperimentTemplatesRequest) : ::Iterator(ExperimentTemplateSummary)
      list_experiment_templates_pages(input).flat_map do |page|
        page.experiment_templates || ::Array(ExperimentTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_templates_each_item, ListExperimentTemplatesRequest, ::Iterator(ExperimentTemplateSummary))

    def list_target_account_configurations_pages(input : ListTargetAccountConfigurationsRequest) : ::Iterator(ListTargetAccountConfigurationsResponse)
      Paginators::ListTargetAccountConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_target_account_configurations_pages, ListTargetAccountConfigurationsRequest, ::Iterator(ListTargetAccountConfigurationsResponse))

    def list_target_account_configurations_each_item(input : ListTargetAccountConfigurationsRequest) : ::Iterator(TargetAccountConfigurationSummary)
      list_target_account_configurations_pages(input).flat_map do |page|
        page.target_account_configurations || ::Array(TargetAccountConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_target_account_configurations_each_item, ListTargetAccountConfigurationsRequest, ::Iterator(TargetAccountConfigurationSummary))

    def list_target_resource_types_pages(input : ListTargetResourceTypesRequest) : ::Iterator(ListTargetResourceTypesResponse)
      Paginators::ListTargetResourceTypes.new(self, input)
    end

    define_kwargs_overload(:list_target_resource_types_pages, ListTargetResourceTypesRequest, ::Iterator(ListTargetResourceTypesResponse))

    def list_target_resource_types_each_item(input : ListTargetResourceTypesRequest) : ::Iterator(TargetResourceTypeSummary)
      list_target_resource_types_pages(input).flat_map do |page|
        page.target_resource_types || ::Array(TargetResourceTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_target_resource_types_each_item, ListTargetResourceTypesRequest, ::Iterator(TargetResourceTypeSummary))
    OPERATIONS = {
      {name: :create_experiment_template, input: CreateExperimentTemplateRequest, output: CreateExperimentTemplateResponse, kind: :request},
      {name: :create_target_account_configuration, input: CreateTargetAccountConfigurationRequest, output: CreateTargetAccountConfigurationResponse, kind: :request},
      {name: :delete_experiment_template, input: DeleteExperimentTemplateRequest, output: DeleteExperimentTemplateResponse, kind: :request},
      {name: :delete_target_account_configuration, input: DeleteTargetAccountConfigurationRequest, output: DeleteTargetAccountConfigurationResponse, kind: :request},
      {name: :get_action, input: GetActionRequest, output: GetActionResponse, kind: :request},
      {name: :get_experiment, input: GetExperimentRequest, output: GetExperimentResponse, kind: :request},
      {name: :get_experiment_target_account_configuration, input: GetExperimentTargetAccountConfigurationRequest, output: GetExperimentTargetAccountConfigurationResponse, kind: :request},
      {name: :get_experiment_template, input: GetExperimentTemplateRequest, output: GetExperimentTemplateResponse, kind: :request},
      {name: :get_safety_lever, input: GetSafetyLeverRequest, output: GetSafetyLeverResponse, kind: :request},
      {name: :get_target_account_configuration, input: GetTargetAccountConfigurationRequest, output: GetTargetAccountConfigurationResponse, kind: :request},
      {name: :get_target_resource_type, input: GetTargetResourceTypeRequest, output: GetTargetResourceTypeResponse, kind: :request},
      {name: :list_actions, input: ListActionsRequest, output: ListActionsResponse, kind: :request},
      {name: :list_experiment_resolved_targets, input: ListExperimentResolvedTargetsRequest, output: ListExperimentResolvedTargetsResponse, kind: :request},
      {name: :list_experiments, input: ListExperimentsRequest, output: ListExperimentsResponse, kind: :request},
      {name: :list_experiment_target_account_configurations, input: ListExperimentTargetAccountConfigurationsRequest, output: ListExperimentTargetAccountConfigurationsResponse, kind: :request},
      {name: :list_experiment_templates, input: ListExperimentTemplatesRequest, output: ListExperimentTemplatesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_target_account_configurations, input: ListTargetAccountConfigurationsRequest, output: ListTargetAccountConfigurationsResponse, kind: :request},
      {name: :list_target_resource_types, input: ListTargetResourceTypesRequest, output: ListTargetResourceTypesResponse, kind: :request},
      {name: :start_experiment, input: StartExperimentRequest, output: StartExperimentResponse, kind: :request},
      {name: :stop_experiment, input: StopExperimentRequest, output: StopExperimentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_experiment_template, input: UpdateExperimentTemplateRequest, output: UpdateExperimentTemplateResponse, kind: :request},
      {name: :update_safety_lever_state, input: UpdateSafetyLeverStateRequest, output: UpdateSafetyLeverStateResponse, kind: :request},
      {name: :update_target_account_configuration, input: UpdateTargetAccountConfigurationRequest, output: UpdateTargetAccountConfigurationResponse, kind: :request},
    }
  end
end
