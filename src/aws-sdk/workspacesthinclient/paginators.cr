module AWS::WorkSpacesThinClient::Paginators
  class ListDevices
    include ::Iterator(::AWS::WorkSpacesThinClient::ListDevicesResponse)

    @input : ::AWS::WorkSpacesThinClient::ListDevicesRequest

    def initialize(@client : ::AWS::WorkSpacesThinClient::Client, input : ::AWS::WorkSpacesThinClient::ListDevicesRequest)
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

  class ListEnvironments
    include ::Iterator(::AWS::WorkSpacesThinClient::ListEnvironmentsResponse)

    @input : ::AWS::WorkSpacesThinClient::ListEnvironmentsRequest

    def initialize(@client : ::AWS::WorkSpacesThinClient::Client, input : ::AWS::WorkSpacesThinClient::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

  class ListSoftwareSets
    include ::Iterator(::AWS::WorkSpacesThinClient::ListSoftwareSetsResponse)

    @input : ::AWS::WorkSpacesThinClient::ListSoftwareSetsRequest

    def initialize(@client : ::AWS::WorkSpacesThinClient::Client, input : ::AWS::WorkSpacesThinClient::ListSoftwareSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_software_sets(@input)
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

class AWS::WorkSpacesThinClient::ListDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesThinClient::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::WorkSpacesThinClient::ListSoftwareSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
