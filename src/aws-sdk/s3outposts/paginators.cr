module AWS::S3Outposts::Paginators
  class ListEndpoints
    include ::Iterator(::AWS::S3Outposts::ListEndpointsResponse)

    @input : ::AWS::S3Outposts::ListEndpointsRequest

    def initialize(@client : ::AWS::S3Outposts::Client, input : ::AWS::S3Outposts::ListEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoints(@input)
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

  class ListOutpostsWithS3
    include ::Iterator(::AWS::S3Outposts::ListOutpostsWithS3Response)

    @input : ::AWS::S3Outposts::ListOutpostsWithS3Request

    def initialize(@client : ::AWS::S3Outposts::Client, input : ::AWS::S3Outposts::ListOutpostsWithS3Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_outposts_with_s3(@input)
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

  class ListSharedEndpoints
    include ::Iterator(::AWS::S3Outposts::ListSharedEndpointsResponse)

    @input : ::AWS::S3Outposts::ListSharedEndpointsRequest

    def initialize(@client : ::AWS::S3Outposts::Client, input : ::AWS::S3Outposts::ListSharedEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_shared_endpoints(@input)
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

class AWS::S3Outposts::ListEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Outposts::ListOutpostsWithS3Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Outposts::ListSharedEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
