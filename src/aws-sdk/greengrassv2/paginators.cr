module AWS::GreengrassV2::Paginators
  class ListClientDevicesAssociatedWithCoreDevice
    include ::Iterator(::AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceResponse)

    @input : ::AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_client_devices_associated_with_core_device(@input)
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
    include ::Iterator(::AWS::GreengrassV2::ListComponentsResponse)

    @input : ::AWS::GreengrassV2::ListComponentsRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListComponentsRequest)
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

  class ListComponentVersions
    include ::Iterator(::AWS::GreengrassV2::ListComponentVersionsResponse)

    @input : ::AWS::GreengrassV2::ListComponentVersionsRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListComponentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_component_versions(@input)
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

  class ListCoreDevices
    include ::Iterator(::AWS::GreengrassV2::ListCoreDevicesResponse)

    @input : ::AWS::GreengrassV2::ListCoreDevicesRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListCoreDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_devices(@input)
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
    include ::Iterator(::AWS::GreengrassV2::ListDeploymentsResponse)

    @input : ::AWS::GreengrassV2::ListDeploymentsRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListDeploymentsRequest)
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

  class ListEffectiveDeployments
    include ::Iterator(::AWS::GreengrassV2::ListEffectiveDeploymentsResponse)

    @input : ::AWS::GreengrassV2::ListEffectiveDeploymentsRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListEffectiveDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_effective_deployments(@input)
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

  class ListInstalledComponents
    include ::Iterator(::AWS::GreengrassV2::ListInstalledComponentsResponse)

    @input : ::AWS::GreengrassV2::ListInstalledComponentsRequest

    def initialize(@client : ::AWS::GreengrassV2::Client, input : ::AWS::GreengrassV2::ListInstalledComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_installed_components(@input)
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

class AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListComponentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListCoreDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListEffectiveDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GreengrassV2::ListInstalledComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
