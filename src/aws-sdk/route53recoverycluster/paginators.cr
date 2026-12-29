module AWS::Route53RecoveryCluster::Paginators
  class ListRoutingControls
    include ::Iterator(::AWS::Route53RecoveryCluster::ListRoutingControlsResponse)

    @input : ::AWS::Route53RecoveryCluster::ListRoutingControlsRequest

    def initialize(@client : ::AWS::Route53RecoveryCluster::Client, input : ::AWS::Route53RecoveryCluster::ListRoutingControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routing_controls(@input)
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

class AWS::Route53RecoveryCluster::ListRoutingControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
