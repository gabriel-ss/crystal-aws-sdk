module AWS::Grafana::Paginators
  class ListVersions
    include ::Iterator(::AWS::Grafana::ListVersionsResponse)

    @input : ::AWS::Grafana::ListVersionsRequest

    def initialize(@client : ::AWS::Grafana::Client, input : ::AWS::Grafana::ListVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_versions(@input)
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

  class ListPermissions
    include ::Iterator(::AWS::Grafana::ListPermissionsResponse)

    @input : ::AWS::Grafana::ListPermissionsRequest

    def initialize(@client : ::AWS::Grafana::Client, input : ::AWS::Grafana::ListPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permissions(@input)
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

  class ListWorkspaceServiceAccounts
    include ::Iterator(::AWS::Grafana::ListWorkspaceServiceAccountsResponse)

    @input : ::AWS::Grafana::ListWorkspaceServiceAccountsRequest

    def initialize(@client : ::AWS::Grafana::Client, input : ::AWS::Grafana::ListWorkspaceServiceAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspace_service_accounts(@input)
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

  class ListWorkspaceServiceAccountTokens
    include ::Iterator(::AWS::Grafana::ListWorkspaceServiceAccountTokensResponse)

    @input : ::AWS::Grafana::ListWorkspaceServiceAccountTokensRequest

    def initialize(@client : ::AWS::Grafana::Client, input : ::AWS::Grafana::ListWorkspaceServiceAccountTokensRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspace_service_account_tokens(@input)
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

  class ListWorkspaces
    include ::Iterator(::AWS::Grafana::ListWorkspacesResponse)

    @input : ::AWS::Grafana::ListWorkspacesRequest

    def initialize(@client : ::AWS::Grafana::Client, input : ::AWS::Grafana::ListWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspaces(@input)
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

class AWS::Grafana::ListVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Grafana::ListPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Grafana::ListWorkspaceServiceAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Grafana::ListWorkspaceServiceAccountTokensRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Grafana::ListWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
