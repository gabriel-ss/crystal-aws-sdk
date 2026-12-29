module AWS::SnowDeviceManagement::Paginators
  class ListDevices
    include ::Iterator(::AWS::SnowDeviceManagement::ListDevicesResponse)

    @input : ::AWS::SnowDeviceManagement::ListDevicesRequest

    def initialize(@client : ::AWS::SnowDeviceManagement::Client, input : ::AWS::SnowDeviceManagement::ListDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_devices(@input)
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

  class ListDeviceResources
    include ::Iterator(::AWS::SnowDeviceManagement::ListDeviceResourcesResponse)

    @input : ::AWS::SnowDeviceManagement::ListDeviceResourcesRequest

    def initialize(@client : ::AWS::SnowDeviceManagement::Client, input : ::AWS::SnowDeviceManagement::ListDeviceResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_device_resources(@input)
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

  class ListTasks
    include ::Iterator(::AWS::SnowDeviceManagement::ListTasksResponse)

    @input : ::AWS::SnowDeviceManagement::ListTasksRequest

    def initialize(@client : ::AWS::SnowDeviceManagement::Client, input : ::AWS::SnowDeviceManagement::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

  class ListExecutions
    include ::Iterator(::AWS::SnowDeviceManagement::ListExecutionsResponse)

    @input : ::AWS::SnowDeviceManagement::ListExecutionsRequest

    def initialize(@client : ::AWS::SnowDeviceManagement::Client, input : ::AWS::SnowDeviceManagement::ListExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executions(@input)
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

class AWS::SnowDeviceManagement::ListDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SnowDeviceManagement::ListDeviceResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SnowDeviceManagement::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SnowDeviceManagement::ListExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
