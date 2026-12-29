module AWS::LicenseManagerLinuxSubscriptions::Paginators
  class ListLinuxSubscriptionInstances
    include ::Iterator(::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesResponse)

    @input : ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesRequest

    def initialize(@client : ::AWS::LicenseManagerLinuxSubscriptions::Client, input : ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_linux_subscription_instances(@input)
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

  class ListLinuxSubscriptions
    include ::Iterator(::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsResponse)

    @input : ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsRequest

    def initialize(@client : ::AWS::LicenseManagerLinuxSubscriptions::Client, input : ::AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_linux_subscriptions(@input)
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

  class ListRegisteredSubscriptionProviders
    include ::Iterator(::AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersResponse)

    @input : ::AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersRequest

    def initialize(@client : ::AWS::LicenseManagerLinuxSubscriptions::Client, input : ::AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registered_subscription_providers(@input)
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

class AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerLinuxSubscriptions::ListLinuxSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerLinuxSubscriptions::ListRegisteredSubscriptionProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
