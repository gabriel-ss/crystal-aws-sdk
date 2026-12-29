module AWS::Imagebuilder::Paginators
  class ListComponentBuildVersions
    include ::Iterator(::AWS::Imagebuilder::ListComponentBuildVersionsResponse)

    @input : ::AWS::Imagebuilder::ListComponentBuildVersionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListComponentBuildVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_component_build_versions(@input)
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

  class ListComponents
    include ::Iterator(::AWS::Imagebuilder::ListComponentsResponse)

    @input : ::AWS::Imagebuilder::ListComponentsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_components(@input)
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

  class ListContainerRecipes
    include ::Iterator(::AWS::Imagebuilder::ListContainerRecipesResponse)

    @input : ::AWS::Imagebuilder::ListContainerRecipesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListContainerRecipesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_recipes(@input)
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

  class ListDistributionConfigurations
    include ::Iterator(::AWS::Imagebuilder::ListDistributionConfigurationsResponse)

    @input : ::AWS::Imagebuilder::ListDistributionConfigurationsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListDistributionConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_distribution_configurations(@input)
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

  class ListImageBuildVersions
    include ::Iterator(::AWS::Imagebuilder::ListImageBuildVersionsResponse)

    @input : ::AWS::Imagebuilder::ListImageBuildVersionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImageBuildVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_build_versions(@input)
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

  class ListImagePackages
    include ::Iterator(::AWS::Imagebuilder::ListImagePackagesResponse)

    @input : ::AWS::Imagebuilder::ListImagePackagesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImagePackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_packages(@input)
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

  class ListImagePipelineImages
    include ::Iterator(::AWS::Imagebuilder::ListImagePipelineImagesResponse)

    @input : ::AWS::Imagebuilder::ListImagePipelineImagesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImagePipelineImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_pipeline_images(@input)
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

  class ListImagePipelines
    include ::Iterator(::AWS::Imagebuilder::ListImagePipelinesResponse)

    @input : ::AWS::Imagebuilder::ListImagePipelinesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImagePipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_pipelines(@input)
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

  class ListImageRecipes
    include ::Iterator(::AWS::Imagebuilder::ListImageRecipesResponse)

    @input : ::AWS::Imagebuilder::ListImageRecipesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImageRecipesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_recipes(@input)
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

  class ListImages
    include ::Iterator(::AWS::Imagebuilder::ListImagesResponse)

    @input : ::AWS::Imagebuilder::ListImagesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_images(@input)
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

  class ListImageScanFindingAggregations
    include ::Iterator(::AWS::Imagebuilder::ListImageScanFindingAggregationsResponse)

    @input : ::AWS::Imagebuilder::ListImageScanFindingAggregationsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImageScanFindingAggregationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_scan_finding_aggregations(@input)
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

  class ListImageScanFindings
    include ::Iterator(::AWS::Imagebuilder::ListImageScanFindingsResponse)

    @input : ::AWS::Imagebuilder::ListImageScanFindingsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListImageScanFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_image_scan_findings(@input)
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

  class ListInfrastructureConfigurations
    include ::Iterator(::AWS::Imagebuilder::ListInfrastructureConfigurationsResponse)

    @input : ::AWS::Imagebuilder::ListInfrastructureConfigurationsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListInfrastructureConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_infrastructure_configurations(@input)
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

  class ListLifecycleExecutionResources
    include ::Iterator(::AWS::Imagebuilder::ListLifecycleExecutionResourcesResponse)

    @input : ::AWS::Imagebuilder::ListLifecycleExecutionResourcesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListLifecycleExecutionResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lifecycle_execution_resources(@input)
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

  class ListLifecycleExecutions
    include ::Iterator(::AWS::Imagebuilder::ListLifecycleExecutionsResponse)

    @input : ::AWS::Imagebuilder::ListLifecycleExecutionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListLifecycleExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lifecycle_executions(@input)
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

  class ListLifecyclePolicies
    include ::Iterator(::AWS::Imagebuilder::ListLifecyclePoliciesResponse)

    @input : ::AWS::Imagebuilder::ListLifecyclePoliciesRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListLifecyclePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lifecycle_policies(@input)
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

  class ListWaitingWorkflowSteps
    include ::Iterator(::AWS::Imagebuilder::ListWaitingWorkflowStepsResponse)

    @input : ::AWS::Imagebuilder::ListWaitingWorkflowStepsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListWaitingWorkflowStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_waiting_workflow_steps(@input)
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

  class ListWorkflowBuildVersions
    include ::Iterator(::AWS::Imagebuilder::ListWorkflowBuildVersionsResponse)

    @input : ::AWS::Imagebuilder::ListWorkflowBuildVersionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListWorkflowBuildVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_build_versions(@input)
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

  class ListWorkflowExecutions
    include ::Iterator(::AWS::Imagebuilder::ListWorkflowExecutionsResponse)

    @input : ::AWS::Imagebuilder::ListWorkflowExecutionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListWorkflowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_executions(@input)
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

  class ListWorkflows
    include ::Iterator(::AWS::Imagebuilder::ListWorkflowsResponse)

    @input : ::AWS::Imagebuilder::ListWorkflowsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflows(@input)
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

  class ListWorkflowStepExecutions
    include ::Iterator(::AWS::Imagebuilder::ListWorkflowStepExecutionsResponse)

    @input : ::AWS::Imagebuilder::ListWorkflowStepExecutionsRequest

    def initialize(@client : ::AWS::Imagebuilder::Client, input : ::AWS::Imagebuilder::ListWorkflowStepExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_step_executions(@input)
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

class AWS::Imagebuilder::ListComponentBuildVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListContainerRecipesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListDistributionConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImageBuildVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImagePackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImagePipelineImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImagePipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImageRecipesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImageScanFindingAggregationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListImageScanFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListInfrastructureConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListLifecycleExecutionResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListLifecycleExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListLifecyclePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListWaitingWorkflowStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListWorkflowBuildVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListWorkflowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Imagebuilder::ListWorkflowStepExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
