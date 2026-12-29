module AWS::MigrationHubRefactorSpaces::Paginators
  class ListApplications
    include ::Iterator(::AWS::MigrationHubRefactorSpaces::ListApplicationsResponse)

    @input : ::AWS::MigrationHubRefactorSpaces::ListApplicationsRequest

    def initialize(@client : ::AWS::MigrationHubRefactorSpaces::Client, input : ::AWS::MigrationHubRefactorSpaces::ListApplicationsRequest)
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

  class ListEnvironments
    include ::Iterator(::AWS::MigrationHubRefactorSpaces::ListEnvironmentsResponse)

    @input : ::AWS::MigrationHubRefactorSpaces::ListEnvironmentsRequest

    def initialize(@client : ::AWS::MigrationHubRefactorSpaces::Client, input : ::AWS::MigrationHubRefactorSpaces::ListEnvironmentsRequest)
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

  class ListEnvironmentVpcs
    include ::Iterator(::AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsResponse)

    @input : ::AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsRequest

    def initialize(@client : ::AWS::MigrationHubRefactorSpaces::Client, input : ::AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_vpcs(@input)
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

  class ListRoutes
    include ::Iterator(::AWS::MigrationHubRefactorSpaces::ListRoutesResponse)

    @input : ::AWS::MigrationHubRefactorSpaces::ListRoutesRequest

    def initialize(@client : ::AWS::MigrationHubRefactorSpaces::Client, input : ::AWS::MigrationHubRefactorSpaces::ListRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routes(@input)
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
    include ::Iterator(::AWS::MigrationHubRefactorSpaces::ListServicesResponse)

    @input : ::AWS::MigrationHubRefactorSpaces::ListServicesRequest

    def initialize(@client : ::AWS::MigrationHubRefactorSpaces::Client, input : ::AWS::MigrationHubRefactorSpaces::ListServicesRequest)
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
end

class AWS::MigrationHubRefactorSpaces::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubRefactorSpaces::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubRefactorSpaces::ListRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubRefactorSpaces::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
