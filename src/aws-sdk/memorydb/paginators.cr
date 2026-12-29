module AWS::MemoryDB::Paginators
  class DescribeACLs
    include ::Iterator(::AWS::MemoryDB::DescribeACLsResponse)

    @input : ::AWS::MemoryDB::DescribeACLsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeACLsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ac_ls(@input)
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

  class DescribeClusters
    include ::Iterator(::AWS::MemoryDB::DescribeClustersResponse)

    @input : ::AWS::MemoryDB::DescribeClustersRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_clusters(@input)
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

  class DescribeEngineVersions
    include ::Iterator(::AWS::MemoryDB::DescribeEngineVersionsResponse)

    @input : ::AWS::MemoryDB::DescribeEngineVersionsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeEngineVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_engine_versions(@input)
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

  class DescribeEvents
    include ::Iterator(::AWS::MemoryDB::DescribeEventsResponse)

    @input : ::AWS::MemoryDB::DescribeEventsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_events(@input)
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

  class DescribeMultiRegionClusters
    include ::Iterator(::AWS::MemoryDB::DescribeMultiRegionClustersResponse)

    @input : ::AWS::MemoryDB::DescribeMultiRegionClustersRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeMultiRegionClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_multi_region_clusters(@input)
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

  class DescribeParameterGroups
    include ::Iterator(::AWS::MemoryDB::DescribeParameterGroupsResponse)

    @input : ::AWS::MemoryDB::DescribeParameterGroupsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeParameterGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_parameter_groups(@input)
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

  class DescribeParameters
    include ::Iterator(::AWS::MemoryDB::DescribeParametersResponse)

    @input : ::AWS::MemoryDB::DescribeParametersRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeParametersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_parameters(@input)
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

  class DescribeReservedNodes
    include ::Iterator(::AWS::MemoryDB::DescribeReservedNodesResponse)

    @input : ::AWS::MemoryDB::DescribeReservedNodesRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeReservedNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_nodes(@input)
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

  class DescribeReservedNodesOfferings
    include ::Iterator(::AWS::MemoryDB::DescribeReservedNodesOfferingsResponse)

    @input : ::AWS::MemoryDB::DescribeReservedNodesOfferingsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeReservedNodesOfferingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_reserved_nodes_offerings(@input)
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

  class DescribeServiceUpdates
    include ::Iterator(::AWS::MemoryDB::DescribeServiceUpdatesResponse)

    @input : ::AWS::MemoryDB::DescribeServiceUpdatesRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeServiceUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_service_updates(@input)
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

  class DescribeSnapshots
    include ::Iterator(::AWS::MemoryDB::DescribeSnapshotsResponse)

    @input : ::AWS::MemoryDB::DescribeSnapshotsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapshots(@input)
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

  class DescribeSubnetGroups
    include ::Iterator(::AWS::MemoryDB::DescribeSubnetGroupsResponse)

    @input : ::AWS::MemoryDB::DescribeSubnetGroupsRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeSubnetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_subnet_groups(@input)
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

  class DescribeUsers
    include ::Iterator(::AWS::MemoryDB::DescribeUsersResponse)

    @input : ::AWS::MemoryDB::DescribeUsersRequest

    def initialize(@client : ::AWS::MemoryDB::Client, input : ::AWS::MemoryDB::DescribeUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_users(@input)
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

class AWS::MemoryDB::DescribeACLsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeEngineVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeMultiRegionClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeParameterGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeParametersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeReservedNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeReservedNodesOfferingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeServiceUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeSubnetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MemoryDB::DescribeUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
