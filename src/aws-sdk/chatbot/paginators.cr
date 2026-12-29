module AWS::Chatbot::Paginators
  class DescribeChimeWebhookConfigurations
    include ::Iterator(::AWS::Chatbot::DescribeChimeWebhookConfigurationsResponse)

    @input : ::AWS::Chatbot::DescribeChimeWebhookConfigurationsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::DescribeChimeWebhookConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_chime_webhook_configurations(@input)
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

  class DescribeSlackChannelConfigurations
    include ::Iterator(::AWS::Chatbot::DescribeSlackChannelConfigurationsResponse)

    @input : ::AWS::Chatbot::DescribeSlackChannelConfigurationsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::DescribeSlackChannelConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_slack_channel_configurations(@input)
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

  class DescribeSlackUserIdentities
    include ::Iterator(::AWS::Chatbot::DescribeSlackUserIdentitiesResponse)

    @input : ::AWS::Chatbot::DescribeSlackUserIdentitiesRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::DescribeSlackUserIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_slack_user_identities(@input)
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

  class DescribeSlackWorkspaces
    include ::Iterator(::AWS::Chatbot::DescribeSlackWorkspacesResponse)

    @input : ::AWS::Chatbot::DescribeSlackWorkspacesRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::DescribeSlackWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_slack_workspaces(@input)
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

  class ListAssociations
    include ::Iterator(::AWS::Chatbot::ListAssociationsResponse)

    @input : ::AWS::Chatbot::ListAssociationsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::ListAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associations(@input)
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

  class ListMicrosoftTeamsChannelConfigurations
    include ::Iterator(::AWS::Chatbot::ListTeamsChannelConfigurationsResponse)

    @input : ::AWS::Chatbot::ListTeamsChannelConfigurationsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::ListTeamsChannelConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microsoft_teams_channel_configurations(@input)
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

  class ListMicrosoftTeamsConfiguredTeams
    include ::Iterator(::AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsResponse)

    @input : ::AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microsoft_teams_configured_teams(@input)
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

  class ListMicrosoftTeamsUserIdentities
    include ::Iterator(::AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesResponse)

    @input : ::AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microsoft_teams_user_identities(@input)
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

  class ListCustomActions
    include ::Iterator(::AWS::Chatbot::ListCustomActionsResponse)

    @input : ::AWS::Chatbot::ListCustomActionsRequest

    def initialize(@client : ::AWS::Chatbot::Client, input : ::AWS::Chatbot::ListCustomActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_actions(@input)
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

class AWS::Chatbot::DescribeChimeWebhookConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::DescribeSlackChannelConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::DescribeSlackUserIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::DescribeSlackWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::ListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::ListTeamsChannelConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chatbot::ListCustomActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
