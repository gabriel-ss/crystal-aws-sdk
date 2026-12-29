module AWS::WorkSpaces::Paginators
  class DescribeApplicationAssociations
    include ::Iterator(::AWS::WorkSpaces::DescribeApplicationAssociationsResponse)

    @input : ::AWS::WorkSpaces::DescribeApplicationAssociationsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::DescribeApplicationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_application_associations(@input)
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

  class DescribeApplications
    include ::Iterator(::AWS::WorkSpaces::DescribeApplicationsResponse)

    @input : ::AWS::WorkSpaces::DescribeApplicationsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::DescribeApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_applications(@input)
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

  class DescribeWorkspaceBundles
    include ::Iterator(::AWS::WorkSpaces::DescribeWorkspaceBundlesResponse)

    @input : ::AWS::WorkSpaces::DescribeWorkspaceBundlesRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::DescribeWorkspaceBundlesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_workspace_bundles(@input)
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

  class DescribeWorkspaceDirectories
    include ::Iterator(::AWS::WorkSpaces::DescribeWorkspaceDirectoriesResponse)

    @input : ::AWS::WorkSpaces::DescribeWorkspaceDirectoriesRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::DescribeWorkspaceDirectoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_workspace_directories(@input)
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

  class DescribeWorkspaces
    include ::Iterator(::AWS::WorkSpaces::DescribeWorkspacesResponse)

    @input : ::AWS::WorkSpaces::DescribeWorkspacesRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::DescribeWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_workspaces(@input)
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

  class ListAccountLinks
    include ::Iterator(::AWS::WorkSpaces::ListAccountLinksResponse)

    @input : ::AWS::WorkSpaces::ListAccountLinksRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAccountLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_links(@input)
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

  class ListAccountModels
    include ::Iterator(::AWS::WorkSpaces::ListAccountModelsResponse)

    @input : ::AWS::WorkSpaces::ListAccountModelsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAccountModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_models(@input)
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

  class ListAgentEnforcedPolicies
    include ::Iterator(::AWS::WorkSpaces::ListAgentEnforcedPoliciesResponse)

    @input : ::AWS::WorkSpaces::ListAgentEnforcedPoliciesRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAgentEnforcedPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_enforced_policies(@input)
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

  class ListAgenticConnectors
    include ::Iterator(::AWS::WorkSpaces::ListAgenticConnectorsResponse)

    @input : ::AWS::WorkSpaces::ListAgenticConnectorsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAgenticConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agentic_connectors(@input)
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

  class ListAgenticContexts
    include ::Iterator(::AWS::WorkSpaces::ListAgenticContextsResponse)

    @input : ::AWS::WorkSpaces::ListAgenticContextsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAgenticContextsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agentic_contexts(@input)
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

  class ListAgenticPersonaConfigurations
    include ::Iterator(::AWS::WorkSpaces::ListAgenticPersonaConfigurationsResponse)

    @input : ::AWS::WorkSpaces::ListAgenticPersonaConfigurationsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListAgenticPersonaConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agentic_persona_configurations(@input)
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

  class ListSupportedModels
    include ::Iterator(::AWS::WorkSpaces::ListSupportedModelsResponse)

    @input : ::AWS::WorkSpaces::ListSupportedModelsRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListSupportedModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_supported_models(@input)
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

  class ListWorkspaceEnforcedPolicies
    include ::Iterator(::AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesResponse)

    @input : ::AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesRequest

    def initialize(@client : ::AWS::WorkSpaces::Client, input : ::AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspace_enforced_policies(@input)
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

class AWS::WorkSpaces::DescribeApplicationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::DescribeApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::DescribeWorkspaceBundlesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::DescribeWorkspaceDirectoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::DescribeWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAccountLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAccountModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAgentEnforcedPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAgenticConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAgenticContextsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListAgenticPersonaConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListSupportedModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
