module AWS::DynamoDB::Paginators
  class ListBulkOperations
    include ::Iterator(::AWS::DynamoDB::ListBulkOperationsResponse)

    @input : ::AWS::DynamoDB::ListBulkOperationsRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ListBulkOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bulk_operations(@input)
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

  class ListContributorInsights
    include ::Iterator(::AWS::DynamoDB::ListContributorInsightsResponse)

    @input : ::AWS::DynamoDB::ListContributorInsightsRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ListContributorInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contributor_insights(@input)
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
    include ::Iterator(::AWS::DynamoDB::ListExportsResponse)

    @input : ::AWS::DynamoDB::ListExportsRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ListExportsRequest)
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

  class ListImports
    include ::Iterator(::AWS::DynamoDB::ListImportsResponse)

    @input : ::AWS::DynamoDB::ListImportsRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ListImportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imports(@input)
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
    include ::Iterator(::AWS::DynamoDB::ListTablesResponse)

    @input : ::AWS::DynamoDB::ListTablesRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ListTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.exclusive_start_table_name
      output = @client.list_tables(@input)
      next_token = output.last_evaluated_table_name
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.exclusive_start_table_name = next_token
      end
      output
    end
  end

  class Query
    include ::Iterator(::AWS::DynamoDB::QueryResponse)

    @input : ::AWS::DynamoDB::QueryRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::QueryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.exclusive_start_key
      output = @client.query(@input)
      next_token = output.last_evaluated_key
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.exclusive_start_key = next_token
      end
      output
    end
  end

  class Scan
    include ::Iterator(::AWS::DynamoDB::ScanResponse)

    @input : ::AWS::DynamoDB::ScanRequest

    def initialize(@client : ::AWS::DynamoDB::Client, input : ::AWS::DynamoDB::ScanRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.exclusive_start_key
      output = @client.scan(@input)
      next_token = output.last_evaluated_key
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.exclusive_start_key = next_token
      end
      output
    end
  end
end

class AWS::DynamoDB::ListBulkOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DynamoDB::ListContributorInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DynamoDB::ListExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DynamoDB::ListImportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DynamoDB::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def exclusive_start_table_name=(value : ::String?)
    @exclusive_start_table_name = value
  end
end

class AWS::DynamoDB::QueryRequest
  # Paginator-only setter for the `inputToken` field.
  def exclusive_start_key=(value : ::Hash(::String, AttributeValue::Type)?)
    @exclusive_start_key = value
  end
end

class AWS::DynamoDB::ScanRequest
  # Paginator-only setter for the `inputToken` field.
  def exclusive_start_key=(value : ::Hash(::String, AttributeValue::Type)?)
    @exclusive_start_key = value
  end
end
