module AWS::TimestreamWrite::Paginators
  class ListBatchLoadTasks
    include ::Iterator(::AWS::TimestreamWrite::ListBatchLoadTasksResponse)

    @input : ::AWS::TimestreamWrite::ListBatchLoadTasksRequest

    def initialize(@client : ::AWS::TimestreamWrite::Client, input : ::AWS::TimestreamWrite::ListBatchLoadTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_batch_load_tasks(@input)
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
    include ::Iterator(::AWS::TimestreamWrite::ListDatabasesResponse)

    @input : ::AWS::TimestreamWrite::ListDatabasesRequest

    def initialize(@client : ::AWS::TimestreamWrite::Client, input : ::AWS::TimestreamWrite::ListDatabasesRequest)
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

  class ListTables
    include ::Iterator(::AWS::TimestreamWrite::ListTablesResponse)

    @input : ::AWS::TimestreamWrite::ListTablesRequest

    def initialize(@client : ::AWS::TimestreamWrite::Client, input : ::AWS::TimestreamWrite::ListTablesRequest)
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

class AWS::TimestreamWrite::ListBatchLoadTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamWrite::ListDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamWrite::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
