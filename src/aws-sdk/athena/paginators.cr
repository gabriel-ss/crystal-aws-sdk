module AWS::Athena::Paginators
  class GetQueryResults
    include ::Iterator(::AWS::Athena::GetQueryResultsResponse)

    @input : ::AWS::Athena::GetQueryResultsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::GetQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results(@input)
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

  class ListApplicationDPUSizes
    include ::Iterator(::AWS::Athena::ListApplicationDPUSizesResponse)

    @input : ::AWS::Athena::ListApplicationDPUSizesRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListApplicationDPUSizesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_dpu_sizes(@input)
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

  class ListCalculationExecutions
    include ::Iterator(::AWS::Athena::ListCalculationExecutionsResponse)

    @input : ::AWS::Athena::ListCalculationExecutionsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListCalculationExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_calculation_executions(@input)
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

  class ListCapacityReservations
    include ::Iterator(::AWS::Athena::ListCapacityReservationsResponse)

    @input : ::AWS::Athena::ListCapacityReservationsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListCapacityReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capacity_reservations(@input)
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
    include ::Iterator(::AWS::Athena::ListDatabasesResponse)

    @input : ::AWS::Athena::ListDatabasesRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListDatabasesRequest)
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

  class ListDataCatalogs
    include ::Iterator(::AWS::Athena::ListDataCatalogsResponse)

    @input : ::AWS::Athena::ListDataCatalogsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListDataCatalogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_catalogs(@input)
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

  class ListEngineVersions
    include ::Iterator(::AWS::Athena::ListEngineVersionsResponse)

    @input : ::AWS::Athena::ListEngineVersionsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListEngineVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engine_versions(@input)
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

  class ListExecutors
    include ::Iterator(::AWS::Athena::ListExecutorsResponse)

    @input : ::AWS::Athena::ListExecutorsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListExecutorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executors(@input)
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

  class ListNamedQueries
    include ::Iterator(::AWS::Athena::ListNamedQueriesResponse)

    @input : ::AWS::Athena::ListNamedQueriesRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListNamedQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_named_queries(@input)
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

  class ListPreparedStatements
    include ::Iterator(::AWS::Athena::ListPreparedStatementsResponse)

    @input : ::AWS::Athena::ListPreparedStatementsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListPreparedStatementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prepared_statements(@input)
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

  class ListQueryExecutions
    include ::Iterator(::AWS::Athena::ListQueryExecutionsResponse)

    @input : ::AWS::Athena::ListQueryExecutionsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListQueryExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_query_executions(@input)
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
    include ::Iterator(::AWS::Athena::ListSessionsResponse)

    @input : ::AWS::Athena::ListSessionsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListSessionsRequest)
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

  class ListSystemTableStatuses
    include ::Iterator(::AWS::Athena::ListSystemTableStatusesResponse)

    @input : ::AWS::Athena::ListSystemTableStatusesRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListSystemTableStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_system_table_statuses(@input)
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

  class ListTableMetadata
    include ::Iterator(::AWS::Athena::ListTableMetadataResponse)

    @input : ::AWS::Athena::ListTableMetadataRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListTableMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_table_metadata(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::Athena::ListTagsForResourceResponse)

    @input : ::AWS::Athena::ListTagsForResourceRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListWorkGroups
    include ::Iterator(::AWS::Athena::ListWorkGroupsResponse)

    @input : ::AWS::Athena::ListWorkGroupsRequest

    def initialize(@client : ::AWS::Athena::Client, input : ::AWS::Athena::ListWorkGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_work_groups(@input)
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

class AWS::Athena::GetQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListApplicationDPUSizesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListCalculationExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListCapacityReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListDataCatalogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListEngineVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListExecutorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListNamedQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListPreparedStatementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListQueryExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListSystemTableStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListTableMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Athena::ListWorkGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
