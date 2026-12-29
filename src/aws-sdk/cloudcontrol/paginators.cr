module AWS::CloudControl::Paginators
  class ListResourceRequests
    include ::Iterator(::AWS::CloudControl::ListResourceRequestsResponse)

    @input : ::AWS::CloudControl::ListResourceRequestsRequest

    def initialize(@client : ::AWS::CloudControl::Client, input : ::AWS::CloudControl::ListResourceRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_requests(@input)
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

  class ListResources
    include ::Iterator(::AWS::CloudControl::ListResourcesResponse)

    @input : ::AWS::CloudControl::ListResourcesRequest

    def initialize(@client : ::AWS::CloudControl::Client, input : ::AWS::CloudControl::ListResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources(@input)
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

class AWS::CloudControl::ListResourceRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudControl::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
