module AWS::LambdaWeb::Paginators
  class ListWebFunctions
    include ::Iterator(::AWS::LambdaWeb::ListWebFunctionsResponse)

    @input : ::AWS::LambdaWeb::ListWebFunctionsRequest

    def initialize(@client : ::AWS::LambdaWeb::Client, input : ::AWS::LambdaWeb::ListWebFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_web_functions(@input)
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

  class ListWebFunctionEndpoints
    include ::Iterator(::AWS::LambdaWeb::ListWebFunctionEndpointsResponse)

    @input : ::AWS::LambdaWeb::ListWebFunctionEndpointsRequest

    def initialize(@client : ::AWS::LambdaWeb::Client, input : ::AWS::LambdaWeb::ListWebFunctionEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_web_function_endpoints(@input)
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

  class ListWebFunctionRevisions
    include ::Iterator(::AWS::LambdaWeb::ListWebFunctionRevisionsResponse)

    @input : ::AWS::LambdaWeb::ListWebFunctionRevisionsRequest

    def initialize(@client : ::AWS::LambdaWeb::Client, input : ::AWS::LambdaWeb::ListWebFunctionRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_web_function_revisions(@input)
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

class AWS::LambdaWeb::ListWebFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaWeb::ListWebFunctionEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaWeb::ListWebFunctionRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
