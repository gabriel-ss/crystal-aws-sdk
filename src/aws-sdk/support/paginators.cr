module AWS::Support::Paginators
  class DescribeCases
    include ::Iterator(::AWS::Support::DescribeCasesResponse)

    @input : ::AWS::Support::DescribeCasesRequest

    def initialize(@client : ::AWS::Support::Client, input : ::AWS::Support::DescribeCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_cases(@input)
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

  class DescribeCommunications
    include ::Iterator(::AWS::Support::DescribeCommunicationsResponse)

    @input : ::AWS::Support::DescribeCommunicationsRequest

    def initialize(@client : ::AWS::Support::Client, input : ::AWS::Support::DescribeCommunicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_communications(@input)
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

class AWS::Support::DescribeCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Support::DescribeCommunicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
