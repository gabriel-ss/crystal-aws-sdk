module AWS::AmplifyGen3::Paginators
  class ListAccessControls
    include ::Iterator(::AWS::AmplifyGen3::ListAccessControlsResponse)

    @input : ::AWS::AmplifyGen3::ListAccessControlsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListAccessControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_controls(@input)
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

  class ListApiKeys
    include ::Iterator(::AWS::AmplifyGen3::ListApiKeysResponse)

    @input : ::AWS::AmplifyGen3::ListApiKeysRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListApiKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_api_keys(@input)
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

  class ListDomainAssociationsForAccount
    include ::Iterator(::AWS::AmplifyGen3::ListDomainAssociationsForAccountResponse)

    @input : ::AWS::AmplifyGen3::ListDomainAssociationsForAccountRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListDomainAssociationsForAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_associations_for_account(@input)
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

  class ListGitBranches
    include ::Iterator(::AWS::AmplifyGen3::ListGitBranchesResponse)

    @input : ::AWS::AmplifyGen3::ListGitBranchesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListGitBranchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_git_branches(@input)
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

  class ListGitConnections
    include ::Iterator(::AWS::AmplifyGen3::ListGitConnectionsResponse)

    @input : ::AWS::AmplifyGen3::ListGitConnectionsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListGitConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_git_connections(@input)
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

  class ListIntegrationTypes
    include ::Iterator(::AWS::AmplifyGen3::ListIntegrationTypesResponse)

    @input : ::AWS::AmplifyGen3::ListIntegrationTypesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListIntegrationTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integration_types(@input)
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

  class ListPlanViolations
    include ::Iterator(::AWS::AmplifyGen3::ListPlanViolationsResponse)

    @input : ::AWS::AmplifyGen3::ListPlanViolationsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListPlanViolationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plan_violations(@input)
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
    include ::Iterator(::AWS::AmplifyGen3::ListRepositoriesResponse)

    @input : ::AWS::AmplifyGen3::ListRepositoriesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListRepositoriesRequest)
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

  class ListApps
    include ::Iterator(::AWS::AmplifyGen3::ListAppsResponse)

    @input : ::AWS::AmplifyGen3::ListAppsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_apps(@input)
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

  class ListDeploymentsForApp
    include ::Iterator(::AWS::AmplifyGen3::ListDeploymentsForAppResponse)

    @input : ::AWS::AmplifyGen3::ListDeploymentsForAppRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListDeploymentsForAppRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployments_for_app(@input)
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

  class ListDomainAssociationsForApp
    include ::Iterator(::AWS::AmplifyGen3::ListDomainAssociationsForAppResponse)

    @input : ::AWS::AmplifyGen3::ListDomainAssociationsForAppRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListDomainAssociationsForAppRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_associations_for_app(@input)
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
    include ::Iterator(::AWS::AmplifyGen3::ListEnvironmentsResponse)

    @input : ::AWS::AmplifyGen3::ListEnvironmentsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListEnvironmentsRequest)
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

  class ListDeploymentsForEnvironment
    include ::Iterator(::AWS::AmplifyGen3::ListDeploymentsForEnvironmentResponse)

    @input : ::AWS::AmplifyGen3::ListDeploymentsForEnvironmentRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListDeploymentsForEnvironmentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployments_for_environment(@input)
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

  class ListEnvironmentVariables
    include ::Iterator(::AWS::AmplifyGen3::ListEnvironmentVariablesResponse)

    @input : ::AWS::AmplifyGen3::ListEnvironmentVariablesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListEnvironmentVariablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_variables(@input)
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

  class ListAliases
    include ::Iterator(::AWS::AmplifyGen3::ListAliasesResponse)

    @input : ::AWS::AmplifyGen3::ListAliasesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aliases(@input)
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

  class ListBranches
    include ::Iterator(::AWS::AmplifyGen3::ListBranchesResponse)

    @input : ::AWS::AmplifyGen3::ListBranchesRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListBranchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_branches(@input)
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

  class ListIntegrationConfigurations
    include ::Iterator(::AWS::AmplifyGen3::ListIntegrationConfigurationsResponse)

    @input : ::AWS::AmplifyGen3::ListIntegrationConfigurationsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListIntegrationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integration_configurations(@input)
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

  class ListIntegrationConnections
    include ::Iterator(::AWS::AmplifyGen3::ListIntegrationConnectionsResponse)

    @input : ::AWS::AmplifyGen3::ListIntegrationConnectionsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListIntegrationConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integration_connections(@input)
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

  class ListNetworkConnectors
    include ::Iterator(::AWS::AmplifyGen3::ListNetworkConnectorsResponse)

    @input : ::AWS::AmplifyGen3::ListNetworkConnectorsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListNetworkConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_connectors(@input)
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

  class GetEnvironmentsForNetworkConnector
    include ::Iterator(::AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorResponse)

    @input : ::AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_environments_for_network_connector(@input)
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

  class ListSourceUploads
    include ::Iterator(::AWS::AmplifyGen3::ListSourceUploadsResponse)

    @input : ::AWS::AmplifyGen3::ListSourceUploadsRequest

    def initialize(@client : ::AWS::AmplifyGen3::Client, input : ::AWS::AmplifyGen3::ListSourceUploadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_uploads(@input)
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

class AWS::AmplifyGen3::ListAccessControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListApiKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListDomainAssociationsForAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListGitBranchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListGitConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListIntegrationTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListPlanViolationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListDeploymentsForAppRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListDomainAssociationsForAppRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListDeploymentsForEnvironmentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListEnvironmentVariablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListBranchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListIntegrationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListIntegrationConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListNetworkConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AmplifyGen3::ListSourceUploadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
