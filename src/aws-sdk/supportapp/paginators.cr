module AWS::SupportApp::Paginators
  class ListSlackChannelConfigurations
    include ::Iterator(::AWS::SupportApp::ListSlackChannelConfigurationsResponse)

    @input : ::AWS::SupportApp::ListSlackChannelConfigurationsRequest

    def initialize(@client : ::AWS::SupportApp::Client, input : ::AWS::SupportApp::ListSlackChannelConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_slack_channel_configurations(@input)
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

  class ListSlackWorkspaceConfigurations
    include ::Iterator(::AWS::SupportApp::ListSlackWorkspaceConfigurationsResponse)

    @input : ::AWS::SupportApp::ListSlackWorkspaceConfigurationsRequest

    def initialize(@client : ::AWS::SupportApp::Client, input : ::AWS::SupportApp::ListSlackWorkspaceConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_slack_workspace_configurations(@input)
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

class AWS::SupportApp::ListSlackChannelConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupportApp::ListSlackWorkspaceConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
