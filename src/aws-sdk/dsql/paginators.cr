module AWS::DSQL::Paginators
  class ListClusters
    include ::Iterator(::AWS::DSQL::ListClustersResponse)

    @input : ::AWS::DSQL::ListClustersRequest

    def initialize(@client : ::AWS::DSQL::Client, input : ::AWS::DSQL::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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
    include ::Iterator(::AWS::DSQL::ListStreamsResponse)

    @input : ::AWS::DSQL::ListStreamsRequest

    def initialize(@client : ::AWS::DSQL::Client, input : ::AWS::DSQL::ListStreamsRequest)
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

class AWS::DSQL::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DSQL::ListStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
