module AWS::SSMQuickSetup::Paginators
  class ListConfigurationManagers
    include ::Iterator(::AWS::SSMQuickSetup::ListConfigurationManagersResponse)

    @input : ::AWS::SSMQuickSetup::ListConfigurationManagersRequest

    def initialize(@client : ::AWS::SSMQuickSetup::Client, input : ::AWS::SSMQuickSetup::ListConfigurationManagersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_configuration_managers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end

  class ListConfigurations
    include ::Iterator(::AWS::SSMQuickSetup::ListConfigurationsResponse)

    @input : ::AWS::SSMQuickSetup::ListConfigurationsRequest

    def initialize(@client : ::AWS::SSMQuickSetup::Client, input : ::AWS::SSMQuickSetup::ListConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.starting_token
      output = @client.list_configurations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.starting_token = next_token
      end
      output
    end
  end
end

class AWS::SSMQuickSetup::ListConfigurationManagersRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end

class AWS::SSMQuickSetup::ListConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def starting_token=(value : ::String?)
    @starting_token = value
  end
end
