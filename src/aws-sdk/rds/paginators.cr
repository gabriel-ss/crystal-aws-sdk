module AWS::RDS::Paginators
  class DescribeBlueGreenDeployments
    include ::Iterator(::AWS::RDS::DescribeBlueGreenDeploymentsResponse)

    @input : ::AWS::RDS::DescribeBlueGreenDeploymentsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeBlueGreenDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_blue_green_deployments(@input)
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

  class DescribeBranches
    include ::Iterator(::AWS::RDS::DescribeBranchesResponse)

    @input : ::AWS::RDS::DescribeBranchesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeBranchesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_branches(@input)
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

  class DescribeCertificates
    include ::Iterator(::AWS::RDS::CertificateMessage)

    @input : ::AWS::RDS::DescribeCertificatesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeCertificatesMessage)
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

  class DescribeDataGroupRestoreWindows
    include ::Iterator(::AWS::RDS::DescribeDataGroupRestoreWindowsResponse)

    @input : ::AWS::RDS::DescribeDataGroupRestoreWindowsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDataGroupRestoreWindowsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_group_restore_windows(@input)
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

  class DescribeDataGroups
    include ::Iterator(::AWS::RDS::DescribeDataGroupsResponse)

    @input : ::AWS::RDS::DescribeDataGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDataGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_groups(@input)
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

  class DescribeDBCapacityReservations
    include ::Iterator(::AWS::RDS::DescribeDBCapacityReservationsResponse)

    @input : ::AWS::RDS::DescribeDBCapacityReservationsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBCapacityReservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_capacity_reservations(@input)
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

  class DescribeDBClusterAutomatedBackups
    include ::Iterator(::AWS::RDS::DBClusterAutomatedBackupMessage)

    @input : ::AWS::RDS::DescribeDBClusterAutomatedBackupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterAutomatedBackupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_automated_backups(@input)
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

  class DescribeDBClusterBacktracks
    include ::Iterator(::AWS::RDS::DBClusterBacktrackMessage)

    @input : ::AWS::RDS::DescribeDBClusterBacktracksMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterBacktracksMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_backtracks(@input)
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

  class DescribeDBClusterEndpoints
    include ::Iterator(::AWS::RDS::DBClusterEndpointMessage)

    @input : ::AWS::RDS::DescribeDBClusterEndpointsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterEndpointsMessage)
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

  class DescribeDBClusterGroupAutomatedBackupMembers
    include ::Iterator(::AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersResponse)

    @input : ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_group_automated_backup_members(@input)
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

  class DescribeDBClusterGroupAutomatedBackups
    include ::Iterator(::AWS::RDS::DescribeDBClusterGroupAutomatedBackupsResponse)

    @input : ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_group_automated_backups(@input)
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

  class DescribeDBClusterGroups
    include ::Iterator(::AWS::RDS::DescribeDBClusterGroupsResponse)

    @input : ::AWS::RDS::DescribeDBClusterGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_groups(@input)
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

  class DescribeDBClusterGroupSnapshots
    include ::Iterator(::AWS::RDS::DescribeDBClusterGroupSnapshotsResponse)

    @input : ::AWS::RDS::DescribeDBClusterGroupSnapshotsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterGroupSnapshotsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_group_snapshots(@input)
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
    include ::Iterator(::AWS::RDS::DBClusterParameterGroupsMessage)

    @input : ::AWS::RDS::DescribeDBClusterParameterGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterParameterGroupsMessage)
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
    include ::Iterator(::AWS::RDS::DBClusterParameterGroupDetails)

    @input : ::AWS::RDS::DescribeDBClusterParametersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterParametersMessage)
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
    include ::Iterator(::AWS::RDS::DBClusterMessage)

    @input : ::AWS::RDS::DescribeDBClustersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClustersMessage)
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

  class DescribeDBClusterSnapshotDataGroups
    include ::Iterator(::AWS::RDS::DescribeDBClusterSnapshotDataGroupsResponse)

    @input : ::AWS::RDS::DescribeDBClusterSnapshotDataGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterSnapshotDataGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_cluster_snapshot_data_groups(@input)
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
    include ::Iterator(::AWS::RDS::DBClusterSnapshotMessage)

    @input : ::AWS::RDS::DescribeDBClusterSnapshotsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBClusterSnapshotsMessage)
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
    include ::Iterator(::AWS::RDS::DBEngineVersionMessage)

    @input : ::AWS::RDS::DescribeDBEngineVersionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBEngineVersionsMessage)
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

  class DescribeDBInstanceAutomatedBackups
    include ::Iterator(::AWS::RDS::DBInstanceAutomatedBackupMessage)

    @input : ::AWS::RDS::DescribeDBInstanceAutomatedBackupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBInstanceAutomatedBackupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_instance_automated_backups(@input)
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
    include ::Iterator(::AWS::RDS::DBInstanceMessage)

    @input : ::AWS::RDS::DescribeDBInstancesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBInstancesMessage)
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

  class DescribeDBLogFiles
    include ::Iterator(::AWS::RDS::DescribeDBLogFilesResponse)

    @input : ::AWS::RDS::DescribeDBLogFilesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBLogFilesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_log_files(@input)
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

  class DescribeDBMajorEngineVersions
    include ::Iterator(::AWS::RDS::DescribeDBMajorEngineVersionsResponse)

    @input : ::AWS::RDS::DescribeDBMajorEngineVersionsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBMajorEngineVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_major_engine_versions(@input)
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
    include ::Iterator(::AWS::RDS::DBParameterGroupsMessage)

    @input : ::AWS::RDS::DescribeDBParameterGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBParameterGroupsMessage)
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
    include ::Iterator(::AWS::RDS::DBParameterGroupDetails)

    @input : ::AWS::RDS::DescribeDBParametersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBParametersMessage)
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

  class DescribeDBProxies
    include ::Iterator(::AWS::RDS::DescribeDBProxiesResponse)

    @input : ::AWS::RDS::DescribeDBProxiesRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBProxiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_proxies(@input)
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

  class DescribeDBProxyEndpoints
    include ::Iterator(::AWS::RDS::DescribeDBProxyEndpointsResponse)

    @input : ::AWS::RDS::DescribeDBProxyEndpointsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBProxyEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_proxy_endpoints(@input)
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

  class DescribeDBProxyTargetGroups
    include ::Iterator(::AWS::RDS::DescribeDBProxyTargetGroupsResponse)

    @input : ::AWS::RDS::DescribeDBProxyTargetGroupsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBProxyTargetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_proxy_target_groups(@input)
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

  class DescribeDBProxyTargets
    include ::Iterator(::AWS::RDS::DescribeDBProxyTargetsResponse)

    @input : ::AWS::RDS::DescribeDBProxyTargetsRequest

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBProxyTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_proxy_targets(@input)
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

  class DescribeDBRecommendations
    include ::Iterator(::AWS::RDS::DBRecommendationsMessage)

    @input : ::AWS::RDS::DescribeDBRecommendationsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBRecommendationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_recommendations(@input)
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

  class DescribeDBSecurityGroups
    include ::Iterator(::AWS::RDS::DBSecurityGroupMessage)

    @input : ::AWS::RDS::DescribeDBSecurityGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBSecurityGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_security_groups(@input)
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

  class DescribeDBSnapshots
    include ::Iterator(::AWS::RDS::DBSnapshotMessage)

    @input : ::AWS::RDS::DescribeDBSnapshotsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBSnapshotsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_snapshots(@input)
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

  class DescribeDBSnapshotTenantDatabases
    include ::Iterator(::AWS::RDS::DBSnapshotTenantDatabasesMessage)

    @input : ::AWS::RDS::DescribeDBSnapshotTenantDatabasesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBSnapshotTenantDatabasesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_db_snapshot_tenant_databases(@input)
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
    include ::Iterator(::AWS::RDS::DBSubnetGroupMessage)

    @input : ::AWS::RDS::DescribeDBSubnetGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeDBSubnetGroupsMessage)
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

  class DescribeEngineDefaultClusterParameters
    include ::Iterator(::AWS::RDS::DescribeEngineDefaultClusterParametersResponse)

    @input : ::AWS::RDS::DescribeEngineDefaultClusterParametersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeEngineDefaultClusterParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_engine_default_cluster_parameters(@input)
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

  class DescribeEngineDefaultParameters
    include ::Iterator(::AWS::RDS::DescribeEngineDefaultParametersResponse)

    @input : ::AWS::RDS::DescribeEngineDefaultParametersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeEngineDefaultParametersMessage)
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
    include ::Iterator(::AWS::RDS::EventsMessage)

    @input : ::AWS::RDS::DescribeEventsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeEventsMessage)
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
    include ::Iterator(::AWS::RDS::EventSubscriptionsMessage)

    @input : ::AWS::RDS::DescribeEventSubscriptionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeEventSubscriptionsMessage)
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

  class DescribeExportTasks
    include ::Iterator(::AWS::RDS::ExportTasksMessage)

    @input : ::AWS::RDS::DescribeExportTasksMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeExportTasksMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_export_tasks(@input)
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
    include ::Iterator(::AWS::RDS::GlobalClustersMessage)

    @input : ::AWS::RDS::DescribeGlobalClustersMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeGlobalClustersMessage)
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

  class DescribeIntegrations
    include ::Iterator(::AWS::RDS::DescribeIntegrationsResponse)

    @input : ::AWS::RDS::DescribeIntegrationsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeIntegrationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_integrations(@input)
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

  class DescribeOptionGroupOptions
    include ::Iterator(::AWS::RDS::OptionGroupOptionsMessage)

    @input : ::AWS::RDS::DescribeOptionGroupOptionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeOptionGroupOptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_option_group_options(@input)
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

  class DescribeOptionGroups
    include ::Iterator(::AWS::RDS::OptionGroups)

    @input : ::AWS::RDS::DescribeOptionGroupsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeOptionGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_option_groups(@input)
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
    include ::Iterator(::AWS::RDS::OrderableDBInstanceOptionsMessage)

    @input : ::AWS::RDS::DescribeOrderableDBInstanceOptionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeOrderableDBInstanceOptionsMessage)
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
    include ::Iterator(::AWS::RDS::PendingMaintenanceActionsMessage)

    @input : ::AWS::RDS::DescribePendingMaintenanceActionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribePendingMaintenanceActionsMessage)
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

  class DescribeReservedDBInstances
    include ::Iterator(::AWS::RDS::ReservedDBInstanceMessage)

    @input : ::AWS::RDS::DescribeReservedDBInstancesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeReservedDBInstancesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_db_instances(@input)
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

  class DescribeReservedDBInstancesOfferings
    include ::Iterator(::AWS::RDS::ReservedDBInstancesOfferingMessage)

    @input : ::AWS::RDS::DescribeReservedDBInstancesOfferingsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeReservedDBInstancesOfferingsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_db_instances_offerings(@input)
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
    include ::Iterator(::AWS::RDS::ServerlessV2PlatformVersionsMessage)

    @input : ::AWS::RDS::DescribeServerlessV2PlatformVersionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeServerlessV2PlatformVersionsMessage)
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

  class DescribeSourceRegions
    include ::Iterator(::AWS::RDS::SourceRegionMessage)

    @input : ::AWS::RDS::DescribeSourceRegionsMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeSourceRegionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_source_regions(@input)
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

  class DescribeTenantDatabases
    include ::Iterator(::AWS::RDS::TenantDatabasesMessage)

    @input : ::AWS::RDS::DescribeTenantDatabasesMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DescribeTenantDatabasesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tenant_databases(@input)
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

  class DownloadDBLogFilePortion
    include ::Iterator(::AWS::RDS::DownloadDBLogFilePortionDetails)

    @input : ::AWS::RDS::DownloadDBLogFilePortionMessage

    def initialize(@client : ::AWS::RDS::Client, input : ::AWS::RDS::DownloadDBLogFilePortionMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.download_db_log_file_portion(@input)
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

class AWS::RDS::DescribeBlueGreenDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeBranchesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeCertificatesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDataGroupRestoreWindowsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDataGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBCapacityReservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterAutomatedBackupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterBacktracksMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterEndpointsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterGroupAutomatedBackupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterGroupSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterSnapshotDataGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBClusterSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBEngineVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBInstanceAutomatedBackupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBLogFilesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBMajorEngineVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBProxiesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBProxyEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBProxyTargetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBProxyTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBRecommendationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBSecurityGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBSnapshotTenantDatabasesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeDBSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeEngineDefaultClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeEngineDefaultParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeEventSubscriptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeExportTasksMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeGlobalClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeIntegrationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeOptionGroupOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeOptionGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeOrderableDBInstanceOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribePendingMaintenanceActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeReservedDBInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeReservedDBInstancesOfferingsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeServerlessV2PlatformVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeSourceRegionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DescribeTenantDatabasesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::RDS::DownloadDBLogFilePortionMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
