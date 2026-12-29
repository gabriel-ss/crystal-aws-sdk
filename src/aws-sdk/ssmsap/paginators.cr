module AWS::SsmSap::Paginators
  class ListApplications
    include ::Iterator(::AWS::SsmSap::ListApplicationsResponse)

    @input : ::AWS::SsmSap::ListApplicationsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListApplicationsRequest)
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

  class ListComponents
    include ::Iterator(::AWS::SsmSap::ListComponentsResponse)

    @input : ::AWS::SsmSap::ListComponentsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListComponentsRequest)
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

  class ListConfigurationCheckDefinitions
    include ::Iterator(::AWS::SsmSap::ListConfigurationCheckDefinitionsResponse)

    @input : ::AWS::SsmSap::ListConfigurationCheckDefinitionsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListConfigurationCheckDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_check_definitions(@input)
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

  class ListConfigurationCheckOperations
    include ::Iterator(::AWS::SsmSap::ListConfigurationCheckOperationsResponse)

    @input : ::AWS::SsmSap::ListConfigurationCheckOperationsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListConfigurationCheckOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_check_operations(@input)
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

  class ListDatabases
    include ::Iterator(::AWS::SsmSap::ListDatabasesResponse)

    @input : ::AWS::SsmSap::ListDatabasesRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListDatabasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_databases(@input)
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

  class ListOperationEvents
    include ::Iterator(::AWS::SsmSap::ListOperationEventsResponse)

    @input : ::AWS::SsmSap::ListOperationEventsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListOperationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_operation_events(@input)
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

  class ListOperations
    include ::Iterator(::AWS::SsmSap::ListOperationsResponse)

    @input : ::AWS::SsmSap::ListOperationsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_operations(@input)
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

  class ListSubCheckResults
    include ::Iterator(::AWS::SsmSap::ListSubCheckResultsResponse)

    @input : ::AWS::SsmSap::ListSubCheckResultsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListSubCheckResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sub_check_results(@input)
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

  class ListSubCheckRuleResults
    include ::Iterator(::AWS::SsmSap::ListSubCheckRuleResultsResponse)

    @input : ::AWS::SsmSap::ListSubCheckRuleResultsRequest

    def initialize(@client : ::AWS::SsmSap::Client, input : ::AWS::SsmSap::ListSubCheckRuleResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sub_check_rule_results(@input)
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

class AWS::SsmSap::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListConfigurationCheckDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListConfigurationCheckOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListOperationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListSubCheckResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SsmSap::ListSubCheckRuleResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
