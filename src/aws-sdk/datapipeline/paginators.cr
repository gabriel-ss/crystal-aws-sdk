module AWS::DataPipeline::Paginators
  class DescribeObjects
    include ::Iterator(::AWS::DataPipeline::DescribeObjectsResponse)

    @input : ::AWS::DataPipeline::DescribeObjectsRequest

    def initialize(@client : ::AWS::DataPipeline::Client, input : ::AWS::DataPipeline::DescribeObjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_objects(@input)
      next_token = output.marker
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

  class ListPipelines
    include ::Iterator(::AWS::DataPipeline::ListPipelinesResponse)

    @input : ::AWS::DataPipeline::ListPipelinesRequest

    def initialize(@client : ::AWS::DataPipeline::Client, input : ::AWS::DataPipeline::ListPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_pipelines(@input)
      next_token = output.marker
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

  class QueryObjects
    include ::Iterator(::AWS::DataPipeline::QueryObjectsResponse)

    @input : ::AWS::DataPipeline::QueryObjectsRequest

    def initialize(@client : ::AWS::DataPipeline::Client, input : ::AWS::DataPipeline::QueryObjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.query_objects(@input)
      next_token = output.marker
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

class AWS::DataPipeline::DescribeObjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DataPipeline::ListPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DataPipeline::QueryObjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
