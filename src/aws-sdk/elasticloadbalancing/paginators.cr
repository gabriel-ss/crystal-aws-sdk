module AWS::ElasticLoadBalancing::Paginators
  class DescribeLoadBalancers
    include ::Iterator(::AWS::ElasticLoadBalancing::DescribeAccessPointsResponse)

    @input : ::AWS::ElasticLoadBalancing::DescribeAccessPointsRequest

    def initialize(@client : ::AWS::ElasticLoadBalancing::Client, input : ::AWS::ElasticLoadBalancing::DescribeAccessPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_load_balancers(@input)
      next_token = output.next_marker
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

class AWS::ElasticLoadBalancing::DescribeAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
