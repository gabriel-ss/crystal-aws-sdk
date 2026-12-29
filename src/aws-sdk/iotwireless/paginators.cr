module AWS::IoTWireless::Paginators
  class ListDestinations
    include ::Iterator(::AWS::IoTWireless::ListDestinationsResponse)

    @input : ::AWS::IoTWireless::ListDestinationsRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_destinations(@input)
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

  class ListDeviceProfiles
    include ::Iterator(::AWS::IoTWireless::ListDeviceProfilesResponse)

    @input : ::AWS::IoTWireless::ListDeviceProfilesRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListDeviceProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_profiles(@input)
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

  class ListFuotaTasks
    include ::Iterator(::AWS::IoTWireless::ListFuotaTasksResponse)

    @input : ::AWS::IoTWireless::ListFuotaTasksRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListFuotaTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fuota_tasks(@input)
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

  class ListMulticastGroups
    include ::Iterator(::AWS::IoTWireless::ListMulticastGroupsResponse)

    @input : ::AWS::IoTWireless::ListMulticastGroupsRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListMulticastGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multicast_groups(@input)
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

  class ListMulticastGroupsByFuotaTask
    include ::Iterator(::AWS::IoTWireless::ListMulticastGroupsByFuotaTaskResponse)

    @input : ::AWS::IoTWireless::ListMulticastGroupsByFuotaTaskRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListMulticastGroupsByFuotaTaskRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multicast_groups_by_fuota_task(@input)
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

  class ListNetworkAnalyzerConfigurations
    include ::Iterator(::AWS::IoTWireless::ListNetworkAnalyzerConfigurationsResponse)

    @input : ::AWS::IoTWireless::ListNetworkAnalyzerConfigurationsRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListNetworkAnalyzerConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_network_analyzer_configurations(@input)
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

  class ListPositionConfigurations
    include ::Iterator(::AWS::IoTWireless::ListPositionConfigurationsResponse)

    @input : ::AWS::IoTWireless::ListPositionConfigurationsRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListPositionConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_position_configurations(@input)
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

  class ListQueuedMessages
    include ::Iterator(::AWS::IoTWireless::ListQueuedMessagesResponse)

    @input : ::AWS::IoTWireless::ListQueuedMessagesRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListQueuedMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queued_messages(@input)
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

  class ListServiceProfiles
    include ::Iterator(::AWS::IoTWireless::ListServiceProfilesResponse)

    @input : ::AWS::IoTWireless::ListServiceProfilesRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListServiceProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_profiles(@input)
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

  class ListWirelessDevices
    include ::Iterator(::AWS::IoTWireless::ListWirelessDevicesResponse)

    @input : ::AWS::IoTWireless::ListWirelessDevicesRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListWirelessDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_wireless_devices(@input)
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

  class ListWirelessGateways
    include ::Iterator(::AWS::IoTWireless::ListWirelessGatewaysResponse)

    @input : ::AWS::IoTWireless::ListWirelessGatewaysRequest

    def initialize(@client : ::AWS::IoTWireless::Client, input : ::AWS::IoTWireless::ListWirelessGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_wireless_gateways(@input)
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

class AWS::IoTWireless::ListDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListDeviceProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListFuotaTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListMulticastGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListMulticastGroupsByFuotaTaskRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListNetworkAnalyzerConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListPositionConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListQueuedMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListServiceProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListWirelessDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTWireless::ListWirelessGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
