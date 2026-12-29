module AWS::RedshiftData::Paginators
  class DescribeTable
    include ::Iterator(::AWS::RedshiftData::DescribeTableResponse)

    @input : ::AWS::RedshiftData::DescribeTableRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::DescribeTableRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_table(@input)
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

  class GetStatementResult
    include ::Iterator(::AWS::RedshiftData::GetStatementResultResponse)

    @input : ::AWS::RedshiftData::GetStatementResultRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::GetStatementResultRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_statement_result(@input)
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

  class GetStatementResultV2
    include ::Iterator(::AWS::RedshiftData::GetStatementResultV2Response)

    @input : ::AWS::RedshiftData::GetStatementResultV2Request

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::GetStatementResultV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_statement_result_v2(@input)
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

  class ListDatabases
    include ::Iterator(::AWS::RedshiftData::ListDatabasesResponse)

    @input : ::AWS::RedshiftData::ListDatabasesRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::ListDatabasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_databases(@input)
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

  class ListSchemas
    include ::Iterator(::AWS::RedshiftData::ListSchemasResponse)

    @input : ::AWS::RedshiftData::ListSchemasRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::ListSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schemas(@input)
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

  class ListSessions
    include ::Iterator(::AWS::RedshiftData::ListSessionsResponse)

    @input : ::AWS::RedshiftData::ListSessionsRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListStatements
    include ::Iterator(::AWS::RedshiftData::ListStatementsResponse)

    @input : ::AWS::RedshiftData::ListStatementsRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::ListStatementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_statements(@input)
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
    include ::Iterator(::AWS::RedshiftData::ListTablesResponse)

    @input : ::AWS::RedshiftData::ListTablesRequest

    def initialize(@client : ::AWS::RedshiftData::Client, input : ::AWS::RedshiftData::ListTablesRequest)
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
end

class AWS::RedshiftData::DescribeTableRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::GetStatementResultRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::GetStatementResultV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::ListDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::ListSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::ListStatementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::RedshiftData::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
