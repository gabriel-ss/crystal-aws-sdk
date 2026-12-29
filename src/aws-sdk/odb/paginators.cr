module AWS::Odb::Paginators
  class ListAutonomousDatabaseCharacterSets
    include ::Iterator(::AWS::Odb::ListAutonomousDatabaseCharacterSetsResponse)

    @input : ::AWS::Odb::ListAutonomousDatabaseCharacterSetsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabaseCharacterSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_character_sets(@input)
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

  class ListAutonomousDatabaseVersions
    include ::Iterator(::AWS::Odb::ListAutonomousDatabaseVersionsResponse)

    @input : ::AWS::Odb::ListAutonomousDatabaseVersionsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabaseVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_versions(@input)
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

  class ListDbSystemShapes
    include ::Iterator(::AWS::Odb::ListDbSystemShapesResponse)

    @input : ::AWS::Odb::ListDbSystemShapesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListDbSystemShapesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_system_shapes(@input)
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

  class ListFlexComponents
    include ::Iterator(::AWS::Odb::ListFlexComponentsResponse)

    @input : ::AWS::Odb::ListFlexComponentsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListFlexComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flex_components(@input)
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

  class ListGiMinorVersions
    include ::Iterator(::AWS::Odb::ListGiMinorVersionsResponse)

    @input : ::AWS::Odb::ListGiMinorVersionsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListGiMinorVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gi_minor_versions(@input)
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

  class ListGiVersions
    include ::Iterator(::AWS::Odb::ListGiVersionsResponse)

    @input : ::AWS::Odb::ListGiVersionsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListGiVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gi_versions(@input)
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

  class ListSystemVersions
    include ::Iterator(::AWS::Odb::ListSystemVersionsResponse)

    @input : ::AWS::Odb::ListSystemVersionsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListSystemVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_system_versions(@input)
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

  class ListAutonomousDatabaseBackups
    include ::Iterator(::AWS::Odb::ListAutonomousDatabaseBackupsResponse)

    @input : ::AWS::Odb::ListAutonomousDatabaseBackupsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabaseBackupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_backups(@input)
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

  class ListAutonomousDatabases
    include ::Iterator(::AWS::Odb::ListAutonomousDatabasesResponse)

    @input : ::AWS::Odb::ListAutonomousDatabasesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_databases(@input)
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

  class ListAutonomousDatabaseClones
    include ::Iterator(::AWS::Odb::ListAutonomousDatabaseClonesResponse)

    @input : ::AWS::Odb::ListAutonomousDatabaseClonesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabaseClonesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_clones(@input)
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

  class ListAutonomousDatabasePeers
    include ::Iterator(::AWS::Odb::ListAutonomousDatabasePeersResponse)

    @input : ::AWS::Odb::ListAutonomousDatabasePeersRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabasePeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_peers(@input)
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

  class ListAutonomousDatabaseRefreshableClones
    include ::Iterator(::AWS::Odb::ListAutonomousDatabaseRefreshableClonesResponse)

    @input : ::AWS::Odb::ListAutonomousDatabaseRefreshableClonesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousDatabaseRefreshableClonesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_database_refreshable_clones(@input)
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

  class ListCloudAutonomousVmClusters
    include ::Iterator(::AWS::Odb::ListCloudAutonomousVmClustersResponse)

    @input : ::AWS::Odb::ListCloudAutonomousVmClustersRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListCloudAutonomousVmClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_autonomous_vm_clusters(@input)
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

  class ListAutonomousVirtualMachines
    include ::Iterator(::AWS::Odb::ListAutonomousVirtualMachinesResponse)

    @input : ::AWS::Odb::ListAutonomousVirtualMachinesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListAutonomousVirtualMachinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_autonomous_virtual_machines(@input)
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

  class ListCloudExadataInfrastructures
    include ::Iterator(::AWS::Odb::ListCloudExadataInfrastructuresResponse)

    @input : ::AWS::Odb::ListCloudExadataInfrastructuresRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListCloudExadataInfrastructuresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_exadata_infrastructures(@input)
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

  class ListDbServers
    include ::Iterator(::AWS::Odb::ListDbServersResponse)

    @input : ::AWS::Odb::ListDbServersRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListDbServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_servers(@input)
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

  class ListCloudVmClusters
    include ::Iterator(::AWS::Odb::ListCloudVmClustersResponse)

    @input : ::AWS::Odb::ListCloudVmClustersRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListCloudVmClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cloud_vm_clusters(@input)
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

  class ListDbNodes
    include ::Iterator(::AWS::Odb::ListDbNodesResponse)

    @input : ::AWS::Odb::ListDbNodesRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListDbNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_db_nodes(@input)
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

  class ListExadbVmClusters
    include ::Iterator(::AWS::Odb::ListExadbVmClustersResponse)

    @input : ::AWS::Odb::ListExadbVmClustersRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListExadbVmClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exadb_vm_clusters(@input)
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

  class ListExascaleDbStorageVaults
    include ::Iterator(::AWS::Odb::ListExascaleDbStorageVaultsResponse)

    @input : ::AWS::Odb::ListExascaleDbStorageVaultsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListExascaleDbStorageVaultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exascale_db_storage_vaults(@input)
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

  class ListOdbNetworks
    include ::Iterator(::AWS::Odb::ListOdbNetworksResponse)

    @input : ::AWS::Odb::ListOdbNetworksRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListOdbNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_odb_networks(@input)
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

  class ListOdbPeeringConnections
    include ::Iterator(::AWS::Odb::ListOdbPeeringConnectionsResponse)

    @input : ::AWS::Odb::ListOdbPeeringConnectionsRequest

    def initialize(@client : ::AWS::Odb::Client, input : ::AWS::Odb::ListOdbPeeringConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_odb_peering_connections(@input)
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

class AWS::Odb::ListAutonomousDatabaseCharacterSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabaseVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListDbSystemShapesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListFlexComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListGiMinorVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListGiVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListSystemVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabaseBackupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabaseClonesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabasePeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousDatabaseRefreshableClonesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListCloudAutonomousVmClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListAutonomousVirtualMachinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListCloudExadataInfrastructuresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListDbServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListCloudVmClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListDbNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListExadbVmClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListExascaleDbStorageVaultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListOdbNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Odb::ListOdbPeeringConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
