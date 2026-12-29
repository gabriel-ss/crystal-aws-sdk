module AWS::BCMDataExports::Paginators
  class ListExecutions
    include ::Iterator(::AWS::BCMDataExports::ListExecutionsResponse)

    @input : ::AWS::BCMDataExports::ListExecutionsRequest

    def initialize(@client : ::AWS::BCMDataExports::Client, input : ::AWS::BCMDataExports::ListExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executions(@input)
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

  class ListTables
    include ::Iterator(::AWS::BCMDataExports::ListTablesResponse)

    @input : ::AWS::BCMDataExports::ListTablesRequest

    def initialize(@client : ::AWS::BCMDataExports::Client, input : ::AWS::BCMDataExports::ListTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tables(@input)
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

  class ListExports
    include ::Iterator(::AWS::BCMDataExports::ListExportsResponse)

    @input : ::AWS::BCMDataExports::ListExportsRequest

    def initialize(@client : ::AWS::BCMDataExports::Client, input : ::AWS::BCMDataExports::ListExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exports(@input)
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

class AWS::BCMDataExports::ListExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMDataExports::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMDataExports::ListExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
