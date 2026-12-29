require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Bedrock
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock", config, sdk_id: "Bedrock", bearer_auth_env_key: "bedrock")
    end

    # Deletes one or more advanced prompt optimization jobs.
    rest_operation batch_delete_advanced_prompt_optimization_job, "BatchDeleteAdvancedPromptOptimizationJob", ::AWS::Bedrock::BatchDeleteAdvancedPromptOptimizationJobRequest, ::AWS::Bedrock::BatchDeleteAdvancedPromptOptimizationJobResponse, "POST", "/advanced-prompt-optimization-job/batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates an advanced prompt optimization job. The job optimizes your
    # prompt templates for specific models using your evaluation dataset and
    # criteria.
    rest_operation create_advanced_prompt_optimization_job, "CreateAdvancedPromptOptimizationJob", ::AWS::Bedrock::CreateAdvancedPromptOptimizationJobRequest, ::AWS::Bedrock::CreateAdvancedPromptOptimizationJobResponse, "POST", "/advanced-prompt-optimization-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Gets information about an advanced prompt optimization job.
    rest_operation get_advanced_prompt_optimization_job, "GetAdvancedPromptOptimizationJob", ::AWS::Bedrock::GetAdvancedPromptOptimizationJobRequest, ::AWS::Bedrock::GetAdvancedPromptOptimizationJobResponse, "GET", "/advanced-prompt-optimization-jobs/{jobIdentifier}", path_shape: "GetAdvancedPromptOptimizationJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the advanced prompt optimization jobs in your account.
    rest_operation list_advanced_prompt_optimization_jobs, "ListAdvancedPromptOptimizationJobs", ::AWS::Bedrock::ListAdvancedPromptOptimizationJobsRequest, ::AWS::Bedrock::ListAdvancedPromptOptimizationJobsResponse, "GET", "/advanced-prompt-optimization-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Stops an advanced prompt optimization job that is in progress.
    rest_operation stop_advanced_prompt_optimization_job, "StopAdvancedPromptOptimizationJob", ::AWS::Bedrock::StopAdvancedPromptOptimizationJobRequest, ::AWS::Bedrock::StopAdvancedPromptOptimizationJobResponse, "POST", "/advanced-prompt-optimization-jobs/{jobIdentifier}/stop", path_shape: "StopAdvancedPromptOptimizationJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get usecase for model access.
    rest_operation get_use_case_for_model_access, "GetUseCaseForModelAccess", ::AWS::Bedrock::GetUseCaseForModelAccessRequest, ::AWS::Bedrock::GetUseCaseForModelAccessResponse, "GET", "/use-case-for-model-access",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Put usecase for model access.
    rest_operation put_use_case_for_model_access, "PutUseCaseForModelAccess", ::AWS::Bedrock::PutUseCaseForModelAccessRequest, ::AWS::Bedrock::PutUseCaseForModelAccessResponse, "POST", "/use-case-for-model-access",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates an Automated Reasoning policy for Amazon Bedrock Guardrails.
    # Automated Reasoning policies use mathematical techniques to detect
    # hallucinations, suggest corrections, and highlight unstated
    # assumptions in the responses of your GenAI application.
    #
    # To create a policy, you upload a source document that describes the
    # rules that you're encoding. Automated Reasoning extracts important
    # concepts from the source document that will become variables in the
    # policy and infers policy rules.
    rest_operation create_automated_reasoning_policy, "CreateAutomatedReasoningPolicy", ::AWS::Bedrock::CreateAutomatedReasoningPolicyRequest, ::AWS::Bedrock::CreateAutomatedReasoningPolicyResponse, "POST", "/automated-reasoning-policies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves details about an Automated Reasoning policy or policy
    # version. Returns information including the policy definition,
    # metadata, and timestamps.
    rest_operation get_automated_reasoning_policy, "GetAutomatedReasoningPolicy", ::AWS::Bedrock::GetAutomatedReasoningPolicyRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyResponse, "GET", "/automated-reasoning-policies/{policyArn}", path_shape: "GetAutomatedReasoningPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Automated Reasoning policy with new rules,
    # variables, or configuration. This creates a new version of the policy
    # while preserving the previous version.
    rest_operation update_automated_reasoning_policy, "UpdateAutomatedReasoningPolicy", ::AWS::Bedrock::UpdateAutomatedReasoningPolicyRequest, ::AWS::Bedrock::UpdateAutomatedReasoningPolicyResponse, "PATCH", "/automated-reasoning-policies/{policyArn}", path_shape: "UpdateAutomatedReasoningPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an Automated Reasoning policy or policy version. This
    # operation is idempotent. If you delete a policy more than once, each
    # call succeeds. Deleting a policy removes it permanently and cannot be
    # undone.
    rest_operation delete_automated_reasoning_policy, "DeleteAutomatedReasoningPolicy", ::AWS::Bedrock::DeleteAutomatedReasoningPolicyRequest, ::AWS::Bedrock::DeleteAutomatedReasoningPolicyResponse, "DELETE", "/automated-reasoning-policies/{policyArn}", path_shape: "DeleteAutomatedReasoningPolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all Automated Reasoning policies in your account, with optional
    # filtering by policy ARN. This helps you manage and discover existing
    # policies.
    rest_operation list_automated_reasoning_policies, "ListAutomatedReasoningPolicies", ::AWS::Bedrock::ListAutomatedReasoningPoliciesRequest, ::AWS::Bedrock::ListAutomatedReasoningPoliciesResponse, "GET", "/automated-reasoning-policies",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Cancels a running Automated Reasoning policy build workflow. This
    # stops the policy generation process and prevents further processing of
    # the source documents.
    rest_operation cancel_automated_reasoning_policy_build_workflow, "CancelAutomatedReasoningPolicyBuildWorkflow", ::AWS::Bedrock::CancelAutomatedReasoningPolicyBuildWorkflowRequest, ::AWS::Bedrock::CancelAutomatedReasoningPolicyBuildWorkflowResponse, "POST", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/cancel", path_shape: "CancelAutomatedReasoningPolicyBuildWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a test for an Automated Reasoning policy. Tests validate that
    # your policy works as expected by providing sample inputs and expected
    # outcomes. Use tests to verify policy behavior before deploying to
    # production.
    rest_operation create_automated_reasoning_policy_test_case, "CreateAutomatedReasoningPolicyTestCase", ::AWS::Bedrock::CreateAutomatedReasoningPolicyTestCaseRequest, ::AWS::Bedrock::CreateAutomatedReasoningPolicyTestCaseResponse, "POST", "/automated-reasoning-policies/{policyArn}/test-cases", path_shape: "CreateAutomatedReasoningPolicyTestCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new version of an existing Automated Reasoning policy. This
    # allows you to iterate on your policy rules while maintaining previous
    # versions for rollback or comparison purposes.
    rest_operation create_automated_reasoning_policy_version, "CreateAutomatedReasoningPolicyVersion", ::AWS::Bedrock::CreateAutomatedReasoningPolicyVersionRequest, ::AWS::Bedrock::CreateAutomatedReasoningPolicyVersionResponse, "POST", "/automated-reasoning-policies/{policyArn}/versions", path_shape: "CreateAutomatedReasoningPolicyVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an Automated Reasoning policy build workflow and its
    # associated artifacts. This permanently removes the workflow history
    # and any generated assets.
    rest_operation delete_automated_reasoning_policy_build_workflow, "DeleteAutomatedReasoningPolicyBuildWorkflow", ::AWS::Bedrock::DeleteAutomatedReasoningPolicyBuildWorkflowRequest, ::AWS::Bedrock::DeleteAutomatedReasoningPolicyBuildWorkflowResponse, "DELETE", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}", path_shape: "DeleteAutomatedReasoningPolicyBuildWorkflowRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Automated Reasoning policy test. This operation is
    # idempotent; if you delete a test more than once, each call succeeds.
    rest_operation delete_automated_reasoning_policy_test_case, "DeleteAutomatedReasoningPolicyTestCase", ::AWS::Bedrock::DeleteAutomatedReasoningPolicyTestCaseRequest, ::AWS::Bedrock::DeleteAutomatedReasoningPolicyTestCaseResponse, "DELETE", "/automated-reasoning-policies/{policyArn}/test-cases/{testCaseId}", path_shape: "DeleteAutomatedReasoningPolicyTestCaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Exports the policy definition for an Automated Reasoning policy
    # version. Returns the complete policy definition including rules,
    # variables, and custom variable types in a structured format.
    rest_operation export_automated_reasoning_policy_version, "ExportAutomatedReasoningPolicyVersion", ::AWS::Bedrock::ExportAutomatedReasoningPolicyVersionRequest, ::AWS::Bedrock::ExportAutomatedReasoningPolicyVersionResponse, "GET", "/automated-reasoning-policies/{policyArn}/export", path_shape: "ExportAutomatedReasoningPolicyVersionRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the current annotations for an Automated Reasoning policy
    # build workflow. Annotations contain corrections to the rules,
    # variables and types to be applied to the policy.
    rest_operation get_automated_reasoning_policy_annotations, "GetAutomatedReasoningPolicyAnnotations", ::AWS::Bedrock::GetAutomatedReasoningPolicyAnnotationsRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyAnnotationsResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/annotations", path_shape: "GetAutomatedReasoningPolicyAnnotationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about an Automated Reasoning policy
    # build workflow, including its status, configuration, and metadata.
    rest_operation get_automated_reasoning_policy_build_workflow, "GetAutomatedReasoningPolicyBuildWorkflow", ::AWS::Bedrock::GetAutomatedReasoningPolicyBuildWorkflowRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyBuildWorkflowResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}", path_shape: "GetAutomatedReasoningPolicyBuildWorkflowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the resulting assets from a completed Automated Reasoning
    # policy build workflow, including build logs, quality reports, and
    # generated policy artifacts.
    rest_operation get_automated_reasoning_policy_build_workflow_result_assets, "GetAutomatedReasoningPolicyBuildWorkflowResultAssets", ::AWS::Bedrock::GetAutomatedReasoningPolicyBuildWorkflowResultAssetsRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyBuildWorkflowResultAssetsResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/result-assets", path_shape: "GetAutomatedReasoningPolicyBuildWorkflowResultAssetsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the next test scenario for validating an Automated Reasoning
    # policy. This is used during the interactive policy refinement process
    # to test policy behavior.
    rest_operation get_automated_reasoning_policy_next_scenario, "GetAutomatedReasoningPolicyNextScenario", ::AWS::Bedrock::GetAutomatedReasoningPolicyNextScenarioRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyNextScenarioResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/scenarios", path_shape: "GetAutomatedReasoningPolicyNextScenarioRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves details about a specific Automated Reasoning policy test.
    rest_operation get_automated_reasoning_policy_test_case, "GetAutomatedReasoningPolicyTestCase", ::AWS::Bedrock::GetAutomatedReasoningPolicyTestCaseRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyTestCaseResponse, "GET", "/automated-reasoning-policies/{policyArn}/test-cases/{testCaseId}", path_shape: "GetAutomatedReasoningPolicyTestCaseRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the test result for a specific Automated Reasoning policy
    # test. Returns detailed validation findings and execution status.
    rest_operation get_automated_reasoning_policy_test_result, "GetAutomatedReasoningPolicyTestResult", ::AWS::Bedrock::GetAutomatedReasoningPolicyTestResultRequest, ::AWS::Bedrock::GetAutomatedReasoningPolicyTestResultResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/test-cases/{testCaseId}/test-results", path_shape: "GetAutomatedReasoningPolicyTestResultRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all build workflows for an Automated Reasoning policy, showing
    # the history of policy creation and modification attempts.
    rest_operation list_automated_reasoning_policy_build_workflows, "ListAutomatedReasoningPolicyBuildWorkflows", ::AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsRequest, ::AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows", path_shape: "ListAutomatedReasoningPolicyBuildWorkflowsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists tests for an Automated Reasoning policy. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_automated_reasoning_policy_test_cases, "ListAutomatedReasoningPolicyTestCases", ::AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesRequest, ::AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesResponse, "GET", "/automated-reasoning-policies/{policyArn}/test-cases", path_shape: "ListAutomatedReasoningPolicyTestCasesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists test results for an Automated Reasoning policy, showing how the
    # policy performed against various test scenarios and validation checks.
    rest_operation list_automated_reasoning_policy_test_results, "ListAutomatedReasoningPolicyTestResults", ::AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsRequest, ::AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsResponse, "GET", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/test-results", path_shape: "ListAutomatedReasoningPolicyTestResultsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a new build workflow for an Automated Reasoning policy. This
    # initiates the process of analyzing source documents and generating
    # policy rules, variables, and types.
    rest_operation start_automated_reasoning_policy_build_workflow, "StartAutomatedReasoningPolicyBuildWorkflow", ::AWS::Bedrock::StartAutomatedReasoningPolicyBuildWorkflowRequest, ::AWS::Bedrock::StartAutomatedReasoningPolicyBuildWorkflowResponse, "POST", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowType}/start", path_shape: "StartAutomatedReasoningPolicyBuildWorkflowRequest",
      body: (input.source_content.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Initiates a test workflow to validate Automated Reasoning policy
    # tests. The workflow executes the specified tests against the policy
    # and generates validation results.
    rest_operation start_automated_reasoning_policy_test_workflow, "StartAutomatedReasoningPolicyTestWorkflow", ::AWS::Bedrock::StartAutomatedReasoningPolicyTestWorkflowRequest, ::AWS::Bedrock::StartAutomatedReasoningPolicyTestWorkflowResponse, "POST", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/test-workflows", path_shape: "StartAutomatedReasoningPolicyTestWorkflowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the annotations for an Automated Reasoning policy build
    # workflow. This allows you to modify extracted rules, variables, and
    # types before finalizing the policy.
    rest_operation update_automated_reasoning_policy_annotations, "UpdateAutomatedReasoningPolicyAnnotations", ::AWS::Bedrock::UpdateAutomatedReasoningPolicyAnnotationsRequest, ::AWS::Bedrock::UpdateAutomatedReasoningPolicyAnnotationsResponse, "PATCH", "/automated-reasoning-policies/{policyArn}/build-workflows/{buildWorkflowId}/annotations", path_shape: "UpdateAutomatedReasoningPolicyAnnotationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing Automated Reasoning policy test. You can modify
    # the content, query, expected result, and confidence threshold.
    rest_operation update_automated_reasoning_policy_test_case, "UpdateAutomatedReasoningPolicyTestCase", ::AWS::Bedrock::UpdateAutomatedReasoningPolicyTestCaseRequest, ::AWS::Bedrock::UpdateAutomatedReasoningPolicyTestCaseResponse, "PATCH", "/automated-reasoning-policies/{policyArn}/test-cases/{testCaseId}", path_shape: "UpdateAutomatedReasoningPolicyTestCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an endpoint for a model from Amazon Bedrock Marketplace. The
    # endpoint is hosted by Amazon SageMaker.
    rest_operation create_marketplace_model_endpoint, "CreateMarketplaceModelEndpoint", ::AWS::Bedrock::CreateMarketplaceModelEndpointRequest, ::AWS::Bedrock::CreateMarketplaceModelEndpointResponse, "POST", "/marketplace-model/endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an endpoint for a model from Amazon Bedrock Marketplace.
    rest_operation delete_marketplace_model_endpoint, "DeleteMarketplaceModelEndpoint", ::AWS::Bedrock::DeleteMarketplaceModelEndpointRequest, ::AWS::Bedrock::DeleteMarketplaceModelEndpointResponse, "DELETE", "/marketplace-model/endpoints/{endpointArn}", path_shape: "DeleteMarketplaceModelEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deregisters an endpoint for a model from Amazon Bedrock Marketplace.
    # This operation removes the endpoint's association with Amazon Bedrock
    # but does not delete the underlying Amazon SageMaker endpoint.
    rest_operation deregister_marketplace_model_endpoint, "DeregisterMarketplaceModelEndpoint", ::AWS::Bedrock::DeregisterMarketplaceModelEndpointRequest, ::AWS::Bedrock::DeregisterMarketplaceModelEndpointResponse, "DELETE", "/marketplace-model/endpoints/{endpointArn}/registration", path_shape: "DeregisterMarketplaceModelEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Retrieves details about a specific endpoint for a model from Amazon
    # Bedrock Marketplace.
    rest_operation get_marketplace_model_endpoint, "GetMarketplaceModelEndpoint", ::AWS::Bedrock::GetMarketplaceModelEndpointRequest, ::AWS::Bedrock::GetMarketplaceModelEndpointResponse, "GET", "/marketplace-model/endpoints/{endpointArn}", path_shape: "GetMarketplaceModelEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the endpoints for models from Amazon Bedrock Marketplace in your
    # Amazon Web Services account.
    rest_operation list_marketplace_model_endpoints, "ListMarketplaceModelEndpoints", ::AWS::Bedrock::ListMarketplaceModelEndpointsRequest, ::AWS::Bedrock::ListMarketplaceModelEndpointsResponse, "GET", "/marketplace-model/endpoints",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Registers an existing Amazon SageMaker endpoint with Amazon Bedrock
    # Marketplace, allowing it to be used with Amazon Bedrock APIs.
    rest_operation register_marketplace_model_endpoint, "RegisterMarketplaceModelEndpoint", ::AWS::Bedrock::RegisterMarketplaceModelEndpointRequest, ::AWS::Bedrock::RegisterMarketplaceModelEndpointResponse, "POST", "/marketplace-model/endpoints/{endpointIdentifier}/registration", path_shape: "RegisterMarketplaceModelEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Updates the configuration of an existing endpoint for a model from
    # Amazon Bedrock Marketplace.
    rest_operation update_marketplace_model_endpoint, "UpdateMarketplaceModelEndpoint", ::AWS::Bedrock::UpdateMarketplaceModelEndpointRequest, ::AWS::Bedrock::UpdateMarketplaceModelEndpointResponse, "PATCH", "/marketplace-model/endpoints/{endpointArn}", path_shape: "UpdateMarketplaceModelEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deploys a custom model for on-demand inference in Amazon Bedrock.
    # After you deploy your custom model, you use the deployment's Amazon
    # Resource Name (ARN) as the `modelId` parameter when you submit prompts
    # and generate responses with model inference.
    #
    # For more information about setting up on-demand inference for custom
    # models, see [Set up inference for a custom
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html).
    #
    # The following actions are related to the `CreateCustomModelDeployment`
    # operation:
    #
    # - [GetCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetCustomModelDeployment.html)
    # - [ListCustomModelDeployments](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListCustomModelDeployments.html)
    # - [DeleteCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_DeleteCustomModelDeployment.html)
    rest_operation create_custom_model_deployment, "CreateCustomModelDeployment", ::AWS::Bedrock::CreateCustomModelDeploymentRequest, ::AWS::Bedrock::CreateCustomModelDeploymentResponse, "POST", "/model-customization/custom-model-deployments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Deletes a custom model deployment. This operation stops the deployment
    # and removes it from your account. After deletion, the deployment ARN
    # can no longer be used for inference requests.
    #
    # The following actions are related to the `DeleteCustomModelDeployment`
    # operation:
    #
    # - [CreateCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateCustomModelDeployment.html)
    # - [GetCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetCustomModelDeployment.html)
    # - [ListCustomModelDeployments](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListCustomModelDeployments.html)
    rest_operation delete_custom_model_deployment, "DeleteCustomModelDeployment", ::AWS::Bedrock::DeleteCustomModelDeploymentRequest, ::AWS::Bedrock::DeleteCustomModelDeploymentResponse, "DELETE", "/model-customization/custom-model-deployments/{customModelDeploymentIdentifier}", path_shape: "DeleteCustomModelDeploymentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a custom model deployment, including its
    # status, configuration, and metadata. Use this operation to monitor the
    # deployment status and retrieve details needed for inference requests.
    #
    # The following actions are related to the `GetCustomModelDeployment`
    # operation:
    #
    # - [CreateCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateCustomModelDeployment.html)
    # - [ListCustomModelDeployments](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListCustomModelDeployments.html)
    # - [DeleteCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_DeleteCustomModelDeployment.html)
    rest_operation get_custom_model_deployment, "GetCustomModelDeployment", ::AWS::Bedrock::GetCustomModelDeploymentRequest, ::AWS::Bedrock::GetCustomModelDeploymentResponse, "GET", "/model-customization/custom-model-deployments/{customModelDeploymentIdentifier}", path_shape: "GetCustomModelDeploymentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists custom model deployments in your account. You can filter the
    # results by creation time, name, status, and associated model. Use this
    # operation to manage and monitor your custom model deployments.
    #
    # We recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    #
    # The following actions are related to the `ListCustomModelDeployments`
    # operation:
    #
    # - [CreateCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateCustomModelDeployment.html)
    # - [GetCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetCustomModelDeployment.html)
    # - [DeleteCustomModelDeployment](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_DeleteCustomModelDeployment.html)
    rest_operation list_custom_model_deployments, "ListCustomModelDeployments", ::AWS::Bedrock::ListCustomModelDeploymentsRequest, ::AWS::Bedrock::ListCustomModelDeploymentsResponse, "GET", "/model-customization/custom-model-deployments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates a custom model deployment with a new custom model. This allows
    # you to deploy updated models without creating new deployment
    # endpoints.
    rest_operation update_custom_model_deployment, "UpdateCustomModelDeployment", ::AWS::Bedrock::UpdateCustomModelDeploymentRequest, ::AWS::Bedrock::UpdateCustomModelDeploymentResponse, "PATCH", "/model-customization/custom-model-deployments/{customModelDeploymentIdentifier}", path_shape: "UpdateCustomModelDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new custom model in Amazon Bedrock. After the model is
    # active, you can use it for inference.
    #
    # You can provide the model data source in one of the following ways:
    #
    # - `customModelDataSource` — Specify a SageMaker AI model package
    #   ARN. Amazon Bedrock resolves the model package to retrieve the model
    #   artifacts. This is the preferred method for new SageMaker AI
    #   training outputs.
    # - `modelSourceConfig` — Specify an Amazon S3 URI pointing to the
    #   Amazon-managed Amazon S3 bucket containing your model artifacts.
    #
    # To use the model for inference, you must purchase Provisioned
    # Throughput for it. You can't use On-demand inference with these custom
    # models. For more information about Provisioned Throughput, see
    # [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html).
    #
    # The model appears in `ListCustomModels` with a `customizationType` of
    # `imported`. To track the status of the new model, you use the
    # `GetCustomModel` API operation. The model can be in the following
    # states:
    #
    # - `Creating` - Initial state during validation and registration
    # - `Active` - Model is ready for use in inference
    # - `Failed` - Creation process encountered an error
    #
    # **Related APIs**
    #
    # - [GetCustomModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetCustomModel.html)
    # - [ListCustomModels](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListCustomModels.html)
    # - [DeleteCustomModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_DeleteCustomModel.html)
    rest_operation create_custom_model, "CreateCustomModel", ::AWS::Bedrock::CreateCustomModelRequest, ::AWS::Bedrock::CreateCustomModelResponse, "POST", "/custom-models/create-custom-model",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Deletes a custom model that you created earlier. For more information,
    # see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation delete_custom_model, "DeleteCustomModel", ::AWS::Bedrock::DeleteCustomModelRequest, ::AWS::Bedrock::DeleteCustomModelResponse, "DELETE", "/custom-models/{modelIdentifier}", path_shape: "DeleteCustomModelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the properties associated with a Amazon Bedrock custom model that
    # you have created. For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation get_custom_model, "GetCustomModel", ::AWS::Bedrock::GetCustomModelRequest, ::AWS::Bedrock::GetCustomModelResponse, "GET", "/custom-models/{modelIdentifier}", path_shape: "GetCustomModelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of the custom models that you have created with the
    # `CreateModelCustomizationJob` operation.
    #
    # For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_custom_models, "ListCustomModels", ::AWS::Bedrock::ListCustomModelsRequest, ::AWS::Bedrock::ListCustomModelsResponse, "GET", "/custom-models",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the account-wide data retention mode for Amazon Bedrock.
    rest_operation get_account_data_retention, "GetAccountDataRetention", ::AWS::Bedrock::GetAccountDataRetentionRequest, ::AWS::Bedrock::GetAccountDataRetentionResponse, "GET", "/data-retention",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Sets the account-wide data retention mode for Amazon Bedrock.
    rest_operation put_account_data_retention, "PutAccountDataRetention", ::AWS::Bedrock::PutAccountDataRetentionRequest, ::AWS::Bedrock::PutAccountDataRetentionResponse, "PUT", "/data-retention",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes your account's retention storage configuration for a model
    # provider. Deleting an absent configuration succeeds. You do not need
    # to participate in the program to delete the configuration. You can
    # delete it even if your account is ineligible or its eligibility is
    # revoked.
    rest_operation delete_account_data_retention_storage, "DeleteAccountDataRetentionStorage", ::AWS::Bedrock::DeleteAccountDataRetentionStorageRequest, ::AWS::Bedrock::DeleteAccountDataRetentionStorageResponse, "DELETE", "/v1/data_retention/storage/{modelProvider}", path_shape: "DeleteAccountDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the organization's retention storage configuration for a model
    # provider. The caller must be the organization's management account or
    # a delegated administrator. Deleting an absent configuration succeeds;
    # no program participation is required to delete.
    rest_operation delete_organization_data_retention_storage, "DeleteOrganizationDataRetentionStorage", ::AWS::Bedrock::DeleteOrganizationDataRetentionStorageRequest, ::AWS::Bedrock::DeleteOrganizationDataRetentionStorageResponse, "DELETE", "/v1/data_retention/organization-storage/{modelProvider}", path_shape: "DeleteOrganizationDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a project's retention storage configuration for a model
    # provider. Deleting an absent configuration on an active project
    # succeeds. If the project does not exist or your account does not own
    # it, the operation returns `ResourceNotFoundException`. For an archived
    # project, the operation returns `ValidationException`. You can read the
    # archived project's stored configuration until Amazon Bedrock purges
    # the project. You do not need to participate in the program to delete
    # the configuration.
    rest_operation delete_project_data_retention_storage, "DeleteProjectDataRetentionStorage", ::AWS::Bedrock::DeleteProjectDataRetentionStorageRequest, ::AWS::Bedrock::DeleteProjectDataRetentionStorageResponse, "DELETE", "/v1/projects/{projectIdentifier}/data_retention/storage/{modelProvider}", path_shape: "DeleteProjectDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns your account's stored retention storage configuration for a
    # model provider. Amazon Bedrock determines whether the configuration
    # applies when processing an inference request. Returns
    # `ResourceNotFoundException` when no configuration exists.
    rest_operation get_account_data_retention_storage, "GetAccountDataRetentionStorage", ::AWS::Bedrock::GetAccountDataRetentionStorageRequest, ::AWS::Bedrock::GetAccountDataRetentionStorageResponse, "GET", "/v1/data_retention/storage/{modelProvider}", path_shape: "GetAccountDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the organization's retention storage configuration for a model
    # provider. The caller must be the organization's management account or
    # a delegated administrator. Returns ResourceNotFoundException when no
    # configuration exists.
    rest_operation get_organization_data_retention_storage, "GetOrganizationDataRetentionStorage", ::AWS::Bedrock::GetOrganizationDataRetentionStorageRequest, ::AWS::Bedrock::GetOrganizationDataRetentionStorageResponse, "GET", "/v1/data_retention/organization-storage/{modelProvider}", path_shape: "GetOrganizationDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a project's retention storage configuration for a model
    # provider. Returns ResourceNotFoundException when the project does not
    # exist, is not owned by the calling account, or has no configuration.
    rest_operation get_project_data_retention_storage, "GetProjectDataRetentionStorage", ::AWS::Bedrock::GetProjectDataRetentionStorageRequest, ::AWS::Bedrock::GetProjectDataRetentionStorageResponse, "GET", "/v1/projects/{projectIdentifier}/data_retention/storage/{modelProvider}", path_shape: "GetProjectDataRetentionStorageRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or replaces the calling account's retention storage record for
    # a model provider. Amazon Bedrock identifies the account from your
    # authenticated request. Requires resolved trusted access eligibility
    # for a storage-capable program of the provider at a covering scope;
    # otherwise returns ConflictException. Writes replace the whole record;
    # the last write wins.
    #
    # For `customer_managed` destinations, Amazon Bedrock validates the
    # caller's and service's access to the bucket and key before saving the
    # configuration. The bucket and key must be in the AWS Region where you
    # register the configuration. Validation failures reject the write.
    rest_operation put_account_data_retention_storage, "PutAccountDataRetentionStorage", ::AWS::Bedrock::PutAccountDataRetentionStorageRequest, ::AWS::Bedrock::PutAccountDataRetentionStorageResponse, "PUT", "/v1/data_retention/storage/{modelProvider}", path_shape: "PutAccountDataRetentionStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or replaces the organization's retention storage record for a
    # model provider. The organization is resolved from the authenticated
    # caller's management context; the caller must be the organization's
    # management account or a delegated administrator. Requires resolved
    # organization-scope trusted access eligibility for a storage-capable
    # program of the provider; otherwise returns ConflictException. Writes
    # replace the whole record; the last write wins.
    #
    # For `customer_managed` destinations, Amazon Bedrock validates the
    # caller's and service's access to the bucket and key before saving the
    # configuration. The bucket and key must be in the AWS Region where you
    # register the configuration. Validation failures reject the write.
    rest_operation put_organization_data_retention_storage, "PutOrganizationDataRetentionStorage", ::AWS::Bedrock::PutOrganizationDataRetentionStorageRequest, ::AWS::Bedrock::PutOrganizationDataRetentionStorageResponse, "PUT", "/v1/data_retention/organization-storage/{modelProvider}", path_shape: "PutOrganizationDataRetentionStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or replaces a project's retention storage record for a model
    # provider. The project must be active in this AWS Region and owned by
    # the calling account. A missing or unowned project returns
    # `ResourceNotFoundException`; an archived project returns
    # `ValidationException`.
    #
    # Requires applicable project, account, or organization approval for a
    # storage-capable trusted access program of the provider, with no
    # applicable revocation. Otherwise, the operation returns
    # `ConflictException`. Enrollment is not required to save the
    # configuration.
    #
    # The request replaces the complete stored configuration. The last
    # successful write wins.
    #
    # For `customer_managed` destinations, Amazon Bedrock validates the
    # caller's and service's access to the bucket and key before saving the
    # configuration. The bucket and key must be in the AWS Region where you
    # register the configuration. Validation failures reject the write.
    rest_operation put_project_data_retention_storage, "PutProjectDataRetentionStorage", ::AWS::Bedrock::PutProjectDataRetentionStorageRequest, ::AWS::Bedrock::PutProjectDataRetentionStorageResponse, "PUT", "/v1/projects/{projectIdentifier}/data_retention/storage/{modelProvider}", path_shape: "PutProjectDataRetentionStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the account-level enforced guardrail configuration.
    rest_operation delete_enforced_guardrail_configuration, "DeleteEnforcedGuardrailConfiguration", ::AWS::Bedrock::DeleteEnforcedGuardrailConfigurationRequest, ::AWS::Bedrock::DeleteEnforcedGuardrailConfigurationResponse, "DELETE", "/enforcedGuardrailsConfiguration/{configId}", path_shape: "DeleteEnforcedGuardrailConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the account-level enforced guardrail configurations.
    rest_operation list_enforced_guardrails_configuration, "ListEnforcedGuardrailsConfiguration", ::AWS::Bedrock::ListEnforcedGuardrailsConfigurationRequest, ::AWS::Bedrock::ListEnforcedGuardrailsConfigurationResponse, "GET", "/enforcedGuardrailsConfiguration",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets the account-level enforced guardrail configuration.
    rest_operation put_enforced_guardrail_configuration, "PutEnforcedGuardrailConfiguration", ::AWS::Bedrock::PutEnforcedGuardrailConfigurationRequest, ::AWS::Bedrock::PutEnforcedGuardrailConfigurationResponse, "PUT", "/enforcedGuardrailsConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a batch of evaluation jobs. An evaluation job can only be
    # deleted if it has following status `FAILED`, `COMPLETED`, and
    # `STOPPED`. You can request up to 25 model evaluation jobs be deleted
    # in a single request.
    rest_operation batch_delete_evaluation_job, "BatchDeleteEvaluationJob", ::AWS::Bedrock::BatchDeleteEvaluationJobRequest, ::AWS::Bedrock::BatchDeleteEvaluationJobResponse, "POST", "/evaluation-jobs/batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an evaluation job.
    rest_operation create_evaluation_job, "CreateEvaluationJob", ::AWS::Bedrock::CreateEvaluationJobRequest, ::AWS::Bedrock::CreateEvaluationJobResponse, "POST", "/evaluation-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an evaluation job, such as the status of the
    # job.
    rest_operation get_evaluation_job, "GetEvaluationJob", ::AWS::Bedrock::GetEvaluationJobRequest, ::AWS::Bedrock::GetEvaluationJobResponse, "GET", "/evaluation-jobs/{jobIdentifier}", path_shape: "GetEvaluationJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all existing evaluation jobs.
    rest_operation list_evaluation_jobs, "ListEvaluationJobs", ::AWS::Bedrock::ListEvaluationJobsRequest, ::AWS::Bedrock::ListEvaluationJobsResponse, "GET", "/evaluation-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Stops an evaluation job that is current being created or running.
    rest_operation stop_evaluation_job, "StopEvaluationJob", ::AWS::Bedrock::StopEvaluationJobRequest, ::AWS::Bedrock::StopEvaluationJobResponse, "POST", "/evaluation-job/{jobIdentifier}/stop", path_shape: "StopEvaluationJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a guardrail to block topics and to implement safeguards for
    # your generative AI applications.
    #
    # You can configure the following policies in a guardrail to avoid
    # undesirable and harmful content, filter out denied topics and words,
    # and remove sensitive information for privacy protection.
    #
    # - **Content filters** - Adjust filter strengths to block input prompts
    #   or model responses containing harmful content.
    # - **Denied topics** - Define a set of topics that are undesirable in
    #   the context of your application. These topics will be blocked if
    #   detected in user queries or model responses.
    # - **Word filters** - Configure filters to block undesirable words,
    #   phrases, and profanity. Such words can include offensive terms,
    #   competitor names etc.
    # - **Sensitive information filters** - Block or mask sensitive
    #   information such as personally identifiable information (PII) or
    #   custom regex in user inputs and model responses.
    #
    # In addition to the above policies, you can also configure the messages
    # to be returned to the user if a user input or model response is in
    # violation of the policies defined in the guardrail.
    #
    # For more information, see [Amazon Bedrock
    # Guardrails](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails.html)
    # in the *Amazon Bedrock User Guide*.
    rest_operation create_guardrail, "CreateGuardrail", ::AWS::Bedrock::CreateGuardrailRequest, ::AWS::Bedrock::CreateGuardrailResponse, "POST", "/guardrails",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Gets details about a guardrail. If you don't specify a version, the
    # response returns details for the `DRAFT` version.
    rest_operation get_guardrail, "GetGuardrail", ::AWS::Bedrock::GetGuardrailRequest, ::AWS::Bedrock::GetGuardrailResponse, "GET", "/guardrails/{guardrailIdentifier}", path_shape: "GetGuardrailRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a guardrail with the values you specify.
    #
    # - Specify a `name` and optional `description`.
    # - Specify messages for when the guardrail successfully blocks a prompt
    #   or a model response in the `blockedInputMessaging` and
    #   `blockedOutputsMessaging` fields.
    # - Specify topics for the guardrail to deny in the `topicPolicyConfig`
    #   object. Each
    #   [GuardrailTopicConfig](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GuardrailTopicConfig.html)
    #   object in the `topicsConfig` list pertains to one topic. Give a
    #   `name` and `description` so that the guardrail can properly identify
    #   the topic.
    # - Specify `DENY` in the `type` field.
    # - (Optional) Provide up to five prompts that you would categorize as
    #   belonging to the topic in the `examples` list.
    #
    # Specify filter strengths for the harmful categories defined in Amazon
    # Bedrock in the `contentPolicyConfig` object. Each
    # [GuardrailContentFilterConfig](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GuardrailContentFilterConfig.html)
    # object in the `filtersConfig` list pertains to a harmful category. For
    # more information, see [Content
    # filters](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-content-filters).
    # For more information about the fields in a content filter, see
    # [GuardrailContentFilterConfig](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GuardrailContentFilterConfig.html).
    #
    # - Specify the category in the `type` field.
    # - Specify the strength of the filter for prompts in the
    #   `inputStrength` field and for model responses in the `strength`
    #   field of the
    #   [GuardrailContentFilterConfig](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GuardrailContentFilterConfig.html).
    #
    # (Optional) For security, include the ARN of a KMS key in the
    # `kmsKeyId` field.
    rest_operation update_guardrail, "UpdateGuardrail", ::AWS::Bedrock::UpdateGuardrailRequest, ::AWS::Bedrock::UpdateGuardrailResponse, "PUT", "/guardrails/{guardrailIdentifier}", path_shape: "UpdateGuardrailRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a guardrail.
    #
    # - To delete a guardrail, only specify the ARN of the guardrail in the
    #   `guardrailIdentifier` field. If you delete a guardrail, all of its
    #   versions will be deleted.
    # - To delete a version of a guardrail, specify the ARN of the guardrail
    #   in the `guardrailIdentifier` field and the version in the
    #   `guardrailVersion` field.
    rest_operation delete_guardrail, "DeleteGuardrail", ::AWS::Bedrock::DeleteGuardrailRequest, ::AWS::Bedrock::DeleteGuardrailResponse, "DELETE", "/guardrails/{guardrailIdentifier}", path_shape: "DeleteGuardrailRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists details about all the guardrails in an account. To list the
    # `DRAFT` version of all your guardrails, don't specify the
    # `guardrailIdentifier` field. To list all versions of a guardrail,
    # specify the ARN of the guardrail in the `guardrailIdentifier` field.
    #
    # You can set the maximum number of results to return in a response in
    # the `maxResults` field. If there are more results than the number you
    # set, the response returns a `nextToken` that you can send in another
    # `ListGuardrails` request to see the next batch of results.
    rest_operation list_guardrails, "ListGuardrails", ::AWS::Bedrock::ListGuardrailsRequest, ::AWS::Bedrock::ListGuardrailsResponse, "GET", "/guardrails",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a version of the guardrail. Use this API to create a snapshot
    # of the guardrail when you are satisfied with a configuration, or to
    # compare the configuration with another version.
    rest_operation create_guardrail_version, "CreateGuardrailVersion", ::AWS::Bedrock::CreateGuardrailVersionRequest, ::AWS::Bedrock::CreateGuardrailVersionResponse, "POST", "/guardrails/{guardrailIdentifier}", path_shape: "CreateGuardrailVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an application inference profile to track metrics and costs
    # when invoking a model. To create an application inference profile for
    # a foundation model in one region, specify the ARN of the model in that
    # region. To create an application inference profile for a foundation
    # model across multiple regions, specify the ARN of the system-defined
    # inference profile that contains the regions that you want to route
    # requests to. For more information, see [Increase throughput and
    # resilience with cross-region inference in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html).
    # in the Amazon Bedrock User Guide.
    rest_operation create_inference_profile, "CreateInferenceProfile", ::AWS::Bedrock::CreateInferenceProfileRequest, ::AWS::Bedrock::CreateInferenceProfileResponse, "POST", "/inference-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Gets information about an inference profile. For more information, see
    # [Increase throughput and resilience with cross-region inference in
    # Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html).
    # in the Amazon Bedrock User Guide.
    rest_operation get_inference_profile, "GetInferenceProfile", ::AWS::Bedrock::GetInferenceProfileRequest, ::AWS::Bedrock::GetInferenceProfileResponse, "GET", "/inference-profiles/{inferenceProfileIdentifier}", path_shape: "GetInferenceProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an application inference profile. For more information, see
    # [Increase throughput and resilience with cross-region inference in
    # Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html).
    # in the Amazon Bedrock User Guide.
    rest_operation delete_inference_profile, "DeleteInferenceProfile", ::AWS::Bedrock::DeleteInferenceProfileRequest, ::AWS::Bedrock::DeleteInferenceProfileResponse, "DELETE", "/inference-profiles/{inferenceProfileIdentifier}", path_shape: "DeleteInferenceProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of inference profiles that you can use. For more
    # information, see [Increase throughput and resilience with cross-region
    # inference in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html).
    # in the Amazon Bedrock User Guide.
    rest_operation list_inference_profiles, "ListInferenceProfiles", ::AWS::Bedrock::ListInferenceProfilesRequest, ::AWS::Bedrock::ListInferenceProfilesResponse, "GET", "/inference-profiles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Delete the invocation logging.
    rest_operation delete_model_invocation_logging_configuration, "DeleteModelInvocationLoggingConfiguration", ::AWS::Bedrock::DeleteModelInvocationLoggingConfigurationRequest, ::AWS::Bedrock::DeleteModelInvocationLoggingConfigurationResponse, "DELETE", "/logging/modelinvocations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException]

    # Get the current configuration values for model invocation logging.
    rest_operation get_model_invocation_logging_configuration, "GetModelInvocationLoggingConfiguration", ::AWS::Bedrock::GetModelInvocationLoggingConfigurationRequest, ::AWS::Bedrock::GetModelInvocationLoggingConfigurationResponse, "GET", "/logging/modelinvocations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException]

    # Set the configuration values for model invocation logging.
    rest_operation put_model_invocation_logging_configuration, "PutModelInvocationLoggingConfiguration", ::AWS::Bedrock::PutModelInvocationLoggingConfigurationRequest, ::AWS::Bedrock::PutModelInvocationLoggingConfigurationResponse, "PUT", "/logging/modelinvocations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Copies a model to another region so that it can be used there. For
    # more information, see [Copy models to be used in other
    # regions](https://docs.aws.amazon.com/bedrock/latest/userguide/copy-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation create_model_copy_job, "CreateModelCopyJob", ::AWS::Bedrock::CreateModelCopyJobRequest, ::AWS::Bedrock::CreateModelCopyJobResponse, "POST", "/model-copy-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyTagsException],
      idempotency_token: true

    # Retrieves information about a model copy job. For more information,
    # see [Copy models to be used in other
    # regions](https://docs.aws.amazon.com/bedrock/latest/userguide/copy-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation get_model_copy_job, "GetModelCopyJob", ::AWS::Bedrock::GetModelCopyJobRequest, ::AWS::Bedrock::GetModelCopyJobResponse, "GET", "/model-copy-jobs/{jobArn}", path_shape: "GetModelCopyJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of model copy jobs that you have submitted. You can
    # filter the jobs to return based on one or more criteria. For more
    # information, see [Copy models to be used in other
    # regions](https://docs.aws.amazon.com/bedrock/latest/userguide/copy-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_model_copy_jobs, "ListModelCopyJobs", ::AWS::Bedrock::ListModelCopyJobsRequest, ::AWS::Bedrock::ListModelCopyJobsResponse, "GET", "/model-copy-jobs",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a model import job to import model that you have customized in
    # other environments, such as Amazon SageMaker. For more information,
    # see [Import a customized
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html)
    rest_operation create_model_import_job, "CreateModelImportJob", ::AWS::Bedrock::CreateModelImportJobRequest, ::AWS::Bedrock::CreateModelImportJobResponse, "POST", "/model-import-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException]

    # Deletes a custom model that you imported earlier. For more
    # information, see [Import a customized
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation delete_imported_model, "DeleteImportedModel", ::AWS::Bedrock::DeleteImportedModelRequest, ::AWS::Bedrock::DeleteImportedModelResponse, "DELETE", "/imported-models/{modelIdentifier}", path_shape: "DeleteImportedModelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets properties associated with a customized model you imported.
    rest_operation get_imported_model, "GetImportedModel", ::AWS::Bedrock::GetImportedModelRequest, ::AWS::Bedrock::GetImportedModelResponse, "GET", "/imported-models/{modelIdentifier}", path_shape: "GetImportedModelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the properties associated with import model job, including
    # the status of the job. For more information, see [Import a customized
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation get_model_import_job, "GetModelImportJob", ::AWS::Bedrock::GetModelImportJobRequest, ::AWS::Bedrock::GetModelImportJobResponse, "GET", "/model-import-jobs/{jobIdentifier}", path_shape: "GetModelImportJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of models you've imported. You can filter the results
    # to return based on one or more criteria. For more information, see
    # [Import a customized
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_imported_models, "ListImportedModels", ::AWS::Bedrock::ListImportedModelsRequest, ::AWS::Bedrock::ListImportedModelsResponse, "GET", "/imported-models",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of import jobs you've submitted. You can filter the
    # results to return based on one or more criteria. For more information,
    # see [Import a customized
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_model_import_jobs, "ListModelImportJobs", ::AWS::Bedrock::ListModelImportJobsRequest, ::AWS::Bedrock::ListModelImportJobsResponse, "GET", "/model-import-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a batch inference job to invoke a model on multiple prompts.
    # Format your data according to [Format your inference
    # data](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-data)
    # and upload it to an Amazon S3 bucket. For more information, see
    # [Process multiple prompts with batch
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference.html).
    #
    # The response returns a `jobArn` that you can use to stop or get
    # details about the job.
    rest_operation create_model_invocation_job, "CreateModelInvocationJob", ::AWS::Bedrock::CreateModelInvocationJobRequest, ::AWS::Bedrock::CreateModelInvocationJobResponse, "POST", "/model-invocation-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets details about a batch inference job. For more information, see
    # [Monitor batch inference
    # jobs](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-monitor)
    rest_operation get_model_invocation_job, "GetModelInvocationJob", ::AWS::Bedrock::GetModelInvocationJobRequest, ::AWS::Bedrock::GetModelInvocationJobResponse, "GET", "/model-invocation-job/{jobIdentifier}", path_shape: "GetModelInvocationJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all batch inference jobs in the account. For more information,
    # see [View details about a batch inference
    # job](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-view.html).
    rest_operation list_model_invocation_jobs, "ListModelInvocationJobs", ::AWS::Bedrock::ListModelInvocationJobsRequest, ::AWS::Bedrock::ListModelInvocationJobsResponse, "GET", "/model-invocation-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Stops a batch inference job. You're only charged for tokens that were
    # already processed. For more information, see [Stop a batch inference
    # job](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-stop.html).
    rest_operation stop_model_invocation_job, "StopModelInvocationJob", ::AWS::Bedrock::StopModelInvocationJobRequest, ::AWS::Bedrock::StopModelInvocationJobResponse, "POST", "/model-invocation-job/{jobIdentifier}/stop", path_shape: "StopModelInvocationJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get details about a Amazon Bedrock foundation model.
    rest_operation get_foundation_model, "GetFoundationModel", ::AWS::Bedrock::GetFoundationModelRequest, ::AWS::Bedrock::GetFoundationModelResponse, "GET", "/foundation-models/{modelIdentifier}", path_shape: "GetFoundationModelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists Amazon Bedrock foundation models that you can use. You can
    # filter the results with the request parameters. For more information,
    # see [Foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/foundation-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_foundation_models, "ListFoundationModels", ::AWS::Bedrock::ListFoundationModelsRequest, ::AWS::Bedrock::ListFoundationModelsResponse, "GET", "/foundation-models",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Archives a project. Archiving is terminal; there is no delete.
    # Archiving an already-archived project succeeds without effect. The
    # default project cannot be archived.
    rest_operation archive_project, "ArchiveProject", ::AWS::Bedrock::ArchiveProjectRequest, ::AWS::Bedrock::ArchiveProjectResponse, "POST", "/projects/{projectIdentifier}/archive", path_shape: "ArchiveProjectRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a project: a workload boundary within the account that
    # inference requests can be associated with.
    rest_operation create_project, "CreateProject", ::AWS::Bedrock::CreateProjectRequest, ::AWS::Bedrock::CreateProjectResponse, "POST", "/projects",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a project.
    rest_operation get_project, "GetProject", ::AWS::Bedrock::GetProjectRequest, ::AWS::Bedrock::GetProjectResponse, "GET", "/projects/{projectIdentifier}", path_shape: "GetProjectRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the account's projects. Results are paginated: when the response
    # includes `nextToken`, pass it in the next request to fetch the
    # following page. Page size is 1-100, default 20. By default every
    # project is returned regardless of status; set `statusFilter` to list
    # only active or only archived projects.
    rest_operation list_projects, "ListProjects", ::AWS::Bedrock::ListProjectsRequest, ::AWS::Bedrock::ListProjectsResponse, "GET", "/projects",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates one mutable project field per call: exactly one of `name` or
    # `dataRetention` must be set. The default project and archived projects
    # cannot be updated.
    rest_operation update_project, "UpdateProject", ::AWS::Bedrock::UpdateProjectRequest, ::AWS::Bedrock::UpdateProjectResponse, "POST", "/projects/{projectIdentifier}", path_shape: "UpdateProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a prompt router that manages the routing of requests between
    # multiple foundation models based on the routing criteria.
    rest_operation create_prompt_router, "CreatePromptRouter", ::AWS::Bedrock::CreatePromptRouterRequest, ::AWS::Bedrock::CreatePromptRouterResponse, "POST", "/prompt-routers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Retrieves details about a prompt router.
    rest_operation get_prompt_router, "GetPromptRouter", ::AWS::Bedrock::GetPromptRouterRequest, ::AWS::Bedrock::GetPromptRouterResponse, "GET", "/prompt-routers/{promptRouterArn}", path_shape: "GetPromptRouterRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a specified prompt router. This action cannot be undone.
    rest_operation delete_prompt_router, "DeletePromptRouter", ::AWS::Bedrock::DeletePromptRouterRequest, ::AWS::Bedrock::DeletePromptRouterResponse, "DELETE", "/prompt-routers/{promptRouterArn}", path_shape: "DeletePromptRouterRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of prompt routers.
    rest_operation list_prompt_routers, "ListPromptRouters", ::AWS::Bedrock::ListPromptRoutersRequest, ::AWS::Bedrock::ListPromptRoutersResponse, "GET", "/prompt-routers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates dedicated throughput for a base or custom model with the model
    # units and for the duration that you specify. For pricing details, see
    # [Amazon Bedrock Pricing](http://aws.amazon.com/bedrock/pricing/). For
    # more information, see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation create_provisioned_model_throughput, "CreateProvisionedModelThroughput", ::AWS::Bedrock::CreateProvisionedModelThroughputRequest, ::AWS::Bedrock::CreateProvisionedModelThroughputResponse, "POST", "/provisioned-model-throughput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Deletes a Provisioned Throughput. You can't delete a Provisioned
    # Throughput before the commitment term is over. For more information,
    # see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation delete_provisioned_model_throughput, "DeleteProvisionedModelThroughput", ::AWS::Bedrock::DeleteProvisionedModelThroughputRequest, ::AWS::Bedrock::DeleteProvisionedModelThroughputResponse, "DELETE", "/provisioned-model-throughput/{provisionedModelId}", path_shape: "DeleteProvisionedModelThroughputRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns details for a Provisioned Throughput. For more information,
    # see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation get_provisioned_model_throughput, "GetProvisionedModelThroughput", ::AWS::Bedrock::GetProvisionedModelThroughputRequest, ::AWS::Bedrock::GetProvisionedModelThroughputResponse, "GET", "/provisioned-model-throughput/{provisionedModelId}", path_shape: "GetProvisionedModelThroughputRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Provisioned Throughputs in the account. For more
    # information, see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_provisioned_model_throughputs, "ListProvisionedModelThroughputs", ::AWS::Bedrock::ListProvisionedModelThroughputsRequest, ::AWS::Bedrock::ListProvisionedModelThroughputsResponse, "GET", "/provisioned-model-throughputs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the name or associated model for a Provisioned Throughput. For
    # more information, see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation update_provisioned_model_throughput, "UpdateProvisionedModelThroughput", ::AWS::Bedrock::UpdateProvisionedModelThroughputRequest, ::AWS::Bedrock::UpdateProvisionedModelThroughputResponse, "PATCH", "/provisioned-model-throughput/{provisionedModelId}", path_shape: "UpdateProvisionedModelThroughputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a previously created Bedrock resource policy.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Bedrock::DeleteResourcePolicyRequest, ::AWS::Bedrock::DeleteResourcePolicyResponse, "DELETE", "/resource-policy/{resourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the resource policy document for a Bedrock resource
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Bedrock::GetResourcePolicyRequest, ::AWS::Bedrock::GetResourcePolicyResponse, "GET", "/resource-policy/{resourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds a resource policy for a Bedrock resource.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::Bedrock::PutResourcePolicyRequest, ::AWS::Bedrock::PutResourcePolicyResponse, "POST", "/resource-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Request a model access agreement for the specified model.
    rest_operation create_foundation_model_agreement, "CreateFoundationModelAgreement", ::AWS::Bedrock::CreateFoundationModelAgreementRequest, ::AWS::Bedrock::CreateFoundationModelAgreementResponse, "POST", "/create-foundation-model-agreement",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete the model access agreement for the specified model.
    rest_operation delete_foundation_model_agreement, "DeleteFoundationModelAgreement", ::AWS::Bedrock::DeleteFoundationModelAgreementRequest, ::AWS::Bedrock::DeleteFoundationModelAgreementResponse, "POST", "/delete-foundation-model-agreement",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get information about the Foundation model availability.
    rest_operation get_foundation_model_availability, "GetFoundationModelAvailability", ::AWS::Bedrock::GetFoundationModelAvailabilityRequest, ::AWS::Bedrock::GetFoundationModelAvailabilityResponse, "GET", "/foundation-model-availability/{modelId}", path_shape: "GetFoundationModelAvailabilityRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the offers associated with the specified model.
    rest_operation list_foundation_model_agreement_offers, "ListFoundationModelAgreementOffers", ::AWS::Bedrock::ListFoundationModelAgreementOffersRequest, ::AWS::Bedrock::ListFoundationModelAgreementOffersResponse, "GET", "/list-foundation-model-agreement-offers/{modelId}", path_shape: "ListFoundationModelAgreementOffersRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the tags associated with the specified resource.
    #
    # For more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Bedrock::ListTagsForResourceRequest, ::AWS::Bedrock::ListTagsForResourceResponse, "POST", "/listTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associate tags with a resource. For more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation tag_resource, "TagResource", ::AWS::Bedrock::TagResourceRequest, ::AWS::Bedrock::TagResourceResponse, "POST", "/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException]

    # Remove one or more tags from a resource. For more information, see
    # [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation untag_resource, "UntagResource", ::AWS::Bedrock::UntagResourceRequest, ::AWS::Bedrock::UntagResourceResponse, "POST", "/untagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a fine-tuning job to customize a base model.
    #
    # You specify the base foundation model and the location of the training
    # data. After the model-customization job completes successfully, your
    # custom model resource will be ready to use. Amazon Bedrock returns
    # validation loss metrics and output generations after the job
    # completes.
    #
    # For information on the format of training and validation data, see
    # [Prepare the
    # datasets](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-prepare.html).
    #
    # Model-customization jobs are asynchronous and the completion time
    # depends on the base model and the training/validation data size. To
    # monitor a job, use the `GetModelCustomizationJob` operation to
    # retrieve the job status.
    #
    # For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation create_model_customization_job, "CreateModelCustomizationJob", ::AWS::Bedrock::CreateModelCustomizationJobRequest, ::AWS::Bedrock::CreateModelCustomizationJobResponse, "POST", "/model-customization-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Retrieves the properties associated with a model-customization job,
    # including the status of the job. For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation get_model_customization_job, "GetModelCustomizationJob", ::AWS::Bedrock::GetModelCustomizationJobRequest, ::AWS::Bedrock::GetModelCustomizationJobResponse, "GET", "/model-customization-jobs/{jobIdentifier}", path_shape: "GetModelCustomizationJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of model customization jobs that you have submitted.
    # You can filter the jobs to return based on one or more criteria.
    #
    # For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation list_model_customization_jobs, "ListModelCustomizationJobs", ::AWS::Bedrock::ListModelCustomizationJobsRequest, ::AWS::Bedrock::ListModelCustomizationJobsResponse, "GET", "/model-customization-jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Stops an active model customization job. For more information, see
    # [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    rest_operation stop_model_customization_job, "StopModelCustomizationJob", ::AWS::Bedrock::StopModelCustomizationJobRequest, ::AWS::Bedrock::StopModelCustomizationJobResponse, "POST", "/model-customization-jobs/{jobIdentifier}/stop", path_shape: "StopModelCustomizationJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets trusted access program details and resolves participation for
    # your account and its current organization. If you specify a project,
    # Amazon Bedrock resolves participation for the project, including
    # inheritance from the account and organization. Archived projects
    # remain readable until they expire. Returns the same flat summary as a
    # ListTrustedAccessPrograms item. An absent or invisible program returns
    # ResourceNotFoundException.
    rest_operation get_trusted_access_program, "GetTrustedAccessProgram", ::AWS::Bedrock::GetTrustedAccessProgramRequest, ::AWS::Bedrock::GetTrustedAccessProgramResponse, "GET", "/trusted-access-programs/{programIdentifier}", path_shape: "GetTrustedAccessProgramRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the calling account's stored enrollment setting for a trusted
    # access program. The account is derived from the authenticated caller.
    # Use GetTrustedAccessProgram to retrieve the resolved participation
    # status, including organization inheritance. If no enrollment is
    # stored, returns inherit without timestamps.
    rest_operation get_trusted_access_program_account_enrollment, "GetTrustedAccessProgramAccountEnrollment", ::AWS::Bedrock::GetTrustedAccessProgramAccountEnrollmentRequest, ::AWS::Bedrock::GetTrustedAccessProgramAccountEnrollmentResponse, "GET", "/trusted-access-programs/{programIdentifier}/account-enrollment", path_shape: "GetTrustedAccessProgramAccountEnrollmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the current organization's stored enrollment setting for a
    # trusted access program. The organization and payer account are derived
    # from the authenticated context. Requires operation permission and
    # management-account or Bedrock-specific delegated-administrator
    # authority. The setting can differ from the caller's resolved status
    # returned by GetTrustedAccessProgram. If no enrollment is stored,
    # returns inherit without timestamps.
    rest_operation get_trusted_access_program_organization_enrollment, "GetTrustedAccessProgramOrganizationEnrollment", ::AWS::Bedrock::GetTrustedAccessProgramOrganizationEnrollmentRequest, ::AWS::Bedrock::GetTrustedAccessProgramOrganizationEnrollmentResponse, "GET", "/trusted-access-programs/{programIdentifier}/organization-enrollment", path_shape: "GetTrustedAccessProgramOrganizationEnrollmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a named project's stored enrollment setting for a trusted access
    # program. The project must exist in this Region and be owned by the
    # calling account. Archived projects remain readable until they expire.
    # Use GetTrustedAccessProgram with projectIdentifier to retrieve
    # resolved participation, including account and organization
    # inheritance. If no enrollment is stored, returns inherit without
    # timestamps.
    rest_operation get_trusted_access_program_project_enrollment, "GetTrustedAccessProgramProjectEnrollment", ::AWS::Bedrock::GetTrustedAccessProgramProjectEnrollmentRequest, ::AWS::Bedrock::GetTrustedAccessProgramProjectEnrollmentResponse, "GET", "/trusted-access-programs/{programIdentifier}/project-enrollment/{projectIdentifier}", path_shape: "GetTrustedAccessProgramProjectEnrollmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all trusted access programs visible to your account, ordered by
    # program ID. Amazon Bedrock resolves participation for your account and
    # its current organization. If you specify a project, Amazon Bedrock
    # resolves participation for the project, including inheritance from the
    # account and organization. Archived projects remain readable until they
    # expire. Amazon Bedrock returns all visible programs in one response.
    rest_operation list_trusted_access_programs, "ListTrustedAccessPrograms", ::AWS::Bedrock::ListTrustedAccessProgramsRequest, ::AWS::Bedrock::ListTrustedAccessProgramsResponse, "GET", "/trusted-access-programs",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets your account's enrollment preference for a trusted access
    # program. Amazon Bedrock identifies the account from your authenticated
    # request. To enable enrollment, your account needs applicable approval
    # and no applicable revocation, including when you repeat an enabled
    # setting. Otherwise, Amazon Bedrock returns `ConflictException` and
    # preserves the stored setting. With the required permissions, you can
    # set `disabled` or `inherit` even if your account is ineligible or its
    # eligibility is revoked.
    rest_operation put_trusted_access_program_account_enrollment, "PutTrustedAccessProgramAccountEnrollment", ::AWS::Bedrock::PutTrustedAccessProgramAccountEnrollmentRequest, ::AWS::Bedrock::PutTrustedAccessProgramAccountEnrollmentResponse, "PUT", "/trusted-access-programs/{programIdentifier}/account-enrollment", path_shape: "PutTrustedAccessProgramAccountEnrollmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets the current organization's enrollment preference for a trusted
    # access program. The organization and payer account are derived from
    # the authenticated context. Every write requires operation permission
    # and management-account or Bedrock-specific delegated-administrator
    # authority. Enabling requires approval and no revocation for the
    # organization, including when repeating an enabled setting; otherwise
    # returns ConflictException and preserves the stored setting. Account
    # approval alone is insufficient. If you have the required permissions,
    # you can set the enrollment preference to `disabled` or `inherit` even
    # if your organization is ineligible or its eligibility is revoked.
    rest_operation put_trusted_access_program_organization_enrollment, "PutTrustedAccessProgramOrganizationEnrollment", ::AWS::Bedrock::PutTrustedAccessProgramOrganizationEnrollmentRequest, ::AWS::Bedrock::PutTrustedAccessProgramOrganizationEnrollmentResponse, "PUT", "/trusted-access-programs/{programIdentifier}/organization-enrollment", path_shape: "PutTrustedAccessProgramOrganizationEnrollmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets a named project's enrollment preference for a trusted access
    # program. The project must be active in this Region and owned by the
    # calling account. Enabling requires applicable project, account, or
    # organization approval and no applicable revocation, including when
    # repeating an enabled setting; otherwise returns ConflictException and
    # preserves the stored setting. Authorized disable and inherit writes
    # are allowed while ineligible or revoked. Archived projects reject all
    # writes with ValidationException.
    rest_operation put_trusted_access_program_project_enrollment, "PutTrustedAccessProgramProjectEnrollment", ::AWS::Bedrock::PutTrustedAccessProgramProjectEnrollmentRequest, ::AWS::Bedrock::PutTrustedAccessProgramProjectEnrollmentResponse, "PUT", "/trusted-access-programs/{programIdentifier}/project-enrollment/{projectIdentifier}", path_shape: "PutTrustedAccessProgramProjectEnrollmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Prepare a provider application handoff for the calling account. This
    # does not submit an application, grant eligibility, or change
    # enrollment. Programs without self-service applications return
    # ValidationException with guidance to contact the AWS account team.
    # Repeated calls can issue fresh tokens. Successful responses use
    # Cache-Control: no-store.
    rest_operation start_trusted_access_program_account_application, "StartTrustedAccessProgramAccountApplication", ::AWS::Bedrock::StartTrustedAccessProgramAccountApplicationRequest, ::AWS::Bedrock::StartTrustedAccessProgramAccountApplicationResponse, "POST", "/trusted-access-programs/{programIdentifier}/account-application", path_shape: "StartTrustedAccessProgramAccountApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Prepare a provider application handoff for the calling account's
    # current organization. Requires operation permission and
    # management-account or Bedrock-specific delegated-administrator
    # authority. This does not submit an application, grant eligibility, or
    # change enrollment. Programs without self-service applications return
    # ValidationException with guidance to contact the AWS account team.
    # Repeated calls can issue fresh tokens. Successful responses use
    # Cache-Control: no-store.
    rest_operation start_trusted_access_program_organization_application, "StartTrustedAccessProgramOrganizationApplication", ::AWS::Bedrock::StartTrustedAccessProgramOrganizationApplicationRequest, ::AWS::Bedrock::StartTrustedAccessProgramOrganizationApplicationResponse, "POST", "/trusted-access-programs/{programIdentifier}/organization-application", path_shape: "StartTrustedAccessProgramOrganizationApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Prepare a provider application handoff for a named project. The
    # project must be active in this Region and owned by the calling
    # account. Archived projects return ValidationException. This does not
    # submit an application, grant eligibility, or change enrollment.
    # Programs without self-service applications return ValidationException
    # with guidance to contact the AWS account team. Repeated calls can
    # issue fresh tokens. Successful responses use Cache-Control: no-store.
    rest_operation start_trusted_access_program_project_application, "StartTrustedAccessProgramProjectApplication", ::AWS::Bedrock::StartTrustedAccessProgramProjectApplicationRequest, ::AWS::Bedrock::StartTrustedAccessProgramProjectApplicationResponse, "POST", "/trusted-access-programs/{programIdentifier}/project-application/{projectIdentifier}", path_shape: "StartTrustedAccessProgramProjectApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_advanced_prompt_optimization_jobs_pages(input : ListAdvancedPromptOptimizationJobsRequest) : ::Iterator(ListAdvancedPromptOptimizationJobsResponse)
      Paginators::ListAdvancedPromptOptimizationJobs.new(self, input)
    end

    define_kwargs_overload(:list_advanced_prompt_optimization_jobs_pages, ListAdvancedPromptOptimizationJobsRequest, ::Iterator(ListAdvancedPromptOptimizationJobsResponse))

    def list_advanced_prompt_optimization_jobs_each_item(input : ListAdvancedPromptOptimizationJobsRequest) : ::Iterator(AdvancedPromptOptimizationJobSummary)
      list_advanced_prompt_optimization_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(AdvancedPromptOptimizationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_advanced_prompt_optimization_jobs_each_item, ListAdvancedPromptOptimizationJobsRequest, ::Iterator(AdvancedPromptOptimizationJobSummary))

    def list_automated_reasoning_policies_pages(input : ListAutomatedReasoningPoliciesRequest) : ::Iterator(ListAutomatedReasoningPoliciesResponse)
      Paginators::ListAutomatedReasoningPolicies.new(self, input)
    end

    define_kwargs_overload(:list_automated_reasoning_policies_pages, ListAutomatedReasoningPoliciesRequest, ::Iterator(ListAutomatedReasoningPoliciesResponse))

    def list_automated_reasoning_policies_each_item(input : ListAutomatedReasoningPoliciesRequest) : ::Iterator(AutomatedReasoningPolicySummary)
      list_automated_reasoning_policies_pages(input).flat_map do |page|
        page.automated_reasoning_policy_summaries || ::Array(AutomatedReasoningPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automated_reasoning_policies_each_item, ListAutomatedReasoningPoliciesRequest, ::Iterator(AutomatedReasoningPolicySummary))

    def list_automated_reasoning_policy_build_workflows_pages(input : ListAutomatedReasoningPolicyBuildWorkflowsRequest) : ::Iterator(ListAutomatedReasoningPolicyBuildWorkflowsResponse)
      Paginators::ListAutomatedReasoningPolicyBuildWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_build_workflows_pages, ListAutomatedReasoningPolicyBuildWorkflowsRequest, ::Iterator(ListAutomatedReasoningPolicyBuildWorkflowsResponse))

    def list_automated_reasoning_policy_build_workflows_each_item(input : ListAutomatedReasoningPolicyBuildWorkflowsRequest) : ::Iterator(AutomatedReasoningPolicyBuildWorkflowSummary)
      list_automated_reasoning_policy_build_workflows_pages(input).flat_map do |page|
        page.automated_reasoning_policy_build_workflow_summaries || ::Array(AutomatedReasoningPolicyBuildWorkflowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_build_workflows_each_item, ListAutomatedReasoningPolicyBuildWorkflowsRequest, ::Iterator(AutomatedReasoningPolicyBuildWorkflowSummary))

    def list_automated_reasoning_policy_test_cases_pages(input : ListAutomatedReasoningPolicyTestCasesRequest) : ::Iterator(ListAutomatedReasoningPolicyTestCasesResponse)
      Paginators::ListAutomatedReasoningPolicyTestCases.new(self, input)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_test_cases_pages, ListAutomatedReasoningPolicyTestCasesRequest, ::Iterator(ListAutomatedReasoningPolicyTestCasesResponse))

    def list_automated_reasoning_policy_test_cases_each_item(input : ListAutomatedReasoningPolicyTestCasesRequest) : ::Iterator(AutomatedReasoningPolicyTestCase)
      list_automated_reasoning_policy_test_cases_pages(input).flat_map do |page|
        page.test_cases || ::Array(AutomatedReasoningPolicyTestCase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_test_cases_each_item, ListAutomatedReasoningPolicyTestCasesRequest, ::Iterator(AutomatedReasoningPolicyTestCase))

    def list_automated_reasoning_policy_test_results_pages(input : ListAutomatedReasoningPolicyTestResultsRequest) : ::Iterator(ListAutomatedReasoningPolicyTestResultsResponse)
      Paginators::ListAutomatedReasoningPolicyTestResults.new(self, input)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_test_results_pages, ListAutomatedReasoningPolicyTestResultsRequest, ::Iterator(ListAutomatedReasoningPolicyTestResultsResponse))

    def list_automated_reasoning_policy_test_results_each_item(input : ListAutomatedReasoningPolicyTestResultsRequest) : ::Iterator(AutomatedReasoningPolicyTestResult)
      list_automated_reasoning_policy_test_results_pages(input).flat_map do |page|
        page.test_results || ::Array(AutomatedReasoningPolicyTestResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automated_reasoning_policy_test_results_each_item, ListAutomatedReasoningPolicyTestResultsRequest, ::Iterator(AutomatedReasoningPolicyTestResult))

    def list_marketplace_model_endpoints_pages(input : ListMarketplaceModelEndpointsRequest) : ::Iterator(ListMarketplaceModelEndpointsResponse)
      Paginators::ListMarketplaceModelEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_marketplace_model_endpoints_pages, ListMarketplaceModelEndpointsRequest, ::Iterator(ListMarketplaceModelEndpointsResponse))

    def list_marketplace_model_endpoints_each_item(input : ListMarketplaceModelEndpointsRequest) : ::Iterator(MarketplaceModelEndpointSummary)
      list_marketplace_model_endpoints_pages(input).flat_map do |page|
        page.marketplace_model_endpoints || ::Array(MarketplaceModelEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_marketplace_model_endpoints_each_item, ListMarketplaceModelEndpointsRequest, ::Iterator(MarketplaceModelEndpointSummary))

    def list_custom_model_deployments_pages(input : ListCustomModelDeploymentsRequest) : ::Iterator(ListCustomModelDeploymentsResponse)
      Paginators::ListCustomModelDeployments.new(self, input)
    end

    define_kwargs_overload(:list_custom_model_deployments_pages, ListCustomModelDeploymentsRequest, ::Iterator(ListCustomModelDeploymentsResponse))

    def list_custom_model_deployments_each_item(input : ListCustomModelDeploymentsRequest) : ::Iterator(CustomModelDeploymentSummary)
      list_custom_model_deployments_pages(input).flat_map do |page|
        page.model_deployment_summaries || ::Array(CustomModelDeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_model_deployments_each_item, ListCustomModelDeploymentsRequest, ::Iterator(CustomModelDeploymentSummary))

    def list_custom_models_pages(input : ListCustomModelsRequest) : ::Iterator(ListCustomModelsResponse)
      Paginators::ListCustomModels.new(self, input)
    end

    define_kwargs_overload(:list_custom_models_pages, ListCustomModelsRequest, ::Iterator(ListCustomModelsResponse))

    def list_custom_models_each_item(input : ListCustomModelsRequest) : ::Iterator(CustomModelSummary)
      list_custom_models_pages(input).flat_map do |page|
        page.model_summaries || ::Array(CustomModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_models_each_item, ListCustomModelsRequest, ::Iterator(CustomModelSummary))

    def list_enforced_guardrails_configuration_pages(input : ListEnforcedGuardrailsConfigurationRequest) : ::Iterator(ListEnforcedGuardrailsConfigurationResponse)
      Paginators::ListEnforcedGuardrailsConfiguration.new(self, input)
    end

    define_kwargs_overload(:list_enforced_guardrails_configuration_pages, ListEnforcedGuardrailsConfigurationRequest, ::Iterator(ListEnforcedGuardrailsConfigurationResponse))

    def list_enforced_guardrails_configuration_each_item(input : ListEnforcedGuardrailsConfigurationRequest) : ::Iterator(AccountEnforcedGuardrailOutputConfiguration)
      list_enforced_guardrails_configuration_pages(input).flat_map do |page|
        page.guardrails_config || ::Array(AccountEnforcedGuardrailOutputConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enforced_guardrails_configuration_each_item, ListEnforcedGuardrailsConfigurationRequest, ::Iterator(AccountEnforcedGuardrailOutputConfiguration))

    def list_evaluation_jobs_pages(input : ListEvaluationJobsRequest) : ::Iterator(ListEvaluationJobsResponse)
      Paginators::ListEvaluationJobs.new(self, input)
    end

    define_kwargs_overload(:list_evaluation_jobs_pages, ListEvaluationJobsRequest, ::Iterator(ListEvaluationJobsResponse))

    def list_evaluation_jobs_each_item(input : ListEvaluationJobsRequest) : ::Iterator(EvaluationSummary)
      list_evaluation_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(EvaluationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evaluation_jobs_each_item, ListEvaluationJobsRequest, ::Iterator(EvaluationSummary))

    def list_guardrails_pages(input : ListGuardrailsRequest) : ::Iterator(ListGuardrailsResponse)
      Paginators::ListGuardrails.new(self, input)
    end

    define_kwargs_overload(:list_guardrails_pages, ListGuardrailsRequest, ::Iterator(ListGuardrailsResponse))

    def list_guardrails_each_item(input : ListGuardrailsRequest) : ::Iterator(GuardrailSummary)
      list_guardrails_pages(input).flat_map do |page|
        page.guardrails || ::Array(GuardrailSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_guardrails_each_item, ListGuardrailsRequest, ::Iterator(GuardrailSummary))

    def list_inference_profiles_pages(input : ListInferenceProfilesRequest) : ::Iterator(ListInferenceProfilesResponse)
      Paginators::ListInferenceProfiles.new(self, input)
    end

    define_kwargs_overload(:list_inference_profiles_pages, ListInferenceProfilesRequest, ::Iterator(ListInferenceProfilesResponse))

    def list_inference_profiles_each_item(input : ListInferenceProfilesRequest) : ::Iterator(InferenceProfileSummary)
      list_inference_profiles_pages(input).flat_map do |page|
        page.inference_profile_summaries || ::Array(InferenceProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_profiles_each_item, ListInferenceProfilesRequest, ::Iterator(InferenceProfileSummary))

    def list_model_copy_jobs_pages(input : ListModelCopyJobsRequest) : ::Iterator(ListModelCopyJobsResponse)
      Paginators::ListModelCopyJobs.new(self, input)
    end

    define_kwargs_overload(:list_model_copy_jobs_pages, ListModelCopyJobsRequest, ::Iterator(ListModelCopyJobsResponse))

    def list_model_copy_jobs_each_item(input : ListModelCopyJobsRequest) : ::Iterator(ModelCopyJobSummary)
      list_model_copy_jobs_pages(input).flat_map do |page|
        page.model_copy_job_summaries || ::Array(ModelCopyJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_copy_jobs_each_item, ListModelCopyJobsRequest, ::Iterator(ModelCopyJobSummary))

    def list_imported_models_pages(input : ListImportedModelsRequest) : ::Iterator(ListImportedModelsResponse)
      Paginators::ListImportedModels.new(self, input)
    end

    define_kwargs_overload(:list_imported_models_pages, ListImportedModelsRequest, ::Iterator(ListImportedModelsResponse))

    def list_imported_models_each_item(input : ListImportedModelsRequest) : ::Iterator(ImportedModelSummary)
      list_imported_models_pages(input).flat_map do |page|
        page.model_summaries || ::Array(ImportedModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imported_models_each_item, ListImportedModelsRequest, ::Iterator(ImportedModelSummary))

    def list_model_import_jobs_pages(input : ListModelImportJobsRequest) : ::Iterator(ListModelImportJobsResponse)
      Paginators::ListModelImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_model_import_jobs_pages, ListModelImportJobsRequest, ::Iterator(ListModelImportJobsResponse))

    def list_model_import_jobs_each_item(input : ListModelImportJobsRequest) : ::Iterator(ModelImportJobSummary)
      list_model_import_jobs_pages(input).flat_map do |page|
        page.model_import_job_summaries || ::Array(ModelImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_import_jobs_each_item, ListModelImportJobsRequest, ::Iterator(ModelImportJobSummary))

    def list_model_invocation_jobs_pages(input : ListModelInvocationJobsRequest) : ::Iterator(ListModelInvocationJobsResponse)
      Paginators::ListModelInvocationJobs.new(self, input)
    end

    define_kwargs_overload(:list_model_invocation_jobs_pages, ListModelInvocationJobsRequest, ::Iterator(ListModelInvocationJobsResponse))

    def list_model_invocation_jobs_each_item(input : ListModelInvocationJobsRequest) : ::Iterator(ModelInvocationJobSummary)
      list_model_invocation_jobs_pages(input).flat_map do |page|
        page.invocation_job_summaries || ::Array(ModelInvocationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_invocation_jobs_each_item, ListModelInvocationJobsRequest, ::Iterator(ModelInvocationJobSummary))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.project_summaries || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_prompt_routers_pages(input : ListPromptRoutersRequest) : ::Iterator(ListPromptRoutersResponse)
      Paginators::ListPromptRouters.new(self, input)
    end

    define_kwargs_overload(:list_prompt_routers_pages, ListPromptRoutersRequest, ::Iterator(ListPromptRoutersResponse))

    def list_prompt_routers_each_item(input : ListPromptRoutersRequest) : ::Iterator(PromptRouterSummary)
      list_prompt_routers_pages(input).flat_map do |page|
        page.prompt_router_summaries || ::Array(PromptRouterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prompt_routers_each_item, ListPromptRoutersRequest, ::Iterator(PromptRouterSummary))

    def list_provisioned_model_throughputs_pages(input : ListProvisionedModelThroughputsRequest) : ::Iterator(ListProvisionedModelThroughputsResponse)
      Paginators::ListProvisionedModelThroughputs.new(self, input)
    end

    define_kwargs_overload(:list_provisioned_model_throughputs_pages, ListProvisionedModelThroughputsRequest, ::Iterator(ListProvisionedModelThroughputsResponse))

    def list_provisioned_model_throughputs_each_item(input : ListProvisionedModelThroughputsRequest) : ::Iterator(ProvisionedModelSummary)
      list_provisioned_model_throughputs_pages(input).flat_map do |page|
        page.provisioned_model_summaries || ::Array(ProvisionedModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioned_model_throughputs_each_item, ListProvisionedModelThroughputsRequest, ::Iterator(ProvisionedModelSummary))

    def list_model_customization_jobs_pages(input : ListModelCustomizationJobsRequest) : ::Iterator(ListModelCustomizationJobsResponse)
      Paginators::ListModelCustomizationJobs.new(self, input)
    end

    define_kwargs_overload(:list_model_customization_jobs_pages, ListModelCustomizationJobsRequest, ::Iterator(ListModelCustomizationJobsResponse))

    def list_model_customization_jobs_each_item(input : ListModelCustomizationJobsRequest) : ::Iterator(ModelCustomizationJobSummary)
      list_model_customization_jobs_pages(input).flat_map do |page|
        page.model_customization_job_summaries || ::Array(ModelCustomizationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_customization_jobs_each_item, ListModelCustomizationJobsRequest, ::Iterator(ModelCustomizationJobSummary))

    def list_trusted_access_programs_pages(input : ListTrustedAccessProgramsRequest) : ::Iterator(ListTrustedAccessProgramsResponse)
      Paginators::ListTrustedAccessPrograms.new(self, input)
    end

    define_kwargs_overload(:list_trusted_access_programs_pages, ListTrustedAccessProgramsRequest, ::Iterator(ListTrustedAccessProgramsResponse))

    def list_trusted_access_programs_each_item(input : ListTrustedAccessProgramsRequest) : ::Iterator(TrustedAccessProgramSummary)
      list_trusted_access_programs_pages(input).flat_map do |page|
        page.program_summaries || ::Array(TrustedAccessProgramSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trusted_access_programs_each_item, ListTrustedAccessProgramsRequest, ::Iterator(TrustedAccessProgramSummary))
    OPERATIONS = {
      {name: :batch_delete_advanced_prompt_optimization_job, input: BatchDeleteAdvancedPromptOptimizationJobRequest, output: BatchDeleteAdvancedPromptOptimizationJobResponse, kind: :request},
      {name: :create_advanced_prompt_optimization_job, input: CreateAdvancedPromptOptimizationJobRequest, output: CreateAdvancedPromptOptimizationJobResponse, kind: :request},
      {name: :get_advanced_prompt_optimization_job, input: GetAdvancedPromptOptimizationJobRequest, output: GetAdvancedPromptOptimizationJobResponse, kind: :request},
      {name: :list_advanced_prompt_optimization_jobs, input: ListAdvancedPromptOptimizationJobsRequest, output: ListAdvancedPromptOptimizationJobsResponse, kind: :request},
      {name: :stop_advanced_prompt_optimization_job, input: StopAdvancedPromptOptimizationJobRequest, output: StopAdvancedPromptOptimizationJobResponse, kind: :request},
      {name: :get_use_case_for_model_access, input: GetUseCaseForModelAccessRequest, output: GetUseCaseForModelAccessResponse, kind: :request},
      {name: :put_use_case_for_model_access, input: PutUseCaseForModelAccessRequest, output: PutUseCaseForModelAccessResponse, kind: :request},
      {name: :create_automated_reasoning_policy, input: CreateAutomatedReasoningPolicyRequest, output: CreateAutomatedReasoningPolicyResponse, kind: :request},
      {name: :get_automated_reasoning_policy, input: GetAutomatedReasoningPolicyRequest, output: GetAutomatedReasoningPolicyResponse, kind: :request},
      {name: :update_automated_reasoning_policy, input: UpdateAutomatedReasoningPolicyRequest, output: UpdateAutomatedReasoningPolicyResponse, kind: :request},
      {name: :delete_automated_reasoning_policy, input: DeleteAutomatedReasoningPolicyRequest, output: DeleteAutomatedReasoningPolicyResponse, kind: :request},
      {name: :list_automated_reasoning_policies, input: ListAutomatedReasoningPoliciesRequest, output: ListAutomatedReasoningPoliciesResponse, kind: :request},
      {name: :cancel_automated_reasoning_policy_build_workflow, input: CancelAutomatedReasoningPolicyBuildWorkflowRequest, output: CancelAutomatedReasoningPolicyBuildWorkflowResponse, kind: :request},
      {name: :create_automated_reasoning_policy_test_case, input: CreateAutomatedReasoningPolicyTestCaseRequest, output: CreateAutomatedReasoningPolicyTestCaseResponse, kind: :request},
      {name: :create_automated_reasoning_policy_version, input: CreateAutomatedReasoningPolicyVersionRequest, output: CreateAutomatedReasoningPolicyVersionResponse, kind: :request},
      {name: :delete_automated_reasoning_policy_build_workflow, input: DeleteAutomatedReasoningPolicyBuildWorkflowRequest, output: DeleteAutomatedReasoningPolicyBuildWorkflowResponse, kind: :request},
      {name: :delete_automated_reasoning_policy_test_case, input: DeleteAutomatedReasoningPolicyTestCaseRequest, output: DeleteAutomatedReasoningPolicyTestCaseResponse, kind: :request},
      {name: :export_automated_reasoning_policy_version, input: ExportAutomatedReasoningPolicyVersionRequest, output: ExportAutomatedReasoningPolicyVersionResponse, kind: :request},
      {name: :get_automated_reasoning_policy_annotations, input: GetAutomatedReasoningPolicyAnnotationsRequest, output: GetAutomatedReasoningPolicyAnnotationsResponse, kind: :request},
      {name: :get_automated_reasoning_policy_build_workflow, input: GetAutomatedReasoningPolicyBuildWorkflowRequest, output: GetAutomatedReasoningPolicyBuildWorkflowResponse, kind: :request},
      {name: :get_automated_reasoning_policy_build_workflow_result_assets, input: GetAutomatedReasoningPolicyBuildWorkflowResultAssetsRequest, output: GetAutomatedReasoningPolicyBuildWorkflowResultAssetsResponse, kind: :request},
      {name: :get_automated_reasoning_policy_next_scenario, input: GetAutomatedReasoningPolicyNextScenarioRequest, output: GetAutomatedReasoningPolicyNextScenarioResponse, kind: :request},
      {name: :get_automated_reasoning_policy_test_case, input: GetAutomatedReasoningPolicyTestCaseRequest, output: GetAutomatedReasoningPolicyTestCaseResponse, kind: :request},
      {name: :get_automated_reasoning_policy_test_result, input: GetAutomatedReasoningPolicyTestResultRequest, output: GetAutomatedReasoningPolicyTestResultResponse, kind: :request},
      {name: :list_automated_reasoning_policy_build_workflows, input: ListAutomatedReasoningPolicyBuildWorkflowsRequest, output: ListAutomatedReasoningPolicyBuildWorkflowsResponse, kind: :request},
      {name: :list_automated_reasoning_policy_test_cases, input: ListAutomatedReasoningPolicyTestCasesRequest, output: ListAutomatedReasoningPolicyTestCasesResponse, kind: :request},
      {name: :list_automated_reasoning_policy_test_results, input: ListAutomatedReasoningPolicyTestResultsRequest, output: ListAutomatedReasoningPolicyTestResultsResponse, kind: :request},
      {name: :start_automated_reasoning_policy_build_workflow, input: StartAutomatedReasoningPolicyBuildWorkflowRequest, output: StartAutomatedReasoningPolicyBuildWorkflowResponse, kind: :request},
      {name: :start_automated_reasoning_policy_test_workflow, input: StartAutomatedReasoningPolicyTestWorkflowRequest, output: StartAutomatedReasoningPolicyTestWorkflowResponse, kind: :request},
      {name: :update_automated_reasoning_policy_annotations, input: UpdateAutomatedReasoningPolicyAnnotationsRequest, output: UpdateAutomatedReasoningPolicyAnnotationsResponse, kind: :request},
      {name: :update_automated_reasoning_policy_test_case, input: UpdateAutomatedReasoningPolicyTestCaseRequest, output: UpdateAutomatedReasoningPolicyTestCaseResponse, kind: :request},
      {name: :create_marketplace_model_endpoint, input: CreateMarketplaceModelEndpointRequest, output: CreateMarketplaceModelEndpointResponse, kind: :request},
      {name: :delete_marketplace_model_endpoint, input: DeleteMarketplaceModelEndpointRequest, output: DeleteMarketplaceModelEndpointResponse, kind: :request},
      {name: :deregister_marketplace_model_endpoint, input: DeregisterMarketplaceModelEndpointRequest, output: DeregisterMarketplaceModelEndpointResponse, kind: :request},
      {name: :get_marketplace_model_endpoint, input: GetMarketplaceModelEndpointRequest, output: GetMarketplaceModelEndpointResponse, kind: :request},
      {name: :list_marketplace_model_endpoints, input: ListMarketplaceModelEndpointsRequest, output: ListMarketplaceModelEndpointsResponse, kind: :request},
      {name: :register_marketplace_model_endpoint, input: RegisterMarketplaceModelEndpointRequest, output: RegisterMarketplaceModelEndpointResponse, kind: :request},
      {name: :update_marketplace_model_endpoint, input: UpdateMarketplaceModelEndpointRequest, output: UpdateMarketplaceModelEndpointResponse, kind: :request},
      {name: :create_custom_model_deployment, input: CreateCustomModelDeploymentRequest, output: CreateCustomModelDeploymentResponse, kind: :request},
      {name: :delete_custom_model_deployment, input: DeleteCustomModelDeploymentRequest, output: DeleteCustomModelDeploymentResponse, kind: :request},
      {name: :get_custom_model_deployment, input: GetCustomModelDeploymentRequest, output: GetCustomModelDeploymentResponse, kind: :request},
      {name: :list_custom_model_deployments, input: ListCustomModelDeploymentsRequest, output: ListCustomModelDeploymentsResponse, kind: :request},
      {name: :update_custom_model_deployment, input: UpdateCustomModelDeploymentRequest, output: UpdateCustomModelDeploymentResponse, kind: :request},
      {name: :create_custom_model, input: CreateCustomModelRequest, output: CreateCustomModelResponse, kind: :request},
      {name: :delete_custom_model, input: DeleteCustomModelRequest, output: DeleteCustomModelResponse, kind: :request},
      {name: :get_custom_model, input: GetCustomModelRequest, output: GetCustomModelResponse, kind: :request},
      {name: :list_custom_models, input: ListCustomModelsRequest, output: ListCustomModelsResponse, kind: :request},
      {name: :get_account_data_retention, input: GetAccountDataRetentionRequest, output: GetAccountDataRetentionResponse, kind: :request},
      {name: :put_account_data_retention, input: PutAccountDataRetentionRequest, output: PutAccountDataRetentionResponse, kind: :request},
      {name: :delete_account_data_retention_storage, input: DeleteAccountDataRetentionStorageRequest, output: DeleteAccountDataRetentionStorageResponse, kind: :request},
      {name: :delete_organization_data_retention_storage, input: DeleteOrganizationDataRetentionStorageRequest, output: DeleteOrganizationDataRetentionStorageResponse, kind: :request},
      {name: :delete_project_data_retention_storage, input: DeleteProjectDataRetentionStorageRequest, output: DeleteProjectDataRetentionStorageResponse, kind: :request},
      {name: :get_account_data_retention_storage, input: GetAccountDataRetentionStorageRequest, output: GetAccountDataRetentionStorageResponse, kind: :request},
      {name: :get_organization_data_retention_storage, input: GetOrganizationDataRetentionStorageRequest, output: GetOrganizationDataRetentionStorageResponse, kind: :request},
      {name: :get_project_data_retention_storage, input: GetProjectDataRetentionStorageRequest, output: GetProjectDataRetentionStorageResponse, kind: :request},
      {name: :put_account_data_retention_storage, input: PutAccountDataRetentionStorageRequest, output: PutAccountDataRetentionStorageResponse, kind: :request},
      {name: :put_organization_data_retention_storage, input: PutOrganizationDataRetentionStorageRequest, output: PutOrganizationDataRetentionStorageResponse, kind: :request},
      {name: :put_project_data_retention_storage, input: PutProjectDataRetentionStorageRequest, output: PutProjectDataRetentionStorageResponse, kind: :request},
      {name: :delete_enforced_guardrail_configuration, input: DeleteEnforcedGuardrailConfigurationRequest, output: DeleteEnforcedGuardrailConfigurationResponse, kind: :request},
      {name: :list_enforced_guardrails_configuration, input: ListEnforcedGuardrailsConfigurationRequest, output: ListEnforcedGuardrailsConfigurationResponse, kind: :request},
      {name: :put_enforced_guardrail_configuration, input: PutEnforcedGuardrailConfigurationRequest, output: PutEnforcedGuardrailConfigurationResponse, kind: :request},
      {name: :batch_delete_evaluation_job, input: BatchDeleteEvaluationJobRequest, output: BatchDeleteEvaluationJobResponse, kind: :request},
      {name: :create_evaluation_job, input: CreateEvaluationJobRequest, output: CreateEvaluationJobResponse, kind: :request},
      {name: :get_evaluation_job, input: GetEvaluationJobRequest, output: GetEvaluationJobResponse, kind: :request},
      {name: :list_evaluation_jobs, input: ListEvaluationJobsRequest, output: ListEvaluationJobsResponse, kind: :request},
      {name: :stop_evaluation_job, input: StopEvaluationJobRequest, output: StopEvaluationJobResponse, kind: :request},
      {name: :create_guardrail, input: CreateGuardrailRequest, output: CreateGuardrailResponse, kind: :request},
      {name: :get_guardrail, input: GetGuardrailRequest, output: GetGuardrailResponse, kind: :request},
      {name: :update_guardrail, input: UpdateGuardrailRequest, output: UpdateGuardrailResponse, kind: :request},
      {name: :delete_guardrail, input: DeleteGuardrailRequest, output: DeleteGuardrailResponse, kind: :request},
      {name: :list_guardrails, input: ListGuardrailsRequest, output: ListGuardrailsResponse, kind: :request},
      {name: :create_guardrail_version, input: CreateGuardrailVersionRequest, output: CreateGuardrailVersionResponse, kind: :request},
      {name: :create_inference_profile, input: CreateInferenceProfileRequest, output: CreateInferenceProfileResponse, kind: :request},
      {name: :get_inference_profile, input: GetInferenceProfileRequest, output: GetInferenceProfileResponse, kind: :request},
      {name: :delete_inference_profile, input: DeleteInferenceProfileRequest, output: DeleteInferenceProfileResponse, kind: :request},
      {name: :list_inference_profiles, input: ListInferenceProfilesRequest, output: ListInferenceProfilesResponse, kind: :request},
      {name: :delete_model_invocation_logging_configuration, input: DeleteModelInvocationLoggingConfigurationRequest, output: DeleteModelInvocationLoggingConfigurationResponse, kind: :request},
      {name: :get_model_invocation_logging_configuration, input: GetModelInvocationLoggingConfigurationRequest, output: GetModelInvocationLoggingConfigurationResponse, kind: :request},
      {name: :put_model_invocation_logging_configuration, input: PutModelInvocationLoggingConfigurationRequest, output: PutModelInvocationLoggingConfigurationResponse, kind: :request},
      {name: :create_model_copy_job, input: CreateModelCopyJobRequest, output: CreateModelCopyJobResponse, kind: :request},
      {name: :get_model_copy_job, input: GetModelCopyJobRequest, output: GetModelCopyJobResponse, kind: :request},
      {name: :list_model_copy_jobs, input: ListModelCopyJobsRequest, output: ListModelCopyJobsResponse, kind: :request},
      {name: :create_model_import_job, input: CreateModelImportJobRequest, output: CreateModelImportJobResponse, kind: :request},
      {name: :delete_imported_model, input: DeleteImportedModelRequest, output: DeleteImportedModelResponse, kind: :request},
      {name: :get_imported_model, input: GetImportedModelRequest, output: GetImportedModelResponse, kind: :request},
      {name: :get_model_import_job, input: GetModelImportJobRequest, output: GetModelImportJobResponse, kind: :request},
      {name: :list_imported_models, input: ListImportedModelsRequest, output: ListImportedModelsResponse, kind: :request},
      {name: :list_model_import_jobs, input: ListModelImportJobsRequest, output: ListModelImportJobsResponse, kind: :request},
      {name: :create_model_invocation_job, input: CreateModelInvocationJobRequest, output: CreateModelInvocationJobResponse, kind: :request},
      {name: :get_model_invocation_job, input: GetModelInvocationJobRequest, output: GetModelInvocationJobResponse, kind: :request},
      {name: :list_model_invocation_jobs, input: ListModelInvocationJobsRequest, output: ListModelInvocationJobsResponse, kind: :request},
      {name: :stop_model_invocation_job, input: StopModelInvocationJobRequest, output: StopModelInvocationJobResponse, kind: :request},
      {name: :get_foundation_model, input: GetFoundationModelRequest, output: GetFoundationModelResponse, kind: :request},
      {name: :list_foundation_models, input: ListFoundationModelsRequest, output: ListFoundationModelsResponse, kind: :request},
      {name: :archive_project, input: ArchiveProjectRequest, output: ArchiveProjectResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :create_prompt_router, input: CreatePromptRouterRequest, output: CreatePromptRouterResponse, kind: :request},
      {name: :get_prompt_router, input: GetPromptRouterRequest, output: GetPromptRouterResponse, kind: :request},
      {name: :delete_prompt_router, input: DeletePromptRouterRequest, output: DeletePromptRouterResponse, kind: :request},
      {name: :list_prompt_routers, input: ListPromptRoutersRequest, output: ListPromptRoutersResponse, kind: :request},
      {name: :create_provisioned_model_throughput, input: CreateProvisionedModelThroughputRequest, output: CreateProvisionedModelThroughputResponse, kind: :request},
      {name: :delete_provisioned_model_throughput, input: DeleteProvisionedModelThroughputRequest, output: DeleteProvisionedModelThroughputResponse, kind: :request},
      {name: :get_provisioned_model_throughput, input: GetProvisionedModelThroughputRequest, output: GetProvisionedModelThroughputResponse, kind: :request},
      {name: :list_provisioned_model_throughputs, input: ListProvisionedModelThroughputsRequest, output: ListProvisionedModelThroughputsResponse, kind: :request},
      {name: :update_provisioned_model_throughput, input: UpdateProvisionedModelThroughputRequest, output: UpdateProvisionedModelThroughputResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :create_foundation_model_agreement, input: CreateFoundationModelAgreementRequest, output: CreateFoundationModelAgreementResponse, kind: :request},
      {name: :delete_foundation_model_agreement, input: DeleteFoundationModelAgreementRequest, output: DeleteFoundationModelAgreementResponse, kind: :request},
      {name: :get_foundation_model_availability, input: GetFoundationModelAvailabilityRequest, output: GetFoundationModelAvailabilityResponse, kind: :request},
      {name: :list_foundation_model_agreement_offers, input: ListFoundationModelAgreementOffersRequest, output: ListFoundationModelAgreementOffersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_model_customization_job, input: CreateModelCustomizationJobRequest, output: CreateModelCustomizationJobResponse, kind: :request},
      {name: :get_model_customization_job, input: GetModelCustomizationJobRequest, output: GetModelCustomizationJobResponse, kind: :request},
      {name: :list_model_customization_jobs, input: ListModelCustomizationJobsRequest, output: ListModelCustomizationJobsResponse, kind: :request},
      {name: :stop_model_customization_job, input: StopModelCustomizationJobRequest, output: StopModelCustomizationJobResponse, kind: :request},
      {name: :get_trusted_access_program, input: GetTrustedAccessProgramRequest, output: GetTrustedAccessProgramResponse, kind: :request},
      {name: :get_trusted_access_program_account_enrollment, input: GetTrustedAccessProgramAccountEnrollmentRequest, output: GetTrustedAccessProgramAccountEnrollmentResponse, kind: :request},
      {name: :get_trusted_access_program_organization_enrollment, input: GetTrustedAccessProgramOrganizationEnrollmentRequest, output: GetTrustedAccessProgramOrganizationEnrollmentResponse, kind: :request},
      {name: :get_trusted_access_program_project_enrollment, input: GetTrustedAccessProgramProjectEnrollmentRequest, output: GetTrustedAccessProgramProjectEnrollmentResponse, kind: :request},
      {name: :list_trusted_access_programs, input: ListTrustedAccessProgramsRequest, output: ListTrustedAccessProgramsResponse, kind: :request},
      {name: :put_trusted_access_program_account_enrollment, input: PutTrustedAccessProgramAccountEnrollmentRequest, output: PutTrustedAccessProgramAccountEnrollmentResponse, kind: :request},
      {name: :put_trusted_access_program_organization_enrollment, input: PutTrustedAccessProgramOrganizationEnrollmentRequest, output: PutTrustedAccessProgramOrganizationEnrollmentResponse, kind: :request},
      {name: :put_trusted_access_program_project_enrollment, input: PutTrustedAccessProgramProjectEnrollmentRequest, output: PutTrustedAccessProgramProjectEnrollmentResponse, kind: :request},
      {name: :start_trusted_access_program_account_application, input: StartTrustedAccessProgramAccountApplicationRequest, output: StartTrustedAccessProgramAccountApplicationResponse, kind: :request},
      {name: :start_trusted_access_program_organization_application, input: StartTrustedAccessProgramOrganizationApplicationRequest, output: StartTrustedAccessProgramOrganizationApplicationResponse, kind: :request},
      {name: :start_trusted_access_program_project_application, input: StartTrustedAccessProgramProjectApplicationRequest, output: StartTrustedAccessProgramProjectApplicationResponse, kind: :request},
    }
  end
end
