module AWS::DocDBElastic::Paginators
  class ListClusters
    include ::Iterator(::AWS::DocDBElastic::ListClustersResponse)

    @input : ::AWS::DocDBElastic::ListClustersRequest

    def initialize(@client : ::AWS::DocDBElastic::Client, input : ::AWS::DocDBElastic::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListClusterSnapshots
    include ::Iterator(::AWS::DocDBElastic::ListClusterSnapshotsResponse)

    @input : ::AWS::DocDBElastic::ListClusterSnapshotsRequest

    def initialize(@client : ::AWS::DocDBElastic::Client, input : ::AWS::DocDBElastic::ListClusterSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_snapshots(@input)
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

  class ListPendingMaintenanceActions
    include ::Iterator(::AWS::DocDBElastic::ListPendingMaintenanceActionsResponse)

    @input : ::AWS::DocDBElastic::ListPendingMaintenanceActionsRequest

    def initialize(@client : ::AWS::DocDBElastic::Client, input : ::AWS::DocDBElastic::ListPendingMaintenanceActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pending_maintenance_actions(@input)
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

class AWS::DocDBElastic::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DocDBElastic::ListClusterSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DocDBElastic::ListPendingMaintenanceActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
