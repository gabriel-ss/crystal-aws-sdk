module AWS::IoTDeviceAdvisor::Paginators
  class ListSuiteDefinitions
    include ::Iterator(::AWS::IoTDeviceAdvisor::ListSuiteDefinitionsResponse)

    @input : ::AWS::IoTDeviceAdvisor::ListSuiteDefinitionsRequest

    def initialize(@client : ::AWS::IoTDeviceAdvisor::Client, input : ::AWS::IoTDeviceAdvisor::ListSuiteDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_suite_definitions(@input)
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

  class ListSuiteRuns
    include ::Iterator(::AWS::IoTDeviceAdvisor::ListSuiteRunsResponse)

    @input : ::AWS::IoTDeviceAdvisor::ListSuiteRunsRequest

    def initialize(@client : ::AWS::IoTDeviceAdvisor::Client, input : ::AWS::IoTDeviceAdvisor::ListSuiteRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_suite_runs(@input)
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

class AWS::IoTDeviceAdvisor::ListSuiteDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTDeviceAdvisor::ListSuiteRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
