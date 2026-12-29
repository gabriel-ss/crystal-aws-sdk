module AWS::Appflow::Paginators
  class DescribeConnectorProfiles
    include ::Iterator(::AWS::Appflow::DescribeConnectorProfilesResponse)

    @input : ::AWS::Appflow::DescribeConnectorProfilesRequest

    def initialize(@client : ::AWS::Appflow::Client, input : ::AWS::Appflow::DescribeConnectorProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_connector_profiles(@input)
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

  class DescribeConnectors
    include ::Iterator(::AWS::Appflow::DescribeConnectorsResponse)

    @input : ::AWS::Appflow::DescribeConnectorsRequest

    def initialize(@client : ::AWS::Appflow::Client, input : ::AWS::Appflow::DescribeConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_connectors(@input)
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

  class DescribeFlowExecutionRecords
    include ::Iterator(::AWS::Appflow::DescribeFlowExecutionRecordsResponse)

    @input : ::AWS::Appflow::DescribeFlowExecutionRecordsRequest

    def initialize(@client : ::AWS::Appflow::Client, input : ::AWS::Appflow::DescribeFlowExecutionRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_flow_execution_records(@input)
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

  class ListConnectors
    include ::Iterator(::AWS::Appflow::ListConnectorsResponse)

    @input : ::AWS::Appflow::ListConnectorsRequest

    def initialize(@client : ::AWS::Appflow::Client, input : ::AWS::Appflow::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

  class ListFlows
    include ::Iterator(::AWS::Appflow::ListFlowsResponse)

    @input : ::AWS::Appflow::ListFlowsRequest

    def initialize(@client : ::AWS::Appflow::Client, input : ::AWS::Appflow::ListFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flows(@input)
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

class AWS::Appflow::DescribeConnectorProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Appflow::DescribeConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Appflow::DescribeFlowExecutionRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Appflow::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Appflow::ListFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
