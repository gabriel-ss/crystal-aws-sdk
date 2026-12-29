module AWS::Proton::Paginators
  class ListRepositorySyncDefinitions
    include ::Iterator(::AWS::Proton::ListRepositorySyncDefinitionsResponse)

    @input : ::AWS::Proton::ListRepositorySyncDefinitionsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListRepositorySyncDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repository_sync_definitions(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::Proton::ListTagsForResourceResponse)

    @input : ::AWS::Proton::ListTagsForResourceRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListComponentOutputs
    include ::Iterator(::AWS::Proton::ListComponentOutputsResponse)

    @input : ::AWS::Proton::ListComponentOutputsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListComponentOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_component_outputs(@input)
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

  class ListComponentProvisionedResources
    include ::Iterator(::AWS::Proton::ListComponentProvisionedResourcesResponse)

    @input : ::AWS::Proton::ListComponentProvisionedResourcesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListComponentProvisionedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_component_provisioned_resources(@input)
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
    include ::Iterator(::AWS::Proton::ListComponentsResponse)

    @input : ::AWS::Proton::ListComponentsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListComponentsRequest)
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

  class ListDeployments
    include ::Iterator(::AWS::Proton::ListDeploymentsResponse)

    @input : ::AWS::Proton::ListDeploymentsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployments(@input)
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

  class ListEnvironmentAccountConnections
    include ::Iterator(::AWS::Proton::ListEnvironmentAccountConnectionsResponse)

    @input : ::AWS::Proton::ListEnvironmentAccountConnectionsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentAccountConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_account_connections(@input)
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

  class ListEnvironmentOutputs
    include ::Iterator(::AWS::Proton::ListEnvironmentOutputsResponse)

    @input : ::AWS::Proton::ListEnvironmentOutputsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_outputs(@input)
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

  class ListEnvironmentProvisionedResources
    include ::Iterator(::AWS::Proton::ListEnvironmentProvisionedResourcesResponse)

    @input : ::AWS::Proton::ListEnvironmentProvisionedResourcesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentProvisionedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_provisioned_resources(@input)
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

  class ListEnvironments
    include ::Iterator(::AWS::Proton::ListEnvironmentsResponse)

    @input : ::AWS::Proton::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

  class ListEnvironmentTemplates
    include ::Iterator(::AWS::Proton::ListEnvironmentTemplatesResponse)

    @input : ::AWS::Proton::ListEnvironmentTemplatesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_templates(@input)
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

  class ListEnvironmentTemplateVersions
    include ::Iterator(::AWS::Proton::ListEnvironmentTemplateVersionsResponse)

    @input : ::AWS::Proton::ListEnvironmentTemplateVersionsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListEnvironmentTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_template_versions(@input)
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

  class ListRepositories
    include ::Iterator(::AWS::Proton::ListRepositoriesResponse)

    @input : ::AWS::Proton::ListRepositoriesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repositories(@input)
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

  class ListServiceInstanceOutputs
    include ::Iterator(::AWS::Proton::ListServiceInstanceOutputsResponse)

    @input : ::AWS::Proton::ListServiceInstanceOutputsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServiceInstanceOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_instance_outputs(@input)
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

  class ListServiceInstanceProvisionedResources
    include ::Iterator(::AWS::Proton::ListServiceInstanceProvisionedResourcesResponse)

    @input : ::AWS::Proton::ListServiceInstanceProvisionedResourcesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServiceInstanceProvisionedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_instance_provisioned_resources(@input)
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

  class ListServiceInstances
    include ::Iterator(::AWS::Proton::ListServiceInstancesResponse)

    @input : ::AWS::Proton::ListServiceInstancesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServiceInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_instances(@input)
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

  class ListServicePipelineOutputs
    include ::Iterator(::AWS::Proton::ListServicePipelineOutputsResponse)

    @input : ::AWS::Proton::ListServicePipelineOutputsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServicePipelineOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_pipeline_outputs(@input)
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

  class ListServicePipelineProvisionedResources
    include ::Iterator(::AWS::Proton::ListServicePipelineProvisionedResourcesResponse)

    @input : ::AWS::Proton::ListServicePipelineProvisionedResourcesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServicePipelineProvisionedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_pipeline_provisioned_resources(@input)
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

  class ListServices
    include ::Iterator(::AWS::Proton::ListServicesResponse)

    @input : ::AWS::Proton::ListServicesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

  class ListServiceTemplates
    include ::Iterator(::AWS::Proton::ListServiceTemplatesResponse)

    @input : ::AWS::Proton::ListServiceTemplatesRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServiceTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_templates(@input)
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

  class ListServiceTemplateVersions
    include ::Iterator(::AWS::Proton::ListServiceTemplateVersionsResponse)

    @input : ::AWS::Proton::ListServiceTemplateVersionsRequest

    def initialize(@client : ::AWS::Proton::Client, input : ::AWS::Proton::ListServiceTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_template_versions(@input)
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

class AWS::Proton::ListRepositorySyncDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListComponentOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListComponentProvisionedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentAccountConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentProvisionedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListEnvironmentTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServiceInstanceOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServiceInstanceProvisionedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServiceInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServicePipelineOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServicePipelineProvisionedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServiceTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Proton::ListServiceTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
