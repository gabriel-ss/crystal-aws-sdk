module AWS::Bedrock::Paginators
  class ListAdvancedPromptOptimizationJobs
    include ::Iterator(::AWS::Bedrock::ListAdvancedPromptOptimizationJobsResponse)

    @input : ::AWS::Bedrock::ListAdvancedPromptOptimizationJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListAdvancedPromptOptimizationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_advanced_prompt_optimization_jobs(@input)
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

  class ListAutomatedReasoningPolicies
    include ::Iterator(::AWS::Bedrock::ListAutomatedReasoningPoliciesResponse)

    @input : ::AWS::Bedrock::ListAutomatedReasoningPoliciesRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListAutomatedReasoningPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automated_reasoning_policies(@input)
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

  class ListAutomatedReasoningPolicyBuildWorkflows
    include ::Iterator(::AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsResponse)

    @input : ::AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automated_reasoning_policy_build_workflows(@input)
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

  class ListAutomatedReasoningPolicyTestCases
    include ::Iterator(::AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesResponse)

    @input : ::AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automated_reasoning_policy_test_cases(@input)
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

  class ListAutomatedReasoningPolicyTestResults
    include ::Iterator(::AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsResponse)

    @input : ::AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automated_reasoning_policy_test_results(@input)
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

  class ListMarketplaceModelEndpoints
    include ::Iterator(::AWS::Bedrock::ListMarketplaceModelEndpointsResponse)

    @input : ::AWS::Bedrock::ListMarketplaceModelEndpointsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListMarketplaceModelEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_marketplace_model_endpoints(@input)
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

  class ListCustomModelDeployments
    include ::Iterator(::AWS::Bedrock::ListCustomModelDeploymentsResponse)

    @input : ::AWS::Bedrock::ListCustomModelDeploymentsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListCustomModelDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_model_deployments(@input)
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

  class ListCustomModels
    include ::Iterator(::AWS::Bedrock::ListCustomModelsResponse)

    @input : ::AWS::Bedrock::ListCustomModelsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListCustomModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_models(@input)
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

  class ListEnforcedGuardrailsConfiguration
    include ::Iterator(::AWS::Bedrock::ListEnforcedGuardrailsConfigurationResponse)

    @input : ::AWS::Bedrock::ListEnforcedGuardrailsConfigurationRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListEnforcedGuardrailsConfigurationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enforced_guardrails_configuration(@input)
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

  class ListEvaluationJobs
    include ::Iterator(::AWS::Bedrock::ListEvaluationJobsResponse)

    @input : ::AWS::Bedrock::ListEvaluationJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListEvaluationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evaluation_jobs(@input)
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

  class ListGuardrails
    include ::Iterator(::AWS::Bedrock::ListGuardrailsResponse)

    @input : ::AWS::Bedrock::ListGuardrailsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListGuardrailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_guardrails(@input)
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

  class ListInferenceProfiles
    include ::Iterator(::AWS::Bedrock::ListInferenceProfilesResponse)

    @input : ::AWS::Bedrock::ListInferenceProfilesRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListInferenceProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inference_profiles(@input)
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

  class ListModelCopyJobs
    include ::Iterator(::AWS::Bedrock::ListModelCopyJobsResponse)

    @input : ::AWS::Bedrock::ListModelCopyJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListModelCopyJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_copy_jobs(@input)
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

  class ListImportedModels
    include ::Iterator(::AWS::Bedrock::ListImportedModelsResponse)

    @input : ::AWS::Bedrock::ListImportedModelsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListImportedModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imported_models(@input)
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

  class ListModelImportJobs
    include ::Iterator(::AWS::Bedrock::ListModelImportJobsResponse)

    @input : ::AWS::Bedrock::ListModelImportJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListModelImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_import_jobs(@input)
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

  class ListModelInvocationJobs
    include ::Iterator(::AWS::Bedrock::ListModelInvocationJobsResponse)

    @input : ::AWS::Bedrock::ListModelInvocationJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListModelInvocationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_invocation_jobs(@input)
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

  class ListProjects
    include ::Iterator(::AWS::Bedrock::ListProjectsResponse)

    @input : ::AWS::Bedrock::ListProjectsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

  class ListPromptRouters
    include ::Iterator(::AWS::Bedrock::ListPromptRoutersResponse)

    @input : ::AWS::Bedrock::ListPromptRoutersRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListPromptRoutersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prompt_routers(@input)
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

  class ListProvisionedModelThroughputs
    include ::Iterator(::AWS::Bedrock::ListProvisionedModelThroughputsResponse)

    @input : ::AWS::Bedrock::ListProvisionedModelThroughputsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListProvisionedModelThroughputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provisioned_model_throughputs(@input)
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

  class ListModelCustomizationJobs
    include ::Iterator(::AWS::Bedrock::ListModelCustomizationJobsResponse)

    @input : ::AWS::Bedrock::ListModelCustomizationJobsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListModelCustomizationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_model_customization_jobs(@input)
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

  class ListTrustedAccessPrograms
    include ::Iterator(::AWS::Bedrock::ListTrustedAccessProgramsResponse)

    @input : ::AWS::Bedrock::ListTrustedAccessProgramsRequest

    def initialize(@client : ::AWS::Bedrock::Client, input : ::AWS::Bedrock::ListTrustedAccessProgramsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trusted_access_programs(@input)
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

class AWS::Bedrock::ListAdvancedPromptOptimizationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListAutomatedReasoningPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListAutomatedReasoningPolicyBuildWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListAutomatedReasoningPolicyTestCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListAutomatedReasoningPolicyTestResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListMarketplaceModelEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListCustomModelDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListCustomModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListEnforcedGuardrailsConfigurationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListEvaluationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListGuardrailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListInferenceProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListModelCopyJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListImportedModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListModelImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListModelInvocationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListPromptRoutersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListProvisionedModelThroughputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListModelCustomizationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Bedrock::ListTrustedAccessProgramsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
