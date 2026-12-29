module AWS::LambdaCore::Paginators
  class ListRuntimes
    include ::Iterator(::AWS::LambdaCore::ListRuntimesResponse)

    @input : ::AWS::LambdaCore::ListRuntimesRequest

    def initialize(@client : ::AWS::LambdaCore::Client, input : ::AWS::LambdaCore::ListRuntimesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_runtimes(@input)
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

  class ListRuntimeAliases
    include ::Iterator(::AWS::LambdaCore::ListRuntimeAliasesResponse)

    @input : ::AWS::LambdaCore::ListRuntimeAliasesRequest

    def initialize(@client : ::AWS::LambdaCore::Client, input : ::AWS::LambdaCore::ListRuntimeAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_runtime_aliases(@input)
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

  class ListRuntimeVersions
    include ::Iterator(::AWS::LambdaCore::ListRuntimeVersionsResponse)

    @input : ::AWS::LambdaCore::ListRuntimeVersionsRequest

    def initialize(@client : ::AWS::LambdaCore::Client, input : ::AWS::LambdaCore::ListRuntimeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_runtime_versions(@input)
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

  class ListNetworkConnectors
    include ::Iterator(::AWS::LambdaCore::ListNetworkConnectorsResponse)

    @input : ::AWS::LambdaCore::ListNetworkConnectorsRequest

    def initialize(@client : ::AWS::LambdaCore::Client, input : ::AWS::LambdaCore::ListNetworkConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_network_connectors(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListNetworkConnectorVersions
    include ::Iterator(::AWS::LambdaCore::ListNetworkConnectorVersionsResponse)

    @input : ::AWS::LambdaCore::ListNetworkConnectorVersionsRequest

    def initialize(@client : ::AWS::LambdaCore::Client, input : ::AWS::LambdaCore::ListNetworkConnectorVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_network_connector_versions(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::LambdaCore::ListRuntimesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaCore::ListRuntimeAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaCore::ListRuntimeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaCore::ListNetworkConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::LambdaCore::ListNetworkConnectorVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
