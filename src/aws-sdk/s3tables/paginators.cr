module AWS::S3Tables::Paginators
  class ListNamespaces
    include ::Iterator(::AWS::S3Tables::ListNamespacesResponse)

    @input : ::AWS::S3Tables::ListNamespacesRequest

    def initialize(@client : ::AWS::S3Tables::Client, input : ::AWS::S3Tables::ListNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_namespaces(@input)
      next_token = output.continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListStorageLensConfigurations
    include ::Iterator(::AWS::S3Tables::ListStorageLensConfigurationsResponse)

    @input : ::AWS::S3Tables::ListStorageLensConfigurationsRequest

    def initialize(@client : ::AWS::S3Tables::Client, input : ::AWS::S3Tables::ListStorageLensConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_lens_configurations(@input)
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

  class ListTableBuckets
    include ::Iterator(::AWS::S3Tables::ListTableBucketsResponse)

    @input : ::AWS::S3Tables::ListTableBucketsRequest

    def initialize(@client : ::AWS::S3Tables::Client, input : ::AWS::S3Tables::ListTableBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_table_buckets(@input)
      next_token = output.continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListTableMigrations
    include ::Iterator(::AWS::S3Tables::ListTableMigrationsResponse)

    @input : ::AWS::S3Tables::ListTableMigrationsRequest

    def initialize(@client : ::AWS::S3Tables::Client, input : ::AWS::S3Tables::ListTableMigrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_table_migrations(@input)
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
    include ::Iterator(::AWS::S3Tables::ListTablesResponse)

    @input : ::AWS::S3Tables::ListTablesRequest

    def initialize(@client : ::AWS::S3Tables::Client, input : ::AWS::S3Tables::ListTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_tables(@input)
      next_token = output.continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end
end

class AWS::S3Tables::ListNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3Tables::ListStorageLensConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Tables::ListTableBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3Tables::ListTableMigrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Tables::ListTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end
