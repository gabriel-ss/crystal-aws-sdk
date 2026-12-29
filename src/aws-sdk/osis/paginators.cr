module AWS::OSIS::Paginators
  class ListPipelineEndpointConnections
    include ::Iterator(::AWS::OSIS::ListPipelineEndpointConnectionsResponse)

    @input : ::AWS::OSIS::ListPipelineEndpointConnectionsRequest

    def initialize(@client : ::AWS::OSIS::Client, input : ::AWS::OSIS::ListPipelineEndpointConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_endpoint_connections(@input)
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

  class ListPipelineEndpoints
    include ::Iterator(::AWS::OSIS::ListPipelineEndpointsResponse)

    @input : ::AWS::OSIS::ListPipelineEndpointsRequest

    def initialize(@client : ::AWS::OSIS::Client, input : ::AWS::OSIS::ListPipelineEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_endpoints(@input)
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

  class ListPipelines
    include ::Iterator(::AWS::OSIS::ListPipelinesResponse)

    @input : ::AWS::OSIS::ListPipelinesRequest

    def initialize(@client : ::AWS::OSIS::Client, input : ::AWS::OSIS::ListPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipelines(@input)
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

class AWS::OSIS::ListPipelineEndpointConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OSIS::ListPipelineEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OSIS::ListPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
