module AWS::Lambda::Paginators
  class ListFunctionEventInvokeConfigs
    include ::Iterator(::AWS::Lambda::ListFunctionEventInvokeConfigsResponse)

    @input : ::AWS::Lambda::ListFunctionEventInvokeConfigsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListFunctionEventInvokeConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_function_event_invoke_configs(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListCapacityProviders
    include ::Iterator(::AWS::Lambda::ListCapacityProvidersResponse)

    @input : ::AWS::Lambda::ListCapacityProvidersRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListCapacityProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_capacity_providers(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFunctionVersionsByCapacityProvider
    include ::Iterator(::AWS::Lambda::ListFunctionVersionsByCapacityProviderResponse)

    @input : ::AWS::Lambda::ListFunctionVersionsByCapacityProviderRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListFunctionVersionsByCapacityProviderRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_function_versions_by_capacity_provider(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListCodeSigningConfigs
    include ::Iterator(::AWS::Lambda::ListCodeSigningConfigsResponse)

    @input : ::AWS::Lambda::ListCodeSigningConfigsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListCodeSigningConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_code_signing_configs(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFunctionsByCodeSigningConfig
    include ::Iterator(::AWS::Lambda::ListFunctionsByCodeSigningConfigResponse)

    @input : ::AWS::Lambda::ListFunctionsByCodeSigningConfigRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListFunctionsByCodeSigningConfigRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_functions_by_code_signing_config(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class GetDurableExecutionHistory
    include ::Iterator(::AWS::Lambda::GetDurableExecutionHistoryResponse)

    @input : ::AWS::Lambda::GetDurableExecutionHistoryRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::GetDurableExecutionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_durable_execution_history(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class GetDurableExecutionState
    include ::Iterator(::AWS::Lambda::GetDurableExecutionStateResponse)

    @input : ::AWS::Lambda::GetDurableExecutionStateRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::GetDurableExecutionStateRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_durable_execution_state(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListEventSourceMappings
    include ::Iterator(::AWS::Lambda::ListEventSourceMappingsResponse)

    @input : ::AWS::Lambda::ListEventSourceMappingsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListEventSourceMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_event_source_mappings(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFunctions
    include ::Iterator(::AWS::Lambda::ListFunctionsResponse)

    @input : ::AWS::Lambda::ListFunctionsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_functions(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListProvisionedConcurrencyConfigs
    include ::Iterator(::AWS::Lambda::ListProvisionedConcurrencyConfigsResponse)

    @input : ::AWS::Lambda::ListProvisionedConcurrencyConfigsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListProvisionedConcurrencyConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_provisioned_concurrency_configs(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListDurableExecutionJobs
    include ::Iterator(::AWS::Lambda::ListDurableExecutionJobsResponse)

    @input : ::AWS::Lambda::ListDurableExecutionJobsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListDurableExecutionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_durable_execution_jobs(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListDurableExecutionsByFunction
    include ::Iterator(::AWS::Lambda::ListDurableExecutionsByFunctionResponse)

    @input : ::AWS::Lambda::ListDurableExecutionsByFunctionRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListDurableExecutionsByFunctionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_durable_executions_by_function(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFunctionUrlConfigs
    include ::Iterator(::AWS::Lambda::ListFunctionUrlConfigsResponse)

    @input : ::AWS::Lambda::ListFunctionUrlConfigsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListFunctionUrlConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_function_url_configs(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListAliases
    include ::Iterator(::AWS::Lambda::ListAliasesResponse)

    @input : ::AWS::Lambda::ListAliasesRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_aliases(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListVersionsByFunction
    include ::Iterator(::AWS::Lambda::ListVersionsByFunctionResponse)

    @input : ::AWS::Lambda::ListVersionsByFunctionRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListVersionsByFunctionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_versions_by_function(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListLayers
    include ::Iterator(::AWS::Lambda::ListLayersResponse)

    @input : ::AWS::Lambda::ListLayersRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListLayersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_layers(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListLayerVersions
    include ::Iterator(::AWS::Lambda::ListLayerVersionsResponse)

    @input : ::AWS::Lambda::ListLayerVersionsRequest

    def initialize(@client : ::AWS::Lambda::Client, input : ::AWS::Lambda::ListLayerVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_layer_versions(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::Lambda::ListFunctionEventInvokeConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListCapacityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListFunctionVersionsByCapacityProviderRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListCodeSigningConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListFunctionsByCodeSigningConfigRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::GetDurableExecutionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::GetDurableExecutionStateRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListEventSourceMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListProvisionedConcurrencyConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListDurableExecutionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListDurableExecutionsByFunctionRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListFunctionUrlConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListVersionsByFunctionRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListLayersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Lambda::ListLayerVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
