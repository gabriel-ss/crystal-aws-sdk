module AWS::EntityResolution::Paginators
  class ListIdMappingJobs
    include ::Iterator(::AWS::EntityResolution::ListIdMappingJobsResponse)

    @input : ::AWS::EntityResolution::ListIdMappingJobsRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListIdMappingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_id_mapping_jobs(@input)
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

  class ListIdMappingWorkflows
    include ::Iterator(::AWS::EntityResolution::ListIdMappingWorkflowsResponse)

    @input : ::AWS::EntityResolution::ListIdMappingWorkflowsRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListIdMappingWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_id_mapping_workflows(@input)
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

  class ListIdNamespaces
    include ::Iterator(::AWS::EntityResolution::ListIdNamespacesResponse)

    @input : ::AWS::EntityResolution::ListIdNamespacesRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListIdNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_id_namespaces(@input)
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

  class ListMatchingJobs
    include ::Iterator(::AWS::EntityResolution::ListMatchingJobsResponse)

    @input : ::AWS::EntityResolution::ListMatchingJobsRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListMatchingJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_matching_jobs(@input)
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

  class ListMatchingWorkflows
    include ::Iterator(::AWS::EntityResolution::ListMatchingWorkflowsResponse)

    @input : ::AWS::EntityResolution::ListMatchingWorkflowsRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListMatchingWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_matching_workflows(@input)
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

  class ListProviderServices
    include ::Iterator(::AWS::EntityResolution::ListProviderServicesResponse)

    @input : ::AWS::EntityResolution::ListProviderServicesRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListProviderServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provider_services(@input)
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

  class ListSchemaMappings
    include ::Iterator(::AWS::EntityResolution::ListSchemaMappingsResponse)

    @input : ::AWS::EntityResolution::ListSchemaMappingsRequest

    def initialize(@client : ::AWS::EntityResolution::Client, input : ::AWS::EntityResolution::ListSchemaMappingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schema_mappings(@input)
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

class AWS::EntityResolution::ListIdMappingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListIdMappingWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListIdNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListMatchingJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListMatchingWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListProviderServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EntityResolution::ListSchemaMappingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
