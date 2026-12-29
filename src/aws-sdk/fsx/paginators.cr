module AWS::FSx::Paginators
  class DescribeBackups
    include ::Iterator(::AWS::FSx::DescribeBackupsResponse)

    @input : ::AWS::FSx::DescribeBackupsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeBackupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_backups(@input)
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

  class DescribeClusterPeers
    include ::Iterator(::AWS::FSx::DescribeClusterPeersResponse)

    @input : ::AWS::FSx::DescribeClusterPeersRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeClusterPeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_cluster_peers(@input)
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

  class DescribeDataRepositoryAssociations
    include ::Iterator(::AWS::FSx::DescribeDataRepositoryAssociationsResponse)

    @input : ::AWS::FSx::DescribeDataRepositoryAssociationsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeDataRepositoryAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_data_repository_associations(@input)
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

  class DescribeDataRepositoryTasks
    include ::Iterator(::AWS::FSx::DescribeDataRepositoryTasksResponse)

    @input : ::AWS::FSx::DescribeDataRepositoryTasksRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeDataRepositoryTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_data_repository_tasks(@input)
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

  class DescribeFileCaches
    include ::Iterator(::AWS::FSx::DescribeFileCachesResponse)

    @input : ::AWS::FSx::DescribeFileCachesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeFileCachesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_file_caches(@input)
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

  class DescribeFileSystemAliases
    include ::Iterator(::AWS::FSx::DescribeFileSystemAliasesResponse)

    @input : ::AWS::FSx::DescribeFileSystemAliasesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeFileSystemAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_file_system_aliases(@input)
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

  class DescribeFileSystems
    include ::Iterator(::AWS::FSx::DescribeFileSystemsResponse)

    @input : ::AWS::FSx::DescribeFileSystemsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeFileSystemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_file_systems(@input)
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

  class DescribeS3AccessPointAttachments
    include ::Iterator(::AWS::FSx::DescribeS3AccessPointAttachmentsResponse)

    @input : ::AWS::FSx::DescribeS3AccessPointAttachmentsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeS3AccessPointAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_s3_access_point_attachments(@input)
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

  class DescribeSnapmirrorPolicies
    include ::Iterator(::AWS::FSx::DescribeSnapmirrorPoliciesResponse)

    @input : ::AWS::FSx::DescribeSnapmirrorPoliciesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeSnapmirrorPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapmirror_policies(@input)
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

  class DescribeSnapmirrorRelationships
    include ::Iterator(::AWS::FSx::DescribeSnapmirrorRelationshipsResponse)

    @input : ::AWS::FSx::DescribeSnapmirrorRelationshipsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeSnapmirrorRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapmirror_relationships(@input)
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

  class DescribeSnapshotPolicies
    include ::Iterator(::AWS::FSx::DescribeSnapshotPoliciesResponse)

    @input : ::AWS::FSx::DescribeSnapshotPoliciesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeSnapshotPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapshot_policies(@input)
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
    include ::Iterator(::AWS::FSx::DescribeSnapshotsResponse)

    @input : ::AWS::FSx::DescribeSnapshotsRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeSnapshotsRequest)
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

  class DescribeStorageVirtualMachinePeers
    include ::Iterator(::AWS::FSx::DescribeStorageVirtualMachinePeersResponse)

    @input : ::AWS::FSx::DescribeStorageVirtualMachinePeersRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeStorageVirtualMachinePeersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_storage_virtual_machine_peers(@input)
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

  class DescribeStorageVirtualMachines
    include ::Iterator(::AWS::FSx::DescribeStorageVirtualMachinesResponse)

    @input : ::AWS::FSx::DescribeStorageVirtualMachinesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeStorageVirtualMachinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_storage_virtual_machines(@input)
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

  class DescribeVolumes
    include ::Iterator(::AWS::FSx::DescribeVolumesResponse)

    @input : ::AWS::FSx::DescribeVolumesRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::DescribeVolumesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_volumes(@input)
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
    include ::Iterator(::AWS::FSx::ListTagsForResourceResponse)

    @input : ::AWS::FSx::ListTagsForResourceRequest

    def initialize(@client : ::AWS::FSx::Client, input : ::AWS::FSx::ListTagsForResourceRequest)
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
end

class AWS::FSx::DescribeBackupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeClusterPeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeDataRepositoryAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeDataRepositoryTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeFileCachesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeFileSystemAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeFileSystemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeS3AccessPointAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeSnapmirrorPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeSnapmirrorRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeSnapshotPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeStorageVirtualMachinePeersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeStorageVirtualMachinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::DescribeVolumesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FSx::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
