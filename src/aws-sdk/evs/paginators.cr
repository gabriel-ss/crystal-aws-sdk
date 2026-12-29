module AWS::Evs::Paginators
  class ListEnvironments
    include ::Iterator(::AWS::Evs::ListEnvironmentsResponse)

    @input : ::AWS::Evs::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Evs::Client, input : ::AWS::Evs::ListEnvironmentsRequest)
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

  class ListEnvironmentConnectors
    include ::Iterator(::AWS::Evs::ListEnvironmentConnectorsResponse)

    @input : ::AWS::Evs::ListEnvironmentConnectorsRequest

    def initialize(@client : ::AWS::Evs::Client, input : ::AWS::Evs::ListEnvironmentConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_connectors(@input)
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

  class ListEnvironmentHosts
    include ::Iterator(::AWS::Evs::ListEnvironmentHostsResponse)

    @input : ::AWS::Evs::ListEnvironmentHostsRequest

    def initialize(@client : ::AWS::Evs::Client, input : ::AWS::Evs::ListEnvironmentHostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_hosts(@input)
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

  class ListEnvironmentVlans
    include ::Iterator(::AWS::Evs::ListEnvironmentVlansResponse)

    @input : ::AWS::Evs::ListEnvironmentVlansRequest

    def initialize(@client : ::AWS::Evs::Client, input : ::AWS::Evs::ListEnvironmentVlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_vlans(@input)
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

  class ListVmEntitlements
    include ::Iterator(::AWS::Evs::ListVmEntitlementsResponse)

    @input : ::AWS::Evs::ListVmEntitlementsRequest

    def initialize(@client : ::AWS::Evs::Client, input : ::AWS::Evs::ListVmEntitlementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vm_entitlements(@input)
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

class AWS::Evs::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Evs::ListEnvironmentConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Evs::ListEnvironmentHostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Evs::ListEnvironmentVlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Evs::ListVmEntitlementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
