module AWS::KinesisVideo::Paginators
  class DescribeMappedResourceConfiguration
    include ::Iterator(::AWS::KinesisVideo::DescribeMappedResourceConfigurationResponse)

    @input : ::AWS::KinesisVideo::DescribeMappedResourceConfigurationRequest

    def initialize(@client : ::AWS::KinesisVideo::Client, input : ::AWS::KinesisVideo::DescribeMappedResourceConfigurationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_mapped_resource_configuration(@input)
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

  class ListEdgeAgentConfigurations
    include ::Iterator(::AWS::KinesisVideo::ListEdgeAgentConfigurationsResponse)

    @input : ::AWS::KinesisVideo::ListEdgeAgentConfigurationsRequest

    def initialize(@client : ::AWS::KinesisVideo::Client, input : ::AWS::KinesisVideo::ListEdgeAgentConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_edge_agent_configurations(@input)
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

  class ListSignalingChannels
    include ::Iterator(::AWS::KinesisVideo::ListSignalingChannelsResponse)

    @input : ::AWS::KinesisVideo::ListSignalingChannelsRequest

    def initialize(@client : ::AWS::KinesisVideo::Client, input : ::AWS::KinesisVideo::ListSignalingChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signaling_channels(@input)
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

  class ListStreams
    include ::Iterator(::AWS::KinesisVideo::ListStreamsResponse)

    @input : ::AWS::KinesisVideo::ListStreamsRequest

    def initialize(@client : ::AWS::KinesisVideo::Client, input : ::AWS::KinesisVideo::ListStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_streams(@input)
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

class AWS::KinesisVideo::DescribeMappedResourceConfigurationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisVideo::ListEdgeAgentConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisVideo::ListSignalingChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::KinesisVideo::ListStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
