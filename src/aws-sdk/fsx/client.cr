require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::FSx
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSSimbaAPIService_v20180301", "fsx", "1.1", config, sdk_id: "FSx")
    end

    # Use this action to associate one or more Domain Name Server (DNS)
    # aliases with an existing Amazon FSx for Windows File Server file
    # system. A file system can have a maximum of 50 DNS aliases associated
    # with it at any one time. If you try to associate a DNS alias that is
    # already associated with the file system, FSx takes no action on that
    # alias in the request. For more information, see [Working with DNS
    # Aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html)
    # and [Walkthrough 5: Using DNS aliases to access your file
    # system](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/walkthrough05-file-system-custom-CNAME.html),
    # including additional steps you must take to be able to access your
    # file system using a DNS alias.
    #
    # The system response shows the DNS aliases that Amazon FSx is
    # attempting to associate with the file system. Use the API operation to
    # monitor the status of the aliases Amazon FSx is associating with the
    # file system.
    json_operation associate_file_system_aliases, "AssociateFileSystemAliases", ::AWS::FSx::AssociateFileSystemAliasesRequest, ::AWS::FSx::AssociateFileSystemAliasesResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError],
      idempotency_token: true

    # Cancels an existing Amazon FSx for Lustre data repository task if that
    # task is in either the `PENDING` or `EXECUTING` state. When you cancel
    # an export task, Amazon FSx does the following.
    #
    # - Any files that FSx has already exported are not reverted.
    # - FSx continues to export any files that are in-flight when the cancel
    #   operation is received.
    # - FSx does not export any files that have not yet been exported.
    #
    # For a release task, Amazon FSx will stop releasing files upon
    # cancellation. Any files that have already been released will remain in
    # the released state.
    json_operation cancel_data_repository_task, "CancelDataRepositoryTask", ::AWS::FSx::CancelDataRepositoryTaskRequest, ::AWS::FSx::CancelDataRepositoryTaskResponse,
      errors: [BadRequest, DataRepositoryTaskEnded, DataRepositoryTaskNotFound, InternalServerError, UnsupportedOperation]

    # Copies an existing backup within the same Amazon Web Services account
    # to another Amazon Web Services Region (cross-Region copy) or within
    # the same Amazon Web Services Region (in-Region copy). You can have up
    # to five backup copy requests in progress to a single destination
    # Region per account.
    #
    # You can use cross-Region backup copies for cross-Region disaster
    # recovery. You can periodically take backups and copy them to another
    # Region so that in the event of a disaster in the primary Region, you
    # can restore from backup and recover availability quickly in the other
    # Region. You can make cross-Region copies only within your Amazon Web
    # Services partition. A partition is a grouping of Regions. Amazon Web
    # Services currently has three partitions: `aws` (Standard Regions),
    # `aws-cn` (China Regions), and `aws-us-gov` (Amazon Web Services
    # GovCloud [US] Regions).
    #
    # You can also use backup copies to clone your file dataset to another
    # Region or within the same Region.
    #
    # You can use the `SourceRegion` parameter to specify the Amazon Web
    # Services Region from which the backup will be copied. For example, if
    # you make the call from the `us-west-1` Region and want to copy a
    # backup from the `us-east-2` Region, you specify `us-east-2` in the
    # `SourceRegion` parameter to make a cross-Region copy. If you don't
    # specify a Region, the backup copy is created in the same Region where
    # the request is sent from (in-Region copy).
    #
    # For more information about creating backup copies, see [Copying
    # backups](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-backups.html#copy-backups)
    # in the *Amazon FSx for Windows User Guide*, [Copying
    # backups](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-backups-fsx.html#copy-backups)
    # in the *Amazon FSx for Lustre User Guide*, and [Copying
    # backups](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/using-backups.html#copy-backups)
    # in the *Amazon FSx for OpenZFS User Guide*.
    json_operation copy_backup, "CopyBackup", ::AWS::FSx::CopyBackupRequest, ::AWS::FSx::CopyBackupResponse,
      errors: [BackupNotFound, BadRequest, IncompatibleParameterError, IncompatibleRegionForMultiAZ, InternalServerError, InvalidDestinationKmsKey, InvalidRegion, InvalidSourceKmsKey, ServiceLimitExceeded, SourceBackupUnavailable, UnsupportedOperation],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates an existing volume by using a snapshot from another Amazon FSx
    # for OpenZFS file system. For more information, see [on-demand data
    # replication](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/on-demand-replication.html)
    # in the Amazon FSx for OpenZFS User Guide.
    json_operation copy_snapshot_and_update_volume, "CopySnapshotAndUpdateVolume", ::AWS::FSx::CopySnapshotAndUpdateVolumeRequest, ::AWS::FSx::CopySnapshotAndUpdateVolumeResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an S3 access point and attaches it to an Amazon FSx volume.
    # For FSx for OpenZFS file systems, the volume must be hosted on a
    # high-availability file system, either Single-AZ or Multi-AZ. For more
    # information, see [Accessing your data using Amazon S3 access
    # points](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/s3accesspoints-for-FSx.html)
    # in the Amazon FSx for OpenZFS User Guide. For FSx for ONTAP file
    # systems, see [Accessing data using Amazon S3 access
    # points](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/s3-access-points.html)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    #
    # The requester requires the following permissions to perform these
    # actions:
    #
    # - `fsx:CreateAndAttachS3AccessPoint`
    # - `s3:CreateAccessPoint`
    # - `s3:GetAccessPoint`
    # - `s3:PutAccessPointPolicy`
    # - `s3:DeleteAccessPoint`
    #
    # The following actions are related to `CreateAndAttachS3AccessPoint`:
    #
    # - DescribeS3AccessPointAttachments
    # - DetachAndDeleteS3AccessPoint
    json_operation create_and_attach_s3_access_point, "CreateAndAttachS3AccessPoint", ::AWS::FSx::CreateAndAttachS3AccessPointRequest, ::AWS::FSx::CreateAndAttachS3AccessPointResponse,
      errors: [AccessPointAlreadyOwnedByYou, BadRequest, IncompatibleParameterError, InternalServerError, InvalidAccessPoint, InvalidRequest, TooManyAccessPoints, UnsupportedOperation, VolumeNotFound],
      idempotency_token: true

    # Creates a backup of an existing Amazon FSx for Windows File Server
    # file system, Amazon FSx for Lustre file system, Amazon FSx for NetApp
    # ONTAP volume, or Amazon FSx for OpenZFS file system. We recommend
    # creating regular backups so that you can restore a file system or
    # volume from a backup if an issue arises with the original file system
    # or volume.
    #
    # For Amazon FSx for Lustre file systems, you can create a backup only
    # for file systems that have the following configuration:
    #
    # - A Persistent deployment type
    # - Are *not* linked to a data repository
    #
    # For more information about backups, see the following:
    #
    # - For Amazon FSx for Lustre, see [Working with FSx for Lustre
    #   backups](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-backups-fsx.html).
    # - For Amazon FSx for Windows, see [Working with FSx for Windows
    #   backups](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-backups.html).
    # - For Amazon FSx for NetApp ONTAP, see [Working with FSx for NetApp
    #   ONTAP
    #   backups](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/using-backups.html).
    # - For Amazon FSx for OpenZFS, see [Working with FSx for OpenZFS
    #   backups](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/using-backups.html).
    #
    # If a backup with the specified client request token exists and the
    # parameters match, this operation returns the description of the
    # existing backup. If a backup with the specified client request token
    # exists and the parameters don't match, this operation returns
    # `IncompatibleParameterError`. If a backup with the specified client
    # request token doesn't exist, `CreateBackup` does the following:
    #
    # - Creates a new Amazon FSx backup with an assigned ID, and an initial
    #   lifecycle state of `CREATING`.
    # - Returns the description of the backup.
    #
    # By using the idempotent operation, you can retry a `CreateBackup`
    # operation without the risk of creating an extra backup. This approach
    # can be useful when an initial call fails in a way that makes it
    # unclear whether a backup was created. If you use the same client
    # request token and the initial call created a backup, the operation
    # returns a successful result because all the parameters are the same.
    #
    # The `CreateBackup` operation returns while the backup's lifecycle
    # state is still `CREATING`. You can check the backup creation status by
    # calling the
    # [DescribeBackups](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeBackups.html)
    # operation, which returns the backup state along with other
    # information.
    json_operation create_backup, "CreateBackup", ::AWS::FSx::CreateBackupRequest, ::AWS::FSx::CreateBackupResponse,
      errors: [BackupInProgress, BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation, VolumeNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a cluster peer relationship between an Amazon FSx for NetApp
    # ONTAP file system and another ONTAP cluster.
    #
    # The `CreateClusterPeer` operation returns while the cluster peer's
    # lifecycle state is still `CREATING`. You can check the cluster peer
    # creation status by calling the DescribeClusterPeers operation.
    json_operation create_cluster_peer, "CreateClusterPeer", ::AWS::FSx::CreateClusterPeerRequest, ::AWS::FSx::CreateClusterPeerResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation],
      idempotency_token: true

    # Creates an Amazon FSx for Lustre data repository association (DRA). A
    # data repository association is a link between a directory on the file
    # system and an Amazon S3 bucket or prefix. You can have a maximum of 8
    # data repository associations on a file system. Data repository
    # associations are supported on all FSx for Lustre 2.12 and 2.15 file
    # systems, excluding `scratch_1` deployment type.
    #
    # Each data repository association must have a unique Amazon FSx file
    # system directory and a unique S3 bucket or prefix associated with it.
    # You can configure a data repository association for automatic import
    # only, for automatic export only, or for both. To learn more about
    # linking a data repository to your file system, see [Linking your file
    # system to an S3
    # bucket](https://docs.aws.amazon.com/fsx/latest/LustreGuide/create-dra-linked-data-repo.html).
    #
    # **Note:**
    #
    # `CreateDataRepositoryAssociation` isn't supported on Amazon File Cache
    # resources. To create a DRA on Amazon File Cache, use the
    # `CreateFileCache` operation.
    json_operation create_data_repository_association, "CreateDataRepositoryAssociation", ::AWS::FSx::CreateDataRepositoryAssociationRequest, ::AWS::FSx::CreateDataRepositoryAssociationResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation],
      idempotency_token: true

    # Creates an Amazon FSx for Lustre data repository task. A
    # `CreateDataRepositoryTask` operation will fail if a data repository is
    # not linked to the FSx file system.
    #
    # You use import and export data repository tasks to perform bulk
    # operations between your FSx for Lustre file system and its linked data
    # repositories. An example of a data repository task is exporting any
    # data and metadata changes, including POSIX metadata, to files,
    # directories, and symbolic links (symlinks) from your FSx file system
    # to a linked data repository.
    #
    # You use release data repository tasks to release data from your file
    # system for files that are exported to S3. The metadata of released
    # files remains on the file system so users or applications can still
    # access released files by reading the files again, which will restore
    # data from Amazon S3 to the FSx for Lustre file system.
    #
    # To learn more about data repository tasks, see [Data Repository
    # Tasks](https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-repository-tasks.html).
    # To learn more about linking a data repository to your file system, see
    # [Linking your file system to an S3
    # bucket](https://docs.aws.amazon.com/fsx/latest/LustreGuide/create-dra-linked-data-repo.html).
    json_operation create_data_repository_task, "CreateDataRepositoryTask", ::AWS::FSx::CreateDataRepositoryTaskRequest, ::AWS::FSx::CreateDataRepositoryTaskResponse,
      errors: [BadRequest, DataRepositoryTaskExecuting, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation],
      idempotency_token: true

    # Creates a new Amazon File Cache resource.
    #
    # You can use this operation with a client request token in the request
    # that Amazon File Cache uses to ensure idempotent creation. If a cache
    # with the specified client request token exists and the parameters
    # match, `CreateFileCache` returns the description of the existing
    # cache. If a cache with the specified client request token exists and
    # the parameters don't match, this call returns
    # `IncompatibleParameterError`. If a file cache with the specified
    # client request token doesn't exist, `CreateFileCache` does the
    # following:
    #
    # - Creates a new, empty Amazon File Cache resource with an assigned ID,
    #   and an initial lifecycle state of `CREATING`.
    # - Returns the description of the cache in JSON format.
    #
    # **Note:**
    #
    # The `CreateFileCache` call returns while the cache's lifecycle state
    # is still `CREATING`. You can check the cache creation status by
    # calling the
    # [DescribeFileCaches](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeFileCaches.html)
    # operation, which returns the cache state along with other information.
    json_operation create_file_cache, "CreateFileCache", ::AWS::FSx::CreateFileCacheRequest, ::AWS::FSx::CreateFileCacheResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, InvalidNetworkSettings, InvalidPerUnitStorageThroughput, MissingFileCacheConfiguration, ServiceLimitExceeded],
      idempotency_token: true

    # Creates a new, empty Amazon FSx file system. You can create the
    # following supported Amazon FSx file systems using the
    # `CreateFileSystem` API operation:
    #
    # - Amazon FSx for Lustre
    # - Amazon FSx for NetApp ONTAP
    # - Amazon FSx for OpenZFS
    # - Amazon FSx for Windows File Server
    #
    # This operation requires a client request token in the request that
    # Amazon FSx uses to ensure idempotent creation. This means that calling
    # the operation multiple times with the same client request token has no
    # effect. By using the idempotent operation, you can retry a
    # `CreateFileSystem` operation without the risk of creating an extra
    # file system. This approach can be useful when an initial call fails in
    # a way that makes it unclear whether a file system was created.
    # Examples are if a transport level timeout occurred, or your connection
    # was reset. If you use the same client request token and the initial
    # call created a file system, the client receives success as long as the
    # parameters are the same.
    #
    # If a file system with the specified client request token exists and
    # the parameters match, `CreateFileSystem` returns the description of
    # the existing file system. If a file system with the specified client
    # request token exists and the parameters don't match, this call returns
    # `IncompatibleParameterError`. If a file system with the specified
    # client request token doesn't exist, `CreateFileSystem` does the
    # following:
    #
    # - Creates a new, empty Amazon FSx file system with an assigned ID, and
    #   an initial lifecycle state of `CREATING`.
    # - Returns the description of the file system in JSON format.
    #
    # **Note:**
    #
    # The `CreateFileSystem` call returns while the file system's lifecycle
    # state is still `CREATING`. You can check the file-system creation
    # status by calling the
    # [DescribeFileSystems](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeFileSystems.html)
    # operation, which returns the file system state along with other
    # information.
    json_operation create_file_system, "CreateFileSystem", ::AWS::FSx::CreateFileSystemRequest, ::AWS::FSx::CreateFileSystemResponse,
      errors: [ActiveDirectoryError, BadRequest, IncompatibleParameterError, InternalServerError, InvalidExportPath, InvalidImportPath, InvalidNetworkSettings, InvalidPerUnitStorageThroughput, MissingFileSystemConfiguration, ServiceLimitExceeded],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new Amazon FSx for Lustre, Amazon FSx for Windows File
    # Server, or Amazon FSx for OpenZFS file system from an existing Amazon
    # FSx backup.
    #
    # If a file system with the specified client request token exists and
    # the parameters match, this operation returns the description of the
    # file system. If a file system with the specified client request token
    # exists but the parameters don't match, this call returns
    # `IncompatibleParameterError`. If a file system with the specified
    # client request token doesn't exist, this operation does the following:
    #
    # - Creates a new Amazon FSx file system from backup with an assigned
    #   ID, and an initial lifecycle state of `CREATING`.
    # - Returns the description of the file system.
    #
    # Parameters like the Active Directory, default share name, automatic
    # backup, and backup settings default to the parameters of the file
    # system that was backed up, unless overridden. You can explicitly
    # supply other settings.
    #
    # By using the idempotent operation, you can retry a
    # `CreateFileSystemFromBackup` call without the risk of creating an
    # extra file system. This approach can be useful when an initial call
    # fails in a way that makes it unclear whether a file system was
    # created. Examples are if a transport level timeout occurred, or your
    # connection was reset. If you use the same client request token and the
    # initial call created a file system, the client receives a success
    # message as long as the parameters are the same.
    #
    # **Note:**
    #
    # The `CreateFileSystemFromBackup` call returns while the file system's
    # lifecycle state is still `CREATING`. You can check the file-system
    # creation status by calling the
    # [DescribeFileSystems](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeFileSystems.html)
    # operation, which returns the file system state along with other
    # information.
    json_operation create_file_system_from_backup, "CreateFileSystemFromBackup", ::AWS::FSx::CreateFileSystemFromBackupRequest, ::AWS::FSx::CreateFileSystemFromBackupResponse,
      errors: [ActiveDirectoryError, BackupNotFound, BadRequest, IncompatibleParameterError, InternalServerError, InvalidNetworkSettings, InvalidPerUnitStorageThroughput, MissingFileSystemConfiguration, ServiceLimitExceeded],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a SnapMirror policy for an Amazon FSx for NetApp ONTAP file
    # system or storage virtual machine (SVM). A SnapMirror policy defines
    # how the SnapMirror relationships that use the policy replicate data,
    # including which snapshots to transfer, the maximum number of snapshots
    # to retain on the destination volume, and when to transfer data.
    #
    # The `CreateSnapmirrorPolicy` operation returns while the SnapMirror
    # policy's lifecycle state is still `CREATING`. You can check the
    # SnapMirror policy creation status by calling the
    # DescribeSnapmirrorPolicies operation.
    json_operation create_snapmirror_policy, "CreateSnapmirrorPolicy", ::AWS::FSx::CreateSnapmirrorPolicyRequest, ::AWS::FSx::CreateSnapmirrorPolicyResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, StorageVirtualMachineNotFound],
      idempotency_token: true

    # Creates a SnapMirror relationship that replicates data from a source
    # volume to a destination volume on an Amazon FSx for NetApp ONTAP file
    # system.
    #
    # The `CreateSnapmirrorRelationship` operation returns while the
    # SnapMirror relationship's lifecycle state is still `CREATING`. You can
    # check the SnapMirror relationship creation status by calling the
    # DescribeSnapmirrorRelationships operation.
    json_operation create_snapmirror_relationship, "CreateSnapmirrorRelationship", ::AWS::FSx::CreateSnapmirrorRelationshipRequest, ::AWS::FSx::CreateSnapmirrorRelationshipResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation, VolumeNotFound],
      idempotency_token: true

    # Creates a snapshot of an existing Amazon FSx for OpenZFS or Amazon FSx
    # for NetApp ONTAP volume. With snapshots, you can easily undo file
    # changes and compare file versions by restoring the volume to a
    # previous version.
    #
    # If a snapshot with the specified client request token exists, and the
    # parameters match, this operation returns the description of the
    # existing snapshot. If a snapshot with the specified client request
    # token exists, and the parameters don't match, this operation returns
    # `IncompatibleParameterError`. If a snapshot with the specified client
    # request token doesn't exist, `CreateSnapshot` does the following:
    #
    # - Creates a new snapshot with an assigned ID, and an initial lifecycle
    #   state of `CREATING`.
    # - Returns the description of the snapshot.
    #
    # By using the idempotent operation, you can retry a `CreateSnapshot`
    # operation without the risk of creating an extra snapshot. This
    # approach can be useful when an initial call fails in a way that makes
    # it unclear whether a snapshot was created. If you use the same client
    # request token and the initial call created a snapshot, the operation
    # returns a successful result because all the parameters are the same.
    #
    # The `CreateSnapshot` operation returns while the snapshot's lifecycle
    # state is still `CREATING`. You can check the snapshot creation status
    # by calling the
    # [DescribeSnapshots](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeSnapshots.html)
    # operation, which returns the snapshot state along with other
    # information.
    json_operation create_snapshot, "CreateSnapshot", ::AWS::FSx::CreateSnapshotRequest, ::AWS::FSx::CreateSnapshotResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, VolumeNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a snapshot policy for an Amazon FSx for NetApp ONTAP file
    # system or storage virtual machine (SVM). A snapshot policy defines the
    # schedules on which ONTAP automatically creates snapshots of the
    # volumes that use the policy, and the maximum number of snapshots to
    # retain for each schedule.
    #
    # The `CreateSnapshotPolicy` operation returns while the snapshot
    # policy's lifecycle state is still `CREATING`. You can check the
    # snapshot policy creation status by calling the
    # DescribeSnapshotPolicies operation.
    json_operation create_snapshot_policy, "CreateSnapshotPolicy", ::AWS::FSx::CreateSnapshotPolicyRequest, ::AWS::FSx::CreateSnapshotPolicyResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, StorageVirtualMachineNotFound],
      idempotency_token: true

    # Creates a storage virtual machine (SVM) for an Amazon FSx for ONTAP
    # file system.
    json_operation create_storage_virtual_machine, "CreateStorageVirtualMachine", ::AWS::FSx::CreateStorageVirtualMachineRequest, ::AWS::FSx::CreateStorageVirtualMachineResponse,
      errors: [ActiveDirectoryError, BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, UnsupportedOperation],
      idempotency_token: true

    # Creates a storage virtual machine (SVM) peer relationship between an
    # SVM on an Amazon FSx for NetApp ONTAP file system and another SVM.
    #
    # The `CreateStorageVirtualMachinePeer` operation returns while the SVM
    # peer's lifecycle state is still `CREATING`. You can check the SVM peer
    # creation status by calling the DescribeStorageVirtualMachinePeers
    # operation.
    json_operation create_storage_virtual_machine_peer, "CreateStorageVirtualMachinePeer", ::AWS::FSx::CreateStorageVirtualMachinePeerRequest, ::AWS::FSx::CreateStorageVirtualMachinePeerResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, StorageVirtualMachineNotFound, UnsupportedOperation],
      idempotency_token: true

    # Creates an FSx for ONTAP or Amazon FSx for OpenZFS storage volume.
    json_operation create_volume, "CreateVolume", ::AWS::FSx::CreateVolumeRequest, ::AWS::FSx::CreateVolumeResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, MissingVolumeConfiguration, ServiceLimitExceeded, StorageVirtualMachineNotFound, UnsupportedOperation, VolumeNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new Amazon FSx for NetApp ONTAP volume from an existing
    # Amazon FSx volume backup.
    json_operation create_volume_from_backup, "CreateVolumeFromBackup", ::AWS::FSx::CreateVolumeFromBackupRequest, ::AWS::FSx::CreateVolumeFromBackupResponse,
      errors: [BackupNotFound, BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, MissingVolumeConfiguration, ServiceLimitExceeded, StorageVirtualMachineNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an Amazon FSx backup. After deletion, the backup no longer
    # exists, and its data is gone.
    #
    # The `DeleteBackup` call returns instantly. The backup won't show up in
    # later `DescribeBackups` calls.
    #
    # **Important:**
    #
    # The data in a deleted backup is also deleted and can't be recovered by
    # any means.
    json_operation delete_backup, "DeleteBackup", ::AWS::FSx::DeleteBackupRequest, ::AWS::FSx::DeleteBackupResponse,
      errors: [BackupBeingCopied, BackupInProgress, BackupNotFound, BackupRestoring, BadRequest, IncompatibleParameterError, InternalServerError],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP cluster peer relationship.
    json_operation delete_cluster_peer, "DeleteClusterPeer", ::AWS::FSx::DeleteClusterPeerRequest, ::AWS::FSx::DeleteClusterPeerResponse,
      errors: [BadRequest, ClusterPeerNotFound, IncompatibleParameterError, InternalServerError],
      idempotency_token: true

    # Deletes a data repository association on an Amazon FSx for Lustre file
    # system. Deleting the data repository association unlinks the file
    # system from the Amazon S3 bucket. When deleting a data repository
    # association, you have the option of deleting the data in the file
    # system that corresponds to the data repository association. Data
    # repository associations are supported on all FSx for Lustre 2.12 and
    # 2.15 file systems, excluding `scratch_1` deployment type.
    json_operation delete_data_repository_association, "DeleteDataRepositoryAssociation", ::AWS::FSx::DeleteDataRepositoryAssociationRequest, ::AWS::FSx::DeleteDataRepositoryAssociationResponse,
      errors: [BadRequest, DataRepositoryAssociationNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      idempotency_token: true

    # Deletes an Amazon File Cache resource. After deletion, the cache no
    # longer exists, and its data is gone.
    #
    # The `DeleteFileCache` operation returns while the cache has the
    # `DELETING` status. You can check the cache deletion status by calling
    # the
    # [DescribeFileCaches](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeFileCaches.html)
    # operation, which returns a list of caches in your account. If you pass
    # the cache ID for a deleted cache, the `DescribeFileCaches` operation
    # returns a `FileCacheNotFound` error.
    #
    # **Important:**
    #
    # The data in a deleted cache is also deleted and can't be recovered by
    # any means.
    json_operation delete_file_cache, "DeleteFileCache", ::AWS::FSx::DeleteFileCacheRequest, ::AWS::FSx::DeleteFileCacheResponse,
      errors: [BadRequest, FileCacheNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      idempotency_token: true

    # Deletes a file system. After deletion, the file system no longer
    # exists, and its data is gone. Any existing automatic backups and
    # snapshots are also deleted.
    #
    # To delete an Amazon FSx for NetApp ONTAP file system, first delete all
    # the volumes and storage virtual machines (SVMs) on the file system.
    # Then provide a `FileSystemId` value to the `DeleteFileSystem`
    # operation.
    #
    # Before deleting an Amazon FSx for OpenZFS file system, make sure that
    # there aren't any Amazon S3 access points attached to any volume. For
    # more information on how to list S3 access points that are attached to
    # volumes, see [Listing S3 access point
    # attachments](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/access-points-list.html).
    # For more information on how to delete S3 access points, see [Deleting
    # an S3 access point
    # attachment](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/delete-access-point.html).
    #
    # By default, when you delete an Amazon FSx for Windows File Server file
    # system, a final backup is created upon deletion. This final backup
    # isn't subject to the file system's retention policy, and must be
    # manually deleted.
    #
    # To delete an Amazon FSx for Lustre file system, first
    # [unmount](https://docs.aws.amazon.com/fsx/latest/LustreGuide/unmounting-fs.html)
    # it from every connected Amazon EC2 instance, then provide a
    # `FileSystemId` value to the `DeleteFileSystem` operation. By default,
    # Amazon FSx will not take a final backup when the `DeleteFileSystem`
    # operation is invoked. On file systems not linked to an Amazon S3
    # bucket, set `SkipFinalBackup` to `false` to take a final backup of the
    # file system you are deleting. Backups cannot be enabled on S3-linked
    # file systems. To ensure all of your data is written back to S3 before
    # deleting your file system, you can either monitor for the
    # [AgeOfOldestQueuedMessage](https://docs.aws.amazon.com/fsx/latest/LustreGuide/monitoring-cloudwatch.html#auto-import-export-metrics)
    # metric to be zero (if using automatic export) or you can run an
    # [export data repository
    # task](https://docs.aws.amazon.com/fsx/latest/LustreGuide/export-data-repo-task-dra.html).
    # If you have automatic export enabled and want to use an export data
    # repository task, you have to disable automatic export before executing
    # the export data repository task.
    #
    # The `DeleteFileSystem` operation returns while the file system has the
    # `DELETING` status. You can check the file system deletion status by
    # calling the
    # [DescribeFileSystems](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DescribeFileSystems.html)
    # operation, which returns a list of file systems in your account. If
    # you pass the file system ID for a deleted file system, the
    # `DescribeFileSystems` operation returns a `FileSystemNotFound` error.
    #
    # **Note:**
    #
    # If a data repository task is in a `PENDING` or `EXECUTING` state,
    # deleting an Amazon FSx for Lustre file system will fail with an HTTP
    # status code 400 (Bad Request).
    #
    # **Important:**
    #
    # The data in a deleted file system is also deleted and can't be
    # recovered by any means.
    json_operation delete_file_system, "DeleteFileSystem", ::AWS::FSx::DeleteFileSystemRequest, ::AWS::FSx::DeleteFileSystemResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP SnapMirror policy.
    json_operation delete_snapmirror_policy, "DeleteSnapmirrorPolicy", ::AWS::FSx::DeleteSnapmirrorPolicyRequest, ::AWS::FSx::DeleteSnapmirrorPolicyResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapmirrorPolicyNotFound],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP SnapMirror relationship.
    json_operation delete_snapmirror_relationship, "DeleteSnapmirrorRelationship", ::AWS::FSx::DeleteSnapmirrorRelationshipRequest, ::AWS::FSx::DeleteSnapmirrorRelationshipResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapmirrorRelationshipNotFound],
      idempotency_token: true

    # Deletes an Amazon FSx for OpenZFS or Amazon FSx for NetApp ONTAP
    # snapshot. After deletion, the snapshot no longer exists, and its data
    # is gone. Deleting a snapshot doesn't affect snapshots stored in a file
    # system backup.
    #
    # The `DeleteSnapshot` operation returns instantly. The snapshot appears
    # with the lifecycle status of `DELETING` until the deletion is
    # complete.
    json_operation delete_snapshot, "DeleteSnapshot", ::AWS::FSx::DeleteSnapshotRequest, ::AWS::FSx::DeleteSnapshotResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapshotNotFound],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP snapshot policy.
    json_operation delete_snapshot_policy, "DeleteSnapshotPolicy", ::AWS::FSx::DeleteSnapshotPolicyRequest, ::AWS::FSx::DeleteSnapshotPolicyResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapshotPolicyNotFound],
      idempotency_token: true

    # Deletes an existing Amazon FSx for ONTAP storage virtual machine
    # (SVM). Prior to deleting an SVM, you must delete all non-root volumes
    # in the SVM, otherwise the operation will fail.
    json_operation delete_storage_virtual_machine, "DeleteStorageVirtualMachine", ::AWS::FSx::DeleteStorageVirtualMachineRequest, ::AWS::FSx::DeleteStorageVirtualMachineResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, StorageVirtualMachineNotFound],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP storage virtual machine (SVM)
    # peer relationship.
    json_operation delete_storage_virtual_machine_peer, "DeleteStorageVirtualMachinePeer", ::AWS::FSx::DeleteStorageVirtualMachinePeerRequest, ::AWS::FSx::DeleteStorageVirtualMachinePeerResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, StorageVirtualMachinePeerNotFound],
      idempotency_token: true

    # Deletes an Amazon FSx for NetApp ONTAP or Amazon FSx for OpenZFS
    # volume.
    json_operation delete_volume, "DeleteVolume", ::AWS::FSx::DeleteVolumeRequest, ::AWS::FSx::DeleteVolumeResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded, VolumeNotFound],
      idempotency_token: true

    # Returns the description of a specific Amazon FSx backup, if a
    # `BackupIds` value is provided for that backup. Otherwise, it returns
    # all backups owned by your Amazon Web Services account in the Amazon
    # Web Services Region of the endpoint that you're calling.
    #
    # When retrieving all backups, you can optionally specify the
    # `MaxResults` parameter to limit the number of backups in a response.
    # If more backups remain, Amazon FSx returns a `NextToken` value in the
    # response. In this case, send a later request with the `NextToken`
    # request parameter set to the value of the `NextToken` value from the
    # last response.
    #
    # This operation is used in an iterative process to retrieve a list of
    # your backups. `DescribeBackups` is called first without a `NextToken`
    # value. Then the operation continues to be called with the `NextToken`
    # parameter set to the value of the last `NextToken` value until a
    # response has no `NextToken` value.
    #
    # When using this operation, keep the following in mind:
    #
    # - The operation might return fewer than the `MaxResults` value of
    #   backup descriptions while still including a `NextToken` value.
    # - The order of the backups returned in the response of one
    #   `DescribeBackups` call and the order of the backups returned across
    #   the responses of a multi-call iteration is unspecified.
    json_operation describe_backups, "DescribeBackups", ::AWS::FSx::DescribeBackupsRequest, ::AWS::FSx::DescribeBackupsResponse,
      errors: [BackupNotFound, BadRequest, FileSystemNotFound, InternalServerError, VolumeNotFound],
      traits: {response_contains_sensitive: true}

    # Returns the description of specific Amazon FSx for NetApp ONTAP
    # cluster peers, if a `ClusterPeerIds` value is provided. Otherwise,
    # this operation returns all cluster peers owned by your Amazon Web
    # Services account in the Amazon Web Services Region of the endpoint
    # that you're calling.
    #
    # When retrieving all cluster peers, you can optionally specify the
    # `MaxResults` parameter to limit the number of cluster peers in a
    # response. If more cluster peers remain, Amazon FSx returns a
    # `NextToken` value in the response. In this case, send a later request
    # with the `NextToken` request parameter set to the value of `NextToken`
    # from the last response.
    json_operation describe_cluster_peers, "DescribeClusterPeers", ::AWS::FSx::DescribeClusterPeersRequest, ::AWS::FSx::DescribeClusterPeersResponse,
      errors: [BadRequest, ClusterPeerNotFound, FileSystemNotFound, InternalServerError]

    # Returns the description of specific Amazon FSx for Lustre or Amazon
    # File Cache data repository associations, if one or more
    # `AssociationIds` values are provided in the request, or if filters are
    # used in the request. Data repository associations are supported on
    # Amazon File Cache resources and all FSx for Lustre 2.12 and 2,15 file
    # systems, excluding `scratch_1` deployment type.
    #
    # You can use filters to narrow the response to include just data
    # repository associations for specific file systems (use the
    # `file-system-id` filter with the ID of the file system) or caches (use
    # the `file-cache-id` filter with the ID of the cache), or data
    # repository associations for a specific repository type (use the
    # `data-repository-type` filter with a value of `S3` or `NFS`). If you
    # don't use filters, the response returns all data repository
    # associations owned by your Amazon Web Services account in the Amazon
    # Web Services Region of the endpoint that you're calling.
    #
    # When retrieving all data repository associations, you can paginate the
    # response by using the optional `MaxResults` parameter to limit the
    # number of data repository associations returned in a response. If more
    # data repository associations remain, a `NextToken` value is returned
    # in the response. In this case, send a later request with the
    # `NextToken` request parameter set to the value of `NextToken` from the
    # last response.
    json_operation describe_data_repository_associations, "DescribeDataRepositoryAssociations", ::AWS::FSx::DescribeDataRepositoryAssociationsRequest, ::AWS::FSx::DescribeDataRepositoryAssociationsResponse,
      errors: [BadRequest, DataRepositoryAssociationNotFound, FileSystemNotFound, InternalServerError, InvalidDataRepositoryType]

    # Returns the description of specific Amazon FSx for Lustre or Amazon
    # File Cache data repository tasks, if one or more `TaskIds` values are
    # provided in the request, or if filters are used in the request. You
    # can use filters to narrow the response to include just tasks for
    # specific file systems or caches, or tasks in a specific lifecycle
    # state. Otherwise, it returns all data repository tasks owned by your
    # Amazon Web Services account in the Amazon Web Services Region of the
    # endpoint that you're calling.
    #
    # When retrieving all tasks, you can paginate the response by using the
    # optional `MaxResults` parameter to limit the number of tasks returned
    # in a response. If more tasks remain, a `NextToken` value is returned
    # in the response. In this case, send a later request with the
    # `NextToken` request parameter set to the value of `NextToken` from the
    # last response.
    json_operation describe_data_repository_tasks, "DescribeDataRepositoryTasks", ::AWS::FSx::DescribeDataRepositoryTasksRequest, ::AWS::FSx::DescribeDataRepositoryTasksResponse,
      errors: [BadRequest, DataRepositoryTaskNotFound, FileSystemNotFound, InternalServerError]

    # Returns the description of a specific Amazon File Cache resource, if a
    # `FileCacheIds` value is provided for that cache. Otherwise, it returns
    # descriptions of all caches owned by your Amazon Web Services account
    # in the Amazon Web Services Region of the endpoint that you're calling.
    #
    # When retrieving all cache descriptions, you can optionally specify the
    # `MaxResults` parameter to limit the number of descriptions in a
    # response. If more cache descriptions remain, the operation returns a
    # `NextToken` value in the response. In this case, send a later request
    # with the `NextToken` request parameter set to the value of `NextToken`
    # from the last response.
    #
    # This operation is used in an iterative process to retrieve a list of
    # your cache descriptions. `DescribeFileCaches` is called first without
    # a `NextToken`value. Then the operation continues to be called with the
    # `NextToken` parameter set to the value of the last `NextToken` value
    # until a response has no `NextToken`.
    #
    # When using this operation, keep the following in mind:
    #
    # - The implementation might return fewer than `MaxResults` cache
    #   descriptions while still including a `NextToken` value.
    # - The order of caches returned in the response of one
    #   `DescribeFileCaches` call and the order of caches returned across
    #   the responses of a multicall iteration is unspecified.
    json_operation describe_file_caches, "DescribeFileCaches", ::AWS::FSx::DescribeFileCachesRequest, ::AWS::FSx::DescribeFileCachesResponse,
      errors: [BadRequest, FileCacheNotFound, InternalServerError]

    # Returns the DNS aliases that are associated with the specified Amazon
    # FSx for Windows File Server file system. A history of all DNS aliases
    # that have been associated with and disassociated from the file system
    # is available in the list of AdministrativeAction provided in the
    # DescribeFileSystems operation response.
    json_operation describe_file_system_aliases, "DescribeFileSystemAliases", ::AWS::FSx::DescribeFileSystemAliasesRequest, ::AWS::FSx::DescribeFileSystemAliasesResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError],
      idempotency_token: true

    # Returns the description of specific Amazon FSx file systems, if a
    # `FileSystemIds` value is provided for that file system. Otherwise, it
    # returns descriptions of all file systems owned by your Amazon Web
    # Services account in the Amazon Web Services Region of the endpoint
    # that you're calling.
    #
    # When retrieving all file system descriptions, you can optionally
    # specify the `MaxResults` parameter to limit the number of descriptions
    # in a response. If more file system descriptions remain, Amazon FSx
    # returns a `NextToken` value in the response. In this case, send a
    # later request with the `NextToken` request parameter set to the value
    # of `NextToken` from the last response.
    #
    # This operation is used in an iterative process to retrieve a list of
    # your file system descriptions. `DescribeFileSystems` is called first
    # without a `NextToken`value. Then the operation continues to be called
    # with the `NextToken` parameter set to the value of the last
    # `NextToken` value until a response has no `NextToken`.
    #
    # When using this operation, keep the following in mind:
    #
    # - The implementation might return fewer than `MaxResults` file system
    #   descriptions while still including a `NextToken` value.
    # - The order of file systems returned in the response of one
    #   `DescribeFileSystems` call and the order of file systems returned
    #   across the responses of a multicall iteration is unspecified.
    json_operation describe_file_systems, "DescribeFileSystems", ::AWS::FSx::DescribeFileSystemsRequest, ::AWS::FSx::DescribeFileSystemsResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError],
      traits: {response_contains_sensitive: true}

    # Describes one or more S3 access points attached to Amazon FSx volumes.
    #
    # The requester requires the following permission to perform this
    # action:
    #
    # - `fsx:DescribeS3AccessPointAttachments`
    json_operation describe_s3_access_point_attachments, "DescribeS3AccessPointAttachments", ::AWS::FSx::DescribeS3AccessPointAttachmentsRequest, ::AWS::FSx::DescribeS3AccessPointAttachmentsResponse,
      errors: [BadRequest, InternalServerError, S3AccessPointAttachmentNotFound, UnsupportedOperation]

    # Indicates whether participant accounts in your organization can create
    # Amazon FSx for NetApp ONTAP Multi-AZ file systems in subnets that are
    # shared by a virtual private cloud (VPC) owner. For more information,
    # see [Creating FSx for ONTAP file systems in shared
    # subnets](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/creating-file-systems.html#fsxn-vpc-shared-subnets).
    json_operation describe_shared_vpc_configuration, "DescribeSharedVpcConfiguration", ::AWS::FSx::DescribeSharedVpcConfigurationRequest, ::AWS::FSx::DescribeSharedVpcConfigurationResponse,
      errors: [BadRequest, InternalServerError]

    # Returns the description of specific Amazon FSx for NetApp ONTAP
    # SnapMirror policies, if a `SnapmirrorPolicyIds` value is provided.
    # Otherwise, this operation returns all SnapMirror policies owned by
    # your Amazon Web Services account in the Amazon Web Services Region of
    # the endpoint that you're calling.
    #
    # When retrieving all SnapMirror policies, you can optionally specify
    # the `MaxResults` parameter to limit the number of SnapMirror policies
    # in a response. If more SnapMirror policies remain, Amazon FSx returns
    # a `NextToken` value in the response. In this case, send a later
    # request with the `NextToken` request parameter set to the value of
    # `NextToken` from the last response.
    json_operation describe_snapmirror_policies, "DescribeSnapmirrorPolicies", ::AWS::FSx::DescribeSnapmirrorPoliciesRequest, ::AWS::FSx::DescribeSnapmirrorPoliciesResponse,
      errors: [BadRequest, InternalServerError, SnapmirrorPolicyNotFound]

    # Returns the description of specific Amazon FSx for NetApp ONTAP
    # SnapMirror relationships, if a `SnapmirrorRelationshipIds` value is
    # provided. Otherwise, this operation returns all SnapMirror
    # relationships owned by your Amazon Web Services account in the Amazon
    # Web Services Region of the endpoint that you're calling.
    #
    # When retrieving all SnapMirror relationships, you can optionally
    # specify the `MaxResults` parameter to limit the number of SnapMirror
    # relationships in a response. If more SnapMirror relationships remain,
    # Amazon FSx returns a `NextToken` value in the response. In this case,
    # send a later request with the `NextToken` request parameter set to the
    # value of `NextToken` from the last response.
    json_operation describe_snapmirror_relationships, "DescribeSnapmirrorRelationships", ::AWS::FSx::DescribeSnapmirrorRelationshipsRequest, ::AWS::FSx::DescribeSnapmirrorRelationshipsResponse,
      errors: [BadRequest, InternalServerError, SnapmirrorRelationshipNotFound, VolumeNotFound]

    # Returns the description of specific Amazon FSx for NetApp ONTAP
    # snapshot policies, if a `SnapshotPolicyIds` value is provided.
    # Otherwise, this operation returns all snapshot policies owned by your
    # Amazon Web Services account in the Amazon Web Services Region of the
    # endpoint that you're calling.
    #
    # When retrieving all snapshot policies, you can optionally specify the
    # `MaxResults` parameter to limit the number of snapshot policies in a
    # response. If more snapshot policies remain, Amazon FSx returns a
    # `NextToken` value in the response. In this case, send a later request
    # with the `NextToken` request parameter set to the value of `NextToken`
    # from the last response.
    json_operation describe_snapshot_policies, "DescribeSnapshotPolicies", ::AWS::FSx::DescribeSnapshotPoliciesRequest, ::AWS::FSx::DescribeSnapshotPoliciesResponse,
      errors: [BadRequest, InternalServerError, SnapshotPolicyNotFound]

    # Returns the description of specific Amazon FSx for OpenZFS and Amazon
    # FSx for NetApp ONTAP snapshots, if a `SnapshotIds` value is provided.
    # Otherwise, this operation returns all snapshots owned by your Amazon
    # Web Services account in the Amazon Web Services Region of the endpoint
    # that you're calling.
    #
    # When retrieving all snapshots, you can optionally specify the
    # `MaxResults` parameter to limit the number of snapshots in a response.
    # If more snapshots remain, Amazon FSx returns a `NextToken` value in
    # the response. In this case, send a later request with the `NextToken`
    # request parameter set to the value of `NextToken` from the last
    # response.
    #
    # Use this operation in an iterative process to retrieve a list of your
    # snapshots. `DescribeSnapshots` is called first without a `NextToken`
    # value. Then the operation continues to be called with the `NextToken`
    # parameter set to the value of the last `NextToken` value until a
    # response has no `NextToken` value.
    #
    # When using this operation, keep the following in mind:
    #
    # - The operation might return fewer than the `MaxResults` value of
    #   snapshot descriptions while still including a `NextToken` value.
    # - The order of snapshots returned in the response of one
    #   `DescribeSnapshots` call and the order of snapshots returned across
    #   the responses of a multi-call iteration is unspecified.
    json_operation describe_snapshots, "DescribeSnapshots", ::AWS::FSx::DescribeSnapshotsRequest, ::AWS::FSx::DescribeSnapshotsResponse,
      errors: [BadRequest, InternalServerError, SnapshotNotFound],
      traits: {response_contains_sensitive: true}

    # Returns the description of specific Amazon FSx for NetApp ONTAP
    # storage virtual machine (SVM) peers, if a
    # `StorageVirtualMachinePeerIds` value is provided. Otherwise, this
    # operation returns all SVM peers owned by your Amazon Web Services
    # account in the Amazon Web Services Region of the endpoint that you're
    # calling.
    #
    # When retrieving all SVM peers, you can optionally specify the
    # `MaxResults` parameter to limit the number of SVM peers in a response.
    # If more SVM peers remain, Amazon FSx returns a `NextToken` value in
    # the response. In this case, send a later request with the `NextToken`
    # request parameter set to the value of `NextToken` from the last
    # response.
    json_operation describe_storage_virtual_machine_peers, "DescribeStorageVirtualMachinePeers", ::AWS::FSx::DescribeStorageVirtualMachinePeersRequest, ::AWS::FSx::DescribeStorageVirtualMachinePeersResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError, StorageVirtualMachineNotFound, StorageVirtualMachinePeerNotFound]

    # Describes one or more Amazon FSx for NetApp ONTAP storage virtual
    # machines (SVMs).
    json_operation describe_storage_virtual_machines, "DescribeStorageVirtualMachines", ::AWS::FSx::DescribeStorageVirtualMachinesRequest, ::AWS::FSx::DescribeStorageVirtualMachinesResponse,
      errors: [BadRequest, InternalServerError, StorageVirtualMachineNotFound]

    # Describes one or more Amazon FSx for NetApp ONTAP or Amazon FSx for
    # OpenZFS volumes.
    json_operation describe_volumes, "DescribeVolumes", ::AWS::FSx::DescribeVolumesRequest, ::AWS::FSx::DescribeVolumesResponse,
      errors: [BadRequest, InternalServerError, VolumeNotFound],
      traits: {response_contains_sensitive: true}

    # Detaches an S3 access point from an Amazon FSx volume and deletes the
    # S3 access point.
    #
    # The requester requires the following permission to perform this
    # action:
    #
    # - `fsx:DetachAndDeleteS3AccessPoint`
    # - `s3:DeleteAccessPoint`
    json_operation detach_and_delete_s3_access_point, "DetachAndDeleteS3AccessPoint", ::AWS::FSx::DetachAndDeleteS3AccessPointRequest, ::AWS::FSx::DetachAndDeleteS3AccessPointResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, S3AccessPointAttachmentNotFound, UnsupportedOperation],
      idempotency_token: true

    # Use this action to disassociate, or remove, one or more Domain Name
    # Service (DNS) aliases from an Amazon FSx for Windows File Server file
    # system. If you attempt to disassociate a DNS alias that is not
    # associated with the file system, Amazon FSx responds with an HTTP
    # status code 400 (Bad Request). For more information, see [Working with
    # DNS
    # Aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html).
    #
    # The system generated response showing the DNS aliases that Amazon FSx
    # is attempting to disassociate from the file system. Use the API
    # operation to monitor the status of the aliases Amazon FSx is
    # disassociating with the file system.
    json_operation disassociate_file_system_aliases, "DisassociateFileSystemAliases", ::AWS::FSx::DisassociateFileSystemAliasesRequest, ::AWS::FSx::DisassociateFileSystemAliasesResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError],
      idempotency_token: true

    # Lists tags for Amazon FSx resources.
    #
    # When retrieving all tags, you can optionally specify the `MaxResults`
    # parameter to limit the number of tags in a response. If more tags
    # remain, Amazon FSx returns a `NextToken` value in the response. In
    # this case, send a later request with the `NextToken` request parameter
    # set to the value of `NextToken` from the last response.
    #
    # This action is used in an iterative process to retrieve a list of your
    # tags. `ListTagsForResource` is called first without a
    # `NextToken`value. Then the action continues to be called with the
    # `NextToken` parameter set to the value of the last `NextToken` value
    # until a response has no `NextToken`.
    #
    # When using this action, keep the following in mind:
    #
    # - The implementation might return fewer than `MaxResults` file system
    #   descriptions while still including a `NextToken` value.
    # - The order of tags returned in the response of one
    #   `ListTagsForResource` call and the order of tags returned across the
    #   responses of a multi-call iteration is unspecified.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::FSx::ListTagsForResourceRequest, ::AWS::FSx::ListTagsForResourceResponse,
      errors: [BadRequest, InternalServerError, NotServiceResourceError, ResourceDoesNotSupportTagging, ResourceNotFound]

    # Releases the file system lock from an Amazon FSx for OpenZFS file
    # system.
    json_operation release_file_system_nfs_v3_locks, "ReleaseFileSystemNfsV3Locks", ::AWS::FSx::ReleaseFileSystemNfsV3LocksRequest, ::AWS::FSx::ReleaseFileSystemNfsV3LocksResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Returns an Amazon FSx for OpenZFS volume to the state saved by the
    # specified snapshot.
    json_operation restore_volume_from_snapshot, "RestoreVolumeFromSnapshot", ::AWS::FSx::RestoreVolumeFromSnapshotRequest, ::AWS::FSx::RestoreVolumeFromSnapshotResponse,
      errors: [BadRequest, InternalServerError, VolumeNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # After performing steps to repair the Active Directory configuration of
    # an FSx for Windows File Server file system, use this action to
    # initiate the process of Amazon FSx attempting to reconnect to the file
    # system.
    json_operation start_misconfigured_state_recovery, "StartMisconfiguredStateRecovery", ::AWS::FSx::StartMisconfiguredStateRecoveryRequest, ::AWS::FSx::StartMisconfiguredStateRecoveryResponse,
      errors: [BadRequest, FileSystemNotFound, InternalServerError],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Tags an Amazon FSx resource.
    json_operation tag_resource, "TagResource", ::AWS::FSx::TagResourceRequest, ::AWS::FSx::TagResourceResponse,
      errors: [BadRequest, InternalServerError, NotServiceResourceError, ResourceDoesNotSupportTagging, ResourceNotFound]

    # This action removes a tag from an Amazon FSx resource.
    json_operation untag_resource, "UntagResource", ::AWS::FSx::UntagResourceRequest, ::AWS::FSx::UntagResourceResponse,
      errors: [BadRequest, InternalServerError, NotServiceResourceError, ResourceDoesNotSupportTagging, ResourceNotFound]

    # Updates an Amazon FSx for NetApp ONTAP cluster peer relationship.
    json_operation update_cluster_peer, "UpdateClusterPeer", ::AWS::FSx::UpdateClusterPeerRequest, ::AWS::FSx::UpdateClusterPeerResponse,
      errors: [BadRequest, ClusterPeerNotFound, IncompatibleParameterError, InternalServerError],
      idempotency_token: true

    # Updates the configuration of an existing data repository association
    # on an Amazon FSx for Lustre file system. Data repository associations
    # are supported on all FSx for Lustre 2.12 and 2.15 file systems,
    # excluding `scratch_1` deployment type.
    json_operation update_data_repository_association, "UpdateDataRepositoryAssociation", ::AWS::FSx::UpdateDataRepositoryAssociationRequest, ::AWS::FSx::UpdateDataRepositoryAssociationResponse,
      errors: [BadRequest, DataRepositoryAssociationNotFound, IncompatibleParameterError, InternalServerError, ServiceLimitExceeded],
      idempotency_token: true

    # Updates the configuration of an existing Amazon File Cache resource.
    # You can update multiple properties in a single request.
    json_operation update_file_cache, "UpdateFileCache", ::AWS::FSx::UpdateFileCacheRequest, ::AWS::FSx::UpdateFileCacheResponse,
      errors: [BadRequest, FileCacheNotFound, IncompatibleParameterError, InternalServerError, MissingFileCacheConfiguration, ServiceLimitExceeded, UnsupportedOperation],
      idempotency_token: true

    # Use this operation to update the configuration of an existing Amazon
    # FSx file system. You can update multiple properties in a single
    # request.
    #
    # For FSx for Windows File Server file systems, you can update the
    # following properties:
    #
    # - `AuditLogConfiguration`
    # - `AutomaticBackupRetentionDays`
    # - `DailyAutomaticBackupStartTime`
    # - `DiskIopsConfiguration`
    # - `SelfManagedActiveDirectoryConfiguration`
    # - `StorageCapacity`
    # - `StorageType`
    # - `ThroughputCapacity`
    # - `WeeklyMaintenanceStartTime`
    #
    # For FSx for Lustre file systems, you can update the following
    # properties:
    #
    # - `AutoImportPolicy`
    # - `AutomaticBackupRetentionDays`
    # - `DailyAutomaticBackupStartTime`
    # - `DataCompressionType`
    # - `FileSystemTypeVersion`
    # - `LogConfiguration`
    # - `LustreReadCacheConfiguration`
    # - `LustreRootSquashConfiguration`
    # - `MetadataConfiguration`
    # - `PerUnitStorageThroughput`
    # - `StorageCapacity`
    # - `ThroughputCapacity`
    # - `WeeklyMaintenanceStartTime`
    #
    # For FSx for ONTAP file systems, you can update the following
    # properties:
    #
    # - `AddRouteTableIds`
    # - `AutomaticBackupRetentionDays`
    # - `DailyAutomaticBackupStartTime`
    # - `DiskIopsConfiguration`
    # - `EndpointIpv6AddressRange`
    # - `FsxAdminPassword`
    # - `HAPairs`
    # - `RemoveRouteTableIds`
    # - `StorageCapacity`
    # - `ThroughputCapacity`
    # - `ThroughputCapacityPerHAPair`
    # - `WeeklyMaintenanceStartTime`
    #
    # For FSx for OpenZFS file systems, you can update the following
    # properties:
    #
    # - `AddRouteTableIds`
    # - `AutomaticBackupRetentionDays`
    # - `CopyTagsToBackups`
    # - `CopyTagsToVolumes`
    # - `DailyAutomaticBackupStartTime`
    # - `DiskIopsConfiguration`
    # - `EndpointIpv6AddressRange`
    # - `ReadCacheConfiguration`
    # - `RemoveRouteTableIds`
    # - `StorageCapacity`
    # - `ThroughputCapacity`
    # - `WeeklyMaintenanceStartTime`
    json_operation update_file_system, "UpdateFileSystem", ::AWS::FSx::UpdateFileSystemRequest, ::AWS::FSx::UpdateFileSystemResponse,
      errors: [BadRequest, FileSystemNotFound, IncompatibleParameterError, InternalServerError, InvalidNetworkSettings, MissingFileSystemConfiguration, ServiceLimitExceeded, UnsupportedOperation],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Configures whether participant accounts in your organization can
    # create Amazon FSx for NetApp ONTAP Multi-AZ file systems in subnets
    # that are shared by a virtual private cloud (VPC) owner. For more
    # information, see the [Amazon FSx for NetApp ONTAP User
    # Guide](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/maz-shared-vpc.html).
    #
    # **Note:**
    #
    # We strongly recommend that participant-created Multi-AZ file systems
    # in the shared VPC are deleted before you disable this feature. Once
    # the feature is disabled, these file systems will enter a
    # `MISCONFIGURED` state and behave like Single-AZ file systems. For more
    # information, see [Important considerations before disabling shared VPC
    # support for Multi-AZ file
    # systems](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/maz-shared-vpc.html#disabling-maz-vpc-sharing).
    json_operation update_shared_vpc_configuration, "UpdateSharedVpcConfiguration", ::AWS::FSx::UpdateSharedVpcConfigurationRequest, ::AWS::FSx::UpdateSharedVpcConfigurationResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError],
      idempotency_token: true

    # Updates an Amazon FSx for NetApp ONTAP SnapMirror policy.
    json_operation update_snapmirror_policy, "UpdateSnapmirrorPolicy", ::AWS::FSx::UpdateSnapmirrorPolicyRequest, ::AWS::FSx::UpdateSnapmirrorPolicyResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapmirrorPolicyNotFound],
      idempotency_token: true

    # Updates an Amazon FSx for NetApp ONTAP SnapMirror relationship.
    json_operation update_snapmirror_relationship, "UpdateSnapmirrorRelationship", ::AWS::FSx::UpdateSnapmirrorRelationshipRequest, ::AWS::FSx::UpdateSnapmirrorRelationshipResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapmirrorRelationshipNotFound],
      idempotency_token: true

    # Updates an Amazon FSx for OpenZFS or Amazon FSx for NetApp ONTAP
    # snapshot.
    #
    # For Amazon FSx for OpenZFS snapshots, you can update only the name.
    # For Amazon FSx for NetApp ONTAP snapshots, you can update the name and
    # the properties in `OntapConfiguration`.
    json_operation update_snapshot, "UpdateSnapshot", ::AWS::FSx::UpdateSnapshotRequest, ::AWS::FSx::UpdateSnapshotResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapshotNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates an Amazon FSx for NetApp ONTAP snapshot policy. You can enable
    # or disable the snapshot policy.
    json_operation update_snapshot_policy, "UpdateSnapshotPolicy", ::AWS::FSx::UpdateSnapshotPolicyRequest, ::AWS::FSx::UpdateSnapshotPolicyResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, SnapshotPolicyNotFound],
      idempotency_token: true

    # Updates an FSx for ONTAP storage virtual machine (SVM).
    json_operation update_storage_virtual_machine, "UpdateStorageVirtualMachine", ::AWS::FSx::UpdateStorageVirtualMachineRequest, ::AWS::FSx::UpdateStorageVirtualMachineResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, StorageVirtualMachineNotFound, UnsupportedOperation],
      idempotency_token: true

    # Updates an Amazon FSx for NetApp ONTAP storage virtual machine (SVM)
    # peer relationship.
    json_operation update_storage_virtual_machine_peer, "UpdateStorageVirtualMachinePeer", ::AWS::FSx::UpdateStorageVirtualMachinePeerRequest, ::AWS::FSx::UpdateStorageVirtualMachinePeerResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, StorageVirtualMachinePeerNotFound],
      idempotency_token: true

    # Updates the configuration of an Amazon FSx for NetApp ONTAP or Amazon
    # FSx for OpenZFS volume.
    json_operation update_volume, "UpdateVolume", ::AWS::FSx::UpdateVolumeRequest, ::AWS::FSx::UpdateVolumeResponse,
      errors: [BadRequest, IncompatibleParameterError, InternalServerError, MissingVolumeConfiguration, VolumeNotFound],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    def describe_backups_pages(input : DescribeBackupsRequest) : ::Iterator(DescribeBackupsResponse)
      Paginators::DescribeBackups.new(self, input)
    end

    define_kwargs_overload(:describe_backups_pages, DescribeBackupsRequest, ::Iterator(DescribeBackupsResponse))

    def describe_backups_each_item(input : DescribeBackupsRequest) : ::Iterator(Backup)
      describe_backups_pages(input).flat_map do |page|
        page.backups || ::Array(Backup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_backups_each_item, DescribeBackupsRequest, ::Iterator(Backup))

    def describe_cluster_peers_pages(input : DescribeClusterPeersRequest) : ::Iterator(DescribeClusterPeersResponse)
      Paginators::DescribeClusterPeers.new(self, input)
    end

    define_kwargs_overload(:describe_cluster_peers_pages, DescribeClusterPeersRequest, ::Iterator(DescribeClusterPeersResponse))

    def describe_cluster_peers_each_item(input : DescribeClusterPeersRequest) : ::Iterator(ClusterPeer)
      describe_cluster_peers_pages(input).flat_map do |page|
        page.cluster_peers || ::Array(ClusterPeer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cluster_peers_each_item, DescribeClusterPeersRequest, ::Iterator(ClusterPeer))

    def describe_data_repository_associations_pages(input : DescribeDataRepositoryAssociationsRequest) : ::Iterator(DescribeDataRepositoryAssociationsResponse)
      Paginators::DescribeDataRepositoryAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_data_repository_associations_pages, DescribeDataRepositoryAssociationsRequest, ::Iterator(DescribeDataRepositoryAssociationsResponse))

    def describe_data_repository_associations_each_item(input : DescribeDataRepositoryAssociationsRequest) : ::Iterator(DataRepositoryAssociation)
      describe_data_repository_associations_pages(input).flat_map do |page|
        page.associations || ::Array(DataRepositoryAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_repository_associations_each_item, DescribeDataRepositoryAssociationsRequest, ::Iterator(DataRepositoryAssociation))

    def describe_data_repository_tasks_pages(input : DescribeDataRepositoryTasksRequest) : ::Iterator(DescribeDataRepositoryTasksResponse)
      Paginators::DescribeDataRepositoryTasks.new(self, input)
    end

    define_kwargs_overload(:describe_data_repository_tasks_pages, DescribeDataRepositoryTasksRequest, ::Iterator(DescribeDataRepositoryTasksResponse))

    def describe_data_repository_tasks_each_item(input : DescribeDataRepositoryTasksRequest) : ::Iterator(DataRepositoryTask)
      describe_data_repository_tasks_pages(input).flat_map do |page|
        page.data_repository_tasks || ::Array(DataRepositoryTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_repository_tasks_each_item, DescribeDataRepositoryTasksRequest, ::Iterator(DataRepositoryTask))

    def describe_file_caches_pages(input : DescribeFileCachesRequest) : ::Iterator(DescribeFileCachesResponse)
      Paginators::DescribeFileCaches.new(self, input)
    end

    define_kwargs_overload(:describe_file_caches_pages, DescribeFileCachesRequest, ::Iterator(DescribeFileCachesResponse))

    def describe_file_caches_each_item(input : DescribeFileCachesRequest) : ::Iterator(FileCache)
      describe_file_caches_pages(input).flat_map do |page|
        page.file_caches || ::Array(FileCache?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_file_caches_each_item, DescribeFileCachesRequest, ::Iterator(FileCache))

    def describe_file_system_aliases_pages(input : DescribeFileSystemAliasesRequest) : ::Iterator(DescribeFileSystemAliasesResponse)
      Paginators::DescribeFileSystemAliases.new(self, input)
    end

    define_kwargs_overload(:describe_file_system_aliases_pages, DescribeFileSystemAliasesRequest, ::Iterator(DescribeFileSystemAliasesResponse))

    def describe_file_system_aliases_each_item(input : DescribeFileSystemAliasesRequest) : ::Iterator(Alias)
      describe_file_system_aliases_pages(input).flat_map do |page|
        page.aliases || ::Array(Alias?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_file_system_aliases_each_item, DescribeFileSystemAliasesRequest, ::Iterator(Alias))

    def describe_file_systems_pages(input : DescribeFileSystemsRequest) : ::Iterator(DescribeFileSystemsResponse)
      Paginators::DescribeFileSystems.new(self, input)
    end

    define_kwargs_overload(:describe_file_systems_pages, DescribeFileSystemsRequest, ::Iterator(DescribeFileSystemsResponse))

    def describe_file_systems_each_item(input : DescribeFileSystemsRequest) : ::Iterator(FileSystem)
      describe_file_systems_pages(input).flat_map do |page|
        page.file_systems || ::Array(FileSystem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_file_systems_each_item, DescribeFileSystemsRequest, ::Iterator(FileSystem))

    def describe_s3_access_point_attachments_pages(input : DescribeS3AccessPointAttachmentsRequest) : ::Iterator(DescribeS3AccessPointAttachmentsResponse)
      Paginators::DescribeS3AccessPointAttachments.new(self, input)
    end

    define_kwargs_overload(:describe_s3_access_point_attachments_pages, DescribeS3AccessPointAttachmentsRequest, ::Iterator(DescribeS3AccessPointAttachmentsResponse))

    def describe_s3_access_point_attachments_each_item(input : DescribeS3AccessPointAttachmentsRequest) : ::Iterator(S3AccessPointAttachment)
      describe_s3_access_point_attachments_pages(input).flat_map do |page|
        page.s3_access_point_attachments || ::Array(S3AccessPointAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_s3_access_point_attachments_each_item, DescribeS3AccessPointAttachmentsRequest, ::Iterator(S3AccessPointAttachment))

    def describe_snapmirror_policies_pages(input : DescribeSnapmirrorPoliciesRequest) : ::Iterator(DescribeSnapmirrorPoliciesResponse)
      Paginators::DescribeSnapmirrorPolicies.new(self, input)
    end

    define_kwargs_overload(:describe_snapmirror_policies_pages, DescribeSnapmirrorPoliciesRequest, ::Iterator(DescribeSnapmirrorPoliciesResponse))

    def describe_snapmirror_policies_each_item(input : DescribeSnapmirrorPoliciesRequest) : ::Iterator(SnapmirrorPolicy)
      describe_snapmirror_policies_pages(input).flat_map do |page|
        page.snapmirror_policies || ::Array(SnapmirrorPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapmirror_policies_each_item, DescribeSnapmirrorPoliciesRequest, ::Iterator(SnapmirrorPolicy))

    def describe_snapmirror_relationships_pages(input : DescribeSnapmirrorRelationshipsRequest) : ::Iterator(DescribeSnapmirrorRelationshipsResponse)
      Paginators::DescribeSnapmirrorRelationships.new(self, input)
    end

    define_kwargs_overload(:describe_snapmirror_relationships_pages, DescribeSnapmirrorRelationshipsRequest, ::Iterator(DescribeSnapmirrorRelationshipsResponse))

    def describe_snapmirror_relationships_each_item(input : DescribeSnapmirrorRelationshipsRequest) : ::Iterator(SnapmirrorRelationship)
      describe_snapmirror_relationships_pages(input).flat_map do |page|
        page.snapmirror_relationships || ::Array(SnapmirrorRelationship?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapmirror_relationships_each_item, DescribeSnapmirrorRelationshipsRequest, ::Iterator(SnapmirrorRelationship))

    def describe_snapshot_policies_pages(input : DescribeSnapshotPoliciesRequest) : ::Iterator(DescribeSnapshotPoliciesResponse)
      Paginators::DescribeSnapshotPolicies.new(self, input)
    end

    define_kwargs_overload(:describe_snapshot_policies_pages, DescribeSnapshotPoliciesRequest, ::Iterator(DescribeSnapshotPoliciesResponse))

    def describe_snapshot_policies_each_item(input : DescribeSnapshotPoliciesRequest) : ::Iterator(SnapshotPolicy)
      describe_snapshot_policies_pages(input).flat_map do |page|
        page.snapshot_policies || ::Array(SnapshotPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshot_policies_each_item, DescribeSnapshotPoliciesRequest, ::Iterator(SnapshotPolicy))

    def describe_snapshots_pages(input : DescribeSnapshotsRequest) : ::Iterator(DescribeSnapshotsResponse)
      Paginators::DescribeSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_snapshots_pages, DescribeSnapshotsRequest, ::Iterator(DescribeSnapshotsResponse))

    def describe_snapshots_each_item(input : DescribeSnapshotsRequest) : ::Iterator(Snapshot)
      describe_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshots_each_item, DescribeSnapshotsRequest, ::Iterator(Snapshot))

    def describe_storage_virtual_machine_peers_pages(input : DescribeStorageVirtualMachinePeersRequest) : ::Iterator(DescribeStorageVirtualMachinePeersResponse)
      Paginators::DescribeStorageVirtualMachinePeers.new(self, input)
    end

    define_kwargs_overload(:describe_storage_virtual_machine_peers_pages, DescribeStorageVirtualMachinePeersRequest, ::Iterator(DescribeStorageVirtualMachinePeersResponse))

    def describe_storage_virtual_machine_peers_each_item(input : DescribeStorageVirtualMachinePeersRequest) : ::Iterator(StorageVirtualMachinePeer)
      describe_storage_virtual_machine_peers_pages(input).flat_map do |page|
        page.storage_virtual_machine_peers || ::Array(StorageVirtualMachinePeer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_storage_virtual_machine_peers_each_item, DescribeStorageVirtualMachinePeersRequest, ::Iterator(StorageVirtualMachinePeer))

    def describe_storage_virtual_machines_pages(input : DescribeStorageVirtualMachinesRequest) : ::Iterator(DescribeStorageVirtualMachinesResponse)
      Paginators::DescribeStorageVirtualMachines.new(self, input)
    end

    define_kwargs_overload(:describe_storage_virtual_machines_pages, DescribeStorageVirtualMachinesRequest, ::Iterator(DescribeStorageVirtualMachinesResponse))

    def describe_storage_virtual_machines_each_item(input : DescribeStorageVirtualMachinesRequest) : ::Iterator(StorageVirtualMachine)
      describe_storage_virtual_machines_pages(input).flat_map do |page|
        page.storage_virtual_machines || ::Array(StorageVirtualMachine?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_storage_virtual_machines_each_item, DescribeStorageVirtualMachinesRequest, ::Iterator(StorageVirtualMachine))

    def describe_volumes_pages(input : DescribeVolumesRequest) : ::Iterator(DescribeVolumesResponse)
      Paginators::DescribeVolumes.new(self, input)
    end

    define_kwargs_overload(:describe_volumes_pages, DescribeVolumesRequest, ::Iterator(DescribeVolumesResponse))

    def describe_volumes_each_item(input : DescribeVolumesRequest) : ::Iterator(Volume)
      describe_volumes_pages(input).flat_map do |page|
        page.volumes || ::Array(Volume?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_volumes_each_item, DescribeVolumesRequest, ::Iterator(Volume))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))
    OPERATIONS = {
      {name: :associate_file_system_aliases, input: AssociateFileSystemAliasesRequest, output: AssociateFileSystemAliasesResponse, kind: :request},
      {name: :cancel_data_repository_task, input: CancelDataRepositoryTaskRequest, output: CancelDataRepositoryTaskResponse, kind: :request},
      {name: :copy_backup, input: CopyBackupRequest, output: CopyBackupResponse, kind: :request},
      {name: :copy_snapshot_and_update_volume, input: CopySnapshotAndUpdateVolumeRequest, output: CopySnapshotAndUpdateVolumeResponse, kind: :request},
      {name: :create_and_attach_s3_access_point, input: CreateAndAttachS3AccessPointRequest, output: CreateAndAttachS3AccessPointResponse, kind: :request},
      {name: :create_backup, input: CreateBackupRequest, output: CreateBackupResponse, kind: :request},
      {name: :create_cluster_peer, input: CreateClusterPeerRequest, output: CreateClusterPeerResponse, kind: :request},
      {name: :create_data_repository_association, input: CreateDataRepositoryAssociationRequest, output: CreateDataRepositoryAssociationResponse, kind: :request},
      {name: :create_data_repository_task, input: CreateDataRepositoryTaskRequest, output: CreateDataRepositoryTaskResponse, kind: :request},
      {name: :create_file_cache, input: CreateFileCacheRequest, output: CreateFileCacheResponse, kind: :request},
      {name: :create_file_system, input: CreateFileSystemRequest, output: CreateFileSystemResponse, kind: :request},
      {name: :create_file_system_from_backup, input: CreateFileSystemFromBackupRequest, output: CreateFileSystemFromBackupResponse, kind: :request},
      {name: :create_snapmirror_policy, input: CreateSnapmirrorPolicyRequest, output: CreateSnapmirrorPolicyResponse, kind: :request},
      {name: :create_snapmirror_relationship, input: CreateSnapmirrorRelationshipRequest, output: CreateSnapmirrorRelationshipResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :create_snapshot_policy, input: CreateSnapshotPolicyRequest, output: CreateSnapshotPolicyResponse, kind: :request},
      {name: :create_storage_virtual_machine, input: CreateStorageVirtualMachineRequest, output: CreateStorageVirtualMachineResponse, kind: :request},
      {name: :create_storage_virtual_machine_peer, input: CreateStorageVirtualMachinePeerRequest, output: CreateStorageVirtualMachinePeerResponse, kind: :request},
      {name: :create_volume, input: CreateVolumeRequest, output: CreateVolumeResponse, kind: :request},
      {name: :create_volume_from_backup, input: CreateVolumeFromBackupRequest, output: CreateVolumeFromBackupResponse, kind: :request},
      {name: :delete_backup, input: DeleteBackupRequest, output: DeleteBackupResponse, kind: :request},
      {name: :delete_cluster_peer, input: DeleteClusterPeerRequest, output: DeleteClusterPeerResponse, kind: :request},
      {name: :delete_data_repository_association, input: DeleteDataRepositoryAssociationRequest, output: DeleteDataRepositoryAssociationResponse, kind: :request},
      {name: :delete_file_cache, input: DeleteFileCacheRequest, output: DeleteFileCacheResponse, kind: :request},
      {name: :delete_file_system, input: DeleteFileSystemRequest, output: DeleteFileSystemResponse, kind: :request},
      {name: :delete_snapmirror_policy, input: DeleteSnapmirrorPolicyRequest, output: DeleteSnapmirrorPolicyResponse, kind: :request},
      {name: :delete_snapmirror_relationship, input: DeleteSnapmirrorRelationshipRequest, output: DeleteSnapmirrorRelationshipResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: DeleteSnapshotResponse, kind: :request},
      {name: :delete_snapshot_policy, input: DeleteSnapshotPolicyRequest, output: DeleteSnapshotPolicyResponse, kind: :request},
      {name: :delete_storage_virtual_machine, input: DeleteStorageVirtualMachineRequest, output: DeleteStorageVirtualMachineResponse, kind: :request},
      {name: :delete_storage_virtual_machine_peer, input: DeleteStorageVirtualMachinePeerRequest, output: DeleteStorageVirtualMachinePeerResponse, kind: :request},
      {name: :delete_volume, input: DeleteVolumeRequest, output: DeleteVolumeResponse, kind: :request},
      {name: :describe_backups, input: DescribeBackupsRequest, output: DescribeBackupsResponse, kind: :request},
      {name: :describe_cluster_peers, input: DescribeClusterPeersRequest, output: DescribeClusterPeersResponse, kind: :request},
      {name: :describe_data_repository_associations, input: DescribeDataRepositoryAssociationsRequest, output: DescribeDataRepositoryAssociationsResponse, kind: :request},
      {name: :describe_data_repository_tasks, input: DescribeDataRepositoryTasksRequest, output: DescribeDataRepositoryTasksResponse, kind: :request},
      {name: :describe_file_caches, input: DescribeFileCachesRequest, output: DescribeFileCachesResponse, kind: :request},
      {name: :describe_file_system_aliases, input: DescribeFileSystemAliasesRequest, output: DescribeFileSystemAliasesResponse, kind: :request},
      {name: :describe_file_systems, input: DescribeFileSystemsRequest, output: DescribeFileSystemsResponse, kind: :request},
      {name: :describe_s3_access_point_attachments, input: DescribeS3AccessPointAttachmentsRequest, output: DescribeS3AccessPointAttachmentsResponse, kind: :request},
      {name: :describe_shared_vpc_configuration, input: DescribeSharedVpcConfigurationRequest, output: DescribeSharedVpcConfigurationResponse, kind: :request},
      {name: :describe_snapmirror_policies, input: DescribeSnapmirrorPoliciesRequest, output: DescribeSnapmirrorPoliciesResponse, kind: :request},
      {name: :describe_snapmirror_relationships, input: DescribeSnapmirrorRelationshipsRequest, output: DescribeSnapmirrorRelationshipsResponse, kind: :request},
      {name: :describe_snapshot_policies, input: DescribeSnapshotPoliciesRequest, output: DescribeSnapshotPoliciesResponse, kind: :request},
      {name: :describe_snapshots, input: DescribeSnapshotsRequest, output: DescribeSnapshotsResponse, kind: :request},
      {name: :describe_storage_virtual_machine_peers, input: DescribeStorageVirtualMachinePeersRequest, output: DescribeStorageVirtualMachinePeersResponse, kind: :request},
      {name: :describe_storage_virtual_machines, input: DescribeStorageVirtualMachinesRequest, output: DescribeStorageVirtualMachinesResponse, kind: :request},
      {name: :describe_volumes, input: DescribeVolumesRequest, output: DescribeVolumesResponse, kind: :request},
      {name: :detach_and_delete_s3_access_point, input: DetachAndDeleteS3AccessPointRequest, output: DetachAndDeleteS3AccessPointResponse, kind: :request},
      {name: :disassociate_file_system_aliases, input: DisassociateFileSystemAliasesRequest, output: DisassociateFileSystemAliasesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :release_file_system_nfs_v3_locks, input: ReleaseFileSystemNfsV3LocksRequest, output: ReleaseFileSystemNfsV3LocksResponse, kind: :request},
      {name: :restore_volume_from_snapshot, input: RestoreVolumeFromSnapshotRequest, output: RestoreVolumeFromSnapshotResponse, kind: :request},
      {name: :start_misconfigured_state_recovery, input: StartMisconfiguredStateRecoveryRequest, output: StartMisconfiguredStateRecoveryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_cluster_peer, input: UpdateClusterPeerRequest, output: UpdateClusterPeerResponse, kind: :request},
      {name: :update_data_repository_association, input: UpdateDataRepositoryAssociationRequest, output: UpdateDataRepositoryAssociationResponse, kind: :request},
      {name: :update_file_cache, input: UpdateFileCacheRequest, output: UpdateFileCacheResponse, kind: :request},
      {name: :update_file_system, input: UpdateFileSystemRequest, output: UpdateFileSystemResponse, kind: :request},
      {name: :update_shared_vpc_configuration, input: UpdateSharedVpcConfigurationRequest, output: UpdateSharedVpcConfigurationResponse, kind: :request},
      {name: :update_snapmirror_policy, input: UpdateSnapmirrorPolicyRequest, output: UpdateSnapmirrorPolicyResponse, kind: :request},
      {name: :update_snapmirror_relationship, input: UpdateSnapmirrorRelationshipRequest, output: UpdateSnapmirrorRelationshipResponse, kind: :request},
      {name: :update_snapshot, input: UpdateSnapshotRequest, output: UpdateSnapshotResponse, kind: :request},
      {name: :update_snapshot_policy, input: UpdateSnapshotPolicyRequest, output: UpdateSnapshotPolicyResponse, kind: :request},
      {name: :update_storage_virtual_machine, input: UpdateStorageVirtualMachineRequest, output: UpdateStorageVirtualMachineResponse, kind: :request},
      {name: :update_storage_virtual_machine_peer, input: UpdateStorageVirtualMachinePeerRequest, output: UpdateStorageVirtualMachinePeerResponse, kind: :request},
      {name: :update_volume, input: UpdateVolumeRequest, output: UpdateVolumeResponse, kind: :request},
    }
  end
end
