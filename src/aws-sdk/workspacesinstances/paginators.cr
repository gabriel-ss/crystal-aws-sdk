module AWS::WorkspacesInstances::Paginators
  class ListInstanceTypes
    include ::Iterator(::AWS::WorkspacesInstances::ListInstanceTypesResponse)

    @input : ::AWS::WorkspacesInstances::ListInstanceTypesRequest

    def initialize(@client : ::AWS::WorkspacesInstances::Client, input : ::AWS::WorkspacesInstances::ListInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instance_types(@input)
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

  class ListRegions
    include ::Iterator(::AWS::WorkspacesInstances::ListRegionsResponse)

    @input : ::AWS::WorkspacesInstances::ListRegionsRequest

    def initialize(@client : ::AWS::WorkspacesInstances::Client, input : ::AWS::WorkspacesInstances::ListRegionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_regions(@input)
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

  class ListWorkspaceInstances
    include ::Iterator(::AWS::WorkspacesInstances::ListWorkspaceInstancesResponse)

    @input : ::AWS::WorkspacesInstances::ListWorkspaceInstancesRequest

    def initialize(@client : ::AWS::WorkspacesInstances::Client, input : ::AWS::WorkspacesInstances::ListWorkspaceInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspace_instances(@input)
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

class AWS::WorkspacesInstances::ListInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkspacesInstances::ListRegionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkspacesInstances::ListWorkspaceInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
