require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CodePipeline
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("CodePipeline_20150709", "codepipeline", config, sdk_id: "CodePipeline")
    end

    # Returns information about a specified job and whether that job has
    # been received by the job worker. Used for custom actions only.
    cbor_operation acknowledge_job, "AcknowledgeJob", ::AWS::CodePipeline::AcknowledgeJobRequest, ::AWS::CodePipeline::AcknowledgeJobResponse,
      errors: [InvalidNonceException, JobNotFoundException, ValidationException]

    # Confirms a job worker has received the specified job. Used for partner
    # actions only.
    cbor_operation acknowledge_third_party_job, "AcknowledgeThirdPartyJob", ::AWS::CodePipeline::AcknowledgeThirdPartyJobRequest, ::AWS::CodePipeline::AcknowledgeThirdPartyJobResponse,
      errors: [InvalidClientTokenException, InvalidNonceException, JobNotFoundException, ValidationException]

    # Creates a new custom action that can be used in all pipelines
    # associated with the Amazon Web Services account. Only used for custom
    # actions.
    cbor_operation create_custom_action_type, "CreateCustomActionType", ::AWS::CodePipeline::CreateCustomActionTypeRequest, ::AWS::CodePipeline::CreateCustomActionTypeResponse,
      errors: [ConcurrentModificationException, InvalidTagsException, LimitExceededException, TooManyTagsException, ValidationException]

    # Creates a pipeline.
    #
    # **Note:**
    #
    # In the pipeline structure, you must include either `artifactStore` or
    # `artifactStores` in your pipeline, but you cannot use both. If you
    # create a cross-region action in your pipeline, you must use
    # `artifactStores`.
    cbor_operation create_pipeline, "CreatePipeline", ::AWS::CodePipeline::CreatePipelineRequest, ::AWS::CodePipeline::CreatePipelineResponse,
      errors: [ConcurrentModificationException, InvalidActionDeclarationException, InvalidBlockerDeclarationException, InvalidStageDeclarationException, InvalidStructureException, InvalidTagsException, LimitExceededException, PipelineNameInUseException, TooManyTagsException, ValidationException]

    # Marks a custom action as deleted. `PollForJobs` for the custom action
    # fails after the action is marked for deletion. Used for custom actions
    # only.
    #
    # **Important:**
    #
    # To re-create a custom action after it has been deleted you must use a
    # string in the version field that has never been used before. This
    # string can be an incremented version number, for example. To restore a
    # deleted custom action, use a JSON file that is identical to the
    # deleted action, including the original string in the version field.
    cbor_operation delete_custom_action_type, "DeleteCustomActionType", ::AWS::CodePipeline::DeleteCustomActionTypeRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, ValidationException]

    # Deletes the specified pipeline.
    cbor_operation delete_pipeline, "DeletePipeline", ::AWS::CodePipeline::DeletePipelineRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, ValidationException]

    # Deletes a previously created webhook by name. Deleting the webhook
    # stops CodePipeline from starting a pipeline every time an external
    # event occurs. The API returns successfully when trying to delete a
    # webhook that is already deleted. If a deleted webhook is re-created by
    # calling PutWebhook with the same name, it will have a different URL.
    cbor_operation delete_webhook, "DeleteWebhook", ::AWS::CodePipeline::DeleteWebhookRequest, ::AWS::CodePipeline::DeleteWebhookResponse,
      errors: [ConcurrentModificationException, ValidationException]

    # Removes the connection between the webhook that was created by
    # CodePipeline and the external tool with events to be detected.
    # Currently supported only for webhooks that target an action type of
    # GitHub.
    cbor_operation deregister_webhook_with_third_party, "DeregisterWebhookWithThirdParty", ::AWS::CodePipeline::DeregisterWebhookWithThirdPartyRequest, ::AWS::CodePipeline::DeregisterWebhookWithThirdPartyResponse,
      errors: [ValidationException, WebhookNotFoundException]

    # Prevents artifacts in a pipeline from transitioning to the next stage
    # in the pipeline.
    cbor_operation disable_stage_transition, "DisableStageTransition", ::AWS::CodePipeline::DisableStageTransitionRequest, nil, return_type: Nil,
      errors: [PipelineNotFoundException, StageNotFoundException, ValidationException]

    # Enables artifacts in a pipeline to transition to a stage in a
    # pipeline.
    cbor_operation enable_stage_transition, "EnableStageTransition", ::AWS::CodePipeline::EnableStageTransitionRequest, nil, return_type: Nil,
      errors: [PipelineNotFoundException, StageNotFoundException, ValidationException]

    # Returns information about an action type created for an external
    # provider, where the action is to be used by customers of the external
    # provider. The action can be created with any supported integration
    # model.
    cbor_operation get_action_type, "GetActionType", ::AWS::CodePipeline::GetActionTypeRequest, ::AWS::CodePipeline::GetActionTypeResponse,
      errors: [ActionTypeNotFoundException, ValidationException]

    # Returns information about a job. Used for custom actions only.
    #
    # **Important:**
    #
    # When this API is called, CodePipeline returns temporary credentials
    # for the S3 bucket used to store artifacts for the pipeline, if the
    # action requires access to that S3 bucket for input or output
    # artifacts. This API also returns any secret values defined for the
    # action.
    cbor_operation get_job_details, "GetJobDetails", ::AWS::CodePipeline::GetJobDetailsRequest, ::AWS::CodePipeline::GetJobDetailsResponse,
      errors: [JobNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the metadata, structure, stages, and actions of a pipeline.
    # Can be used to return the entire structure of a pipeline in JSON
    # format, which can then be modified and used to update the pipeline
    # structure with UpdatePipeline.
    cbor_operation get_pipeline, "GetPipeline", ::AWS::CodePipeline::GetPipelineRequest, ::AWS::CodePipeline::GetPipelineResponse,
      errors: [PipelineNotFoundException, PipelineVersionNotFoundException, ValidationException]

    # Returns information about an execution of a pipeline, including
    # details about artifacts, the pipeline execution ID, and the name,
    # version, and status of the pipeline.
    cbor_operation get_pipeline_execution, "GetPipelineExecution", ::AWS::CodePipeline::GetPipelineExecutionRequest, ::AWS::CodePipeline::GetPipelineExecutionResponse,
      errors: [PipelineExecutionNotFoundException, PipelineNotFoundException, ValidationException]

    # Returns information about the state of a pipeline, including the
    # stages and actions.
    #
    # **Note:**
    #
    # Values returned in the `revisionId` and `revisionUrl` fields indicate
    # the source revision information, such as the commit ID, for the
    # current state.
    cbor_operation get_pipeline_state, "GetPipelineState", ::AWS::CodePipeline::GetPipelineStateRequest, ::AWS::CodePipeline::GetPipelineStateResponse,
      errors: [PipelineNotFoundException, ValidationException]

    # Requests the details of a job for a third party action. Used for
    # partner actions only.
    #
    # **Important:**
    #
    # When this API is called, CodePipeline returns temporary credentials
    # for the S3 bucket used to store artifacts for the pipeline, if the
    # action requires access to that S3 bucket for input or output
    # artifacts. This API also returns any secret values defined for the
    # action.
    cbor_operation get_third_party_job_details, "GetThirdPartyJobDetails", ::AWS::CodePipeline::GetThirdPartyJobDetailsRequest, ::AWS::CodePipeline::GetThirdPartyJobDetailsResponse,
      errors: [InvalidClientTokenException, InvalidJobException, JobNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the action executions that have occurred in a pipeline.
    cbor_operation list_action_executions, "ListActionExecutions", ::AWS::CodePipeline::ListActionExecutionsRequest, ::AWS::CodePipeline::ListActionExecutionsResponse,
      errors: [InvalidNextTokenException, PipelineExecutionNotFoundException, PipelineNotFoundException, ValidationException]

    # Gets a summary of all CodePipeline action types associated with your
    # account.
    cbor_operation list_action_types, "ListActionTypes", ::AWS::CodePipeline::ListActionTypesRequest, ::AWS::CodePipeline::ListActionTypesResponse,
      errors: [InvalidNextTokenException, ValidationException]

    # Lists the targets for the deploy action.
    cbor_operation list_deploy_action_execution_targets, "ListDeployActionExecutionTargets", ::AWS::CodePipeline::ListDeployActionExecutionTargetsRequest, ::AWS::CodePipeline::ListDeployActionExecutionTargetsResponse,
      errors: [ActionExecutionNotFoundException, InvalidNextTokenException, PipelineNotFoundException, ValidationException]

    # Gets a summary of the most recent executions for a pipeline.
    #
    # **Note:**
    #
    # When applying the filter for pipeline executions that have succeeded
    # in the stage, the operation returns all executions in the current
    # pipeline version beginning on February 1, 2024.
    cbor_operation list_pipeline_executions, "ListPipelineExecutions", ::AWS::CodePipeline::ListPipelineExecutionsRequest, ::AWS::CodePipeline::ListPipelineExecutionsResponse,
      errors: [InvalidNextTokenException, PipelineNotFoundException, ValidationException]

    # Gets a summary of all of the pipelines associated with your account.
    cbor_operation list_pipelines, "ListPipelines", ::AWS::CodePipeline::ListPipelinesRequest, ::AWS::CodePipeline::ListPipelinesResponse,
      errors: [InvalidNextTokenException, ValidationException]

    # Lists the rule executions that have occurred in a pipeline configured
    # for conditions with rules.
    cbor_operation list_rule_executions, "ListRuleExecutions", ::AWS::CodePipeline::ListRuleExecutionsRequest, ::AWS::CodePipeline::ListRuleExecutionsResponse,
      errors: [InvalidNextTokenException, PipelineExecutionNotFoundException, PipelineNotFoundException, ValidationException]

    # Lists the rules for the condition. For more information about
    # conditions, see [Stage
    # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
    # and [How do stage conditions
    # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).For
    # more information about rules, see the [CodePipeline rule
    # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
    cbor_operation list_rule_types, "ListRuleTypes", ::AWS::CodePipeline::ListRuleTypesRequest, ::AWS::CodePipeline::ListRuleTypesResponse,
      errors: [InvalidNextTokenException, ValidationException]

    # Gets the set of key-value pairs (metadata) that are used to manage the
    # resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodePipeline::ListTagsForResourceRequest, ::AWS::CodePipeline::ListTagsForResourceResponse,
      errors: [InvalidArnException, InvalidNextTokenException, ResourceNotFoundException, ValidationException]

    # Gets a listing of all the webhooks in this Amazon Web Services Region
    # for this account. The output lists all webhooks and includes the
    # webhook URL and ARN and the configuration for each webhook.
    #
    # **Note:**
    #
    # If a secret token was provided, it will be redacted in the response.
    cbor_operation list_webhooks, "ListWebhooks", ::AWS::CodePipeline::ListWebhooksRequest, ::AWS::CodePipeline::ListWebhooksResponse,
      errors: [InvalidNextTokenException, ValidationException]

    # Used to override a stage condition. For more information about
    # conditions, see [Stage
    # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
    # and [How do stage conditions
    # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
    cbor_operation override_stage_condition, "OverrideStageCondition", ::AWS::CodePipeline::OverrideStageConditionRequest, nil, return_type: Nil,
      errors: [ConcurrentPipelineExecutionsLimitExceededException, ConditionNotOverridableException, ConflictException, NotLatestPipelineExecutionException, PipelineNotFoundException, StageNotFoundException, ValidationException]

    # Returns information about any jobs for CodePipeline to act on.
    # `PollForJobs` is valid only for action types with "Custom" in the
    # owner field. If the action type contains `AWS` or `ThirdParty` in the
    # owner field, the `PollForJobs` action returns an error.
    #
    # **Important:**
    #
    # When this API is called, CodePipeline returns temporary credentials
    # for the S3 bucket used to store artifacts for the pipeline, if the
    # action requires access to that S3 bucket for input or output
    # artifacts. This API also returns any secret values defined for the
    # action.
    cbor_operation poll_for_jobs, "PollForJobs", ::AWS::CodePipeline::PollForJobsRequest, ::AWS::CodePipeline::PollForJobsResponse,
      errors: [ActionTypeNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Determines whether there are any third party jobs for a job worker to
    # act on. Used for partner actions only.
    #
    # **Important:**
    #
    # When this API is called, CodePipeline returns temporary credentials
    # for the S3 bucket used to store artifacts for the pipeline, if the
    # action requires access to that S3 bucket for input or output
    # artifacts.
    cbor_operation poll_for_third_party_jobs, "PollForThirdPartyJobs", ::AWS::CodePipeline::PollForThirdPartyJobsRequest, ::AWS::CodePipeline::PollForThirdPartyJobsResponse,
      errors: [ActionTypeNotFoundException, ValidationException]

    # Provides information to CodePipeline about new revisions to a source.
    cbor_operation put_action_revision, "PutActionRevision", ::AWS::CodePipeline::PutActionRevisionRequest, ::AWS::CodePipeline::PutActionRevisionResponse,
      errors: [ActionNotFoundException, ConcurrentPipelineExecutionsLimitExceededException, PipelineNotFoundException, StageNotFoundException, ValidationException]

    # Provides the response to a manual approval request to CodePipeline.
    # Valid responses include Approved and Rejected.
    cbor_operation put_approval_result, "PutApprovalResult", ::AWS::CodePipeline::PutApprovalResultRequest, ::AWS::CodePipeline::PutApprovalResultResponse,
      errors: [ActionNotFoundException, ApprovalAlreadyCompletedException, InvalidApprovalTokenException, PipelineNotFoundException, StageNotFoundException, ValidationException]

    # Represents the failure of a job as returned to the pipeline by a job
    # worker. Used for custom actions only.
    cbor_operation put_job_failure_result, "PutJobFailureResult", ::AWS::CodePipeline::PutJobFailureResultRequest, nil, return_type: Nil,
      errors: [InvalidJobStateException, JobNotFoundException, ValidationException]

    # Represents the success of a job as returned to the pipeline by a job
    # worker. Used for custom actions only.
    cbor_operation put_job_success_result, "PutJobSuccessResult", ::AWS::CodePipeline::PutJobSuccessResultRequest, nil, return_type: Nil,
      errors: [InvalidJobStateException, JobNotFoundException, OutputVariablesSizeExceededException, ValidationException]

    # Represents the failure of a third party job as returned to the
    # pipeline by a job worker. Used for partner actions only.
    cbor_operation put_third_party_job_failure_result, "PutThirdPartyJobFailureResult", ::AWS::CodePipeline::PutThirdPartyJobFailureResultRequest, nil, return_type: Nil,
      errors: [InvalidClientTokenException, InvalidJobStateException, JobNotFoundException, ValidationException]

    # Represents the success of a third party job as returned to the
    # pipeline by a job worker. Used for partner actions only.
    cbor_operation put_third_party_job_success_result, "PutThirdPartyJobSuccessResult", ::AWS::CodePipeline::PutThirdPartyJobSuccessResultRequest, nil, return_type: Nil,
      errors: [InvalidClientTokenException, InvalidJobStateException, JobNotFoundException, ValidationException]

    # Defines a webhook and returns a unique webhook URL generated by
    # CodePipeline. This URL can be supplied to third party source hosting
    # providers to call every time there's a code change. When CodePipeline
    # receives a POST request on this URL, the pipeline defined in the
    # webhook is started as long as the POST request satisfied the
    # authentication and filtering requirements supplied when defining the
    # webhook. RegisterWebhookWithThirdParty and
    # DeregisterWebhookWithThirdParty APIs can be used to automatically
    # configure supported third parties to call the generated webhook URL.
    #
    # **Important:**
    #
    # When creating CodePipeline webhooks, do not use your own credentials
    # or reuse the same secret token across multiple webhooks. For optimal
    # security, generate a unique secret token for each webhook you create.
    # The secret token is an arbitrary string that you provide, which GitHub
    # uses to compute and sign the webhook payloads sent to CodePipeline,
    # for protecting the integrity and authenticity of the webhook payloads.
    # Using your own credentials or reusing the same token across multiple
    # webhooks can lead to security vulnerabilities.
    #
    # **Note:**
    #
    # If a secret token was provided, it will be redacted in the response.
    cbor_operation put_webhook, "PutWebhook", ::AWS::CodePipeline::PutWebhookRequest, ::AWS::CodePipeline::PutWebhookResponse,
      errors: [ConcurrentModificationException, InvalidTagsException, InvalidWebhookAuthenticationParametersException, InvalidWebhookFilterPatternException, LimitExceededException, PipelineNotFoundException, TooManyTagsException, ValidationException]

    # Configures a connection between the webhook that was created and the
    # external tool with events to be detected.
    cbor_operation register_webhook_with_third_party, "RegisterWebhookWithThirdParty", ::AWS::CodePipeline::RegisterWebhookWithThirdPartyRequest, ::AWS::CodePipeline::RegisterWebhookWithThirdPartyResponse,
      errors: [ValidationException, WebhookNotFoundException]

    # You can retry a stage that has failed without having to run a pipeline
    # again from the beginning. You do this by either retrying the failed
    # actions in a stage or by retrying all actions in the stage starting
    # from the first action in the stage. When you retry the failed actions
    # in a stage, all actions that are still in progress continue working,
    # and failed actions are triggered again. When you retry a failed stage
    # from the first action in the stage, the stage cannot have any actions
    # in progress. Before a stage can be retried, it must either have all
    # actions failed or some actions failed and some succeeded.
    cbor_operation retry_stage_execution, "RetryStageExecution", ::AWS::CodePipeline::RetryStageExecutionRequest, ::AWS::CodePipeline::RetryStageExecutionResponse,
      errors: [ConcurrentPipelineExecutionsLimitExceededException, ConflictException, NotLatestPipelineExecutionException, PipelineNotFoundException, StageNotFoundException, StageNotRetryableException, ValidationException]

    # Rolls back a stage execution.
    cbor_operation rollback_stage, "RollbackStage", ::AWS::CodePipeline::RollbackStageRequest, ::AWS::CodePipeline::RollbackStageResponse,
      errors: [ConflictException, PipelineExecutionNotFoundException, PipelineExecutionOutdatedException, PipelineNotFoundException, StageNotFoundException, UnableToRollbackStageException, ValidationException]

    # Starts the specified pipeline. Specifically, it begins processing the
    # latest commit to the source location specified as part of the
    # pipeline.
    cbor_operation start_pipeline_execution, "StartPipelineExecution", ::AWS::CodePipeline::StartPipelineExecutionRequest, ::AWS::CodePipeline::StartPipelineExecutionResponse,
      errors: [ConcurrentPipelineExecutionsLimitExceededException, ConflictException, PipelineNotFoundException, ValidationException],
      idempotency_token: true

    # Stops the specified pipeline execution. You choose to either stop the
    # pipeline execution by completing in-progress actions without starting
    # subsequent actions, or by abandoning in-progress actions. While
    # completing or abandoning in-progress actions, the pipeline execution
    # is in a `Stopping` state. After all in-progress actions are completed
    # or abandoned, the pipeline execution is in a `Stopped` state.
    cbor_operation stop_pipeline_execution, "StopPipelineExecution", ::AWS::CodePipeline::StopPipelineExecutionRequest, ::AWS::CodePipeline::StopPipelineExecutionResponse,
      errors: [ConflictException, DuplicatedStopRequestException, PipelineExecutionNotStoppableException, PipelineNotFoundException, ValidationException]

    # Adds to or modifies the tags of the given resource. Tags are metadata
    # that can be used to manage a resource.
    cbor_operation tag_resource, "TagResource", ::AWS::CodePipeline::TagResourceRequest, ::AWS::CodePipeline::TagResourceResponse,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidTagsException, ResourceNotFoundException, TooManyTagsException, ValidationException]

    # Removes tags from an Amazon Web Services resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::CodePipeline::UntagResourceRequest, ::AWS::CodePipeline::UntagResourceResponse,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidTagsException, ResourceNotFoundException, ValidationException]

    # Updates an action type that was created with any supported integration
    # model, where the action type is to be used by customers of the action
    # type provider. Use a JSON file with the action definition and
    # `UpdateActionType` to provide the full structure.
    cbor_operation update_action_type, "UpdateActionType", ::AWS::CodePipeline::UpdateActionTypeRequest, nil, return_type: Nil,
      errors: [ActionTypeNotFoundException, RequestFailedException, ValidationException]

    # Updates a specified pipeline with edits or changes to its structure.
    # Use a JSON file with the pipeline structure and `UpdatePipeline` to
    # provide the full structure of the pipeline. Updating the pipeline
    # increases the version number of the pipeline by 1.
    cbor_operation update_pipeline, "UpdatePipeline", ::AWS::CodePipeline::UpdatePipelineRequest, ::AWS::CodePipeline::UpdatePipelineResponse,
      errors: [InvalidActionDeclarationException, InvalidBlockerDeclarationException, InvalidStageDeclarationException, InvalidStructureException, LimitExceededException, ValidationException]

    def list_action_executions_pages(input : ListActionExecutionsRequest) : ::Iterator(ListActionExecutionsResponse)
      Paginators::ListActionExecutions.new(self, input)
    end

    define_kwargs_overload(:list_action_executions_pages, ListActionExecutionsRequest, ::Iterator(ListActionExecutionsResponse))

    def list_action_executions_each_item(input : ListActionExecutionsRequest) : ::Iterator(ActionExecutionDetail)
      list_action_executions_pages(input).flat_map do |page|
        page.action_execution_details || ::Array(ActionExecutionDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_action_executions_each_item, ListActionExecutionsRequest, ::Iterator(ActionExecutionDetail))

    def list_action_types_pages(input : ListActionTypesRequest) : ::Iterator(ListActionTypesResponse)
      Paginators::ListActionTypes.new(self, input)
    end

    define_kwargs_overload(:list_action_types_pages, ListActionTypesRequest, ::Iterator(ListActionTypesResponse))

    def list_action_types_each_item(input : ListActionTypesRequest) : ::Iterator(ActionType)
      list_action_types_pages(input).flat_map do |page|
        page.action_types || ::Array(ActionType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_action_types_each_item, ListActionTypesRequest, ::Iterator(ActionType))

    def list_deploy_action_execution_targets_pages(input : ListDeployActionExecutionTargetsRequest) : ::Iterator(ListDeployActionExecutionTargetsResponse)
      Paginators::ListDeployActionExecutionTargets.new(self, input)
    end

    define_kwargs_overload(:list_deploy_action_execution_targets_pages, ListDeployActionExecutionTargetsRequest, ::Iterator(ListDeployActionExecutionTargetsResponse))

    def list_deploy_action_execution_targets_each_item(input : ListDeployActionExecutionTargetsRequest) : ::Iterator(DeployActionExecutionTarget)
      list_deploy_action_execution_targets_pages(input).flat_map do |page|
        page.targets || ::Array(DeployActionExecutionTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deploy_action_execution_targets_each_item, ListDeployActionExecutionTargetsRequest, ::Iterator(DeployActionExecutionTarget))

    def list_pipeline_executions_pages(input : ListPipelineExecutionsRequest) : ::Iterator(ListPipelineExecutionsResponse)
      Paginators::ListPipelineExecutions.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_executions_pages, ListPipelineExecutionsRequest, ::Iterator(ListPipelineExecutionsResponse))

    def list_pipeline_executions_each_item(input : ListPipelineExecutionsRequest) : ::Iterator(PipelineExecutionSummary)
      list_pipeline_executions_pages(input).flat_map do |page|
        page.pipeline_execution_summaries || ::Array(PipelineExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_executions_each_item, ListPipelineExecutionsRequest, ::Iterator(PipelineExecutionSummary))

    def list_pipelines_pages(input : ListPipelinesRequest) : ::Iterator(ListPipelinesResponse)
      Paginators::ListPipelines.new(self, input)
    end

    define_kwargs_overload(:list_pipelines_pages, ListPipelinesRequest, ::Iterator(ListPipelinesResponse))

    def list_pipelines_each_item(input : ListPipelinesRequest) : ::Iterator(PipelineSummary)
      list_pipelines_pages(input).flat_map do |page|
        page.pipelines || ::Array(PipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipelines_each_item, ListPipelinesRequest, ::Iterator(PipelineSummary))

    def list_rule_executions_pages(input : ListRuleExecutionsRequest) : ::Iterator(ListRuleExecutionsResponse)
      Paginators::ListRuleExecutions.new(self, input)
    end

    define_kwargs_overload(:list_rule_executions_pages, ListRuleExecutionsRequest, ::Iterator(ListRuleExecutionsResponse))

    def list_rule_executions_each_item(input : ListRuleExecutionsRequest) : ::Iterator(RuleExecutionDetail)
      list_rule_executions_pages(input).flat_map do |page|
        page.rule_execution_details || ::Array(RuleExecutionDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_executions_each_item, ListRuleExecutionsRequest, ::Iterator(RuleExecutionDetail))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_webhooks_pages(input : ListWebhooksRequest) : ::Iterator(ListWebhooksResponse)
      Paginators::ListWebhooks.new(self, input)
    end

    define_kwargs_overload(:list_webhooks_pages, ListWebhooksRequest, ::Iterator(ListWebhooksResponse))

    def list_webhooks_each_item(input : ListWebhooksRequest) : ::Iterator(ListWebhookItem)
      list_webhooks_pages(input).flat_map do |page|
        page.webhooks || ::Array(ListWebhookItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_webhooks_each_item, ListWebhooksRequest, ::Iterator(ListWebhookItem))
    OPERATIONS = {
      {name: :acknowledge_job, input: AcknowledgeJobRequest, output: AcknowledgeJobResponse, kind: :request},
      {name: :acknowledge_third_party_job, input: AcknowledgeThirdPartyJobRequest, output: AcknowledgeThirdPartyJobResponse, kind: :request},
      {name: :create_custom_action_type, input: CreateCustomActionTypeRequest, output: CreateCustomActionTypeResponse, kind: :request},
      {name: :create_pipeline, input: CreatePipelineRequest, output: CreatePipelineResponse, kind: :request},
      {name: :delete_custom_action_type, input: DeleteCustomActionTypeRequest, output: Nil, kind: :request},
      {name: :delete_pipeline, input: DeletePipelineRequest, output: Nil, kind: :request},
      {name: :delete_webhook, input: DeleteWebhookRequest, output: DeleteWebhookResponse, kind: :request},
      {name: :deregister_webhook_with_third_party, input: DeregisterWebhookWithThirdPartyRequest, output: DeregisterWebhookWithThirdPartyResponse, kind: :request},
      {name: :disable_stage_transition, input: DisableStageTransitionRequest, output: Nil, kind: :request},
      {name: :enable_stage_transition, input: EnableStageTransitionRequest, output: Nil, kind: :request},
      {name: :get_action_type, input: GetActionTypeRequest, output: GetActionTypeResponse, kind: :request},
      {name: :get_job_details, input: GetJobDetailsRequest, output: GetJobDetailsResponse, kind: :request},
      {name: :get_pipeline, input: GetPipelineRequest, output: GetPipelineResponse, kind: :request},
      {name: :get_pipeline_execution, input: GetPipelineExecutionRequest, output: GetPipelineExecutionResponse, kind: :request},
      {name: :get_pipeline_state, input: GetPipelineStateRequest, output: GetPipelineStateResponse, kind: :request},
      {name: :get_third_party_job_details, input: GetThirdPartyJobDetailsRequest, output: GetThirdPartyJobDetailsResponse, kind: :request},
      {name: :list_action_executions, input: ListActionExecutionsRequest, output: ListActionExecutionsResponse, kind: :request},
      {name: :list_action_types, input: ListActionTypesRequest, output: ListActionTypesResponse, kind: :request},
      {name: :list_deploy_action_execution_targets, input: ListDeployActionExecutionTargetsRequest, output: ListDeployActionExecutionTargetsResponse, kind: :request},
      {name: :list_pipeline_executions, input: ListPipelineExecutionsRequest, output: ListPipelineExecutionsResponse, kind: :request},
      {name: :list_pipelines, input: ListPipelinesRequest, output: ListPipelinesResponse, kind: :request},
      {name: :list_rule_executions, input: ListRuleExecutionsRequest, output: ListRuleExecutionsResponse, kind: :request},
      {name: :list_rule_types, input: ListRuleTypesRequest, output: ListRuleTypesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_webhooks, input: ListWebhooksRequest, output: ListWebhooksResponse, kind: :request},
      {name: :override_stage_condition, input: OverrideStageConditionRequest, output: Nil, kind: :request},
      {name: :poll_for_jobs, input: PollForJobsRequest, output: PollForJobsResponse, kind: :request},
      {name: :poll_for_third_party_jobs, input: PollForThirdPartyJobsRequest, output: PollForThirdPartyJobsResponse, kind: :request},
      {name: :put_action_revision, input: PutActionRevisionRequest, output: PutActionRevisionResponse, kind: :request},
      {name: :put_approval_result, input: PutApprovalResultRequest, output: PutApprovalResultResponse, kind: :request},
      {name: :put_job_failure_result, input: PutJobFailureResultRequest, output: Nil, kind: :request},
      {name: :put_job_success_result, input: PutJobSuccessResultRequest, output: Nil, kind: :request},
      {name: :put_third_party_job_failure_result, input: PutThirdPartyJobFailureResultRequest, output: Nil, kind: :request},
      {name: :put_third_party_job_success_result, input: PutThirdPartyJobSuccessResultRequest, output: Nil, kind: :request},
      {name: :put_webhook, input: PutWebhookRequest, output: PutWebhookResponse, kind: :request},
      {name: :register_webhook_with_third_party, input: RegisterWebhookWithThirdPartyRequest, output: RegisterWebhookWithThirdPartyResponse, kind: :request},
      {name: :retry_stage_execution, input: RetryStageExecutionRequest, output: RetryStageExecutionResponse, kind: :request},
      {name: :rollback_stage, input: RollbackStageRequest, output: RollbackStageResponse, kind: :request},
      {name: :start_pipeline_execution, input: StartPipelineExecutionRequest, output: StartPipelineExecutionResponse, kind: :request},
      {name: :stop_pipeline_execution, input: StopPipelineExecutionRequest, output: StopPipelineExecutionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_action_type, input: UpdateActionTypeRequest, output: Nil, kind: :request},
      {name: :update_pipeline, input: UpdatePipelineRequest, output: UpdatePipelineResponse, kind: :request},
    }
  end
end
