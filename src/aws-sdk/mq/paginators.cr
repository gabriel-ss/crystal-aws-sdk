module AWS::MQ::Paginators
  class DescribeSharedResources
    include ::Iterator(::AWS::MQ::DescribeSharedResourcesResponse)

    @input : ::AWS::MQ::DescribeSharedResourcesRequest

    def initialize(@client : ::AWS::MQ::Client, input : ::AWS::MQ::DescribeSharedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_shared_resources(@input)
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

  class ListBrokers
    include ::Iterator(::AWS::MQ::ListBrokersResponse)

    @input : ::AWS::MQ::ListBrokersRequest

    def initialize(@client : ::AWS::MQ::Client, input : ::AWS::MQ::ListBrokersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_brokers(@input)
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

class AWS::MQ::DescribeSharedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MQ::ListBrokersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
