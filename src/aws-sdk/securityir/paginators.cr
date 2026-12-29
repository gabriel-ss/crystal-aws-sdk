module AWS::SecurityIR::Paginators
  class ListCases
    include ::Iterator(::AWS::SecurityIR::ListCasesResponse)

    @input : ::AWS::SecurityIR::ListCasesRequest

    def initialize(@client : ::AWS::SecurityIR::Client, input : ::AWS::SecurityIR::ListCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cases(@input)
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

  class ListCaseEdits
    include ::Iterator(::AWS::SecurityIR::ListCaseEditsResponse)

    @input : ::AWS::SecurityIR::ListCaseEditsRequest

    def initialize(@client : ::AWS::SecurityIR::Client, input : ::AWS::SecurityIR::ListCaseEditsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_case_edits(@input)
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

  class ListComments
    include ::Iterator(::AWS::SecurityIR::ListCommentsResponse)

    @input : ::AWS::SecurityIR::ListCommentsRequest

    def initialize(@client : ::AWS::SecurityIR::Client, input : ::AWS::SecurityIR::ListCommentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_comments(@input)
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

  class ListInvestigations
    include ::Iterator(::AWS::SecurityIR::ListInvestigationsResponse)

    @input : ::AWS::SecurityIR::ListInvestigationsRequest

    def initialize(@client : ::AWS::SecurityIR::Client, input : ::AWS::SecurityIR::ListInvestigationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_investigations(@input)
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

  class ListMemberships
    include ::Iterator(::AWS::SecurityIR::ListMembershipsResponse)

    @input : ::AWS::SecurityIR::ListMembershipsRequest

    def initialize(@client : ::AWS::SecurityIR::Client, input : ::AWS::SecurityIR::ListMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memberships(@input)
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

class AWS::SecurityIR::ListCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityIR::ListCaseEditsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityIR::ListCommentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityIR::ListInvestigationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityIR::ListMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
