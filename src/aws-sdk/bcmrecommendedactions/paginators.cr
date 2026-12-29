module AWS::BCMRecommendedActions::Paginators
  class ListRecommendedActions
    include ::Iterator(::AWS::BCMRecommendedActions::ListRecommendedActionsResponse)

    @input : ::AWS::BCMRecommendedActions::ListRecommendedActionsRequest

    def initialize(@client : ::AWS::BCMRecommendedActions::Client, input : ::AWS::BCMRecommendedActions::ListRecommendedActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommended_actions(@input)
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

class AWS::BCMRecommendedActions::ListRecommendedActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
