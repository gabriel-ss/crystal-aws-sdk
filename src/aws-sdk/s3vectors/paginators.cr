module AWS::S3Vectors::Paginators
  class ListVectorBuckets
    include ::Iterator(::AWS::S3Vectors::ListVectorBucketsResponse)

    @input : ::AWS::S3Vectors::ListVectorBucketsRequest

    def initialize(@client : ::AWS::S3Vectors::Client, input : ::AWS::S3Vectors::ListVectorBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vector_buckets(@input)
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

  class ListIndexes
    include ::Iterator(::AWS::S3Vectors::ListIndexesResponse)

    @input : ::AWS::S3Vectors::ListIndexesRequest

    def initialize(@client : ::AWS::S3Vectors::Client, input : ::AWS::S3Vectors::ListIndexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indexes(@input)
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

  class ListVectors
    include ::Iterator(::AWS::S3Vectors::ListVectorsResponse)

    @input : ::AWS::S3Vectors::ListVectorsRequest

    def initialize(@client : ::AWS::S3Vectors::Client, input : ::AWS::S3Vectors::ListVectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vectors(@input)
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

  class QueryVectors
    include ::Iterator(::AWS::S3Vectors::QueryVectorsResponse)

    @input : ::AWS::S3Vectors::QueryVectorsRequest

    def initialize(@client : ::AWS::S3Vectors::Client, input : ::AWS::S3Vectors::QueryVectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.query_vectors(@input)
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

class AWS::S3Vectors::ListVectorBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Vectors::ListIndexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Vectors::ListVectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Vectors::QueryVectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
