module AWS::AppConfig::Paginators
  class ListApplications
    include ::Iterator(::AWS::AppConfig::Applications)

    @input : ::AWS::AppConfig::ListApplicationsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListConfigurationProfiles
    include ::Iterator(::AWS::AppConfig::ConfigurationProfiles)

    @input : ::AWS::AppConfig::ListConfigurationProfilesRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListConfigurationProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_profiles(@input)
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
    include ::Iterator(::AWS::AppConfig::Deployments)

    @input : ::AWS::AppConfig::ListDeploymentsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListDeploymentsRequest)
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

  class ListDeploymentStrategies
    include ::Iterator(::AWS::AppConfig::DeploymentStrategies)

    @input : ::AWS::AppConfig::ListDeploymentStrategiesRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListDeploymentStrategiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_strategies(@input)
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
    include ::Iterator(::AWS::AppConfig::Environments)

    @input : ::AWS::AppConfig::ListEnvironmentsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListEnvironmentsRequest)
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

  class ListExperimentDefinitions
    include ::Iterator(::AWS::AppConfig::ExperimentDefinitions)

    @input : ::AWS::AppConfig::ListExperimentDefinitionsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListExperimentDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_definitions(@input)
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

  class ListExperimentRunEvents
    include ::Iterator(::AWS::AppConfig::ExperimentRunEvents)

    @input : ::AWS::AppConfig::ListExperimentRunEventsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListExperimentRunEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_run_events(@input)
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

  class ListExperimentRuns
    include ::Iterator(::AWS::AppConfig::ExperimentRuns)

    @input : ::AWS::AppConfig::ListExperimentRunsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListExperimentRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_runs(@input)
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

  class ListExtensionAssociations
    include ::Iterator(::AWS::AppConfig::ExtensionAssociations)

    @input : ::AWS::AppConfig::ListExtensionAssociationsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListExtensionAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extension_associations(@input)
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

  class ListExtensions
    include ::Iterator(::AWS::AppConfig::Extensions)

    @input : ::AWS::AppConfig::ListExtensionsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListExtensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extensions(@input)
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

  class ListHostedConfigurationVersions
    include ::Iterator(::AWS::AppConfig::HostedConfigurationVersions)

    @input : ::AWS::AppConfig::ListHostedConfigurationVersionsRequest

    def initialize(@client : ::AWS::AppConfig::Client, input : ::AWS::AppConfig::ListHostedConfigurationVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hosted_configuration_versions(@input)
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

class AWS::AppConfig::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListConfigurationProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListDeploymentStrategiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListExperimentDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListExperimentRunEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListExperimentRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListExtensionAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListExtensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppConfig::ListHostedConfigurationVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
