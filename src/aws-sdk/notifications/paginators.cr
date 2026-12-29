module AWS::Notifications::Paginators
  class ListManagedNotificationChannelAssociations
    include ::Iterator(::AWS::Notifications::ListManagedNotificationChannelAssociationsResponse)

    @input : ::AWS::Notifications::ListManagedNotificationChannelAssociationsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListManagedNotificationChannelAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_notification_channel_associations(@input)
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

  class ListMemberAccounts
    include ::Iterator(::AWS::Notifications::ListMemberAccountsResponse)

    @input : ::AWS::Notifications::ListMemberAccountsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListMemberAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_member_accounts(@input)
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

  class ListChannels
    include ::Iterator(::AWS::Notifications::ListChannelsResponse)

    @input : ::AWS::Notifications::ListChannelsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class ListEventRules
    include ::Iterator(::AWS::Notifications::ListEventRulesResponse)

    @input : ::AWS::Notifications::ListEventRulesRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListEventRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_rules(@input)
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

  class ListManagedNotificationChildEvents
    include ::Iterator(::AWS::Notifications::ListManagedNotificationChildEventsResponse)

    @input : ::AWS::Notifications::ListManagedNotificationChildEventsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListManagedNotificationChildEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_notification_child_events(@input)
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

  class ListManagedNotificationConfigurations
    include ::Iterator(::AWS::Notifications::ListManagedNotificationConfigurationsResponse)

    @input : ::AWS::Notifications::ListManagedNotificationConfigurationsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListManagedNotificationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_notification_configurations(@input)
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

  class ListManagedNotificationEvents
    include ::Iterator(::AWS::Notifications::ListManagedNotificationEventsResponse)

    @input : ::AWS::Notifications::ListManagedNotificationEventsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListManagedNotificationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_notification_events(@input)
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

  class ListNotificationConfigurations
    include ::Iterator(::AWS::Notifications::ListNotificationConfigurationsResponse)

    @input : ::AWS::Notifications::ListNotificationConfigurationsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListNotificationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_configurations(@input)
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

  class ListNotificationEvents
    include ::Iterator(::AWS::Notifications::ListNotificationEventsResponse)

    @input : ::AWS::Notifications::ListNotificationEventsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListNotificationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_events(@input)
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

  class ListNotificationHubs
    include ::Iterator(::AWS::Notifications::ListNotificationHubsResponse)

    @input : ::AWS::Notifications::ListNotificationHubsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListNotificationHubsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notification_hubs(@input)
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

  class ListOrganizationalUnits
    include ::Iterator(::AWS::Notifications::ListOrganizationalUnitsResponse)

    @input : ::AWS::Notifications::ListOrganizationalUnitsRequest

    def initialize(@client : ::AWS::Notifications::Client, input : ::AWS::Notifications::ListOrganizationalUnitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organizational_units(@input)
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

class AWS::Notifications::ListManagedNotificationChannelAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListMemberAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListEventRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListManagedNotificationChildEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListManagedNotificationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListManagedNotificationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListNotificationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListNotificationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListNotificationHubsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Notifications::ListOrganizationalUnitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
