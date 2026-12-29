module AWS::KafkaConnect::Paginators
  class ListConnectorOperations
    include ::Iterator(::AWS::KafkaConnect::ListConnectorOperationsResponse)

    @input : ::AWS::KafkaConnect::ListConnectorOperationsRequest

    def initialize(@client : ::AWS::KafkaConnect::Client, input : ::AWS::KafkaConnect::ListConnectorOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connector_operations(@input)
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
    include ::Iterator(::AWS::KafkaConnect::ListConnectorsResponse)

    @input : ::AWS::KafkaConnect::ListConnectorsRequest

    def initialize(@client : ::AWS::KafkaConnect::Client, input : ::AWS::KafkaConnect::ListConnectorsRequest)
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

  class ListCustomPlugins
    include ::Iterator(::AWS::KafkaConnect::ListCustomPluginsResponse)

    @input : ::AWS::KafkaConnect::ListCustomPluginsRequest

    def initialize(@client : ::AWS::KafkaConnect::Client, input : ::AWS::KafkaConnect::ListCustomPluginsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_plugins(@input)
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

  class ListWorkerConfigurations
    include ::Iterator(::AWS::KafkaConnect::ListWorkerConfigurationsResponse)

    @input : ::AWS::KafkaConnect::ListWorkerConfigurationsRequest

    def initialize(@client : ::AWS::KafkaConnect::Client, input : ::AWS::KafkaConnect::ListWorkerConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_worker_configurations(@input)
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

class AWS::KafkaConnect::ListConnectorOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KafkaConnect::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KafkaConnect::ListCustomPluginsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KafkaConnect::ListWorkerConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
