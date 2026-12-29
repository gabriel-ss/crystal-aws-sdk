module AWS::ECS::Paginators
  class ListAccountSettings
    include ::Iterator(::AWS::ECS::ListAccountSettingsResponse)

    @input : ::AWS::ECS::ListAccountSettingsRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListAccountSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_settings(@input)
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

  class ListServicesByNamespace
    include ::Iterator(::AWS::ECS::ListServicesByNamespaceResponse)

    @input : ::AWS::ECS::ListServicesByNamespaceRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListServicesByNamespaceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services_by_namespace(@input)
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

  class ListTaskDefinitionFamilies
    include ::Iterator(::AWS::ECS::ListTaskDefinitionFamiliesResponse)

    @input : ::AWS::ECS::ListTaskDefinitionFamiliesRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListTaskDefinitionFamiliesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_definition_families(@input)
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

  class ListAttributes
    include ::Iterator(::AWS::ECS::ListAttributesResponse)

    @input : ::AWS::ECS::ListAttributesRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attributes(@input)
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

  class ListClusters
    include ::Iterator(::AWS::ECS::ListClustersResponse)

    @input : ::AWS::ECS::ListClustersRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListContainerInstances
    include ::Iterator(::AWS::ECS::ListContainerInstancesResponse)

    @input : ::AWS::ECS::ListContainerInstancesRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListContainerInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_instances(@input)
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

  class ListTasks
    include ::Iterator(::AWS::ECS::ListTasksResponse)

    @input : ::AWS::ECS::ListTasksRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

  class ListGatewayClusterAssociations
    include ::Iterator(::AWS::ECS::ListGatewayClusterAssociationsResponse)

    @input : ::AWS::ECS::ListGatewayClusterAssociationsRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListGatewayClusterAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_cluster_associations(@input)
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

  class ListGateways
    include ::Iterator(::AWS::ECS::ListGatewaysResponse)

    @input : ::AWS::ECS::ListGatewaysRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateways(@input)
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

  class ListGatewayRoutes
    include ::Iterator(::AWS::ECS::ListGatewayRoutesResponse)

    @input : ::AWS::ECS::ListGatewayRoutesRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListGatewayRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_routes(@input)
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
    include ::Iterator(::AWS::ECS::ListServicesResponse)

    @input : ::AWS::ECS::ListServicesRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListServicesRequest)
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

  class ListTaskDefinitions
    include ::Iterator(::AWS::ECS::ListTaskDefinitionsResponse)

    @input : ::AWS::ECS::ListTaskDefinitionsRequest

    def initialize(@client : ::AWS::ECS::Client, input : ::AWS::ECS::ListTaskDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_definitions(@input)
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

class AWS::ECS::ListAccountSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListServicesByNamespaceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListTaskDefinitionFamiliesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListContainerInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListGatewayClusterAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListGatewayRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECS::ListTaskDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
