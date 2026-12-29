module AWS::Neptune::Paginators
  class DescribeDBClusterEndpoints
    include ::Iterator(::AWS::Neptune::DBClusterEndpointMessage)

    @input : ::AWS::Neptune::DescribeDBClusterEndpointsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBClusterEndpointsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_endpoints(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBClusterParameterGroups
    include ::Iterator(::AWS::Neptune::DBClusterParameterGroupsMessage)

    @input : ::AWS::Neptune::DescribeDBClusterParameterGroupsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBClusterParameterGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_parameter_groups(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBClusterParameters
    include ::Iterator(::AWS::Neptune::DBClusterParameterGroupDetails)

    @input : ::AWS::Neptune::DescribeDBClusterParametersMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBClusterParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_parameters(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBClusters
    include ::Iterator(::AWS::Neptune::DBClusterMessage)

    @input : ::AWS::Neptune::DescribeDBClustersMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBClustersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_clusters(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBClusterSnapshots
    include ::Iterator(::AWS::Neptune::DBClusterSnapshotMessage)

    @input : ::AWS::Neptune::DescribeDBClusterSnapshotsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBClusterSnapshotsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_snapshots(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBEngineVersions
    include ::Iterator(::AWS::Neptune::DBEngineVersionMessage)

    @input : ::AWS::Neptune::DescribeDBEngineVersionsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBEngineVersionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_engine_versions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBInstances
    include ::Iterator(::AWS::Neptune::DBInstanceMessage)

    @input : ::AWS::Neptune::DescribeDBInstancesMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBInstancesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_instances(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBParameterGroups
    include ::Iterator(::AWS::Neptune::DBParameterGroupsMessage)

    @input : ::AWS::Neptune::DescribeDBParameterGroupsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBParameterGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_parameter_groups(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBParameters
    include ::Iterator(::AWS::Neptune::DBParameterGroupDetails)

    @input : ::AWS::Neptune::DescribeDBParametersMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_parameters(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDBSubnetGroups
    include ::Iterator(::AWS::Neptune::DBSubnetGroupMessage)

    @input : ::AWS::Neptune::DescribeDBSubnetGroupsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeDBSubnetGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_subnet_groups(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeEngineDefaultParameters
    include ::Iterator(::AWS::Neptune::DescribeEngineDefaultParametersResponse)

    @input : ::AWS::Neptune::DescribeEngineDefaultParametersMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeEngineDefaultParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_engine_default_parameters(@input)
      next_token = output.engine_defaults.try(&.marker)
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeEvents
    include ::Iterator(::AWS::Neptune::EventsMessage)

    @input : ::AWS::Neptune::DescribeEventsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeEventsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_events(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeEventSubscriptions
    include ::Iterator(::AWS::Neptune::EventSubscriptionsMessage)

    @input : ::AWS::Neptune::DescribeEventSubscriptionsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeEventSubscriptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_event_subscriptions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeGlobalClusters
    include ::Iterator(::AWS::Neptune::GlobalClustersMessage)

    @input : ::AWS::Neptune::DescribeGlobalClustersMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeGlobalClustersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_global_clusters(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeOrderableDBInstanceOptions
    include ::Iterator(::AWS::Neptune::OrderableDBInstanceOptionsMessage)

    @input : ::AWS::Neptune::DescribeOrderableDBInstanceOptionsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeOrderableDBInstanceOptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_orderable_db_instance_options(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribePendingMaintenanceActions
    include ::Iterator(::AWS::Neptune::PendingMaintenanceActionsMessage)

    @input : ::AWS::Neptune::DescribePendingMaintenanceActionsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribePendingMaintenanceActionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_pending_maintenance_actions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeServerlessV2PlatformVersions
    include ::Iterator(::AWS::Neptune::ServerlessV2PlatformVersionsMessage)

    @input : ::AWS::Neptune::DescribeServerlessV2PlatformVersionsMessage

    def initialize(@client : ::AWS::Neptune::Client, input : ::AWS::Neptune::DescribeServerlessV2PlatformVersionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_serverless_v2_platform_versions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::Neptune::DescribeDBClusterEndpointsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBClusterParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBClusterSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBEngineVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeDBSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeEngineDefaultParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeEventSubscriptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeGlobalClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeOrderableDBInstanceOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribePendingMaintenanceActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Neptune::DescribeServerlessV2PlatformVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
