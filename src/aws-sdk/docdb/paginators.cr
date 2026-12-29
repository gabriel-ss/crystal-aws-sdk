module AWS::DocDB::Paginators
  class DescribeCertificates
    include ::Iterator(::AWS::DocDB::CertificateMessage)

    @input : ::AWS::DocDB::DescribeCertificatesMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeCertificatesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_certificates(@input)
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
    include ::Iterator(::AWS::DocDB::DBClusterParameterGroupsMessage)

    @input : ::AWS::DocDB::DescribeDBClusterParameterGroupsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBClusterParameterGroupsMessage)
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
    include ::Iterator(::AWS::DocDB::DBClusterParameterGroupDetails)

    @input : ::AWS::DocDB::DescribeDBClusterParametersMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBClusterParametersMessage)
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
    include ::Iterator(::AWS::DocDB::DBClusterMessage)

    @input : ::AWS::DocDB::DescribeDBClustersMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBClustersMessage)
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
    include ::Iterator(::AWS::DocDB::DBClusterSnapshotMessage)

    @input : ::AWS::DocDB::DescribeDBClusterSnapshotsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBClusterSnapshotsMessage)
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
    include ::Iterator(::AWS::DocDB::DBEngineVersionMessage)

    @input : ::AWS::DocDB::DescribeDBEngineVersionsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBEngineVersionsMessage)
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
    include ::Iterator(::AWS::DocDB::DBInstanceMessage)

    @input : ::AWS::DocDB::DescribeDBInstancesMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBInstancesMessage)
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

  class DescribeDBSubnetGroups
    include ::Iterator(::AWS::DocDB::DBSubnetGroupMessage)

    @input : ::AWS::DocDB::DescribeDBSubnetGroupsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeDBSubnetGroupsMessage)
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

  class DescribeEvents
    include ::Iterator(::AWS::DocDB::EventsMessage)

    @input : ::AWS::DocDB::DescribeEventsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeEventsMessage)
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
    include ::Iterator(::AWS::DocDB::EventSubscriptionsMessage)

    @input : ::AWS::DocDB::DescribeEventSubscriptionsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeEventSubscriptionsMessage)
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
    include ::Iterator(::AWS::DocDB::GlobalClustersMessage)

    @input : ::AWS::DocDB::DescribeGlobalClustersMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeGlobalClustersMessage)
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
    include ::Iterator(::AWS::DocDB::OrderableDBInstanceOptionsMessage)

    @input : ::AWS::DocDB::DescribeOrderableDBInstanceOptionsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeOrderableDBInstanceOptionsMessage)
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
    include ::Iterator(::AWS::DocDB::PendingMaintenanceActionsMessage)

    @input : ::AWS::DocDB::DescribePendingMaintenanceActionsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribePendingMaintenanceActionsMessage)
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
    include ::Iterator(::AWS::DocDB::ServerlessV2PlatformVersionsMessage)

    @input : ::AWS::DocDB::DescribeServerlessV2PlatformVersionsMessage

    def initialize(@client : ::AWS::DocDB::Client, input : ::AWS::DocDB::DescribeServerlessV2PlatformVersionsMessage)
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

class AWS::DocDB::DescribeCertificatesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBClusterParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBClusterSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBEngineVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeDBSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeEventSubscriptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeGlobalClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeOrderableDBInstanceOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribePendingMaintenanceActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DocDB::DescribeServerlessV2PlatformVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
