module AWS::MWAA::Paginators
  class ListEnvironments
    include ::Iterator(::AWS::MWAA::ListEnvironmentsResponse)

    @input : ::AWS::MWAA::ListEnvironmentsRequest

    def initialize(@client : ::AWS::MWAA::Client, input : ::AWS::MWAA::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

class AWS::MWAA::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
