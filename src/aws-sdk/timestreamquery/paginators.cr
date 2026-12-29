module AWS::TimestreamQuery::Paginators
  class ListScheduledQueries
    include ::Iterator(::AWS::TimestreamQuery::ListScheduledQueriesResponse)

    @input : ::AWS::TimestreamQuery::ListScheduledQueriesRequest

    def initialize(@client : ::AWS::TimestreamQuery::Client, input : ::AWS::TimestreamQuery::ListScheduledQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduled_queries(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::TimestreamQuery::ListTagsForResourceResponse)

    @input : ::AWS::TimestreamQuery::ListTagsForResourceRequest

    def initialize(@client : ::AWS::TimestreamQuery::Client, input : ::AWS::TimestreamQuery::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class Query
    include ::Iterator(::AWS::TimestreamQuery::QueryResponse)

    @input : ::AWS::TimestreamQuery::QueryRequest

    def initialize(@client : ::AWS::TimestreamQuery::Client, input : ::AWS::TimestreamQuery::QueryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.query(@input)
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

class AWS::TimestreamQuery::ListScheduledQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamQuery::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamQuery::QueryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
