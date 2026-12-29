module AWS::NeptuneGraph::Paginators
  class ListGraphs
    include ::Iterator(::AWS::NeptuneGraph::ListGraphsResponse)

    @input : ::AWS::NeptuneGraph::ListGraphsRequest

    def initialize(@client : ::AWS::NeptuneGraph::Client, input : ::AWS::NeptuneGraph::ListGraphsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_graphs(@input)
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

  class ListPrivateGraphEndpoints
    include ::Iterator(::AWS::NeptuneGraph::ListPrivateGraphEndpointsResponse)

    @input : ::AWS::NeptuneGraph::ListPrivateGraphEndpointsRequest

    def initialize(@client : ::AWS::NeptuneGraph::Client, input : ::AWS::NeptuneGraph::ListPrivateGraphEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_private_graph_endpoints(@input)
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

  class ListGraphSnapshots
    include ::Iterator(::AWS::NeptuneGraph::ListGraphSnapshotsResponse)

    @input : ::AWS::NeptuneGraph::ListGraphSnapshotsRequest

    def initialize(@client : ::AWS::NeptuneGraph::Client, input : ::AWS::NeptuneGraph::ListGraphSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_graph_snapshots(@input)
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

  class ListExportTasks
    include ::Iterator(::AWS::NeptuneGraph::ListExportTasksResponse)

    @input : ::AWS::NeptuneGraph::ListExportTasksRequest

    def initialize(@client : ::AWS::NeptuneGraph::Client, input : ::AWS::NeptuneGraph::ListExportTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_export_tasks(@input)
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

  class ListImportTasks
    include ::Iterator(::AWS::NeptuneGraph::ListImportTasksResponse)

    @input : ::AWS::NeptuneGraph::ListImportTasksRequest

    def initialize(@client : ::AWS::NeptuneGraph::Client, input : ::AWS::NeptuneGraph::ListImportTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_tasks(@input)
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

class AWS::NeptuneGraph::ListGraphsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NeptuneGraph::ListPrivateGraphEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NeptuneGraph::ListGraphSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NeptuneGraph::ListExportTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NeptuneGraph::ListImportTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
