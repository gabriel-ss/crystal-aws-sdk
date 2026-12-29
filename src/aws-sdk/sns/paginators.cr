module AWS::SNS::Paginators
  class ListEndpointsByPlatformApplication
    include ::Iterator(::AWS::SNS::ListEndpointsByPlatformApplicationResponse)

    @input : ::AWS::SNS::ListEndpointsByPlatformApplicationRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListEndpointsByPlatformApplicationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoints_by_platform_application(@input)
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

  class ListOriginationNumbers
    include ::Iterator(::AWS::SNS::ListOriginationNumbersResponse)

    @input : ::AWS::SNS::ListOriginationNumbersRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListOriginationNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_origination_numbers(@input)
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

  class ListPhoneNumbersOptedOut
    include ::Iterator(::AWS::SNS::ListPhoneNumbersOptedOutResponse)

    @input : ::AWS::SNS::ListPhoneNumbersOptedOutRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListPhoneNumbersOptedOutRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_numbers_opted_out(@input)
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

  class ListPlatformApplications
    include ::Iterator(::AWS::SNS::ListPlatformApplicationsResponse)

    @input : ::AWS::SNS::ListPlatformApplicationsRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListPlatformApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_platform_applications(@input)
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

  class ListSMSSandboxPhoneNumbers
    include ::Iterator(::AWS::SNS::ListSMSSandboxPhoneNumbersResponse)

    @input : ::AWS::SNS::ListSMSSandboxPhoneNumbersRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListSMSSandboxPhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sms_sandbox_phone_numbers(@input)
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

  class ListSubscriptions
    include ::Iterator(::AWS::SNS::ListSubscriptionsResponse)

    @input : ::AWS::SNS::ListSubscriptionsRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions(@input)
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

  class ListSubscriptionsByTopic
    include ::Iterator(::AWS::SNS::ListSubscriptionsByTopicResponse)

    @input : ::AWS::SNS::ListSubscriptionsByTopicRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListSubscriptionsByTopicRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions_by_topic(@input)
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

  class ListTopics
    include ::Iterator(::AWS::SNS::ListTopicsResponse)

    @input : ::AWS::SNS::ListTopicsRequest

    def initialize(@client : ::AWS::SNS::Client, input : ::AWS::SNS::ListTopicsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topics(@input)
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

class AWS::SNS::ListEndpointsByPlatformApplicationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListOriginationNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListPhoneNumbersOptedOutRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListPlatformApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListSMSSandboxPhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListSubscriptionsByTopicRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SNS::ListTopicsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
