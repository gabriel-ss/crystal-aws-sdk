module AWS::LicenseManagerUserSubscriptions::Paginators
  class ListIdentityProviders
    include ::Iterator(::AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersResponse)

    @input : ::AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersRequest

    def initialize(@client : ::AWS::LicenseManagerUserSubscriptions::Client, input : ::AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identity_providers(@input)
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

  class ListInstances
    include ::Iterator(::AWS::LicenseManagerUserSubscriptions::ListInstancesResponse)

    @input : ::AWS::LicenseManagerUserSubscriptions::ListInstancesRequest

    def initialize(@client : ::AWS::LicenseManagerUserSubscriptions::Client, input : ::AWS::LicenseManagerUserSubscriptions::ListInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instances(@input)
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

  class ListLicenseServerEndpoints
    include ::Iterator(::AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsResponse)

    @input : ::AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsRequest

    def initialize(@client : ::AWS::LicenseManagerUserSubscriptions::Client, input : ::AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_license_server_endpoints(@input)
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

  class ListProductSubscriptions
    include ::Iterator(::AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsResponse)

    @input : ::AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsRequest

    def initialize(@client : ::AWS::LicenseManagerUserSubscriptions::Client, input : ::AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_product_subscriptions(@input)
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

  class ListUserAssociations
    include ::Iterator(::AWS::LicenseManagerUserSubscriptions::ListUserAssociationsResponse)

    @input : ::AWS::LicenseManagerUserSubscriptions::ListUserAssociationsRequest

    def initialize(@client : ::AWS::LicenseManagerUserSubscriptions::Client, input : ::AWS::LicenseManagerUserSubscriptions::ListUserAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_associations(@input)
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

class AWS::LicenseManagerUserSubscriptions::ListIdentityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerUserSubscriptions::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerUserSubscriptions::ListLicenseServerEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerUserSubscriptions::ListProductSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LicenseManagerUserSubscriptions::ListUserAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
