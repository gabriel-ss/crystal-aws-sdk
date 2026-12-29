module AWS::BackupGateway::Paginators
  class ListGateways
    include ::Iterator(::AWS::BackupGateway::ListGatewaysResponse)

    @input : ::AWS::BackupGateway::ListGatewaysRequest

    def initialize(@client : ::AWS::BackupGateway::Client, input : ::AWS::BackupGateway::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateways(@input)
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

  class ListHypervisors
    include ::Iterator(::AWS::BackupGateway::ListHypervisorsResponse)

    @input : ::AWS::BackupGateway::ListHypervisorsRequest

    def initialize(@client : ::AWS::BackupGateway::Client, input : ::AWS::BackupGateway::ListHypervisorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hypervisors(@input)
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

  class ListVirtualMachines
    include ::Iterator(::AWS::BackupGateway::ListVirtualMachinesResponse)

    @input : ::AWS::BackupGateway::ListVirtualMachinesRequest

    def initialize(@client : ::AWS::BackupGateway::Client, input : ::AWS::BackupGateway::ListVirtualMachinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_machines(@input)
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

class AWS::BackupGateway::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupGateway::ListHypervisorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupGateway::ListVirtualMachinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
