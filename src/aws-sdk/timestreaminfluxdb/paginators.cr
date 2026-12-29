module AWS::TimestreamInfluxDB::Paginators
  class ListDbBackups
    include ::Iterator(::AWS::TimestreamInfluxDB::ListDbBackupsResponse)

    @input : ::AWS::TimestreamInfluxDB::ListDbBackupsRequest

    def initialize(@client : ::AWS::TimestreamInfluxDB::Client, input : ::AWS::TimestreamInfluxDB::ListDbBackupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_backups(@input)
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

  class ListDbClusters
    include ::Iterator(::AWS::TimestreamInfluxDB::ListDbClustersResponse)

    @input : ::AWS::TimestreamInfluxDB::ListDbClustersRequest

    def initialize(@client : ::AWS::TimestreamInfluxDB::Client, input : ::AWS::TimestreamInfluxDB::ListDbClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_clusters(@input)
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

  class ListDbInstancesForCluster
    include ::Iterator(::AWS::TimestreamInfluxDB::ListDbInstancesForClusterResponse)

    @input : ::AWS::TimestreamInfluxDB::ListDbInstancesForClusterRequest

    def initialize(@client : ::AWS::TimestreamInfluxDB::Client, input : ::AWS::TimestreamInfluxDB::ListDbInstancesForClusterRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_instances_for_cluster(@input)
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

  class ListDbInstances
    include ::Iterator(::AWS::TimestreamInfluxDB::ListDbInstancesResponse)

    @input : ::AWS::TimestreamInfluxDB::ListDbInstancesRequest

    def initialize(@client : ::AWS::TimestreamInfluxDB::Client, input : ::AWS::TimestreamInfluxDB::ListDbInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_instances(@input)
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

  class ListDbParameterGroups
    include ::Iterator(::AWS::TimestreamInfluxDB::ListDbParameterGroupsResponse)

    @input : ::AWS::TimestreamInfluxDB::ListDbParameterGroupsRequest

    def initialize(@client : ::AWS::TimestreamInfluxDB::Client, input : ::AWS::TimestreamInfluxDB::ListDbParameterGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_parameter_groups(@input)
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

class AWS::TimestreamInfluxDB::ListDbBackupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamInfluxDB::ListDbClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamInfluxDB::ListDbInstancesForClusterRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamInfluxDB::ListDbInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TimestreamInfluxDB::ListDbParameterGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
