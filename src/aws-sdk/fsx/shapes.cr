require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::FSx
  struct AccessPointAlreadyOwnedByYouPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error code indicating that an access point with that name already
    # exists in the Amazon Web Services Region in your Amazon Web Services
    # account.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # An access point with that name already exists in the Amazon Web Services
  # Region in your Amazon Web Services account.
  class AccessPointAlreadyOwnedByYou < ServiceError
    json_error AccessPointAlreadyOwnedByYouPayload, message: message, message_key: "Message"
  end

  # The Microsoft Active Directory attributes of the Amazon FSx for Windows
  # File Server file system.
  class ActiveDirectoryBackupAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fully qualified domain name of the self-managed Active Directory
    # directory.
    member domain_name : ::String, "DomainName"

    # The ID of the Amazon Web Services Managed Microsoft Active Directory
    # instance to which the file system is joined.
    member active_directory_id : ::String, "ActiveDirectoryId"

    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  struct ActiveDirectoryErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The directory ID of the directory that an error pertains to.
    member active_directory_id : ::String, "ActiveDirectoryId"

    # The type of Active Directory error.
    member type_ : (AWS::FSx::ActiveDirectoryErrorType | ::String), "Type", converter: AWS::FSx::Converters::ActiveDirectoryErrorType

    member message : ::String, "Message"

    define_shape_methods
  end

  # An Active Directory error.
  class ActiveDirectoryError < ServiceError
    json_error ActiveDirectoryErrorPayload, message: message, message_key: "Message"
  end

  # The type of error relating to Microsoft Active Directory. NOT_FOUND
  # means that no directory was found by specifying the given directory.
  # INCOMPATIBLE_MODE means that the directory specified is not a Microsoft
  # AD directory. WRONG_VPC means that the specified directory isn't
  # accessible from the specified VPC. WRONG_STAGE means that the specified
  # directory isn't currently in the ACTIVE state.
  ::AWS::Core.define_aws_enum(::AWS::FSx::ActiveDirectoryErrorType, ActiveDirectoryErrorType,
    {DomainNotFound, "DOMAIN_NOT_FOUND", ""},
    {IncompatibleDomainMode, "INCOMPATIBLE_DOMAIN_MODE", ""},
    {WrongVpc, "WRONG_VPC", ""},
    {InvalidNetworkType, "INVALID_NETWORK_TYPE", ""},
    {InvalidDomainStage, "INVALID_DOMAIN_STAGE", ""},
  )

  # Describes a specific Amazon FSx administrative action for the current
  # Windows, Lustre, OpenZFS, or ONTAP file system or volume.
  class AdministrativeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member administrative_action_type : (AWS::FSx::AdministrativeActionType | ::String), "AdministrativeActionType", converter: AWS::FSx::Converters::AdministrativeActionType

    # The percentage-complete status of a `STORAGE_OPTIMIZATION`,
    # `DOWNLOAD_DATA_FROM_BACKUP`, or `VOLUME_CLONE_SPLIT` administrative
    # action. Does not apply to any other administrative action type.
    member progress_percent : ::Int32, "ProgressPercent"

    # The time that the administrative action request was received.
    member request_time : ::Time, "RequestTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the administrative action, as follows:
    #
    # - `FAILED` - Amazon FSx failed to process the administrative action
    #   successfully.
    # - `IN_PROGRESS` - Amazon FSx is processing the administrative action.
    # - `PENDING` - Amazon FSx is waiting to process the administrative
    #   action.
    # - `COMPLETED` - Amazon FSx has finished processing the administrative
    #   task. For a backup restore to a second-generation or
    #   third-generation FSx for ONTAP file system, indicates that all data
    #   has been downloaded to the volume, and clients now have read-write
    #   access to volume.
    # - `UPDATED_OPTIMIZING` - For a storage-capacity increase update,
    #   Amazon FSx has updated the file system with the new storage
    #   capacity, and is now performing the storage-optimization process.
    # - `PENDING` - For a backup restore to a second-generation or
    #   third-generation FSx for ONTAP file system, indicates that the file
    #   metadata is being downloaded onto the volume. The volume's Lifecycle
    #   state is CREATING.
    # - `IN_PROGRESS` - For a backup restore to a second-generation or
    #   third-generation FSx for ONTAP file system, indicates that all
    #   metadata has been downloaded to the new volume and client can access
    #   data with read-only access while Amazon FSx downloads the file data
    #   to the volume. Track the progress of this process with the
    #   `ProgressPercent` element.
    member status : (AWS::FSx::Status | ::String), "Status", converter: AWS::FSx::Converters::Status

    # The target value for the administration action, provided in the
    # `UpdateFileSystem` operation. Returned for `FILE_SYSTEM_UPDATE`
    # administrative actions.
    member target_file_system_values : AWS::FSx::FileSystem, "TargetFileSystemValues"

    member failure_details : AWS::FSx::AdministrativeActionFailureDetails, "FailureDetails"

    member target_volume_values : AWS::FSx::Volume, "TargetVolumeValues"

    member target_snapshot_values : AWS::FSx::Snapshot, "TargetSnapshotValues"

    # The number of bytes that have transferred for the FSx for OpenZFS
    # snapshot that you're copying.
    member total_transfer_bytes : ::Int64, "TotalTransferBytes"

    # The remaining bytes to transfer for the FSx for OpenZFS snapshot that
    # you're copying.
    member remaining_transfer_bytes : ::Int64, "RemainingTransferBytes"

    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " administrative_action_type="
      @administrative_action_type.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", request_time="
      @request_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target_file_system_values="
      io << "[REDACTED]"
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", target_volume_values="
      io << "[REDACTED]"
      io << ", target_snapshot_values="
      io << "[REDACTED]"
      io << ", total_transfer_bytes="
      @total_transfer_bytes.inspect(io)
      io << ", remaining_transfer_bytes="
      @remaining_transfer_bytes.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ">"
    end
  end

  # Provides information about a failed administrative action.
  class AdministrativeActionFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message providing details about the failed administrative
    # action.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Describes the type of administrative action, as follows:
  #
  # - `FILE_SYSTEM_UPDATE` - A file system update administrative action
  #   initiated from the Amazon FSx console, API (`UpdateFileSystem`), or
  #   CLI (`update-file-system`).
  # - `THROUGHPUT_OPTIMIZATION` - After the `FILE_SYSTEM_UPDATE` task to
  #   increase a file system's throughput capacity has been completed
  #   successfully, a `THROUGHPUT_OPTIMIZATION` task starts. You can track
  #   the storage-optimization progress using the `ProgressPercent`
  #   property. When `THROUGHPUT_OPTIMIZATION` has been completed
  #   successfully, the parent `FILE_SYSTEM_UPDATE` action status changes to
  #   `COMPLETED`. For more information, see [Managing throughput
  #   capacity](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-throughput-capacity.html)
  #   in the *Amazon FSx for Windows File Server User Guide*.
  # - `STORAGE_OPTIMIZATION` - After the `FILE_SYSTEM_UPDATE` task to
  #   increase a file system's storage capacity has completed successfully,
  #   a `STORAGE_OPTIMIZATION` task starts. For Windows and ONTAP, storage
  #   optimization is the process of migrating the file system data to newer
  #   larger disks.
  # - For Lustre, storage optimization consists of rebalancing the data
  #   across the existing and newly added file servers.
  #
  # You can track the storage-optimization progress using the
  # `ProgressPercent` property. When `STORAGE_OPTIMIZATION` has been
  # completed successfully, the parent `FILE_SYSTEM_UPDATE` action status
  # changes to `COMPLETED`. For more information, see [Managing storage
  # capacity](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-storage-capacity.html)
  # in the *Amazon FSx for Windows File Server User Guide*, [Managing
  # storage
  # capacity](https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-storage-capacity.html)
  # in the *Amazon FSx for Lustre User Guide*, and [Managing storage
  # capacity and provisioned
  # IOPS](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-storage-capacity.html)
  # in the *Amazon FSx for NetApp ONTAP User Guide*.
  #
  # `FILE_SYSTEM_ALIAS_ASSOCIATION` - A file system update to associate a
  # new Domain Name System (DNS) alias with the file system. For more
  # information, see
  # [AssociateFileSystemAliases](https://docs.aws.amazon.com/fsx/latest/APIReference/API_AssociateFileSystemAliases.html).
  #
  # `FILE_SYSTEM_ALIAS_DISASSOCIATION` - A file system update to
  # disassociate a DNS alias from the file system. For more information, see
  # [DisassociateFileSystemAliases](https://docs.aws.amazon.com/fsx/latest/APIReference/API_DisassociateFileSystemAliases.html).
  #
  # `IOPS_OPTIMIZATION` - After the `FILE_SYSTEM_UPDATE` task to increase a
  # file system's throughput capacity has been completed successfully, a
  # `IOPS_OPTIMIZATION` task starts.
  #
  # You can track the storage-optimization progress using the
  # `ProgressPercent` property. When `IOPS_OPTIMIZATION` has been completed
  # successfully, the parent `FILE_SYSTEM_UPDATE` action status changes to
  # `COMPLETED`. For more information, see [Managing provisioned SSD
  # IOPS](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-provisioned-ssd-iops.html)
  # in the Amazon FSx for Windows File Server User Guide.
  #
  # `STORAGE_TYPE_OPTIMIZATION` - After the `FILE_SYSTEM_UPDATE` task to
  # increase a file system's throughput capacity has been completed
  # successfully, a `STORAGE_TYPE_OPTIMIZATION` task starts.
  #
  # You can track the storage-optimization progress using the
  # `ProgressPercent` property. When `STORAGE_TYPE_OPTIMIZATION` has been
  # completed successfully, the parent `FILE_SYSTEM_UPDATE` action status
  # changes to `COMPLETED`.
  #
  # `VOLUME_UPDATE` - A volume update to an Amazon FSx for OpenZFS volume
  # initiated from the Amazon FSx console, API (`UpdateVolume`), or CLI
  # (`update-volume`).
  #
  # `VOLUME_RESTORE` - An Amazon FSx for OpenZFS volume is returned to the
  # state saved by the specified snapshot, initiated from an API
  # (`RestoreVolumeFromSnapshot`) or CLI (`restore-volume-from-snapshot`).
  #
  # `SNAPSHOT_UPDATE` - A snapshot update to an Amazon FSx for OpenZFS
  # volume initiated from the Amazon FSx console, API (`UpdateSnapshot`), or
  # CLI (`update-snapshot`).
  #
  # `RELEASE_NFS_V3_LOCKS` - Tracks the release of Network File System (NFS)
  # V3 locks on an Amazon FSx for OpenZFS file system.
  #
  # `DOWNLOAD_DATA_FROM_BACKUP` - An FSx for ONTAP backup is being restored
  # to a new volume on a second-generation or third-generation file system.
  # Once the all the file metadata is loaded onto the volume, you can mount
  # the volume with read-only access. during this process.
  #
  # `VOLUME_INITIALIZE_WITH_SNAPSHOT` - A volume is being created from a
  # snapshot on a different FSx for OpenZFS file system. You can initiate
  # this from the Amazon FSx console, API (`CreateVolume`), or CLI
  # (`create-volume`) when using the using the `FULL_COPY` strategy.
  #
  # `VOLUME_UPDATE_WITH_SNAPSHOT` - A volume is being updated from a
  # snapshot on a different FSx for OpenZFS file system. You can initiate
  # this from the Amazon FSx console, API (`CopySnapshotAndUpdateVolume`),
  # or CLI (`copy-snapshot-and-update-volume`).
  #
  # `VOLUME_CLONE_SPLIT` - An FSx for ONTAP volume clone is being split from
  # its parent volume. You can initiate this from the Amazon FSx console,
  # Amazon FSx API (`UpdateVolume`) or CLI (`update-volume`) by setting
  # `SplitAction` to `START` in the volume's `CloneConfiguration`.
  ::AWS::Core.define_aws_enum(::AWS::FSx::AdministrativeActionType, AdministrativeActionType,
    {FileSystemUpdate, "FILE_SYSTEM_UPDATE", ""},
    {StorageOptimization, "STORAGE_OPTIMIZATION", ""},
    {FileSystemAliasAssociation, "FILE_SYSTEM_ALIAS_ASSOCIATION", ""},
    {FileSystemAliasDisassociation, "FILE_SYSTEM_ALIAS_DISASSOCIATION", ""},
    {VolumeUpdate, "VOLUME_UPDATE", ""},
    {SnapshotUpdate, "SNAPSHOT_UPDATE", ""},
    {ReleaseNfsV3Locks, "RELEASE_NFS_V3_LOCKS", ""},
    {VolumeRestore, "VOLUME_RESTORE", ""},
    {ThroughputOptimization, "THROUGHPUT_OPTIMIZATION", ""},
    {IopsOptimization, "IOPS_OPTIMIZATION", ""},
    {StorageTypeOptimization, "STORAGE_TYPE_OPTIMIZATION", ""},
    {MisconfiguredStateRecovery, "MISCONFIGURED_STATE_RECOVERY", ""},
    {VolumeUpdateWithSnapshot, "VOLUME_UPDATE_WITH_SNAPSHOT", ""},
    {VolumeInitializeWithSnapshot, "VOLUME_INITIALIZE_WITH_SNAPSHOT", ""},
    {DownloadDataFromBackup, "DOWNLOAD_DATA_FROM_BACKUP", ""},
    {VolumeCloneSplit, "VOLUME_CLONE_SPLIT", ""},
  )

  # Used to specify configuration options for a volume’s storage aggregate
  # or aggregates.
  class AggregateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of aggregates that this volume resides on. Aggregates are
    # storage pools which make up your primary storage tier. Each
    # high-availability (HA) pair has one aggregate. The names of the
    # aggregates map to the names of the aggregates in the ONTAP CLI and
    # REST API. For FlexVols, there will always be a single entry.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The strings in the value of `Aggregates` are not are not formatted
    #   as `aggrX`, where X is a number between 1 and 12.
    # - The value of `Aggregates` contains aggregates that are not present.
    # - One or more of the aggregates supplied are too close to the volume
    #   limit to support adding more volumes.
    member aggregates : ::Array(::String), "Aggregates"

    # The total number of constituents this FlexGroup volume has. Not
    # applicable for FlexVols.
    member total_constituents : ::Int32, "TotalConstituents"

    define_shape_methods
  end

  # A DNS alias that is associated with the file system. You can use a DNS
  # alias to access a file system using user-defined DNS names, in addition
  # to the default DNS name that Amazon FSx assigns to the file system. For
  # more information, see [DNS
  # aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html)
  # in the *FSx for Windows File Server User Guide*.
  class Alias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DNS alias. The alias name has to meet the following
    # requirements:
    #
    # - Formatted as a fully-qualified domain name (FQDN),
    #   `hostname.domain`, for example, `accounting.example.com`.
    # - Can contain alphanumeric characters, the underscore (_), and the
    #   hyphen (-).
    # - Cannot start or end with a hyphen.
    # - Can start with a numeric.
    #
    # For DNS names, Amazon FSx stores alphabetic characters as lowercase
    # letters (a-z), regardless of how you specify them: as uppercase
    # letters, lowercase letters, or the corresponding letters in escape
    # codes.
    member name : ::String, "Name"

    # Describes the state of the DNS alias.
    #
    # - AVAILABLE - The DNS alias is associated with an Amazon FSx file
    #   system.
    # - CREATING - Amazon FSx is creating the DNS alias and associating it
    #   with the file system.
    # - CREATE_FAILED - Amazon FSx was unable to associate the DNS alias
    #   with the file system.
    # - DELETING - Amazon FSx is disassociating the DNS alias from the file
    #   system and deleting it.
    # - DELETE_FAILED - Amazon FSx was unable to disassociate the DNS alias
    #   from the file system.
    member lifecycle : (AWS::FSx::AliasLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::AliasLifecycle

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::AliasLifecycle, AliasLifecycle,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::AllowedSvmMode, AllowedSvmMode,
    {All, "ALL", ""},
    {None, "NONE", ""},
    {Specified, "SPECIFIED", ""},
  )

  # The request object specifying one or more DNS alias names to associate
  # with an Amazon FSx for Windows File Server file system.
  class AssociateFileSystemAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the file system with which you want to associate one or more
    # DNS aliases.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # An array of one or more DNS alias names to associate with the file
    # system. The alias name has to comply with the following formatting
    # requirements:
    #
    # - Formatted as a fully-qualified domain name (FQDN),
    #   *`hostname.domain`*, for example, `accounting.corp.example.com`.
    # - Can contain alphanumeric characters and the hyphen (-).
    # - Cannot start or end with a hyphen.
    # - Can start with a numeric.
    #
    # For DNS alias names, Amazon FSx stores alphabetic characters as
    # lowercase letters (a-z), regardless of how you specify them: as
    # uppercase letters, lowercase letters, or the corresponding letters in
    # escape codes.
    member aliases : ::Array(::String), "Aliases", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The system generated response showing the DNS aliases that Amazon FSx is
  # attempting to associate with the file system. Use the API operation to
  # monitor the status of the aliases Amazon FSx is associating with the
  # file system. It can take up to 2.5 minutes for the alias status to
  # change from `CREATING` to `AVAILABLE`.
  class AssociateFileSystemAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the DNS aliases that Amazon FSx is associating with the
    # file system.
    member aliases : ::Array(AWS::FSx::Alias), "Aliases"

    define_shape_methods
  end

  # Describes a data repository association's automatic export policy. The
  # `AutoExportPolicy` defines the types of updated objects on the file
  # system that will be automatically exported to the data repository. As
  # you create, modify, or delete files, Amazon FSx for Lustre automatically
  # exports the defined changes asynchronously once your application
  # finishes modifying the file.
  #
  # The `AutoExportPolicy` is only supported on Amazon FSx for Lustre file
  # systems with a data repository association.
  class AutoExportPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `AutoExportPolicy` can have the following event values:
    #
    # - `NEW` - New files and directories are automatically exported to the
    #   data repository as they are added to the file system.
    # - `CHANGED` - Changes to files and directories on the file system are
    #   automatically exported to the data repository.
    # - `DELETED` - Files and directories are automatically deleted on the
    #   data repository when they are deleted on the file system.
    #
    # You can define any combination of event types for your
    # `AutoExportPolicy`.
    member events : ::Array((AWS::FSx::EventType | ::String)), "Events", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::EventType)

    define_shape_methods
  end

  # Describes the data repository association's automatic import policy. The
  # AutoImportPolicy defines how Amazon FSx keeps your file metadata and
  # directory listings up to date by importing changes to your Amazon FSx
  # for Lustre file system as you modify objects in a linked S3 bucket.
  #
  # The `AutoImportPolicy` is only supported on Amazon FSx for Lustre file
  # systems with a data repository association.
  class AutoImportPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `AutoImportPolicy` can have the following event values:
    #
    # - `NEW` - Amazon FSx automatically imports metadata of files added to
    #   the linked S3 bucket that do not currently exist in the FSx file
    #   system.
    # - `CHANGED` - Amazon FSx automatically updates file metadata and
    #   invalidates existing file content on the file system as files change
    #   in the data repository.
    # - `DELETED` - Amazon FSx automatically deletes files on the file
    #   system as corresponding files are deleted in the data repository.
    #
    # You can define any combination of event types for your
    # `AutoImportPolicy`.
    member events : ::Array((AWS::FSx::EventType | ::String)), "Events", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::EventType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::AutoImportPolicyType, AutoImportPolicyType,
    {None, "NONE", ""},
    {New, "NEW", ""},
    {NewChanged, "NEW_CHANGED", ""},
    {NewChangedDeleted, "NEW_CHANGED_DELETED", ""},
  )

  # Sets the autocommit period of files in an FSx for ONTAP SnapLock volume,
  # which determines how long the files must remain unmodified before
  # they're automatically transitioned to the write once, read many (WORM)
  # state.
  #
  # For more information, see
  # [Autocommit](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-autocommit).
  class AutocommitPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines the type of time for the autocommit period of a file in an FSx
    # for ONTAP SnapLock volume. Setting this value to `NONE` disables
    # autocommit. The default value is `NONE`.
    member type_ : (AWS::FSx::AutocommitPeriodType | ::String), "Type", converter: AWS::FSx::Converters::AutocommitPeriodType, required: true

    # Defines the amount of time for the autocommit period of a file in an
    # FSx for ONTAP SnapLock volume. The following ranges are valid:
    #
    # - `Minutes`: 5 - 65,535
    # - `Hours`: 1 - 65,535
    # - `Days`: 1 - 3,650
    # - `Months`: 1 - 120
    # - `Years`: 1 - 10
    member value : ::Int32, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::AutocommitPeriodType, AutocommitPeriodType,
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
    {None, "NONE", ""},
  )

  # A backup of an Amazon FSx for Windows File Server, Amazon FSx for Lustre
  # file system, Amazon FSx for NetApp ONTAP volume, or Amazon FSx for
  # OpenZFS file system.
  class Backup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the backup.
    member backup_id : ::String, "BackupId", required: true

    # **Required.**
    # The lifecycle status of the backup.
    #
    # - `AVAILABLE` - The backup is fully available.
    # - `PENDING` - For user-initiated backups on Lustre file systems only;
    #   Amazon FSx hasn't started creating the backup.
    # - `CREATING` - Amazon FSx is creating the backup.
    # - `TRANSFERRING` - For user-initiated backups on Lustre file systems
    #   only; Amazon FSx is transferring the backup to Amazon S3.
    # - `COPYING` - Amazon FSx is copying the backup.
    # - `DELETED` - Amazon FSx deleted the backup and it's no longer
    #   available.
    # - `FAILED` - Amazon FSx couldn't finish the backup.
    member lifecycle : (AWS::FSx::BackupLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::BackupLifecycle, required: true

    # Details explaining any failures that occurred when creating a backup.
    member failure_details : AWS::FSx::BackupFailureDetails, "FailureDetails"

    # **Required.**
    # The type of the file-system backup.
    member type_ : (AWS::FSx::BackupType | ::String), "Type", converter: AWS::FSx::Converters::BackupType, required: true

    member progress_percent : ::Int32, "ProgressPercent"

    # **Required.**
    # The time when a particular backup was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the Key Management Service (KMS) key used to encrypt the
    # backup of the Amazon FSx file system's data at rest.
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon Resource Name (ARN) for the backup resource.
    member resource_arn : ::String, "ResourceARN"

    # The tags associated with a particular file system.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # **Required.**
    # The metadata of the file system associated with the backup. This
    # metadata is persisted even if the file system is deleted.
    member file_system : AWS::FSx::FileSystem, "FileSystem", required: true

    # The configuration of the self-managed Microsoft Active Directory
    # directory to which the Windows File Server instance is joined.
    member directory_information : AWS::FSx::ActiveDirectoryBackupAttributes, "DirectoryInformation"

    member owner_id : ::String, "OwnerId"

    member source_backup_id : ::String, "SourceBackupId"

    # The source Region of the backup. Specifies the Region from where this
    # backup is copied.
    member source_backup_region : ::String, "SourceBackupRegion"

    # Specifies the resource type that's backed up.
    member resource_type : (AWS::FSx::ResourceType | ::String), "ResourceType", converter: AWS::FSx::Converters::ResourceType

    member volume : AWS::FSx::Volume, "Volume"

    # The size of the backup in bytes. This represents the amount of data
    # that the file system would contain if you restore this backup.
    member size_in_bytes : ::Int64, "SizeInBytes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_id="
      @backup_id.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", file_system="
      io << "[REDACTED]"
      io << ", directory_information="
      @directory_information.inspect(io)
      io << ", owner_id="
      @owner_id.inspect(io)
      io << ", source_backup_id="
      @source_backup_id.inspect(io)
      io << ", source_backup_region="
      @source_backup_region.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", volume="
      io << "[REDACTED]"
      io << ", size_in_bytes="
      @size_in_bytes.inspect(io)
      io << ">"
    end
  end

  struct BackupBeingCopiedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member backup_id : ::String, "BackupId"

    define_shape_methods
  end

  # You can't delete a backup while it's being copied.
  class BackupBeingCopied < ServiceError
    json_error BackupBeingCopiedPayload, message: message, message_key: "Message"
  end

  # If backup creation fails, this structure contains the details of that
  # failure.
  class BackupFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the backup-creation failure.
    member message : ::String, "Message"

    define_shape_methods
  end

  struct BackupInProgressPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another backup is already under way. Wait for completion before
  # initiating additional backups of this file system.
  class BackupInProgress < ServiceError
    json_error BackupInProgressPayload, message: message, message_key: "Message"
  end

  # The lifecycle status of the backup.
  #
  # - `AVAILABLE` - The backup is fully available.
  # - `PENDING` - For user-initiated backups on Lustre file systems only;
  #   Amazon FSx hasn't started creating the backup.
  # - `CREATING` - Amazon FSx is creating the new user-initiated backup.
  # - `TRANSFERRING` - For user-initiated backups on Lustre file systems
  #   only; Amazon FSx is backing up the file system.
  # - `COPYING` - Amazon FSx is copying the backup.
  # - `DELETED` - Amazon FSx deleted the backup and it's no longer
  #   available.
  # - `FAILED` - Amazon FSx couldn't finish the backup.
  ::AWS::Core.define_aws_enum(::AWS::FSx::BackupLifecycle, BackupLifecycle,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Transferring, "TRANSFERRING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
    {Copying, "COPYING", ""},
  )

  struct BackupNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx backups were found based upon the supplied parameters.
  class BackupNotFound < ServiceError
    json_error BackupNotFoundPayload, message: message, message_key: "Message"
  end

  struct BackupRestoringPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The ID of a file system being restored from the backup.
    member file_system_id : ::String, "FileSystemId"

    define_shape_methods
  end

  # You can't delete a backup while it's being used to restore a file
  # system.
  class BackupRestoring < ServiceError
    json_error BackupRestoringPayload, message: message, message_key: "Message"
  end

  # The type of the backup.
  ::AWS::Core.define_aws_enum(::AWS::FSx::BackupType, BackupType,
    {Automatic, "AUTOMATIC", ""},
    {UserInitiated, "USER_INITIATED", ""},
    {AwsBackup, "AWS_BACKUP", ""},
  )

  struct BadRequestPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A generic error indicating a failure with a client request.
  class BadRequest < ServiceError
    json_error BadRequestPayload, message: message, message_key: "Message"
  end

  # Cancels a data repository task.
  class CancelDataRepositoryTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the data repository task to cancel.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class CancelDataRepositoryTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lifecycle status of the data repository task, as follows:
    #
    # - `PENDING` - Amazon FSx has not started the task.
    # - `EXECUTING` - Amazon FSx is processing the task.
    # - `FAILED` - Amazon FSx was not able to complete the task. For
    #   example, there may be files the task failed to process. The
    #   DataRepositoryTaskFailureDetails property provides more information
    #   about task failures.
    # - `SUCCEEDED` - FSx completed the task successfully.
    # - `CANCELED` - Amazon FSx canceled the task and it did not complete.
    # - `CANCELING` - FSx is in process of canceling the task.
    member lifecycle : (AWS::FSx::DataRepositoryTaskLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::DataRepositoryTaskLifecycle

    # The ID of the task being canceled.
    member task_id : ::String, "TaskId"

    define_shape_methods
  end

  # Describes the parent volume, and the snapshot if one was specified, that
  # an FSx for ONTAP volume clone was created from.
  class CloneConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the parent volume that the clone was created from.
    member parent_volume_id : ::String, "ParentVolumeId"

    # The ID of the snapshot of the parent volume that the clone was created
    # from, if you specified one when you created the clone.
    member snapshot_id : ::String, "SnapshotId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::CloneSplitAction, CloneSplitAction,
    {Start, "START", ""},
  )

  # Describes an Amazon FSx for NetApp ONTAP cluster peer relationship.
  class ClusterPeer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The system-generated, unique ID of the cluster peer.
    member cluster_peer_id : ::String, "ClusterPeerId"

    # The globally unique ID of the file system, assigned by Amazon FSx.
    member file_system_id : ::String, "FileSystemId"

    # The lifecycle status of the cluster peer can be one of the following:
    #
    # - `CREATED` – The cluster peer is fully available for use.
    # - `CREATING` – Amazon FSx is creating the cluster peer.
    # - `DELETING` – Amazon FSx is deleting the cluster peer.
    # - `FAILED` – Amazon FSx was unable to create the cluster peer.
    member lifecycle : (AWS::FSx::ClusterPeerLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::ClusterPeerLifecycle

    # The reason why the cluster peer lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The IP addresses of the intercluster logical interfaces (LIFs) on the
    # peer cluster.
    member peer_addresses : ::Array(::String), "PeerAddresses"

    # The name that the file system uses to identify the peer cluster.
    member peer_cluster_name : ::String, "PeerClusterName"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret containing the cluster peering passphrase.
    member passphrase_secret_arn : ::String, "PassphraseSecretArn"

    # Indicates which SVMs on the file system are preauthorized for SVM
    # peering with the peer cluster.
    member allowed_svm_mode : (AWS::FSx::AllowedSvmMode | ::String), "AllowedSvmMode", converter: AWS::FSx::Converters::AllowedSvmMode

    # The IDs of the SVMs on the file system that are preauthorized for SVM
    # peering with the peer cluster, if `AllowedSvmMode` is `SPECIFIED`.
    member allowed_svm_ids : ::Array(::String), "AllowedSvmIds"

    # The status of the connection to the peer cluster.
    member status : ::String, "Status"

    # The cluster peer's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    # The authentication status of the cluster peer relationship.
    member authentication_status : AWS::FSx::ClusterPeerAuthenticationStatus, "AuthenticationStatus"

    define_shape_methods
  end

  # Describes the authentication status of an Amazon FSx for NetApp ONTAP
  # cluster peer relationship.
  class ClusterPeerAuthenticationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication state of the cluster peer relationship.
    member state : ::String, "State"

    # The status of the authentication that the cluster peer relationship is
    # using.
    member in_use : ::String, "InUse"

    define_shape_methods
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP cluster peers.
  class ClusterPeerFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::ClusterPeerFilterName | ::String), "Name", converter: AWS::FSx::Converters::ClusterPeerFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::ClusterPeerFilterName, ClusterPeerFilterName,
    {FileSystemId, "file-system-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::ClusterPeerLifecycle, ClusterPeerLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct ClusterPeerNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx cluster peers were found based on the supplied parameters.
  class ClusterPeerNotFound < ServiceError
    json_error ClusterPeerNotFoundPayload, message: message, message_key: "Message"
  end

  # Provides a report detailing the data repository task results of the
  # files processed that match the criteria specified in the report `Scope`
  # parameter. FSx delivers the report to the file system's linked data
  # repository in Amazon S3, using the path specified in the report `Path`
  # parameter. You can specify whether or not a report gets generated for a
  # task using the `Enabled` parameter.
  class CompletionReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Set `Enabled` to `True` to generate a `CompletionReport` when the task
    # completes. If set to `true`, then you need to provide a report
    # `Scope`, `Path`, and `Format`. Set `Enabled` to `False` if you do not
    # want a `CompletionReport` generated when the task completes.
    member enabled : ::Bool, "Enabled", required: true

    # Required if `Enabled` is set to `true`. Specifies the location of the
    # report on the file system's linked S3 data repository. An absolute
    # path that defines where the completion report will be stored in the
    # destination location. The `Path` you provide must be within the Amazon
    # S3 location that the file system is linked to. That location depends
    # on how the file system is configured:
    #
    # - The `DataRepositoryPath` of one of the associations, if the file
    #   system has data repository associations
    # - The `ExportPath`, if the file system was created with an
    #   `ImportPath` and an `ExportPath`
    #
    # For example, if an association links to
    # `s3://amzn-s3-demo-bucket/myPrefix`, then
    # `s3://amzn-s3-demo-bucket/myPrefix/reports` is valid. The path
    # `s3://amzn-s3-demo-bucket/reports` is not.
    #
    # The report provides the following information for each file in the
    # report: FilePath, FileStatus, and ErrorCode.
    member path : ::String, "Path"

    # Required if `Enabled` is set to `true`. Specifies the format of the
    # `CompletionReport`. `REPORT_CSV_20191124` is the only format currently
    # supported. When `Format` is set to `REPORT_CSV_20191124`, the
    # `CompletionReport` is provided in CSV format, and is delivered to
    # `{path}/task-{id}/failures.csv`.
    member format : (AWS::FSx::ReportFormat | ::String), "Format", converter: AWS::FSx::Converters::ReportFormat

    # Required if `Enabled` is set to `true`. Specifies the scope of the
    # `CompletionReport`; `FAILED_FILES_ONLY` is the only scope currently
    # supported. When `Scope` is set to `FAILED_FILES_ONLY`, the
    # `CompletionReport` only contains information about files that the data
    # repository task failed to process.
    member scope : (AWS::FSx::ReportScope | ::String), "Scope", converter: AWS::FSx::Converters::ReportScope

    define_shape_methods
  end

  class CopyBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the source backup. Specifies the ID of the backup that's
    # being copied.
    member source_backup_id : ::String, "SourceBackupId", required: true

    # The source Amazon Web Services Region of the backup. Specifies the
    # Amazon Web Services Region from which the backup is being copied. The
    # source and destination Regions must be in the same Amazon Web Services
    # partition. If you don't specify a Region, `SourceRegion` defaults to
    # the Region where the request is sent from (in-Region copy).
    member source_region : ::String, "SourceRegion"

    member kms_key_id : ::String, "KmsKeyId"

    # A Boolean flag indicating whether tags from the source backup should
    # be copied to the backup copy. This value defaults to `false`.
    #
    # If you set `CopyTags` to `true` and the source backup has existing
    # tags, you can use the `Tags` parameter to create new tags, provided
    # that the sum of the source backup tags and the new tags doesn't exceed
    # 50. Both sets of tags are merged. If there are tag conflicts (for
    # example, two tags with the same key but different values), the tags
    # created with the `Tags` parameter take precedence.
    member copy_tags : ::Bool, "CopyTags"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CopyBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member backup : AWS::FSx::Backup, "Backup"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CopySnapshotAndUpdateVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the ID of the volume that you are copying the snapshot to.
    member volume_id : ::String, "VolumeId", required: true

    # **Required.**
    member source_snapshot_arn : ::String, "SourceSnapshotARN", required: true

    # Specifies the strategy to use when copying data from a snapshot to the
    # volume.
    #
    # - `FULL_COPY` - Copies all data from the snapshot to the volume.
    # - `INCREMENTAL_COPY` - Copies only the snapshot data that's changed
    #   since the previous replication.
    #
    # **Note:**
    #
    # `CLONE` isn't a valid copy strategy option for the
    # `CopySnapshotAndUpdateVolume` operation.
    member copy_strategy : (AWS::FSx::OpenZFSCopyStrategy | ::String), "CopyStrategy", converter: AWS::FSx::Converters::OpenZFSCopyStrategy

    # Confirms that you want to delete data on the destination volume that
    # wasn’t there during the previous snapshot replication.
    #
    # Your replication will fail if you don’t include an option for a
    # specific type of data and that data is on your destination. For
    # example, if you don’t include `DELETE_INTERMEDIATE_SNAPSHOTS` and
    # there are intermediate snapshots on the destination, you can’t copy
    # the snapshot.
    #
    # - `DELETE_INTERMEDIATE_SNAPSHOTS` - Deletes snapshots on the
    #   destination volume that aren’t on the source volume.
    # - `DELETE_CLONED_VOLUMES` - Deletes snapshot clones on the destination
    #   volume that aren't on the source volume.
    # - `DELETE_INTERMEDIATE_DATA` - Overwrites snapshots on the destination
    #   volume that don’t match the source snapshot that you’re copying.
    member options : ::Array((AWS::FSx::UpdateOpenZFSVolumeOption | ::String)), "Options", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::UpdateOpenZFSVolumeOption)

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CopySnapshotAndUpdateVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the volume that you copied the snapshot to.
    member volume_id : ::String, "VolumeId"

    # The lifecycle state of the destination volume.
    member lifecycle : (AWS::FSx::VolumeLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::VolumeLifecycle

    # A list of administrative actions for the file system that are in
    # process or waiting to be processed. Administrative actions describe
    # changes to the Amazon FSx system.
    member administrative_actions : ::Array(AWS::FSx::AdministrativeAction), "AdministrativeActions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume_id="
      @volume_id.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", administrative_actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Used to specify the configuration options for an FSx for ONTAP volume's
  # storage aggregate or aggregates.
  class CreateAggregateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Used to specify the names of aggregates on which the volume will be
    # created.
    member aggregates : ::Array(::String), "Aggregates"

    # Used to explicitly set the number of constituents within the FlexGroup
    # per storage aggregate. This field is optional when creating a
    # FlexGroup volume. If unspecified, the default value will be 8. This
    # field cannot be provided when creating a FlexVol volume.
    member constituents_per_aggregate : ::Int32, "ConstituentsPerAggregate"

    define_shape_methods
  end

  # Specifies the FSx for ONTAP volume that the S3 access point will be
  # attached to, and the file system user identity.
  class CreateAndAttachS3AccessPointOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the FSx for ONTAP volume to which you want the S3 access
    # point attached.
    member volume_id : ::String, "VolumeId", required: true

    # **Required.**
    # Specifies the file system user identity to use for authorizing file
    # read and write requests that are made using this S3 access point.
    member file_system_identity : AWS::FSx::OntapFileSystemIdentity, "FileSystemIdentity", required: true

    define_shape_methods
  end

  # Specifies the FSx for OpenZFS volume that the S3 access point will be
  # attached to, and the file system user identity.
  class CreateAndAttachS3AccessPointOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the FSx for OpenZFS volume to which you want the S3 access
    # point attached.
    member volume_id : ::String, "VolumeId", required: true

    # **Required.**
    # Specifies the file system user identity to use for authorizing file
    # read and write requests that are made using this S3 access point.
    member file_system_identity : AWS::FSx::OpenZFSFileSystemIdentity, "FileSystemIdentity", required: true

    define_shape_methods
  end

  class CreateAndAttachS3AccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The name you want to assign to this S3 access point.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of S3 access point you want to create. Valid values are
    # `OPENZFS` and `ONTAP`.
    member type_ : (AWS::FSx::S3AccessPointAttachmentType | ::String), "Type", converter: AWS::FSx::Converters::S3AccessPointAttachmentType, required: true

    # Specifies the configuration to use when creating and attaching an S3
    # access point to an FSx for OpenZFS volume.
    member open_zfs_configuration : AWS::FSx::CreateAndAttachS3AccessPointOpenZFSConfiguration, "OpenZFSConfiguration"

    member ontap_configuration : AWS::FSx::CreateAndAttachS3AccessPointOntapConfiguration, "OntapConfiguration"

    # Specifies the virtual private cloud (VPC) configuration if you're
    # creating an access point that is restricted to a VPC. For more
    # information, see [Creating access points restricted to a virtual
    # private
    # cloud](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/access-points-vpc.html).
    member s3_access_point : AWS::FSx::CreateAndAttachS3AccessPointS3Configuration, "S3AccessPoint"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAndAttachS3AccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration of the S3 access point created.
    member s3_access_point_attachment : AWS::FSx::S3AccessPointAttachment, "S3AccessPointAttachment"

    define_shape_methods
  end

  # Used to create an S3 access point that accepts requests only from a
  # virtual private cloud (VPC) to restrict data access to a private
  # network.
  class CreateAndAttachS3AccessPointS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If included, Amazon S3 restricts access to this S3 access point to
    # requests made from the specified virtual private cloud (VPC).
    member vpc_configuration : AWS::FSx::S3AccessPointVpcConfiguration, "VpcConfiguration"

    # Specifies an access policy to associate with the S3 access point
    # configuration. For more information, see [Configuring IAM policies for
    # using access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-policies.html)
    # in the Amazon Simple Storage Service User Guide.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # The request object for the `CreateBackup` operation.
  class CreateBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the file system to back up.
    member file_system_id : ::String, "FileSystemId"

    # (Optional) A string of up to 63 ASCII characters that Amazon FSx uses
    # to ensure idempotent creation. This string is automatically filled on
    # your behalf when you use the Command Line Interface (CLI) or an Amazon
    # Web Services SDK.
    member client_request_token : ::String, "ClientRequestToken"

    # (Optional) The tags to apply to the backup at backup creation. The key
    # value of the `Name` tag appears in the console as the backup name. If
    # you have set `CopyTagsToBackups` to `true`, and you specify one or
    # more tags using the `CreateBackup` operation, no existing file system
    # tags are copied from the file system to the backup.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # (Optional) The ID of the FSx for ONTAP volume to back up.
    member volume_id : ::String, "VolumeId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response object for the `CreateBackup` operation.
  class CreateBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the backup.
    member backup : AWS::FSx::Backup, "Backup"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the parent volume, and optionally the snapshot, that an FSx
  # for ONTAP volume clone is created from.
  class CreateCloneConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the volume to clone.
    member parent_volume_id : ::String, "ParentVolumeId", required: true

    # Specifies the ID of a snapshot of the parent volume to create the
    # clone from. The snapshot's lifecycle state must be `AVAILABLE`. If you
    # don't specify a snapshot, ONTAP creates a new snapshot of the parent
    # volume and creates the clone from it.
    member snapshot_id : ::String, "SnapshotId"

    define_shape_methods
  end

  class CreateClusterPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the ID of the Amazon FSx for NetApp ONTAP file system on
    # which to create the cluster peer relationship.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # Specifies the IP addresses of the intercluster logical interfaces
    # (LIFs) on the peer cluster.
    member peer_addresses : ::Array(::String), "PeerAddresses", required: true

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the Amazon Web Services
    # Secrets Manager secret containing the cluster peering passphrase.
    # Store the passphrase as a plaintext secret value, not as a key-value
    # pair. The secret must be in the same Amazon Web Services Region as the
    # file system. You must use the same passphrase when you create the
    # cluster peer relationship on the peer cluster.
    member passphrase_secret_arn : ::String, "PassphraseSecretArn", required: true

    # Specifies the name that the file system uses to identify the peer
    # cluster.
    member peer_cluster_name : ::String, "PeerClusterName"

    # **Required.**
    # Specifies which SVMs on the file system are preauthorized for SVM
    # peering with the peer cluster.
    #
    # - `ALL` – All SVMs on the file system are preauthorized. You can't
    #   specify `AllowedSvmIds` along with this property.
    # - `NONE` – No SVMs on the file system are preauthorized. You can't
    #   specify `AllowedSvmIds` along with this property.
    # - `SPECIFIED` – Only the SVMs in `AllowedSvmIds` are preauthorized.
    #   You must specify `AllowedSvmIds` along with this property.
    member allowed_svm_mode : (AWS::FSx::AllowedSvmMode | ::String), "AllowedSvmMode", converter: AWS::FSx::Converters::AllowedSvmMode, required: true

    # Specifies the IDs of the SVMs on the file system that are
    # preauthorized for SVM peering with the peer cluster. You can specify
    # `AllowedSvmIds` only when `AllowedSvmMode` is `SPECIFIED`.
    member allowed_svm_ids : ::Array(::String), "AllowedSvmIds"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateClusterPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the cluster peer.
    member cluster_peer : AWS::FSx::ClusterPeer, "ClusterPeer"

    define_shape_methods
  end

  class CreateDataRepositoryAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member file_system_id : ::String, "FileSystemId", required: true

    # A path on the file system that points to a high-level directory (such
    # as `/ns1/`) or subdirectory (such as `/ns1/subdir/`) that will be
    # mapped 1-1 with `DataRepositoryPath`. The leading forward slash in the
    # name is required. Two data repository associations cannot have
    # overlapping file system paths. For example, if a data repository is
    # associated with file system path `/ns1/`, then you cannot link another
    # data repository with file system path `/ns1/ns2`.
    #
    # You must specify this path when you create a data repository
    # association. There is no default value; a request that omits it fails
    # with a `BadRequest` error.
    #
    # This path specifies where in your file system files will be exported
    # from or imported to. This file system directory can be linked to only
    # one Amazon S3 bucket, and no other S3 bucket can be linked to the
    # directory.
    #
    # **Note:**
    #
    # If you specify only a forward slash (`/`) as the file system path, you
    # can link only one data repository to the file system. You can only
    # specify "/" as the file system path for the first data repository
    # associated with a file system.
    member file_system_path : ::String, "FileSystemPath"

    # **Required.**
    # The path to the Amazon S3 data repository that will be linked to the
    # file system. The path can be an S3 bucket or prefix in the format
    # `s3://bucket-name/prefix/` (where `prefix` is optional). This path
    # specifies where in the S3 data repository files will be imported from
    # or exported to.
    member data_repository_path : ::String, "DataRepositoryPath", required: true

    # Set to `true` to run an import data repository task to import metadata
    # from the data repository to the file system after the data repository
    # association is created. Default is `false`.
    member batch_import_meta_data_on_create : ::Bool, "BatchImportMetaDataOnCreate"

    # For files imported from a data repository, this value determines the
    # stripe count and maximum amount of data per file (in MiB) stored on a
    # single physical disk. The maximum number of disks that a single file
    # can be striped across is limited by the total number of disks that
    # make up the file system.
    #
    # The default chunk size is 1,024 MiB (1 GiB) and can go as high as
    # 512,000 MiB (500 GiB). Amazon S3 objects have a maximum size of 5 TB.
    member imported_file_chunk_size : ::Int32, "ImportedFileChunkSize"

    # The configuration for an Amazon S3 data repository linked to an Amazon
    # FSx Lustre file system with a data repository association. The
    # configuration defines which file events (new, changed, or deleted
    # files or directories) are automatically imported from the linked data
    # repository to the file system or automatically exported from the file
    # system to the data repository.
    member s3 : AWS::FSx::S3DataRepositoryConfiguration, "S3"

    member client_request_token : ::String, "ClientRequestToken"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataRepositoryAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object returned after the data repository association is
    # created.
    member association : AWS::FSx::DataRepositoryAssociation, "Association"

    define_shape_methods
  end

  class CreateDataRepositoryTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of data repository task to create.
    #
    # - `EXPORT_TO_REPOSITORY` tasks export from your Amazon FSx for Lustre
    #   file system to a linked data repository.
    # - `IMPORT_METADATA_FROM_REPOSITORY` tasks import metadata changes from
    #   a linked S3 bucket to your Amazon FSx for Lustre file system.
    # - `RELEASE_DATA_FROM_FILESYSTEM` tasks release files in your Amazon
    #   FSx for Lustre file system that have been exported to a linked S3
    #   bucket and that meet your specified release criteria.
    # - `AUTO_RELEASE_DATA` tasks automatically release files from an Amazon
    #   File Cache resource.
    member type_ : (AWS::FSx::DataRepositoryTaskType | ::String), "Type", converter: AWS::FSx::Converters::DataRepositoryTaskType, required: true

    # A list of paths for the data repository task to use when the task is
    # processed. If a path that you provide isn't valid, the task fails. If
    # you don't provide paths, the default behavior is to export all files
    # to S3 (for export tasks), import all files from S3 (for import tasks),
    # or release all exported files that meet the last accessed time
    # criteria (for release tasks).
    #
    # - For export tasks, the list contains paths on the FSx for Lustre file
    #   system from which the files are exported to the Amazon S3 bucket.
    #   The default path is the file system root directory. The paths you
    #   provide need to be relative to the mount point of the file system.
    #   If the mount point is `/mnt/fsx` and `/mnt/fsx/path1` is a directory
    #   or file on the file system you want to export, then the path to
    #   provide is `path1`.
    # - For import tasks, the list contains paths in the Amazon S3 bucket
    #   from which POSIX metadata changes are imported to the FSx for Lustre
    #   file system. The path can be an S3 bucket or prefix in the format
    #   `s3://bucket-name/prefix` (where `prefix` is optional).
    # - For release tasks, the list contains directory or file paths on the
    #   FSx for Lustre file system from which to release exported files. If
    #   a directory is specified, files within the directory are released.
    #   If a file path is specified, only that file is released. To release
    #   all exported files in the file system, specify a forward slash (/)
    #   as the path. A file must also meet the last accessed time criteria
    #   specified in for the file to be released.
    member paths : ::Array(::String), "Paths"

    # **Required.**
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # Defines whether or not Amazon FSx provides a CompletionReport once the
    # task has completed. A CompletionReport provides a detailed report on
    # the files that Amazon FSx processed that meet the criteria specified
    # by the `Scope` parameter. For more information, see [Working with Task
    # Completion
    # Reports](https://docs.aws.amazon.com/fsx/latest/LustreGuide/task-completion-report.html).
    member report : AWS::FSx::CompletionReport, "Report", required: true

    member client_request_token : ::String, "ClientRequestToken"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # Specifies the amount of data to release, in GiB, by an Amazon File
    # Cache `AUTO_RELEASE_DATA` task that automatically releases files from
    # the cache.
    member capacity_to_release : ::Int64, "CapacityToRelease"

    # The configuration that specifies the last accessed time criteria for
    # files that will be released from an Amazon FSx for Lustre file system.
    member release_configuration : AWS::FSx::ReleaseConfiguration, "ReleaseConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataRepositoryTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the data repository task that you just created.
    member data_repository_task : AWS::FSx::DataRepositoryTask, "DataRepositoryTask"

    define_shape_methods
  end

  # The Amazon File Cache configuration for the cache that you are creating.
  class CreateFileCacheLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provisions the amount of read and write throughput for each 1 tebibyte
    # (TiB) of cache storage capacity, in MB/s/TiB. The only supported value
    # is `1000`.
    member per_unit_storage_throughput : ::Int32, "PerUnitStorageThroughput", required: true

    # **Required.**
    # Specifies the cache deployment type, which must be `CACHE_1`.
    member deployment_type : (AWS::FSx::FileCacheLustreDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::FileCacheLustreDeploymentType, required: true

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # **Required.**
    # The configuration for a Lustre MDT (Metadata Target) storage volume.
    member metadata_configuration : AWS::FSx::FileCacheLustreMetadataConfiguration, "MetadataConfiguration", required: true

    define_shape_methods
  end

  class CreateFileCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An idempotency token for resource creation, in a string of up to 63
    # ASCII characters. This token is automatically filled on your behalf
    # when you use the Command Line Interface (CLI) or an Amazon Web
    # Services SDK.
    #
    # By using the idempotent operation, you can retry a `CreateFileCache`
    # operation without the risk of creating an extra cache. This approach
    # can be useful when an initial call fails in a way that makes it
    # unclear whether a cache was created. Examples are if a transport level
    # timeout occurred, or your connection was reset. If you use the same
    # client request token and the initial call created a cache, the client
    # receives success as long as the parameters are the same.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The type of cache that you're creating, which must be `LUSTRE`.
    member file_cache_type : (AWS::FSx::FileCacheType | ::String), "FileCacheType", converter: AWS::FSx::Converters::FileCacheType, required: true

    # **Required.**
    # Sets the Lustre version for the cache that you're creating, which must
    # be `2.12`.
    member file_cache_type_version : ::String, "FileCacheTypeVersion", required: true

    # **Required.**
    # The storage capacity of the cache in gibibytes (GiB). Valid values are
    # 1200 GiB, 2400 GiB, and increments of 2400 GiB.
    member storage_capacity : ::Int32, "StorageCapacity", required: true

    # **Required.**
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # A list of IDs specifying the security groups to apply to all network
    # interfaces created for Amazon File Cache access. This list isn't
    # returned in later requests to describe the cache.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # A boolean flag indicating whether tags for the cache should be copied
    # to data repository associations. This value defaults to false.
    member copy_tags_to_data_repository_associations : ::Bool, "CopyTagsToDataRepositoryAssociations"

    # Specifies the ID of the Key Management Service (KMS) key to use for
    # encrypting data on an Amazon File Cache. If a `KmsKeyId` isn't
    # specified, the Amazon FSx-managed KMS key for your account is used.
    # For more information, see
    # [Encrypt](https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html)
    # in the *Key Management Service API Reference*.
    member kms_key_id : ::String, "KmsKeyId"

    # The configuration for the Amazon File Cache resource being created.
    member lustre_configuration : AWS::FSx::CreateFileCacheLustreConfiguration, "LustreConfiguration"

    # A list of up to 8 configurations for data repository associations
    # (DRAs) to be created during the cache creation. The DRAs link the
    # cache to either an Amazon S3 data repository or a Network File System
    # (NFS) data repository that supports the NFSv3 protocol.
    #
    # The DRA configurations must meet the following requirements:
    #
    # - All configurations on the list must be of the same data repository
    #   type, either all S3 or all NFS. A cache can't link to different data
    #   repository types at the same time.
    # - An NFS DRA must link to an NFS file system that supports the NFSv3
    #   protocol.
    #
    # DRA automatic import and automatic export is not supported.
    member data_repository_associations : ::Array(AWS::FSx::FileCacheDataRepositoryAssociation), "DataRepositoryAssociations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFileCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the cache that was created.
    member file_cache : AWS::FSx::FileCacheCreating, "FileCache"

    define_shape_methods
  end

  # The request object for the `CreateFileSystemFromBackup` operation.
  class CreateFileSystemFromBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member backup_id : ::String, "BackupId", required: true

    # A string of up to 63 ASCII characters that Amazon FSx uses to ensure
    # idempotent creation. This string is automatically filled on your
    # behalf when you use the Command Line Interface (CLI) or an Amazon Web
    # Services SDK.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the IDs of the subnets that the file system will be
    # accessible from. For Windows `MULTI_AZ_1` file system deployment
    # types, provide exactly two subnet IDs, one for the preferred file
    # server and one for the standby file server. You specify one of these
    # subnets as the preferred subnet using the `WindowsConfiguration >
    # PreferredSubnetID` property.
    #
    # Windows `SINGLE_AZ_1` and `SINGLE_AZ_2` file system deployment types,
    # Lustre file systems, and OpenZFS file systems provide exactly one
    # subnet ID. The file server is launched in that subnet's Availability
    # Zone.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # A list of IDs for the security groups that apply to the specified
    # network interfaces created for file system access. These security
    # groups apply to all network interfaces. This value isn't returned in
    # later `DescribeFileSystem` requests.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The tags to be applied to the file system at file system creation. The
    # key value of the `Name` tag appears in the console as the file system
    # name.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The configuration for this Microsoft Windows file system.
    member windows_configuration : AWS::FSx::CreateFileSystemWindowsConfiguration, "WindowsConfiguration"

    member lustre_configuration : AWS::FSx::CreateFileSystemLustreConfiguration, "LustreConfiguration"

    # Sets the storage type for the Windows, OpenZFS, or Lustre file system
    # that you're creating from a backup. Valid values are `SSD`, `HDD`, and
    # `INTELLIGENT_TIERING`.
    #
    # - Set to `SSD` to use solid state drive storage. SSD is supported on
    #   all Windows and OpenZFS deployment types.
    # - Set to `HDD` to use hard disk drive storage. HDD is supported on
    #   `SINGLE_AZ_2` and `MULTI_AZ_1` FSx for Windows File Server file
    #   system deployment types.
    # - Set to `INTELLIGENT_TIERING` to use fully elastic,
    #   intelligently-tiered storage. Intelligent-Tiering is only available
    #   for OpenZFS file systems with the Multi-AZ deployment type and for
    #   Lustre file systems with the Persistent_2 deployment type.
    #
    # The default value is `SSD`.
    #
    # **Note:**
    #
    # HDD and SSD storage types have different minimum storage capacity
    # requirements. A restored file system's storage capacity is tied to the
    # file system that was backed up. You can create a file system that uses
    # HDD storage from a backup of a file system that used SSD storage if
    # the original SSD file system had a storage capacity of at least 2000
    # GiB.
    member storage_type : (AWS::FSx::StorageType | ::String), "StorageType", converter: AWS::FSx::Converters::StorageType

    member kms_key_id : ::String, "KmsKeyId"

    # Sets the version for the Amazon FSx for Lustre file system that you're
    # creating from a backup. Valid values are `2.10`, `2.12`, and `2.15`.
    #
    # You can enter a Lustre version that is newer than the backup's
    # `FileSystemTypeVersion` setting. If you don't enter a newer Lustre
    # version, it defaults to the backup's setting.
    member file_system_type_version : ::String, "FileSystemTypeVersion"

    # The OpenZFS configuration for the file system that's being created.
    member open_zfs_configuration : AWS::FSx::CreateFileSystemOpenZFSConfiguration, "OpenZFSConfiguration"

    # Sets the storage capacity of the OpenZFS file system that you're
    # creating from a backup, in gibibytes (GiB). Valid values are from 64
    # GiB up to 524,288 GiB (512 TiB). However, the value that you specify
    # must be equal to or greater than the backup's storage capacity value.
    # If you don't use the `StorageCapacity` parameter, the default is the
    # backup's `StorageCapacity` value.
    #
    # If used to create a file system other than OpenZFS, you must provide a
    # value that matches the backup's `StorageCapacity` value. If you
    # provide any other value, Amazon FSx responds with an HTTP status code
    # 400 Bad Request.
    member storage_capacity : ::Int32, "StorageCapacity"

    # Sets the network type for the Amazon FSx for OpenZFS file system that
    # you're creating from a backup.
    member network_type : (AWS::FSx::NetworkType | ::String), "NetworkType", converter: AWS::FSx::Converters::NetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_id="
      @backup_id.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", windows_configuration="
      io << "[REDACTED]"
      io << ", lustre_configuration="
      @lustre_configuration.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", file_system_type_version="
      @file_system_type_version.inspect(io)
      io << ", open_zfs_configuration="
      @open_zfs_configuration.inspect(io)
      io << ", storage_capacity="
      @storage_capacity.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # The response object for the `CreateFileSystemFromBackup` operation.
  class CreateFileSystemFromBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the file system.
    member file_system : AWS::FSx::FileSystem, "FileSystem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Lustre configuration for the file system being created.
  #
  # **Note:**
  #
  # The following parameters are not supported for file systems with a data
  # repository association created with .
  #
  # - `AutoImportPolicy`
  # - `ExportPath`
  # - `ImportedFileChunkSize`
  # - `ImportPath`
  class CreateFileSystemLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) The preferred start time to perform weekly maintenance,
    # formatted d:HH:MM in the UTC time zone, where d is the weekday number,
    # from 1 through 7, beginning with Monday and ending with Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # (Optional) The path to the Amazon S3 bucket (including the optional
    # prefix) that you're using as the data repository for your Amazon FSx
    # for Lustre file system. The root of your FSx for Lustre file system
    # will be mapped to the root of the Amazon S3 bucket you select. An
    # example is `s3://import-bucket/optional-prefix`. If you specify a
    # prefix after the Amazon S3 bucket name, only object keys with that
    # prefix are loaded into the file system.
    #
    # **Note:**
    #
    # This parameter is not supported for file systems with a data
    # repository association.
    member import_path : ::String, "ImportPath"

    # (Optional) Specifies the path in the Amazon S3 bucket where the root
    # of your Amazon FSx file system is exported. The path must use the same
    # Amazon S3 bucket as specified in ImportPath. You can provide an
    # optional prefix to which new and changed data is to be exported from
    # your Amazon FSx for Lustre file system. If an `ExportPath` value is
    # not provided, Amazon FSx sets a default export path,
    # `s3://import-bucket/FSxLustre[creation-timestamp]`. The timestamp is
    # in UTC format, for example
    # `s3://import-bucket/FSxLustre20181105T222312Z`.
    #
    # The Amazon S3 export bucket must be the same as the import bucket
    # specified by `ImportPath`. If you specify only a bucket name, such as
    # `s3://import-bucket`, you get a 1:1 mapping of file system objects to
    # S3 bucket objects. This mapping means that the input data in S3 is
    # overwritten on export. If you provide a custom prefix in the export
    # path, such as `s3://import-bucket/[custom-optional-prefix]`, Amazon
    # FSx exports the contents of your file system to that export prefix in
    # the Amazon S3 bucket.
    #
    # **Note:**
    #
    # This parameter is not supported for file systems with a data
    # repository association.
    member export_path : ::String, "ExportPath"

    # (Optional) For files imported from a data repository, this value
    # determines the stripe count and maximum amount of data per file (in
    # MiB) stored on a single physical disk. The maximum number of disks
    # that a single file can be striped across is limited by the total
    # number of disks that make up the file system.
    #
    # The default chunk size is 1,024 MiB (1 GiB) and can go as high as
    # 512,000 MiB (500 GiB). Amazon S3 objects have a maximum size of 5 TB.
    #
    # **Note:**
    #
    # This parameter is not supported for file systems with a data
    # repository association.
    member imported_file_chunk_size : ::Int32, "ImportedFileChunkSize"

    # (Optional) Choose `SCRATCH_1` and `SCRATCH_2` deployment types when
    # you need temporary storage and shorter-term processing of data. The
    # `SCRATCH_2` deployment type provides in-transit encryption of data and
    # higher burst throughput capacity than `SCRATCH_1`.
    #
    # Choose `PERSISTENT_1` for longer-term storage and for
    # throughput-focused workloads that aren’t latency-sensitive.
    # `PERSISTENT_1` supports encryption of data in transit, and is
    # available in all Amazon Web Services Regions in which FSx for Lustre
    # is available.
    #
    # Choose `PERSISTENT_2` for longer-term storage and for
    # latency-sensitive workloads that require the highest levels of
    # IOPS/throughput. `PERSISTENT_2` supports the SSD and
    # Intelligent-Tiering storage classes. You can optionally specify a
    # metadata configuration mode for `PERSISTENT_2` which supports
    # increasing metadata performance. `PERSISTENT_2` is available in a
    # limited number of Amazon Web Services Regions. For more information,
    # and an up-to-date list of Amazon Web Services Regions in which
    # `PERSISTENT_2` is available, see [Deployment and storage class options
    # for FSx for Lustre file
    # systems](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html)
    # in the *Amazon FSx for Lustre User Guide*.
    #
    # **Note:**
    #
    # If you choose `PERSISTENT_2`, and you set `FileSystemTypeVersion` to
    # `2.10`, the `CreateFileSystem` operation fails.
    #
    # Encryption of data in transit is automatically turned on when you
    # access `SCRATCH_2`, `PERSISTENT_1`, and `PERSISTENT_2` file systems
    # from Amazon EC2 instances that support automatic encryption in the
    # Amazon Web Services Regions where they are available. For more
    # information about encryption in transit for FSx for Lustre file
    # systems, see [Encrypting data in
    # transit](https://docs.aws.amazon.com/fsx/latest/LustreGuide/encryption-in-transit-fsxl.html)
    # in the *Amazon FSx for Lustre User Guide*.
    #
    # (Default = `SCRATCH_1`)
    member deployment_type : (AWS::FSx::LustreDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::LustreDeploymentType

    # (Optional) When you create your file system, your existing S3 objects
    # appear as file and directory listings. Use this parameter to choose
    # how Amazon FSx keeps your file and directory listings up to date as
    # you add or modify objects in your linked S3 bucket. `AutoImportPolicy`
    # can have the following values:
    #
    # - `NONE` - (Default) AutoImport is off. Amazon FSx only updates file
    #   and directory listings from the linked S3 bucket when the file
    #   system is created. FSx does not update file and directory listings
    #   for any new or changed objects after choosing this option.
    # - `NEW` - AutoImport is on. Amazon FSx automatically imports directory
    #   listings of any new objects added to the linked S3 bucket that do
    #   not currently exist in the FSx file system.
    # - `NEW_CHANGED` - AutoImport is on. Amazon FSx automatically imports
    #   file and directory listings of any new objects added to the S3
    #   bucket and any existing objects that are changed in the S3 bucket
    #   after you choose this option.
    # - `NEW_CHANGED_DELETED` - AutoImport is on. Amazon FSx automatically
    #   imports file and directory listings of any new objects added to the
    #   S3 bucket, any existing objects that are changed in the S3 bucket,
    #   and any objects that were deleted in the S3 bucket.
    #
    # For more information, see [Automatically import updates from your S3
    # bucket](https://docs.aws.amazon.com/fsx/latest/LustreGuide/older-deployment-types.html#legacy-auto-import-from-s3).
    #
    # **Note:**
    #
    # This parameter is not supported for file systems with a data
    # repository association.
    member auto_import_policy : (AWS::FSx::AutoImportPolicyType | ::String), "AutoImportPolicy", converter: AWS::FSx::Converters::AutoImportPolicyType

    # Required with `PERSISTENT_1` and `PERSISTENT_2` deployment types using
    # an SSD or HDD storage class, provisions the amount of read and write
    # throughput for each 1 tebibyte (TiB) of file system storage capacity,
    # in MB/s/TiB. File system throughput capacity is calculated by
    # multiplying ﬁle system storage capacity (TiB) by the
    # `PerUnitStorageThroughput` (MB/s/TiB). For a 2.4-TiB ﬁle system,
    # provisioning 50 MB/s/TiB of `PerUnitStorageThroughput` yields 120 MB/s
    # of ﬁle system throughput. You pay for the amount of throughput that
    # you provision.
    #
    # Valid values:
    #
    # - For `PERSISTENT_1` SSD storage: 50, 100, 200 MB/s/TiB.
    # - For `PERSISTENT_1` HDD storage: 12, 40 MB/s/TiB.
    # - For `PERSISTENT_2` SSD storage: 125, 250, 500, 1000 MB/s/TiB.
    member per_unit_storage_throughput : ::Int32, "PerUnitStorageThroughput"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups. You can retain automatic backups
    # for a maximum of 90 days. The default is `0`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # (Optional) Not available for use with file systems that are linked to
    # a data repository. A boolean flag indicating whether tags for the file
    # system should be copied to backups. The default value is false. If
    # `CopyTagsToBackups` is set to true, all file system tags are copied to
    # all automatic and user-initiated backups when the user doesn't specify
    # any backup-specific tags. If `CopyTagsToBackups` is set to true and
    # you specify one or more backup tags, only the specified tags are
    # copied to backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the file system,
    # regardless of this value.
    #
    # (Default = `false`)
    #
    # For more information, see [Working with
    # backups](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-backups-fsx.html)
    # in the *Amazon FSx for Lustre User Guide*.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # The type of drive cache used by `PERSISTENT_1` file systems that are
    # provisioned with HDD storage devices. This parameter is required when
    # storage type is HDD. Set this property to `READ` to improve the
    # performance for frequently accessed files by caching up to 20% of the
    # total storage capacity of the file system.
    #
    # This parameter is required when `StorageType` is set to `HDD`.
    member drive_cache_type : (AWS::FSx::DriveCacheType | ::String), "DriveCacheType", converter: AWS::FSx::Converters::DriveCacheType

    # Sets the data compression configuration for the file system.
    # `DataCompressionType` can have the following values:
    #
    # - `NONE` - (Default) Data compression is turned off when the file
    #   system is created.
    # - `LZ4` - Data compression is turned on with the LZ4 algorithm.
    #
    # For more information, see [Lustre data
    # compression](https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html)
    # in the *Amazon FSx for Lustre User Guide*.
    member data_compression_type : (AWS::FSx::DataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::DataCompressionType

    # (Optional) Specifies whether Elastic Fabric Adapter (EFA) and
    # GPUDirect Storage (GDS) support is enabled for the Amazon FSx for
    # Lustre file system.
    #
    # On file systems that use the Intelligent-Tiering storage class, you
    # can enable EFA only when `ThroughputCapacity` is 4000 MBps or a
    # multiple of 4000 MBps.
    #
    # (Default = `false`)
    member efa_enabled : ::Bool, "EfaEnabled"

    # The Lustre logging configuration used when creating an Amazon FSx for
    # Lustre file system. When logging is enabled, Lustre logs error and
    # warning events for data repositories associated with your file system
    # to Amazon CloudWatch Logs.
    member log_configuration : AWS::FSx::LustreLogCreateConfiguration, "LogConfiguration"

    # The Lustre root squash configuration used when creating an Amazon FSx
    # for Lustre file system. When enabled, root squash restricts root-level
    # access from clients that try to access your file system as a root
    # user.
    member root_squash_configuration : AWS::FSx::LustreRootSquashConfiguration, "RootSquashConfiguration"

    # The Lustre metadata performance configuration for the creation of an
    # FSx for Lustre file system using a `PERSISTENT_2` deployment type.
    member metadata_configuration : AWS::FSx::CreateFileSystemLustreMetadataConfiguration, "MetadataConfiguration"

    # Specifies the throughput of an FSx for Lustre file system using the
    # Intelligent-Tiering storage class, measured in megabytes per second
    # (MBps). Valid values are 1000 MBps, 2000 MBps, and multiples of 4000
    # MBps, up to a maximum of 2000000 MBps. You pay for the amount of
    # throughput that you provision.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # Specifies the optional provisioned SSD read cache on FSx for Lustre
    # file systems that use the Intelligent-Tiering storage class. Required
    # when `StorageType` is set to `INTELLIGENT_TIERING`.
    member data_read_cache_configuration : AWS::FSx::LustreReadCacheConfiguration, "DataReadCacheConfiguration"

    define_shape_methods
  end

  # The Lustre metadata performance configuration for the creation of an
  # Amazon FSx for Lustre file system using a `PERSISTENT_2` deployment
  # type. The configuration uses a Metadata IOPS value to set the maximum
  # rate of metadata disk IOPS supported by the file system.
  #
  # After creation, the file system supports increasing metadata
  # performance. For more information on Metadata IOPS, see [Lustre metadata
  # performance
  # configuration](https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-metadata-performance.html#metadata-configuration)
  # in the *Amazon FSx for Lustre User Guide*.
  class CreateFileSystemLustreMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (USER_PROVISIONED mode only) Specifies the number of Metadata IOPS to
    # provision for the file system. This parameter sets the maximum rate of
    # metadata disk IOPS supported by the file system.
    #
    # - For SSD file systems, valid values are `1500`, `3000`, `6000`,
    #   `12000`, and multiples of `12000` up to a maximum of `192000`.
    # - For Intelligent-Tiering file systems, valid values are `1500`,
    #   `3000`, `6000`, `12000`, and multiples of `12000` up to a maximum of
    #   `192000`.
    #
    # You can't provision fewer Metadata IOPS than AUTOMATIC mode provisions
    # for your file system.
    #
    # **Note:**
    #
    # `Iops` doesn’t have a default value. If you're using
    # USER_PROVISIONED mode, you can choose to specify a valid value. If
    # you're using AUTOMATIC mode, you cannot specify a value because FSx
    # for Lustre automatically sets the value based on your file system's
    # storage capacity for SSD file systems, and on throughput capacity for
    # Intelligent-Tiering file systems.
    member iops : ::Int32, "Iops"

    # **Required.**
    # The metadata configuration mode for provisioning Metadata IOPS for an
    # FSx for Lustre file system using a `PERSISTENT_2` deployment type.
    #
    # - In AUTOMATIC mode, FSx for Lustre provisions and scales Metadata
    #   IOPS for you. For SSD file systems, the number is based on storage
    #   capacity. For Intelligent-Tiering file systems, it is based on
    #   throughput capacity.
    # - In USER_PROVISIONED mode, you specify the number of Metadata IOPS to
    #   provision for your file system.
    member mode : (AWS::FSx::MetadataConfigurationMode | ::String), "Mode", converter: AWS::FSx::Converters::MetadataConfigurationMode, required: true

    define_shape_methods
  end

  # The ONTAP configuration properties of the FSx for ONTAP file system that
  # you are creating.
  class CreateFileSystemOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups and deletes all existing automatic
    # backups for the file system's volumes. You can retain automatic
    # backups for a maximum of 90 days. The default is `30`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # **Required.**
    # Specifies the FSx for ONTAP file system deployment type to use in
    # creating the file system.
    #
    # - `MULTI_AZ_1` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary Availability Zone (AZ)
    #   unavailability. This is a first-generation FSx for ONTAP file
    #   system.
    # - `MULTI_AZ_2` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary AZ unavailability. This is
    #   a second-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_1` - A file system configured for Single-AZ redundancy.
    #   This is a first-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_2` - A file system configured with multiple
    #   high-availability (HA) pairs for Single-AZ redundancy. This is a
    #   second-generation FSx for ONTAP file system.
    # - `MULTI_AZ_3` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary AZ unavailability. This is
    #   a third-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_3` - A file system configured with multiple
    #   high-availability (HA) pairs for Single-AZ redundancy. This is a
    #   third-generation FSx for ONTAP file system.
    #
    # For information about the use cases for Multi-AZ and Single-AZ
    # deployments, refer to [Choosing a file system deployment
    # type](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-AZ.html).
    member deployment_type : (AWS::FSx::OntapDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::OntapDeploymentType, required: true

    # (Multi-AZ only) Specifies the IPv4 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API, Amazon FSx selects an unused IP address range for
    # you from the 198.19.* range. By default in the Amazon FSx console,
    # Amazon FSx chooses the last 64 IP addresses from the VPC’s primary
    # CIDR range to use as the endpoint IP address range for the file
    # system. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ip_address_range : ::String, "EndpointIpAddressRange"

    # The ONTAP administrative password for the `fsxadmin` user with which
    # you administer your file system using the NetApp ONTAP CLI and REST
    # API.
    member fsx_admin_password : ::String, "FsxAdminPassword"

    # The SSD IOPS configuration for the FSx for ONTAP file system.
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # Required when `DeploymentType` is set to `MULTI_AZ_1`, `MULTI_AZ_2`,
    # or `MULTI_AZ_3`. This specifies the subnet in which you want the
    # preferred file server to be located.
    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # (Multi-AZ only) Specifies the route tables in which Amazon FSx creates
    # the rules for routing traffic to the correct file server. You should
    # specify all virtual private cloud (VPC) route tables associated with
    # the subnets in which your clients are located. By default, Amazon FSx
    # selects your VPC's default route table.
    #
    # **Note:**
    #
    # Amazon FSx manages these route tables for Multi-AZ file systems using
    # tag-based authentication. These route tables are tagged with `Key:
    # AmazonFSx; Value: ManagedByAmazonFSx`. When creating FSx for ONTAP
    # Multi-AZ file systems using CloudFormation we recommend that you add
    # the `Key: AmazonFSx; Value: ManagedByAmazonFSx` tag manually.
    member route_table_ids : ::Array(::String), "RouteTableIds"

    # Sets the throughput capacity for the file system that you're creating
    # in megabytes per second (MBps). For more information, see [Managing
    # throughput
    # capacity](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-throughput-capacity.html)
    # in the FSx for ONTAP User Guide.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `ThroughputCapacity` and `ThroughputCapacityPerHAPair`
    #   are not the same value.
    # - The value of `ThroughputCapacity` when divided by the value of
    #   `HAPairs` is outside of the valid range for `ThroughputCapacity`.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # Specifies how many high-availability (HA) pairs of file servers will
    # power your file system. First-generation file systems are powered by 1
    # HA pair. Second-generation and third-generation multi-AZ file systems
    # are powered by 1 HA pair. Second-generation and third-generation
    # single-AZ file systems are powered by up to 12 HA pairs. The default
    # value is 1. The value of this property affects the values of
    # `StorageCapacity`, `Iops`, and `ThroughputCapacity`. For more
    # information, see [High-availability (HA)
    # pairs](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/administering-file-systems.html#HA-pairs)
    # in the FSx for ONTAP user guide. Block storage protocol support (iSCSI
    # and NVMe over TCP) is disabled on file systems with more than 6 HA
    # pairs. For more information, see [Using block storage
    # protocols](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/supported-fsx-clients.html#using-block-storage).
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `HAPairs` is less than 1 or greater than 12.
    # - The value of `HAPairs` is greater than 1 and the value of
    #   `DeploymentType` is `SINGLE_AZ_1`, `MULTI_AZ_1`, `MULTI_AZ_2`, or
    #   `MULTI_AZ_3`.
    member ha_pairs : ::Int32, "HAPairs"

    # Use to choose the throughput capacity per HA pair, rather than the
    # total throughput for the file system.
    #
    # You can define either the `ThroughputCapacityPerHAPair` or the
    # `ThroughputCapacity` when creating a file system, but not both.
    #
    # This field and `ThroughputCapacity` are the same for file systems
    # powered by one HA pair.
    #
    # - For `SINGLE_AZ_1` and `MULTI_AZ_1` file systems, valid values are
    #   128, 256, 512, 1024, 2048, or 4096 MBps.
    # - For `SINGLE_AZ_2`, valid values are 1536, 3072, or 6144 MBps.
    # - For `MULTI_AZ_2`, valid values are 384, 768, 1536, 3072, or 6144
    #   MBps.
    # - For `SINGLE_AZ_3`, valid values are 1536, 3072, 6144, 12288, or
    #   18432 MBps.
    # - For `MULTI_AZ_3`, valid values are 384, 768, 1536, 3072, 6144,
    #   12288, or 18432 MBps.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `ThroughputCapacity` and `ThroughputCapacityPerHAPair`
    #   are not the same value for file systems with one HA pair.
    # - The value of deployment type is `SINGLE_AZ_2` or `SINGLE_AZ_3` and
    #   `ThroughputCapacity` / `ThroughputCapacityPerHAPair` is not a valid
    #   HA pair (a value between 1 and 12).
    # - The value of `ThroughputCapacityPerHAPair` is not a valid value.
    member throughput_capacity_per_ha_pair : ::Int32, "ThroughputCapacityPerHAPair"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " automatic_backup_retention_days="
      @automatic_backup_retention_days.inspect(io)
      io << ", daily_automatic_backup_start_time="
      @daily_automatic_backup_start_time.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", endpoint_ip_address_range="
      @endpoint_ip_address_range.inspect(io)
      io << ", fsx_admin_password="
      io << "[REDACTED]"
      io << ", disk_iops_configuration="
      @disk_iops_configuration.inspect(io)
      io << ", preferred_subnet_id="
      @preferred_subnet_id.inspect(io)
      io << ", route_table_ids="
      @route_table_ids.inspect(io)
      io << ", throughput_capacity="
      @throughput_capacity.inspect(io)
      io << ", weekly_maintenance_start_time="
      @weekly_maintenance_start_time.inspect(io)
      io << ", ha_pairs="
      @ha_pairs.inspect(io)
      io << ", throughput_capacity_per_ha_pair="
      @throughput_capacity_per_ha_pair.inspect(io)
      io << ", endpoint_ipv6_address_range="
      @endpoint_ipv6_address_range.inspect(io)
      io << ">"
    end
  end

  # The Amazon FSx for OpenZFS configuration properties for the file system
  # that you are creating.
  class CreateFileSystemOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A Boolean value indicating whether tags for the file system should be
    # copied to backups. This value defaults to `false`. If it's set to
    # `true`, all tags for the file system are copied to all automatic and
    # user-initiated backups where the user doesn't specify tags. If this
    # value is `true`, and you specify one or more tags, only the specified
    # tags are copied to backups. If you specify one or more tags when
    # creating a user-initiated backup, no tags are copied from the file
    # system, regardless of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # A Boolean value indicating whether tags for the file system should be
    # copied to volumes. This value defaults to `false`. If it's set to
    # `true`, all tags for the file system are copied to volumes where the
    # user doesn't specify tags. If this value is `true`, and you specify
    # one or more tags, only the specified tags are copied to volumes. If
    # you specify one or more tags when creating the volume, no tags are
    # copied from the file system, regardless of this value.
    member copy_tags_to_volumes : ::Bool, "CopyTagsToVolumes"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # **Required.**
    # Specifies the file system deployment type. Valid values are the
    # following:
    #
    # - `MULTI_AZ_1`- Creates file systems with high availability and
    #   durability by replicating your data and supporting failover across
    #   multiple Availability Zones in the same Amazon Web Services Region.
    # - `SINGLE_AZ_HA_2`- Creates file systems with high availability and
    #   throughput capacities of 160 - 10,240 MB/s using an NVMe L2ARC cache
    #   by deploying a primary and standby file system within the same
    #   Availability Zone.
    # - `SINGLE_AZ_HA_1`- Creates file systems with high availability and
    #   throughput capacities of 64 - 4,096 MB/s by deploying a primary and
    #   standby file system within the same Availability Zone.
    # - `SINGLE_AZ_2`- Creates file systems with throughput capacities of
    #   160 - 10,240 MB/s using an NVMe L2ARC cache that automatically
    #   recover within a single Availability Zone.
    # - `SINGLE_AZ_1`- Creates file systems with throughput capacities of 64
    #   - 4,096 MBs that automatically recover within a single Availability
    #   Zone.
    #
    # For a list of which Amazon Web Services Regions each deployment type
    # is available in, see [Deployment type
    # availability](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/availability-durability.html#available-aws-regions).
    # For more information on the differences in performance between
    # deployment types, see [File system
    # performance](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#zfs-fs-performance)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member deployment_type : (AWS::FSx::OpenZFSDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::OpenZFSDeploymentType, required: true

    # **Required.**
    # Specifies the throughput of an Amazon FSx for OpenZFS file system,
    # measured in megabytes per second (MBps). Valid values depend on the
    # `DeploymentType` that you choose, as follows:
    #
    # - For `MULTI_AZ_1` and `SINGLE_AZ_2`, valid values are 160, 320, 640,
    #   1280, 2560, 3840, 5120, 7680, or 10240 MBps.
    # - For `SINGLE_AZ_1`, valid values are 64, 128, 256, 512, 1024, 2048,
    #   3072, or 4096 MBps.
    #
    # You pay for additional throughput capacity that you provision.
    member throughput_capacity : ::Int32, "ThroughputCapacity", required: true

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # The configuration Amazon FSx uses when creating the root value of the
    # Amazon FSx for OpenZFS file system. All volumes are children of the
    # root volume.
    member root_volume_configuration : AWS::FSx::OpenZFSCreateRootVolumeConfiguration, "RootVolumeConfiguration"

    # Required when `DeploymentType` is set to `MULTI_AZ_1`. This specifies
    # the subnet in which you want the preferred file server to be located.
    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # (Multi-AZ only) Specifies the IPv4 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /28 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ip_address_range : ::String, "EndpointIpAddressRange"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    # (Multi-AZ only) Specifies the route tables in which Amazon FSx creates
    # the rules for routing traffic to the correct file server. You should
    # specify all virtual private cloud (VPC) route tables associated with
    # the subnets in which your clients are located. By default, Amazon FSx
    # selects your VPC's default route table.
    member route_table_ids : ::Array(::String), "RouteTableIds"

    # Specifies the optional provisioned SSD read cache on file systems that
    # use the Intelligent-Tiering storage class.
    member read_cache_configuration : AWS::FSx::OpenZFSReadCacheConfiguration, "ReadCacheConfiguration"

    define_shape_methods
  end

  # The request object used to create a new Amazon FSx file system.
  class CreateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string of up to 63 ASCII characters that Amazon FSx uses to ensure
    # idempotent creation. This string is automatically filled on your
    # behalf when you use the Command Line Interface (CLI) or an Amazon Web
    # Services SDK.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The type of Amazon FSx file system to create. Valid values are
    # `WINDOWS`, `LUSTRE`, `ONTAP`, and `OPENZFS`.
    member file_system_type : (AWS::FSx::FileSystemType | ::String), "FileSystemType", converter: AWS::FSx::Converters::FileSystemType, required: true

    # Sets the storage capacity of the file system that you're creating, in
    # gibibytes (GiB).
    #
    # **FSx for Lustre file systems** - The amount of storage capacity that
    # you can configure depends on the value that you set for `StorageType`
    # and the Lustre `DeploymentType`, as follows:
    #
    # - For `SCRATCH_2`, `PERSISTENT_2`, and `PERSISTENT_1` deployment types
    #   using SSD storage type, the valid values are 1200 GiB, 2400 GiB, and
    #   increments of 2400 GiB.
    # - For `PERSISTENT_1` HDD file systems, valid values are increments of
    #   6000 GiB for 12 MB/s/TiB file systems and increments of 1800 GiB for
    #   40 MB/s/TiB file systems.
    # - For `SCRATCH_1` deployment type, valid values are 1200 GiB, 2400
    #   GiB, and increments of 3600 GiB.
    #
    # **FSx for ONTAP file systems** - The amount of storage capacity that
    # you can configure depends on the value of the `HAPairs` property. The
    # minimum value is calculated as 1,024 * `HAPairs` and the maximum is
    # calculated as 524,288 * `HAPairs`.
    #
    # **FSx for OpenZFS file systems** - The amount of storage capacity that
    # you can configure is from 64 GiB up to 524,288 GiB (512 TiB).
    #
    # **FSx for Windows File Server file systems** - The amount of storage
    # capacity that you can configure depends on the value that you set for
    # `StorageType` as follows:
    #
    # - For SSD storage, valid values are 32 GiB-65,536 GiB (64 TiB).
    # - For HDD storage, valid values are 2000 GiB-65,536 GiB (64 TiB).
    member storage_capacity : ::Int32, "StorageCapacity"

    # Sets the storage class for the file system that you're creating. Valid
    # values are `SSD`, `HDD`, and `INTELLIGENT_TIERING`.
    #
    # - Set to `SSD` to use solid state drive storage. SSD is supported on
    #   all Windows, Lustre, ONTAP, and OpenZFS deployment types.
    # - Set to `HDD` to use hard disk drive storage, which is supported on
    #   `SINGLE_AZ_2` and `MULTI_AZ_1` Windows file system deployment types,
    #   and on `PERSISTENT_1` Lustre file system deployment types.
    # - Set to `INTELLIGENT_TIERING` to use fully elastic,
    #   intelligently-tiered storage. Intelligent-Tiering is only available
    #   for OpenZFS file systems with the Multi-AZ deployment type and for
    #   Lustre file systems with the Persistent_2 deployment type.
    #
    # Default value is `SSD`. For more information, see [Storage type
    # options](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/optimize-fsx-costs.html#storage-type-options)
    # in the *FSx for Windows File Server User Guide*, [FSx for Lustre
    # storage
    # classes](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html#lustre-storage-classes)
    # in the *FSx for Lustre User Guide*, and [Working with
    # Intelligent-Tiering](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance-intelligent-tiering)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member storage_type : (AWS::FSx::StorageType | ::String), "StorageType", converter: AWS::FSx::Converters::StorageType

    # **Required.**
    # Specifies the IDs of the subnets that the file system will be
    # accessible from. For Windows and ONTAP `MULTI_AZ_1` deployment
    # types,provide exactly two subnet IDs, one for the preferred file
    # server and one for the standby file server. You specify one of these
    # subnets as the preferred subnet using the `WindowsConfiguration >
    # PreferredSubnetID` or `OntapConfiguration > PreferredSubnetID`
    # properties. For more information about Multi-AZ file system
    # configuration, see [Availability and durability: Single-AZ and
    # Multi-AZ file
    # systems](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html)
    # in the *Amazon FSx for Windows User Guide* and [Availability and
    # durability](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-multiAZ.html)
    # in the *Amazon FSx for ONTAP User Guide*.
    #
    # For Windows `SINGLE_AZ_1` and `SINGLE_AZ_2` and all Lustre deployment
    # types, provide exactly one subnet ID. The file server is launched in
    # that subnet's Availability Zone.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # A list of IDs specifying the security groups to apply to all network
    # interfaces created for file system access. This list isn't returned in
    # later requests to describe the file system.
    #
    # **Important:**
    #
    # You must specify a security group if you are creating a Multi-AZ FSx
    # for ONTAP file system in a VPC subnet that has been shared with you.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The tags to apply to the file system that's being created. The key
    # value of the `Name` tag appears in the console as the file system
    # name.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    member kms_key_id : ::String, "KmsKeyId"

    # The Microsoft Windows configuration for the file system that's being
    # created.
    member windows_configuration : AWS::FSx::CreateFileSystemWindowsConfiguration, "WindowsConfiguration"

    member lustre_configuration : AWS::FSx::CreateFileSystemLustreConfiguration, "LustreConfiguration"

    member ontap_configuration : AWS::FSx::CreateFileSystemOntapConfiguration, "OntapConfiguration"

    # For FSx for Lustre file systems, sets the Lustre version for the file
    # system that you're creating. Valid values are `2.10`, `2.12`, and
    # `2.15`:
    #
    # - `2.10` is supported by the Scratch and Persistent_1 Lustre
    #   deployment types.
    # - `2.12` is supported by all Lustre deployment types, except for
    #   `PERSISTENT_2` with a metadata configuration mode.
    # - `2.15` is supported by all Lustre deployment types and is
    #   recommended for all new file systems.
    #
    # Default value is `2.10`, except for the following deployments:
    #
    # - Default value is `2.12` when `DeploymentType` is set to
    #   `PERSISTENT_2` without a metadata configuration mode.
    # - Default value is `2.15` when `DeploymentType` is set to
    #   `PERSISTENT_2` with a metadata configuration mode.
    member file_system_type_version : ::String, "FileSystemTypeVersion"

    # The OpenZFS configuration for the file system that's being created.
    member open_zfs_configuration : AWS::FSx::CreateFileSystemOpenZFSConfiguration, "OpenZFSConfiguration"

    # The network type of the Amazon FSx file system that you are creating.
    # Valid values are `IPV4` (which supports IPv4 only) and `DUAL` (for
    # dual-stack mode, which supports both IPv4 and IPv6). The default is
    # `IPV4`. Supported for FSx for OpenZFS, FSx for ONTAP, and FSx for
    # Windows File Server file systems.
    member network_type : (AWS::FSx::NetworkType | ::String), "NetworkType", converter: AWS::FSx::Converters::NetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      @client_request_token.inspect(io)
      io << ", file_system_type="
      @file_system_type.inspect(io)
      io << ", storage_capacity="
      @storage_capacity.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", windows_configuration="
      io << "[REDACTED]"
      io << ", lustre_configuration="
      @lustre_configuration.inspect(io)
      io << ", ontap_configuration="
      io << "[REDACTED]"
      io << ", file_system_type_version="
      @file_system_type_version.inspect(io)
      io << ", open_zfs_configuration="
      @open_zfs_configuration.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # The response object returned after the file system is created.
  class CreateFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration of the file system that was created.
    member file_system : AWS::FSx::FileSystem, "FileSystem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration object for the Microsoft Windows file system used in
  # `CreateFileSystem` and `CreateFileSystemFromBackup` operations.
  class CreateFileSystemWindowsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for an existing Amazon Web Services Managed Microsoft Active
    # Directory (AD) instance that the file system should join when it's
    # created.
    member active_directory_id : ::String, "ActiveDirectoryId"

    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryConfiguration, "SelfManagedActiveDirectoryConfiguration"

    # Specifies the file system deployment type, valid values are the
    # following:
    #
    # - `MULTI_AZ_1` - Deploys a high availability file system that is
    #   configured for Multi-AZ redundancy to tolerate temporary
    #   Availability Zone (AZ) unavailability. You can only deploy a
    #   Multi-AZ file system in Amazon Web Services Regions that have a
    #   minimum of three Availability Zones. Also supports HDD storage type
    # - `SINGLE_AZ_1` - (Default) Choose to deploy a file system that is
    #   configured for single AZ redundancy.
    # - `SINGLE_AZ_2` - The latest generation Single AZ file system.
    #   Specifies a file system that is configured for single AZ redundancy
    #   and supports HDD storage type.
    #
    # For more information, see [Availability and Durability: Single-AZ and
    # Multi-AZ File
    # Systems](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html).
    member deployment_type : (AWS::FSx::WindowsDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::WindowsDeploymentType

    # Required when `DeploymentType` is set to `MULTI_AZ_1`. This specifies
    # the subnet in which you want the preferred file server to be located.
    # For in-Amazon Web Services applications, we recommend that you launch
    # your clients in the same Availability Zone (AZ) as your preferred file
    # server to reduce cross-AZ data transfer costs and minimize latency.
    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # **Required.**
    # Sets the throughput capacity of an Amazon FSx file system, measured in
    # megabytes per second (MB/s), in 2 to the *n*th increments, between 2^3
    # (8) and 2^11 (2048).
    member throughput_capacity : ::Int32, "ThroughputCapacity", required: true

    # The preferred start time to perform weekly maintenance, formatted
    # d:HH:MM in the UTC time zone, where d is the weekday number, from 1
    # through 7, beginning with Monday and ending with Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # The preferred time to take daily automatic backups, formatted HH:MM in
    # the UTC time zone.
    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups. You can retain automatic backups
    # for a maximum of 90 days. The default is `30`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A boolean flag indicating whether tags for the file system should be
    # copied to backups. This value defaults to false. If it's set to true,
    # all tags for the file system are copied to all automatic and
    # user-initiated backups where the user doesn't specify tags. If this
    # value is true, and you specify one or more tags, only the specified
    # tags are copied to backups. If you specify one or more tags when
    # creating a user-initiated backup, no tags are copied from the file
    # system, regardless of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # An array of one or more DNS alias names that you want to associate
    # with the Amazon FSx file system. Aliases allow you to use existing DNS
    # names to access the data in your Amazon FSx file system. You can
    # associate up to 50 aliases with a file system at any time. You can
    # associate additional DNS aliases after you create the file system
    # using the AssociateFileSystemAliases operation. You can remove DNS
    # aliases from the file system after it is created using the
    # DisassociateFileSystemAliases operation. You only need to specify the
    # alias name in the request payload. For more information, see [Managing
    # DNS
    # aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html)
    # and [Accessing data using DNS
    # aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/dns-aliases.html).
    #
    # An alias name has to meet the following requirements:
    #
    # - Formatted as a fully-qualified domain name (FQDN),
    #   `hostname.domain`, for example, `accounting.example.com`.
    # - Can contain alphanumeric characters, the underscore (_), and the
    #   hyphen (-).
    # - Cannot start or end with a hyphen.
    # - Can start with a numeric.
    #
    # For DNS alias names, Amazon FSx stores alphabetic characters as
    # lowercase letters (a-z), regardless of how you specify them: as
    # uppercase letters, lowercase letters, or the corresponding letters in
    # escape codes.
    member aliases : ::Array(::String), "Aliases"

    # The configuration that Amazon FSx for Windows File Server uses to
    # audit and log user accesses of files, folders, and file shares on the
    # Amazon FSx for Windows File Server file system.
    member audit_log_configuration : AWS::FSx::WindowsAuditLogCreateConfiguration, "AuditLogConfiguration"

    # The SSD IOPS (input/output operations per second) configuration for an
    # Amazon FSx for Windows file system. By default, Amazon FSx
    # automatically provisions 3 IOPS per GiB of storage capacity. You can
    # provision additional IOPS per GiB of storage, up to the maximum limit
    # associated with your chosen throughput capacity.
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # The File Server Resource Manager (FSRM) configuration that Amazon FSx
    # for Windows File Server uses for the file system. FSRM is disabled by
    # default.
    member fsrm_configuration : AWS::FSx::WindowsFsrmConfiguration, "FsrmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " active_directory_id="
      @active_directory_id.inspect(io)
      io << ", self_managed_active_directory_configuration="
      io << "[REDACTED]"
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", preferred_subnet_id="
      @preferred_subnet_id.inspect(io)
      io << ", throughput_capacity="
      @throughput_capacity.inspect(io)
      io << ", weekly_maintenance_start_time="
      @weekly_maintenance_start_time.inspect(io)
      io << ", daily_automatic_backup_start_time="
      @daily_automatic_backup_start_time.inspect(io)
      io << ", automatic_backup_retention_days="
      @automatic_backup_retention_days.inspect(io)
      io << ", copy_tags_to_backups="
      @copy_tags_to_backups.inspect(io)
      io << ", aliases="
      @aliases.inspect(io)
      io << ", audit_log_configuration="
      @audit_log_configuration.inspect(io)
      io << ", disk_iops_configuration="
      @disk_iops_configuration.inspect(io)
      io << ", fsrm_configuration="
      @fsrm_configuration.inspect(io)
      io << ">"
    end
  end

  # Specifies the configuration of the ONTAP snapshot that you are creating.
  class CreateOntapSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the SnapMirror label to assign to the snapshot. SnapMirror
    # policies use labels to select which snapshots to replicate to a
    # destination volume.
    member snapmirror_label : ::String, "SnapmirrorLabel"

    # Specifies the date and time when the snapshot expires. You can't
    # delete the snapshot before this time.
    member expiry_time : ::Time, "ExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the date and time until which the snapshot is locked. This
    # setting takes effect only if snapshot locking is enabled on the
    # volume. Snapshot locking is separate from SnapLock, and enabling
    # SnapLock on a volume doesn't enable snapshot locking. You can't delete
    # the snapshot before this time.
    member snaplock_expiry_time : ::Time, "SnaplockExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies the configuration of the ONTAP volume that you are creating.
  class CreateOntapVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the location in the SVM's namespace where the volume is
    # mounted. This parameter is required. The `JunctionPath` must have a
    # leading forward slash, such as `/vol3`.
    member junction_path : ::String, "JunctionPath"

    # Specifies the security style for the volume. If a volume's security
    # style is not specified, it is automatically set to the root volume's
    # security style. The security style determines the type of permissions
    # that FSx for ONTAP uses to control data access. Specify one of the
    # following values:
    #
    # - `UNIX` if the file system is managed by a UNIX administrator, the
    #   majority of users are NFS clients, and an application accessing the
    #   data uses a UNIX user as the service account.
    # - `NTFS` if the file system is managed by a Windows administrator, the
    #   majority of users are SMB clients, and an application accessing the
    #   data uses a Windows user as the service account.
    # - `MIXED` This is an advanced setting. For more information, see the
    #   topic [What the security styles and their effects
    #   are](https://docs.netapp.com/us-en/ontap/nfs-admin/security-styles-their-effects-concept.html)
    #   in the NetApp Documentation Center.
    #
    # For more information, see [Volume security
    # style](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-security-style)
    # in the FSx for ONTAP User Guide.
    member security_style : (AWS::FSx::SecurityStyle | ::String), "SecurityStyle", converter: AWS::FSx::Converters::SecurityStyle

    # **Deprecated.** This property is deprecated, use SizeInBytes instead
    #
    # Use `SizeInBytes` instead. Specifies the size of the volume, in
    # megabytes (MB), that you are creating.
    member size_in_megabytes : ::Int32, "SizeInMegabytes"

    # Set to true to enable deduplication, compression, and compaction
    # storage efficiency features on the volume, or set to false to disable
    # them.
    #
    # `StorageEfficiencyEnabled` is required when creating a `RW` volume
    # (`OntapVolumeType` set to `RW`).
    member storage_efficiency_enabled : ::Bool, "StorageEfficiencyEnabled"

    # **Required.**
    # Specifies the ONTAP SVM in which to create the volume.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId", required: true

    member tiering_policy : AWS::FSx::TieringPolicy, "TieringPolicy"

    # Specifies the type of volume you are creating. Valid values are the
    # following:
    #
    # - `RW` specifies a read/write volume. `RW` is the default.
    # - `DP` specifies a data-protection volume. A `DP` volume is read-only
    #   and can be used as the destination of a NetApp SnapMirror
    #   relationship.
    #
    # For more information, see [Volume
    # types](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-types)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    member ontap_volume_type : (AWS::FSx::InputOntapVolumeType | ::String), "OntapVolumeType", converter: AWS::FSx::Converters::InputOntapVolumeType

    # Specifies the snapshot policy for the volume. There are three built-in
    # snapshot policies:
    #
    # - `default`: This is the default policy. A maximum of six hourly
    #   snapshots taken five minutes past the hour. A maximum of two daily
    #   snapshots taken Monday through Saturday at 10 minutes after
    #   midnight. A maximum of two weekly snapshots taken every Sunday at 15
    #   minutes after midnight.
    # - `default-1weekly`: This policy is the same as the `default` policy
    #   except that it only retains one snapshot from the weekly schedule.
    # - `none`: This policy does not take any snapshots. This policy can be
    #   assigned to volumes to prevent automatic snapshots from being taken.
    #
    # You can also provide the name of a custom policy that you created with
    # the ONTAP CLI or REST API.
    #
    # For more information, see [Snapshot
    # policies](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    member snapshot_policy : ::String, "SnapshotPolicy"

    # A boolean flag indicating whether tags for the volume should be copied
    # to backups. This value defaults to false. If it's set to true, all
    # tags for the volume are copied to all automatic and user-initiated
    # backups where the user doesn't specify tags. If this value is true,
    # and you specify one or more tags, only the specified tags are copied
    # to backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the volume, regardless
    # of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # Specifies the SnapLock configuration for an FSx for ONTAP volume.
    member snaplock_configuration : AWS::FSx::CreateSnaplockConfiguration, "SnaplockConfiguration"

    # Use to specify the style of an ONTAP volume. FSx for ONTAP offers two
    # styles of volumes that you can use for different purposes, FlexVol and
    # FlexGroup volumes. For more information, see [Volume
    # styles](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-styles)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    member volume_style : (AWS::FSx::VolumeStyle | ::String), "VolumeStyle", converter: AWS::FSx::Converters::VolumeStyle

    # Use to specify configuration options for a volume’s storage
    # aggregate or aggregates.
    member aggregate_configuration : AWS::FSx::CreateAggregateConfiguration, "AggregateConfiguration"

    # Specifies the configured size of the volume, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes"

    # Specifies the configuration to use when creating the volume as a clone
    # of another FSx for ONTAP volume. A clone is a writable, point-in-time
    # copy of its parent volume.
    member clone_configuration : AWS::FSx::CreateCloneConfiguration, "CloneConfiguration"

    define_shape_methods
  end

  # The snapshot configuration to use when creating an Amazon FSx for
  # OpenZFS volume from a snapshot.
  class CreateOpenZFSOriginSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member snapshot_arn : ::String, "SnapshotARN", required: true

    # **Required.**
    # Specifies the strategy used when copying data from the snapshot to the
    # new volume.
    #
    # - `CLONE` - The new volume references the data in the origin snapshot.
    #   Cloning a snapshot is faster than copying data from the snapshot to
    #   a new volume and doesn't consume disk throughput. However, the
    #   origin snapshot can't be deleted if there is a volume using its
    #   copied data.
    # - `FULL_COPY` - Copies all data from the snapshot to the new volume.
    #   Specify this option to create the volume from a snapshot on another
    #   FSx for OpenZFS file system.
    #
    # **Note:**
    #
    # The `INCREMENTAL_COPY` option is only for updating an existing volume
    # by using a snapshot from another FSx for OpenZFS file system. For more
    # information, see
    # [CopySnapshotAndUpdateVolume](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html).
    member copy_strategy : (AWS::FSx::OpenZFSCopyStrategy | ::String), "CopyStrategy", converter: AWS::FSx::Converters::OpenZFSCopyStrategy, required: true

    define_shape_methods
  end

  # Specifies the configuration of the Amazon FSx for OpenZFS volume that
  # you are creating.
  class CreateOpenZFSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the volume to use as the parent volume of the volume that
    # you are creating.
    member parent_volume_id : ::String, "ParentVolumeId", required: true

    # Specifies the amount of storage in gibibytes (GiB) to reserve from the
    # parent volume. Setting `StorageCapacityReservationGiB` guarantees that
    # the specified amount of storage space on the parent volume will always
    # be available for the volume. You can't reserve more storage than the
    # parent volume has. To *not* specify a storage capacity reservation,
    # set this to `0` or `-1`. For more information, see [Volume
    # properties](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member storage_capacity_reservation_gi_b : ::Int32, "StorageCapacityReservationGiB"

    # Sets the maximum storage size in gibibytes (GiB) for the volume. You
    # can specify a quota that is larger than the storage on the parent
    # volume. A volume quota limits the amount of storage that the volume
    # can consume to the configured amount, but does not guarantee the space
    # will be available on the parent volume. To guarantee quota space, you
    # must also set `StorageCapacityReservationGiB`. To *not* specify a
    # storage capacity quota, set this to `-1`.
    #
    # For more information, see [Volume
    # properties](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member storage_capacity_quota_gi_b : ::Int32, "StorageCapacityQuotaGiB"

    # Specifies the suggested block size for a volume in a ZFS dataset, in
    # kibibytes (KiB). For file systems using the Intelligent-Tiering
    # storage class, valid values are 128, 256, 512, 1024, 2048, or 4096
    # KiB, with a default of 1024 KiB. For all other file systems, valid
    # values are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB, with a
    # default of 128 KiB. We recommend using the default setting for the
    # majority of use cases. Generally, workloads that write in fixed small
    # or large record sizes may benefit from setting a custom record size,
    # like database workloads (small record size) or media streaming
    # workloads (large record size). For additional guidance on when to set
    # a custom record size, see [ZFS Record
    # size](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#record-size-performance)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member record_size_ki_b : ::Int32, "RecordSizeKiB"

    # Specifies the method used to compress the data on the volume. The
    # compression type is `NONE` by default.
    #
    # - `NONE` - Doesn't compress the data on the volume. `NONE` is the
    #   default.
    # - `ZSTD` - Compresses the data in the volume using the Zstandard
    #   (ZSTD) compression algorithm. ZSTD compression provides a higher
    #   level of data compression and higher read throughput performance
    #   than LZ4 compression.
    # - `LZ4` - Compresses the data in the volume using the LZ4 compression
    #   algorithm. LZ4 compression provides a lower level of compression and
    #   higher write throughput performance than ZSTD compression.
    #
    # For more information about volume compression types and the
    # performance of your Amazon FSx for OpenZFS file system, see [Tips for
    # maximizing
    # performance](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs)
    # File system and volume settings in the *Amazon FSx for OpenZFS User
    # Guide*.
    member data_compression_type : (AWS::FSx::OpenZFSDataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::OpenZFSDataCompressionType

    # A Boolean value indicating whether tags for the volume should be
    # copied to snapshots. This value defaults to `false`. If this value is
    # set to `true`, and you do not specify any tags, all tags for the
    # original volume are copied over to snapshots. If this value is set to
    # `true`, and you do specify one or more tags, only the specified tags
    # for the original volume are copied over to snapshots. If you specify
    # one or more tags when creating a new snapshot, no tags are copied over
    # from the original volume, regardless of this value.
    member copy_tags_to_snapshots : ::Bool, "CopyTagsToSnapshots"

    # The configuration object that specifies the snapshot to use as the
    # origin of the data for the volume.
    member origin_snapshot : AWS::FSx::CreateOpenZFSOriginSnapshotConfiguration, "OriginSnapshot"

    # A Boolean value indicating whether the volume is read-only.
    member read_only : ::Bool, "ReadOnly"

    # The configuration object for mounting a Network File System (NFS) file
    # system.
    member nfs_exports : ::Array(AWS::FSx::OpenZFSNfsExport), "NfsExports"

    # Configures how much storage users and groups can use on the volume.
    member user_and_group_quotas : ::Array(AWS::FSx::OpenZFSUserOrGroupQuota), "UserAndGroupQuotas"

    define_shape_methods
  end

  # Defines the SnapLock configuration when creating an FSx for ONTAP
  # SnapLock volume.
  class CreateSnaplockConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables or disables the audit log volume for an FSx for ONTAP SnapLock
    # volume. The default value is `false`. If you set `AuditLogVolume` to
    # `true`, the SnapLock volume is created as an audit log volume. The
    # minimum retention period for an audit log volume is six months.
    #
    # For more information, see [SnapLock audit log
    # volumes](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume).
    member audit_log_volume : ::Bool, "AuditLogVolume"

    # The configuration object for setting the autocommit period of files in
    # an FSx for ONTAP SnapLock volume.
    member autocommit_period : AWS::FSx::AutocommitPeriod, "AutocommitPeriod"

    # Enables, disables, or permanently disables privileged delete on an FSx
    # for ONTAP SnapLock Enterprise volume. Enabling privileged delete
    # allows SnapLock administrators to delete WORM files even if they have
    # active retention periods. `PERMANENTLY_DISABLED` is a terminal state.
    # If privileged delete is permanently disabled on a SnapLock volume, you
    # can't re-enable it. The default value is `DISABLED`.
    #
    # For more information, see [Privileged
    # delete](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete).
    member privileged_delete : (AWS::FSx::PrivilegedDelete | ::String), "PrivilegedDelete", converter: AWS::FSx::Converters::PrivilegedDelete

    # Specifies the retention period of an FSx for ONTAP SnapLock volume.
    member retention_period : AWS::FSx::SnaplockRetentionPeriod, "RetentionPeriod"

    # **Required.**
    # Specifies the retention mode of an FSx for ONTAP SnapLock volume.
    # After it is set, it can't be changed. You can choose one of the
    # following retention modes:
    #
    # - `COMPLIANCE`: Files transitioned to write once, read many (WORM) on
    #   a Compliance volume can't be deleted until their retention periods
    #   expire. This retention mode is used to address government or
    #   industry-specific mandates or to protect against ransomware attacks.
    #   For more information, see [SnapLock
    #   Compliance](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-compliance.html).
    # - `ENTERPRISE`: Files transitioned to WORM on an Enterprise volume can
    #   be deleted by authorized users before their retention periods expire
    #   using privileged delete. This retention mode is used to advance an
    #   organization's data integrity and internal compliance or to test
    #   retention settings before using SnapLock Compliance. For more
    #   information, see [SnapLock
    #   Enterprise](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html).
    member snaplock_type : (AWS::FSx::SnaplockType | ::String), "SnaplockType", converter: AWS::FSx::Converters::SnaplockType, required: true

    # Enables or disables volume-append mode on an FSx for ONTAP SnapLock
    # volume. Volume-append mode allows you to create WORM-appendable files
    # and write data to them incrementally. The default value is `false`.
    #
    # For more information, see [Volume-append
    # mode](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append).
    member volume_append_mode_enabled : ::Bool, "VolumeAppendModeEnabled"

    define_shape_methods
  end

  # Specifies the destination endpoint of the Amazon FSx for NetApp ONTAP
  # SnapMirror relationship that you are creating.
  class CreateSnapmirrorDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the destination volume.
    member volume_id : ::String, "VolumeId", required: true

    define_shape_methods
  end

  class CreateSnapmirrorPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # Specifies the ID of the Amazon FSx for NetApp ONTAP file system on
    # which to create the SnapMirror policy. You must specify either a
    # `FileSystemId` or a `StorageVirtualMachineId`, but not both.
    member file_system_id : ::String, "FileSystemId"

    # Specifies the ID of the SVM on which to create the SnapMirror policy.
    # You must specify either a `FileSystemId` or a
    # `StorageVirtualMachineId`, but not both.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # **Required.**
    # Specifies the name of the SnapMirror policy.
    member name : ::String, "Name", required: true

    # Specifies which snapshots SnapMirror transfers to the destination
    # volume:
    #
    # - `COPY_ALL_SOURCE_SNAPSHOTS` – SnapMirror copies all snapshots of
    #   the source volume to the destination volume on a transfer. You can't
    #   specify `RetentionRules` along with this property.
    # - `COPY_LATEST_SOURCE_SNAPSHOT` – SnapMirror copies the latest
    #   snapshot of the source volume to the destination volume on a
    #   transfer. You can't specify `RetentionRules` along with this
    #   property.
    # - `NO_CREATE_SNAPSHOT_ON_SOURCE` – SnapMirror doesn't create a
    #   snapshot on the source volume at beginning of an update or resync
    #   operation. You must specify `RetentionRules` along with this
    #   property.
    #
    # If you don't specify a `SnapshotCopyMode`, SnapMirror creates a new
    # snapshot of the source volume and copies it, along with any snapshots
    # that match `RetentionRules`, to the destination volume on a transfer.
    # `RetentionRules` is optional.
    member snapshot_copy_mode : (AWS::FSx::SnapmirrorPolicySnapshotCopyMode | ::String), "SnapshotCopyMode", converter: AWS::FSx::Converters::SnapmirrorPolicySnapshotCopyMode

    # Specifies the rules that determine which snapshots SnapMirror retains
    # on the destination volume, based on their SnapMirror labels.
    member retention_rules : ::Array(AWS::FSx::SnapmirrorPolicyRetentionRule), "RetentionRules"

    # Specifies the name of the ONTAP schedule that determines when
    # SnapMirror transfers data.
    member transfer_schedule : ::String, "TransferSchedule"

    # Specifies whether SnapMirror compresses data when it transfers the
    # data over the network. This value defaults to `false`.
    member network_compression_enabled : ::Bool, "NetworkCompressionEnabled"

    # Specifies the maximum bandwidth, in kilobytes per second (KBps), that
    # SnapMirror uses to transfer data. A value of `0` means that the
    # bandwidth is unlimited.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSnapmirrorPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SnapMirror policy.
    member snapmirror_policy : AWS::FSx::SnapmirrorPolicy, "SnapmirrorPolicy"

    define_shape_methods
  end

  class CreateSnapmirrorRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the source endpoint of the SnapMirror relationship.
    member source : AWS::FSx::CreateSnapmirrorSource, "Source", required: true

    # **Required.**
    # Specifies the destination endpoint of the SnapMirror relationship.
    member destination : AWS::FSx::CreateSnapmirrorDestination, "Destination", required: true

    # Specifies the ID of the SnapMirror policy that the SnapMirror
    # relationship uses.
    member policy_id : ::String, "PolicyId"

    # Specifies the name of the ONTAP schedule that determines when
    # SnapMirror transfers data for the relationship. This schedule
    # overrides the transfer schedule of the SnapMirror policy.
    member transfer_schedule : ::String, "TransferSchedule"

    # Specifies the maximum bandwidth, in kilobytes per second (KBps), that
    # SnapMirror uses to transfer data for the relationship. A value of `0`
    # means that the bandwidth is unlimited. This value overrides the
    # throttle of the SnapMirror policy.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSnapmirrorRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SnapMirror relationship.
    member snapmirror_relationship : AWS::FSx::SnapmirrorRelationship, "SnapmirrorRelationship"

    define_shape_methods
  end

  # Specifies the source endpoint of the Amazon FSx for NetApp ONTAP
  # SnapMirror relationship that you are creating.
  class CreateSnapmirrorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the path of the source volume, in the format
    # `svm_name:volume_name`.
    member path : ::String, "Path", required: true

    define_shape_methods
  end

  class CreateSnapshotPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # Specifies the ID of the Amazon FSx for NetApp ONTAP file system on
    # which to create the snapshot policy. You must specify either a
    # `FileSystemId` or a `StorageVirtualMachineId`, but not both.
    member file_system_id : ::String, "FileSystemId"

    # Specifies the ID of the SVM on which to create the snapshot policy.
    # You must specify either a `FileSystemId` or a
    # `StorageVirtualMachineId`, but not both.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # **Required.**
    # Specifies the name of the snapshot policy.
    member name : ::String, "Name", required: true

    # Specifies whether the snapshot policy is enabled. This value defaults
    # to `true`.
    member enabled : ::Bool, "Enabled"

    # **Required.**
    # Specifies the schedules on which ONTAP creates snapshots for the
    # snapshot policy.
    member schedules : ::Array(AWS::FSx::SnapshotPolicySchedule), "Schedules", required: true

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSnapshotPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the snapshot policy.
    member snapshot_policy : AWS::FSx::SnapshotPolicy, "SnapshotPolicy"

    define_shape_methods
  end

  class CreateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The name of the snapshot.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ID of the volume that you are taking a snapshot of.
    member volume_id : ::String, "VolumeId", required: true

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # Specifies the configuration to use when creating the ONTAP snapshot.
    member ontap_configuration : AWS::FSx::CreateOntapSnapshotConfiguration, "OntapConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the snapshot.
    member snapshot : AWS::FSx::Snapshot, "Snapshot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStorageVirtualMachinePeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the ID of the SVM on which to create the SVM peer
    # relationship.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId", required: true

    # **Required.**
    # Specifies the name of the SVM to peer with.
    member peer_svm_name : ::String, "PeerSvmName", required: true

    # Specifies the name of the peer cluster that the peer SVM is on.
    member peer_cluster_name : ::String, "PeerClusterName"

    # **Required.**
    # Specifies the applications that the SVM peer relationship authorizes.
    member applications : ::Array((AWS::FSx::StorageVirtualMachinePeerApplication | ::String)), "Applications", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::StorageVirtualMachinePeerApplication), required: true

    # Specifies the name that the local cluster uses to identify the peer
    # SVM.
    member peer_svm_alias : ::String, "PeerSvmAlias"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateStorageVirtualMachinePeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SVM peer.
    member storage_virtual_machine_peer : AWS::FSx::StorageVirtualMachinePeer, "StorageVirtualMachinePeer"

    define_shape_methods
  end

  class CreateStorageVirtualMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the self-managed Microsoft Active Directory to which you
    # want to join the SVM. Joining an Active Directory provides user
    # authentication and access control for SMB clients, including Microsoft
    # Windows and macOS clients accessing the file system.
    member active_directory_configuration : AWS::FSx::CreateSvmActiveDirectoryConfiguration, "ActiveDirectoryConfiguration"

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The name of the SVM.
    member name : ::String, "Name", required: true

    # The password to use when managing the SVM using the NetApp ONTAP CLI
    # or REST API. If you do not specify a password, you can still use the
    # file system's `fsxadmin` user to manage the SVM.
    member svm_admin_password : ::String, "SvmAdminPassword"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The security style of the root volume of the SVM. Specify one of the
    # following values:
    #
    # - `UNIX` if the file system is managed by a UNIX administrator, the
    #   majority of users are NFS clients, and an application accessing the
    #   data uses a UNIX user as the service account.
    # - `NTFS` if the file system is managed by a Microsoft Windows
    #   administrator, the majority of users are SMB clients, and an
    #   application accessing the data uses a Microsoft Windows user as the
    #   service account.
    # - `MIXED` This is an advanced setting. For more information, see
    #   [Volume security
    #   style](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/volume-security-style.html)
    #   in the Amazon FSx for NetApp ONTAP User Guide.
    member root_volume_security_style : (AWS::FSx::StorageVirtualMachineRootVolumeSecurityStyle | ::String), "RootVolumeSecurityStyle", converter: AWS::FSx::Converters::StorageVirtualMachineRootVolumeSecurityStyle

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " active_directory_configuration="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", file_system_id="
      @file_system_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", svm_admin_password="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", root_volume_security_style="
      @root_volume_security_style.inspect(io)
      io << ">"
    end
  end

  class CreateStorageVirtualMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `CreateStorageVirtualMachine` operation;
    # describes the SVM just created.
    member storage_virtual_machine : AWS::FSx::StorageVirtualMachine, "StorageVirtualMachine"

    define_shape_methods
  end

  # The configuration that Amazon FSx uses to join the ONTAP storage virtual
  # machine (SVM) to your self-managed (including on-premises) Microsoft
  # Active Directory directory.
  class CreateSvmActiveDirectoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The NetBIOS name of the Active Directory computer object that will be
    # created for your SVM.
    member net_bios_name : ::String, "NetBiosName", required: true

    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryConfiguration, "SelfManagedActiveDirectoryConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " net_bios_name="
      @net_bios_name.inspect(io)
      io << ", self_managed_active_directory_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateVolumeFromBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member backup_id : ::String, "BackupId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The name of the new volume you're creating.
    member name : ::String, "Name", required: true

    # Specifies the configuration of the ONTAP volume that you are creating.
    member ontap_configuration : AWS::FSx::CreateOntapVolumeConfiguration, "OntapConfiguration"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVolumeFromBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `CreateVolumeFromBackup` API operation,
    # describing the volume just created.
    member volume : AWS::FSx::Volume, "Volume"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the type of volume to create; `ONTAP` and `OPENZFS` are the
    # only valid volume types.
    member volume_type : (AWS::FSx::VolumeType | ::String), "VolumeType", converter: AWS::FSx::Converters::VolumeType, required: true

    # **Required.**
    # Specifies the name of the volume that you're creating.
    member name : ::String, "Name", required: true

    # Specifies the configuration to use when creating the ONTAP volume.
    member ontap_configuration : AWS::FSx::CreateOntapVolumeConfiguration, "OntapConfiguration"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # Specifies the configuration to use when creating the OpenZFS volume.
    member open_zfs_configuration : AWS::FSx::CreateOpenZFSVolumeConfiguration, "OpenZFSConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `CreateVolume` API operation, describing
    # the volume just created.
    member volume : AWS::FSx::Volume, "Volume"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DataCompressionType, DataCompressionType,
    {None, "NONE", ""},
    {Lz4, "LZ4", ""},
  )

  # The configuration of a data repository association that links an Amazon
  # FSx for Lustre file system to an Amazon S3 bucket or an Amazon File
  # Cache resource to an Amazon S3 bucket or an NFS file system. The data
  # repository association configuration object is returned in the response
  # of the following operations:
  #
  # - `CreateDataRepositoryAssociation`
  # - `UpdateDataRepositoryAssociation`
  # - `DescribeDataRepositoryAssociations`
  #
  # Data repository associations are supported on Amazon File Cache
  # resources and all FSx for Lustre 2.12 and 2.15 file systems, excluding
  # Intelligent-Tiering and `scratch_1` file systems.
  class DataRepositoryAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated, unique ID of the data repository association.
    member association_id : ::String, "AssociationId"

    member resource_arn : ::String, "ResourceARN"

    member file_system_id : ::String, "FileSystemId"

    # Describes the state of a data repository association. The lifecycle
    # can have the following values:
    #
    # - `CREATING` - The data repository association between the file system
    #   or cache and the data repository is being created. The data
    #   repository is unavailable.
    # - `AVAILABLE` - The data repository association is available for use.
    # - `MISCONFIGURED` - The data repository association is misconfigured.
    #   Until the configuration is corrected, automatic import and automatic
    #   export will not work (only for Amazon FSx for Lustre).
    # - `UPDATING` - The data repository association is undergoing a
    #   customer initiated update that might affect its availability.
    # - `DELETING` - The data repository association is undergoing a
    #   customer initiated deletion.
    # - `FAILED` - The data repository association is in a terminal state
    #   that cannot be recovered.
    member lifecycle : (AWS::FSx::DataRepositoryLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::DataRepositoryLifecycle

    member failure_details : AWS::FSx::DataRepositoryFailureDetails, "FailureDetails"

    # A path on the Amazon FSx for Lustre file system that points to a
    # high-level directory (such as `/ns1/`) or subdirectory (such as
    # `/ns1/subdir/`) that will be mapped 1-1 with `DataRepositoryPath`. The
    # leading forward slash in the name is required. Two data repository
    # associations cannot have overlapping file system paths. For example,
    # if a data repository is associated with file system path `/ns1/`, then
    # you cannot link another data repository with file system path
    # `/ns1/ns2`.
    #
    # This path specifies where in your file system files will be exported
    # from or imported to. This file system directory can be linked to only
    # one Amazon S3 bucket, and no other S3 bucket can be linked to the
    # directory.
    #
    # **Note:**
    #
    # If you specify only a forward slash (`/`) as the file system path, you
    # can link only one data repository to the file system. You can only
    # specify "/" as the file system path for the first data repository
    # associated with a file system.
    member file_system_path : ::String, "FileSystemPath"

    # The path to the data repository that will be linked to the cache or
    # file system.
    #
    # - For Amazon File Cache, the path can be an NFS data repository that
    #   will be linked to the cache. The path can be in one of two formats:
    #   If you are not using the `DataRepositorySubdirectories` parameter,
    #   the path is to an NFS Export directory (or one of its
    #   subdirectories) in the format `nsf://nfs-domain-name/exportpath`.
    #   You can therefore link a single NFS Export to a single data
    #   repository association.
    # - If you are using the `DataRepositorySubdirectories` parameter, the
    #   path is the domain name of the NFS file system in the format
    #   `nfs://filer-domain-name`, which indicates the root of the
    #   subdirectories specified with the `DataRepositorySubdirectories`
    #   parameter.
    #
    # For Amazon File Cache, the path can be an S3 bucket or prefix in the
    # format `s3://bucket-name/prefix/` (where `prefix` is optional).
    #
    # For Amazon FSx for Lustre, the path can be an S3 bucket or prefix in
    # the format `s3://bucket-name/prefix/` (where `prefix` is optional).
    member data_repository_path : ::String, "DataRepositoryPath"

    # A boolean flag indicating whether an import data repository task to
    # import metadata should run after the data repository association is
    # created. The task runs if this flag is set to `true`.
    #
    # **Note:**
    #
    # `BatchImportMetaDataOnCreate` is not supported for data repositories
    # linked to an Amazon File Cache resource.
    member batch_import_meta_data_on_create : ::Bool, "BatchImportMetaDataOnCreate"

    # For files imported from a data repository, this value determines the
    # stripe count and maximum amount of data per file (in MiB) stored on a
    # single physical disk. The maximum number of disks that a single file
    # can be striped across is limited by the total number of disks that
    # make up the file system or cache.
    #
    # The default chunk size is 1,024 MiB (1 GiB) and can go as high as
    # 512,000 MiB (500 GiB). Amazon S3 objects have a maximum size of 5 TB.
    member imported_file_chunk_size : ::Int32, "ImportedFileChunkSize"

    # The configuration for an Amazon S3 data repository linked to an Amazon
    # FSx for Lustre file system with a data repository association.
    member s3 : AWS::FSx::S3DataRepositoryConfiguration, "S3"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The globally unique ID of the Amazon File Cache resource.
    member file_cache_id : ::String, "FileCacheId"

    # A path on the Amazon File Cache that points to a high-level directory
    # (such as `/ns1/`) or subdirectory (such as `/ns1/subdir/`) that will
    # be mapped 1-1 with `DataRepositoryPath`. The leading forward slash in
    # the path is required. Two data repository associations cannot have
    # overlapping cache paths. For example, if a data repository is
    # associated with cache path `/ns1/`, then you cannot link another data
    # repository with cache path `/ns1/ns2`.
    #
    # This path specifies the directory in your cache where files will be
    # exported from. This cache directory can be linked to only one data
    # repository (S3 or NFS) and no other data repository can be linked to
    # the directory.
    #
    # **Note:**
    #
    # The cache path can only be set to root (/) on an NFS DRA when
    # `DataRepositorySubdirectories` is specified. If you specify root (/)
    # as the cache path, you can create only one DRA on the cache.
    #
    # The cache path cannot be set to root (/) for an S3 DRA.
    member file_cache_path : ::String, "FileCachePath"

    # For Amazon File Cache, a list of NFS Exports that will be linked with
    # an NFS data repository association. All the subdirectories must be on
    # a single NFS file system. The Export paths are in the format
    # `/exportpath1`. To use this parameter, you must configure
    # `DataRepositoryPath` as the domain name of the NFS file system. The
    # NFS file system domain name in effect is the root of the
    # subdirectories. Note that `DataRepositorySubdirectories` is not
    # supported for S3 data repositories.
    member data_repository_subdirectories : ::Array(::String), "DataRepositorySubdirectories"

    # The configuration for an NFS data repository linked to an Amazon File
    # Cache resource with a data repository association.
    member nfs : AWS::FSx::NFSDataRepositoryConfiguration, "NFS"

    define_shape_methods
  end

  struct DataRepositoryAssociationNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No data repository associations were found based upon the supplied
  # parameters.
  class DataRepositoryAssociationNotFound < ServiceError
    json_error DataRepositoryAssociationNotFoundPayload, message: message, message_key: "Message"
  end

  # The data repository configuration object for Lustre file systems
  # returned in the response of the `CreateFileSystem` operation.
  #
  # This data type is not supported on file systems with a data repository
  # association. For file systems with a data repository association, see .
  class DataRepositoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the state of the file system's S3 durable data repository,
    # if it is configured with an S3 repository. The lifecycle can have the
    # following values:
    #
    # - `CREATING` - The data repository configuration between the FSx file
    #   system and the linked S3 data repository is being created. The data
    #   repository is unavailable.
    # - `AVAILABLE` - The data repository is available for use.
    # - `MISCONFIGURED` - Amazon FSx cannot automatically import updates
    #   from the S3 bucket until the data repository configuration is
    #   corrected. For more information, see [Troubleshooting a
    #   Misconfigured linked S3
    #   bucket](https://docs.aws.amazon.com/fsx/latest/LustreGuide/troubleshooting.html#troubleshooting-misconfigured-data-repository).
    # - `UPDATING` - The data repository is undergoing a customer initiated
    #   update and availability may be impacted.
    # - `FAILED` - The data repository is in a terminal state that cannot be
    #   recovered.
    member lifecycle : (AWS::FSx::DataRepositoryLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::DataRepositoryLifecycle

    # The import path to the Amazon S3 bucket (and optional prefix) that
    # you're using as the data repository for your FSx for Lustre file
    # system, for example `s3://import-bucket/optional-prefix`. If a prefix
    # is specified after the Amazon S3 bucket name, only object keys with
    # that prefix are loaded into the file system.
    member import_path : ::String, "ImportPath"

    # The export path to the Amazon S3 bucket (and prefix) that you are
    # using to store new and changed Lustre file system files in S3.
    member export_path : ::String, "ExportPath"

    # For files imported from a data repository, this value determines the
    # stripe count and maximum amount of data per file (in MiB) stored on a
    # single physical disk. The maximum number of disks that a single file
    # can be striped across is limited by the total number of disks that
    # make up the file system.
    #
    # The default chunk size is 1,024 MiB (1 GiB) and can go as high as
    # 512,000 MiB (500 GiB). Amazon S3 objects have a maximum size of 5 TB.
    member imported_file_chunk_size : ::Int32, "ImportedFileChunkSize"

    # Describes the file system's linked S3 data repository's
    # `AutoImportPolicy`. The AutoImportPolicy configures how Amazon FSx
    # keeps your file and directory listings up to date as you add or modify
    # objects in your linked S3 bucket. `AutoImportPolicy` can have the
    # following values:
    #
    # - `NONE` - (Default) AutoImport is off. Amazon FSx only updates file
    #   and directory listings from the linked S3 bucket when the file
    #   system is created. FSx does not update file and directory listings
    #   for any new or changed objects after choosing this option.
    # - `NEW` - AutoImport is on. Amazon FSx automatically imports directory
    #   listings of any new objects added to the linked S3 bucket that do
    #   not currently exist in the FSx file system.
    # - `NEW_CHANGED` - AutoImport is on. Amazon FSx automatically imports
    #   file and directory listings of any new objects added to the S3
    #   bucket and any existing objects that are changed in the S3 bucket
    #   after you choose this option.
    # - `NEW_CHANGED_DELETED` - AutoImport is on. Amazon FSx automatically
    #   imports file and directory listings of any new objects added to the
    #   S3 bucket, any existing objects that are changed in the S3 bucket,
    #   and any objects that were deleted in the S3 bucket.
    member auto_import_policy : (AWS::FSx::AutoImportPolicyType | ::String), "AutoImportPolicy", converter: AWS::FSx::Converters::AutoImportPolicyType

    member failure_details : AWS::FSx::DataRepositoryFailureDetails, "FailureDetails"

    define_shape_methods
  end

  # Provides detailed information about the data repository if its
  # `Lifecycle` is set to `MISCONFIGURED` or `FAILED`.
  class DataRepositoryFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DataRepositoryLifecycle, DataRepositoryLifecycle,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Misconfigured, "MISCONFIGURED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # A description of the data repository task.
  #
  # - You use import and export data repository tasks to perform bulk
  #   transfer operations between an Amazon FSx for Lustre file system and a
  #   linked data repository.
  # - You use release data repository tasks to release files that have been
  #   exported to a linked S3 bucket from your Amazon FSx for Lustre file
  #   system.
  # - An Amazon File Cache resource uses a task to automatically release
  #   files from the cache.
  #
  # To learn more about data repository tasks, see [Data Repository
  # Tasks](https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-repository-tasks.html).
  class DataRepositoryTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated, unique 17-digit ID of the data repository task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The lifecycle status of the data repository task, as follows:
    #
    # - `PENDING` - The task has not started.
    # - `EXECUTING` - The task is in process.
    # - `FAILED` - The task was not able to be completed. For example, there
    #   may be files the task failed to process. The
    #   DataRepositoryTaskFailureDetails property provides more information
    #   about task failures.
    # - `SUCCEEDED` - The task has completed successfully.
    # - `CANCELED` - The task was canceled and it did not complete.
    # - `CANCELING` - The task is in process of being canceled.
    #
    # **Note:**
    #
    # You cannot delete an FSx for Lustre file system if there are data
    # repository tasks for the file system in the `PENDING` or `EXECUTING`
    # states. Please retry when the data repository task is finished (with a
    # status of `CANCELED`, `SUCCEEDED`, or `FAILED`). You can use the
    # DescribeDataRepositoryTask action to monitor the task status. Contact
    # the FSx team if you need to delete your file system immediately.
    member lifecycle : (AWS::FSx::DataRepositoryTaskLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::DataRepositoryTaskLifecycle, required: true

    # **Required.**
    # The type of data repository task.
    #
    # - `EXPORT_TO_REPOSITORY` tasks export from your Amazon FSx for Lustre
    #   file system to a linked data repository.
    # - `IMPORT_METADATA_FROM_REPOSITORY` tasks import metadata changes from
    #   a linked S3 bucket to your Amazon FSx for Lustre file system.
    # - `RELEASE_DATA_FROM_FILESYSTEM` tasks release files in your Amazon
    #   FSx for Lustre file system that have been exported to a linked S3
    #   bucket and that meet your specified release criteria.
    # - `AUTO_RELEASE_DATA` tasks automatically release files from an Amazon
    #   File Cache resource.
    member type_ : (AWS::FSx::DataRepositoryTaskType | ::String), "Type", converter: AWS::FSx::Converters::DataRepositoryTaskType, required: true

    # **Required.**
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time the system began processing the task.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the system completed processing the task, populated after the
    # task is complete.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    member resource_arn : ::String, "ResourceARN"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The globally unique ID of the file system.
    member file_system_id : ::String, "FileSystemId"

    # An array of paths that specify the data for the data repository task
    # to process. For example, in an EXPORT_TO_REPOSITORY task, the paths
    # specify which data to export to the linked data repository.
    #
    # (Default) If `Paths` is not specified, Amazon FSx uses the file system
    # root directory.
    member paths : ::Array(::String), "Paths"

    # Failure message describing why the task failed, it is populated only
    # when `Lifecycle` is set to `FAILED`.
    member failure_details : AWS::FSx::DataRepositoryTaskFailureDetails, "FailureDetails"

    # Provides the status of the number of files that the task has processed
    # successfully and failed to process.
    member status : AWS::FSx::DataRepositoryTaskStatus, "Status"

    member report : AWS::FSx::CompletionReport, "Report"

    # Specifies the amount of data to release, in GiB, by an Amazon File
    # Cache AUTO_RELEASE_DATA task that automatically releases files from
    # the cache.
    member capacity_to_release : ::Int64, "CapacityToRelease"

    # The system-generated, unique ID of the cache.
    member file_cache_id : ::String, "FileCacheId"

    # The configuration that specifies the last accessed time criteria for
    # files that will be released from an Amazon FSx for Lustre file system.
    member release_configuration : AWS::FSx::ReleaseConfiguration, "ReleaseConfiguration"

    define_shape_methods
  end

  struct DataRepositoryTaskEndedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The data repository task could not be canceled because the task has
  # already ended.
  class DataRepositoryTaskEnded < ServiceError
    json_error DataRepositoryTaskEndedPayload, message: message, message_key: "Message"
  end

  struct DataRepositoryTaskExecutingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An existing data repository task is currently executing on the file
  # system. Wait until the existing task has completed, then create the new
  # task.
  class DataRepositoryTaskExecuting < ServiceError
    json_error DataRepositoryTaskExecutingPayload, message: message, message_key: "Message"
  end

  # Provides information about why a data repository task failed. Only
  # populated when the task `Lifecycle` is set to `FAILED`.
  class DataRepositoryTaskFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # (Optional) An array of filter objects you can use to filter the response
  # of data repository tasks you will see in the response. You can filter
  # the tasks returned in the response by one or more file system IDs, task
  # lifecycles, and by task type. A filter object consists of a filter
  # `Name`, and one or more `Values` for the filter.
  class DataRepositoryTaskFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the task property to use in filtering the tasks returned in
    # the response.
    #
    # - Use `file-system-id` to retrieve data repository tasks for specific
    #   file systems.
    # - Use `task-lifecycle` to retrieve data repository tasks with one or
    #   more specific lifecycle states, as follows: CANCELED, EXECUTING,
    #   FAILED, PENDING, and SUCCEEDED.
    member name : (AWS::FSx::DataRepositoryTaskFilterName | ::String), "Name", converter: AWS::FSx::Converters::DataRepositoryTaskFilterName

    # Use Values to include the specific file system IDs and task lifecycle
    # states for the filters you are using.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DataRepositoryTaskFilterName, DataRepositoryTaskFilterName,
    {FileSystemId, "file-system-id", ""},
    {TaskLifecycle, "task-lifecycle", ""},
    {DataRepoAssociationId, "data-repository-association-id", ""},
    {FileCacheId, "file-cache-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::DataRepositoryTaskLifecycle, DataRepositoryTaskLifecycle,
    {Pending, "PENDING", ""},
    {Executing, "EXECUTING", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Canceled, "CANCELED", ""},
    {Canceling, "CANCELING", ""},
  )

  struct DataRepositoryTaskNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The data repository task or tasks you specified could not be found.
  class DataRepositoryTaskNotFound < ServiceError
    json_error DataRepositoryTaskNotFoundPayload, message: message, message_key: "Message"
  end

  # Provides the task status showing a running total of the total number of
  # files to be processed, the number successfully processed, and the number
  # of files the task failed to process.
  class DataRepositoryTaskStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of files that the task will process. While a task is
    # executing, the sum of `SucceededCount` plus `FailedCount` may not
    # equal `TotalCount`. When the task is complete, `TotalCount` equals the
    # sum of `SucceededCount` plus `FailedCount`.
    member total_count : ::Int64, "TotalCount"

    # A running total of the number of files that the task has successfully
    # processed.
    member succeeded_count : ::Int64, "SucceededCount"

    # A running total of the number of files that the task failed to
    # process.
    member failed_count : ::Int64, "FailedCount"

    # The time at which the task status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The total amount of data, in GiB, released by an Amazon File Cache
    # AUTO_RELEASE_DATA task that automatically releases files from the
    # cache.
    member released_capacity : ::Int64, "ReleasedCapacity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DataRepositoryTaskType, DataRepositoryTaskType,
    {Export, "EXPORT_TO_REPOSITORY", ""},
    {Import, "IMPORT_METADATA_FROM_REPOSITORY", ""},
    {Eviction, "RELEASE_DATA_FROM_FILESYSTEM", ""},
    {AutoTriggeredEviction, "AUTO_RELEASE_DATA", ""},
  )

  # The request object for the `DeleteBackup` operation.
  class DeleteBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the backup that you want to delete.
    member backup_id : ::String, "BackupId", required: true

    # A string of up to 63 ASCII characters that Amazon FSx uses to ensure
    # idempotent deletion. This parameter is automatically filled on your
    # behalf when using the CLI or SDK.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response object for the `DeleteBackup` operation.
  class DeleteBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the backup that was deleted.
    member backup_id : ::String, "BackupId"

    # The lifecycle status of the backup. If the `DeleteBackup` operation is
    # successful, the status is `DELETED`.
    member lifecycle : (AWS::FSx::BackupLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::BackupLifecycle

    define_shape_methods
  end

  class DeleteClusterPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the cluster peer that you are deleting.
    member cluster_peer_id : ::String, "ClusterPeerId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteClusterPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cluster peer that's being deleted.
    member cluster_peer_id : ::String, "ClusterPeerId"

    # The lifecycle state of the cluster peer being deleted. If the
    # `DeleteClusterPeer` operation is successful, this value is `DELETING`.
    member lifecycle : (AWS::FSx::ClusterPeerLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::ClusterPeerLifecycle

    define_shape_methods
  end

  class DeleteDataRepositoryAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the data repository association that you want to delete.
    member association_id : ::String, "AssociationId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    # Set to `true` to delete the data in the file system that corresponds
    # to the data repository association.
    member delete_data_in_file_system : ::Bool, "DeleteDataInFileSystem"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteDataRepositoryAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the data repository association being deleted.
    member association_id : ::String, "AssociationId"

    # Describes the lifecycle state of the data repository association being
    # deleted.
    member lifecycle : (AWS::FSx::DataRepositoryLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::DataRepositoryLifecycle

    # Indicates whether data in the file system that corresponds to the data
    # repository association is being deleted. Default is `false`.
    member delete_data_in_file_system : ::Bool, "DeleteDataInFileSystem"

    define_shape_methods
  end

  class DeleteFileCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cache that's being deleted.
    member file_cache_id : ::String, "FileCacheId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteFileCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cache that's being deleted.
    member file_cache_id : ::String, "FileCacheId"

    # The cache lifecycle for the deletion request. If the `DeleteFileCache`
    # operation is successful, this status is `DELETING`.
    member lifecycle : (AWS::FSx::FileCacheLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::FileCacheLifecycle

    define_shape_methods
  end

  # The configuration object for the Amazon FSx for Lustre file system being
  # deleted in the `DeleteFileSystem` operation.
  class DeleteFileSystemLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set `SkipFinalBackup` to false if you want to take a final backup of
    # the file system you are deleting. By default, Amazon FSx will not take
    # a final backup on your behalf when the `DeleteFileSystem` operation is
    # invoked. (Default = true)
    #
    # **Note:**
    #
    # The `fsx:CreateBackup` permission is required if you set
    # `SkipFinalBackup` to `false` in order to delete the file system and
    # take a final backup.
    member skip_final_backup : ::Bool, "SkipFinalBackup"

    # Use if `SkipFinalBackup` is set to `false`, and you want to apply an
    # array of tags to the final backup. If you have set the file system
    # property `CopyTagsToBackups` to true, and you specify one or more
    # `FinalBackupTags` when deleting a file system, Amazon FSx will not
    # copy any existing file system tags to the backup.
    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  # The response object for the Amazon FSx for Lustre file system being
  # deleted in the `DeleteFileSystem` operation.
  class DeleteFileSystemLustreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the final backup for this file system.
    member final_backup_id : ::String, "FinalBackupId"

    # The set of tags applied to the final backup.
    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  # The configuration object for the Amazon FSx for OpenZFS file system used
  # in the `DeleteFileSystem` operation.
  class DeleteFileSystemOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # By default, Amazon FSx for OpenZFS takes a final backup on your behalf
    # when the `DeleteFileSystem` operation is invoked. Doing this helps
    # protect you from data loss, and we highly recommend taking the final
    # backup. If you want to skip taking a final backup, set this value to
    # `true`.
    member skip_final_backup : ::Bool, "SkipFinalBackup"

    # A list of tags to apply to the file system's final backup.
    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    # To delete a file system if there are child volumes present below the
    # root volume, use the string `DELETE_CHILD_VOLUMES_AND_SNAPSHOTS`. If
    # your file system has child volumes and you don't use this option, the
    # delete request will fail.
    member options : ::Array((AWS::FSx::DeleteFileSystemOpenZFSOption | ::String)), "Options", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::DeleteFileSystemOpenZFSOption)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DeleteFileSystemOpenZFSOption, DeleteFileSystemOpenZFSOption,
    {DeleteChildVolumesAndSnapshots, "DELETE_CHILD_VOLUMES_AND_SNAPSHOTS", ""},
  )

  # The response object for the Amazon FSx for OpenZFS file system that's
  # being deleted in the `DeleteFileSystem` operation.
  class DeleteFileSystemOpenZFSResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member final_backup_id : ::String, "FinalBackupId"

    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  # The request object for `DeleteFileSystem` operation.
  class DeleteFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the file system that you want to delete.
    member file_system_id : ::String, "FileSystemId", required: true

    # A string of up to 63 ASCII characters that Amazon FSx uses to ensure
    # idempotent deletion. This token is automatically filled on your behalf
    # when using the Command Line Interface (CLI) or an Amazon Web Services
    # SDK.
    member client_request_token : ::String, "ClientRequestToken"

    member windows_configuration : AWS::FSx::DeleteFileSystemWindowsConfiguration, "WindowsConfiguration"

    member lustre_configuration : AWS::FSx::DeleteFileSystemLustreConfiguration, "LustreConfiguration"

    # The configuration object for the OpenZFS file system used in the
    # `DeleteFileSystem` operation.
    member open_zfs_configuration : AWS::FSx::DeleteFileSystemOpenZFSConfiguration, "OpenZFSConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response object for the `DeleteFileSystem` operation.
  class DeleteFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the file system that's being deleted.
    member file_system_id : ::String, "FileSystemId"

    # The file system lifecycle for the deletion request. If the
    # `DeleteFileSystem` operation is successful, this status is `DELETING`.
    member lifecycle : (AWS::FSx::FileSystemLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::FileSystemLifecycle

    member windows_response : AWS::FSx::DeleteFileSystemWindowsResponse, "WindowsResponse"

    member lustre_response : AWS::FSx::DeleteFileSystemLustreResponse, "LustreResponse"

    # The response object for the OpenZFS file system that's being deleted
    # in the `DeleteFileSystem` operation.
    member open_zfs_response : AWS::FSx::DeleteFileSystemOpenZFSResponse, "OpenZFSResponse"

    define_shape_methods
  end

  # The configuration object for the Microsoft Windows file system used in
  # the `DeleteFileSystem` operation.
  class DeleteFileSystemWindowsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # By default, Amazon FSx for Windows takes a final backup on your behalf
    # when the `DeleteFileSystem` operation is invoked. Doing this helps
    # protect you from data loss, and we highly recommend taking the final
    # backup. If you want to skip this backup, use this flag to do so.
    member skip_final_backup : ::Bool, "SkipFinalBackup"

    # A set of tags for your final backup.
    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  # The response object for the Microsoft Windows file system used in the
  # `DeleteFileSystem` operation.
  class DeleteFileSystemWindowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the final backup for this file system.
    member final_backup_id : ::String, "FinalBackupId"

    # The set of tags applied to the final backup.
    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DeleteOpenZFSVolumeOption, DeleteOpenZFSVolumeOption,
    {DeleteChildVolumesAndSnapshots, "DELETE_CHILD_VOLUMES_AND_SNAPSHOTS", ""},
  )

  class DeleteSnapmirrorPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SnapMirror policy that you are deleting.
    member snapmirror_policy_id : ::String, "SnapmirrorPolicyId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSnapmirrorPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SnapMirror policy that's being deleted.
    member snapmirror_policy_id : ::String, "SnapmirrorPolicyId"

    # The lifecycle state of the SnapMirror policy being deleted. If the
    # `DeleteSnapmirrorPolicy` operation is successful, this value is
    # `DELETING`.
    member lifecycle : (AWS::FSx::SnapmirrorPolicyLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapmirrorPolicyLifecycle

    define_shape_methods
  end

  class DeleteSnapmirrorRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SnapMirror relationship that you are deleting.
    member snapmirror_relationship_id : ::String, "SnapmirrorRelationshipId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSnapmirrorRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SnapMirror relationship that's being deleted.
    member snapmirror_relationship_id : ::String, "SnapmirrorRelationshipId"

    # The lifecycle state of the SnapMirror relationship being deleted. If
    # the `DeleteSnapmirrorRelationship` operation is successful, this value
    # is `DELETING`.
    member lifecycle : (AWS::FSx::SnapmirrorRelationshipLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapmirrorRelationshipLifecycle

    define_shape_methods
  end

  class DeleteSnapshotPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the snapshot policy that you are deleting.
    member snapshot_policy_id : ::String, "SnapshotPolicyId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSnapshotPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the snapshot policy that's being deleted.
    member snapshot_policy_id : ::String, "SnapshotPolicyId"

    # The lifecycle state of the snapshot policy being deleted. If the
    # `DeleteSnapshotPolicy` operation is successful, this value is
    # `DELETING`.
    member lifecycle : (AWS::FSx::SnapshotPolicyLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapshotPolicyLifecycle

    define_shape_methods
  end

  class DeleteSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the snapshot that you want to delete.
    member snapshot_id : ::String, "SnapshotId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted snapshot.
    member snapshot_id : ::String, "SnapshotId"

    # The lifecycle status of the snapshot. If the `DeleteSnapshot`
    # operation is successful, this status is `DELETING`.
    member lifecycle : (AWS::FSx::SnapshotLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapshotLifecycle

    define_shape_methods
  end

  class DeleteStorageVirtualMachinePeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SVM peer that you are deleting.
    member storage_virtual_machine_peer_id : ::String, "StorageVirtualMachinePeerId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteStorageVirtualMachinePeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SVM peer that's being deleted.
    member storage_virtual_machine_peer_id : ::String, "StorageVirtualMachinePeerId"

    # The lifecycle state of the SVM peer being deleted. If the
    # `DeleteStorageVirtualMachinePeer` operation is successful, this value
    # is `DELETING`.
    member lifecycle : (AWS::FSx::StorageVirtualMachinePeerLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::StorageVirtualMachinePeerLifecycle

    define_shape_methods
  end

  class DeleteStorageVirtualMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SVM that you want to delete.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteStorageVirtualMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SVM Amazon FSx is deleting.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # Describes the lifecycle state of the SVM being deleted.
    member lifecycle : (AWS::FSx::StorageVirtualMachineLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::StorageVirtualMachineLifecycle

    define_shape_methods
  end

  # Use to specify skipping a final backup, adding tags to a final backup,
  # or bypassing the retention period of an FSx for ONTAP SnapLock
  # Enterprise volume when deleting an FSx for ONTAP volume.
  class DeleteVolumeOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set to true if you want to skip taking a final backup of the volume
    # you are deleting.
    member skip_final_backup : ::Bool, "SkipFinalBackup"

    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    # Setting this to `true` allows a SnapLock administrator to delete an
    # FSx for ONTAP SnapLock Enterprise volume with unexpired write once,
    # read many (WORM) files. The IAM permission
    # `fsx:BypassSnaplockEnterpriseRetention` is also required to delete
    # SnapLock Enterprise volumes with unexpired WORM files. The default
    # value is `false`.
    #
    # For more information, see [Deleting a SnapLock
    # volume](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-delete-volume.html).
    member bypass_snaplock_enterprise_retention : ::Bool, "BypassSnaplockEnterpriseRetention"

    define_shape_methods
  end

  # The response object for the Amazon FSx for NetApp ONTAP volume being
  # deleted in the `DeleteVolume` operation.
  class DeleteVolumeOntapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member final_backup_id : ::String, "FinalBackupId"

    member final_backup_tags : ::Array(AWS::FSx::Tag), "FinalBackupTags"

    define_shape_methods
  end

  # A value that specifies whether to delete all child volumes and
  # snapshots.
  class DeleteVolumeOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To delete the volume's child volumes, snapshots, and clones, use the
    # string `DELETE_CHILD_VOLUMES_AND_SNAPSHOTS`.
    member options : ::Array((AWS::FSx::DeleteOpenZFSVolumeOption | ::String)), "Options", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::DeleteOpenZFSVolumeOption)

    define_shape_methods
  end

  class DeleteVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the volume that you are deleting.
    member volume_id : ::String, "VolumeId", required: true

    # For Amazon FSx for ONTAP volumes, specify whether to take a final
    # backup of the volume and apply tags to the backup. To apply tags to
    # the backup, you must have the `fsx:TagResource` permission.
    member ontap_configuration : AWS::FSx::DeleteVolumeOntapConfiguration, "OntapConfiguration"

    # For Amazon FSx for OpenZFS volumes, specify whether to delete all
    # child volumes and snapshots.
    member open_zfs_configuration : AWS::FSx::DeleteVolumeOpenZFSConfiguration, "OpenZFSConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the volume that's being deleted.
    member volume_id : ::String, "VolumeId"

    # The lifecycle state of the volume being deleted. If the `DeleteVolume`
    # operation is successful, this value is `DELETING`.
    member lifecycle : (AWS::FSx::VolumeLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::VolumeLifecycle

    # Returned after a `DeleteVolume` request, showing the status of the
    # delete request.
    member ontap_response : AWS::FSx::DeleteVolumeOntapResponse, "OntapResponse"

    define_shape_methods
  end

  # The request object for the `DescribeBackups` operation.
  class DescribeBackupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the backups that you want to retrieve. This parameter value
    # overrides any filters. If any IDs aren't found, a `BackupNotFound`
    # error occurs.
    member backup_ids : ::Array(::String), "BackupIds"

    # The filters structure. The supported names are `file-system-id`,
    # `backup-type`, `file-system-type`, and `volume-id`.
    member filters : ::Array(AWS::FSx::Filter), "Filters"

    # Maximum number of backups to return in the response. This parameter
    # value must be greater than 0. The number of items that Amazon FSx
    # returns is the minimum of the `MaxResults` parameter specified in the
    # request and the service's internal maximum number of items per page.
    member max_results : ::Int32, "MaxResults"

    # An opaque pagination token returned from a previous `DescribeBackups`
    # operation. If a token is present, the operation continues the list
    # from where the returning call left off.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Response object for the `DescribeBackups` operation.
  class DescribeBackupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of backups.
    member backups : ::Array(AWS::FSx::Backup), "Backups"

    # A `NextToken` value is present if there are more backups than returned
    # in the response. You can use the `NextToken` value in the subsequent
    # request to fetch the backups.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backups="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeClusterPeersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the cluster peers that you want to retrieve. If you also
    # specify `Filters`, only cluster peers that match both the IDs and the
    # filters are returned. If any IDs aren't found, or if a filter excludes
    # any of them, a `ClusterPeerNotFound` error occurs.
    member cluster_peer_ids : ::Array(::String), "ClusterPeerIds"

    # The filters structure. The supported name is `file-system-id`.
    member filters : ::Array(AWS::FSx::ClusterPeerFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeClusterPeersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes each cluster peer returned by the `DescribeClusterPeers`
    # operation.
    member cluster_peers : ::Array(AWS::FSx::ClusterPeer), "ClusterPeers"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDataRepositoryAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # IDs of the data repository associations whose descriptions you want to
    # retrieve (String).
    member association_ids : ::Array(::String), "AssociationIds"

    member filters : ::Array(AWS::FSx::Filter), "Filters"

    # The maximum number of resources to return in the response. This value
    # must be an integer greater than zero.
    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDataRepositoryAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of one or more data repository association descriptions.
    member associations : ::Array(AWS::FSx::DataRepositoryAssociation), "Associations"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDataRepositoryTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) IDs of the tasks whose descriptions you want to retrieve
    # (String).
    member task_ids : ::Array(::String), "TaskIds"

    # (Optional) You can use filters to narrow the
    # `DescribeDataRepositoryTasks` response to include just tasks for
    # specific file systems, or tasks in a specific lifecycle state.
    member filters : ::Array(AWS::FSx::DataRepositoryTaskFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDataRepositoryTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of data repository task descriptions returned.
    member data_repository_tasks : ::Array(AWS::FSx::DataRepositoryTask), "DataRepositoryTasks"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFileCachesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # IDs of the caches whose descriptions you want to retrieve (String).
    member file_cache_ids : ::Array(::String), "FileCacheIds"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFileCachesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object for the `DescribeFileCaches` operation.
    member file_caches : ::Array(AWS::FSx::FileCache), "FileCaches"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request object for `DescribeFileSystemAliases` operation.
  class DescribeFileSystemAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the file system to return the associated DNS aliases for
    # (String).
    member file_system_id : ::String, "FileSystemId", required: true

    # Maximum number of DNS aliases to return in the response (integer).
    # This parameter value must be greater than 0. The number of items that
    # Amazon FSx returns is the minimum of the `MaxResults` parameter
    # specified in the request and the service's internal maximum number of
    # items per page.
    member max_results : ::Int32, "MaxResults"

    # Opaque pagination token returned from a previous
    # `DescribeFileSystemAliases` operation (String). If a token is included
    # in the request, the action continues the list from where the previous
    # returning call left off.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response object for `DescribeFileSystemAliases` operation.
  class DescribeFileSystemAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of one or more DNS aliases currently associated with the
    # specified file system.
    member aliases : ::Array(AWS::FSx::Alias), "Aliases"

    # Present if there are more DNS aliases than returned in the response
    # (String). You can use the `NextToken` value in a later request to
    # fetch additional descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request object for `DescribeFileSystems` operation.
  class DescribeFileSystemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # IDs of the file systems whose descriptions you want to retrieve
    # (String).
    member file_system_ids : ::Array(::String), "FileSystemIds"

    # Maximum number of file systems to return in the response (integer).
    # This parameter value must be greater than 0. The number of items that
    # Amazon FSx returns is the minimum of the `MaxResults` parameter
    # specified in the request and the service's internal maximum number of
    # items per page.
    member max_results : ::Int32, "MaxResults"

    # Opaque pagination token returned from a previous `DescribeFileSystems`
    # operation (String). If a token present, the operation continues the
    # list from where the returning call left off.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The response object for `DescribeFileSystems` operation.
  class DescribeFileSystemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of file system descriptions.
    member file_systems : ::Array(AWS::FSx::FileSystem), "FileSystems"

    # Present if there are more file systems than returned in the response
    # (String). You can use the `NextToken` value in the later request to
    # fetch the descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_systems="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeS3AccessPointAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the S3 access point attachments whose descriptions you
    # want to retrieve.
    member names : ::Array(::String), "Names"

    # Enter a filter Name and Values pair to view a select set of S3 access
    # point attachments.
    member filters : ::Array(AWS::FSx::S3AccessPointAttachmentsFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeS3AccessPointAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of S3 access point attachments returned after a successful
    # `DescribeS3AccessPointAttachments` operation.
    member s3_access_point_attachments : ::Array(AWS::FSx::S3AccessPointAttachment), "S3AccessPointAttachments"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSharedVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeSharedVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether participant accounts can create FSx for ONTAP
    # Multi-AZ file systems in shared subnets.
    member enable_fsx_route_table_updates_from_participant_accounts : ::String, "EnableFsxRouteTableUpdatesFromParticipantAccounts"

    define_shape_methods
  end

  class DescribeSnapmirrorPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the SnapMirror policies that you want to retrieve. If you
    # also specify `Filters`, only SnapMirror policies that match both the
    # IDs and the filters are returned. If any IDs aren't found, or if a
    # filter excludes any of them, a `SnapmirrorPolicyNotFound` error
    # occurs.
    member snapmirror_policy_ids : ::Array(::String), "SnapmirrorPolicyIds"

    # The filters structure. The supported names are `file-system-id` or
    # `storage-virtual-machine-id`.
    member filters : ::Array(AWS::FSx::SnapmirrorPolicyFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapmirrorPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes each SnapMirror policy returned by the
    # `DescribeSnapmirrorPolicies` operation.
    member snapmirror_policies : ::Array(AWS::FSx::SnapmirrorPolicy), "SnapmirrorPolicies"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapmirrorRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the SnapMirror relationships that you want to retrieve. If
    # you also specify `Filters`, only SnapMirror relationships that match
    # both the IDs and the filters are returned. If any IDs aren't found, or
    # if a filter excludes any of them, a `SnapmirrorRelationshipNotFound`
    # error occurs.
    member snapmirror_relationship_ids : ::Array(::String), "SnapmirrorRelationshipIds"

    # The filters structure. The supported names are `file-system-id` or
    # `destination-volume-id`.
    member filters : ::Array(AWS::FSx::SnapmirrorRelationshipFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapmirrorRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes each SnapMirror relationship returned by the
    # `DescribeSnapmirrorRelationships` operation.
    member snapmirror_relationships : ::Array(AWS::FSx::SnapmirrorRelationship), "SnapmirrorRelationships"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapshotPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the snapshot policies that you want to retrieve. If you
    # also specify `Filters`, only snapshot policies that match both the IDs
    # and the filters are returned. If any IDs aren't found, or if a filter
    # excludes any of them, a `SnapshotPolicyNotFound` error occurs.
    member snapshot_policy_ids : ::Array(::String), "SnapshotPolicyIds"

    # The filters structure. The supported names are `file-system-id` or
    # `storage-virtual-machine-id`.
    member filters : ::Array(AWS::FSx::SnapshotPolicyFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapshotPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes each snapshot policy returned by the
    # `DescribeSnapshotPolicies` operation.
    member snapshot_policies : ::Array(AWS::FSx::SnapshotPolicy), "SnapshotPolicies"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the snapshots that you want to retrieve. You can include
    # snapshots of Amazon FSx for OpenZFS and Amazon FSx for NetApp ONTAP
    # volumes in the same request. If you also specify `Filters`, only
    # snapshots that match both the IDs and the filters are returned. If any
    # IDs aren't found, or if a filter excludes any of them, a
    # `SnapshotNotFound` error occurs.
    member snapshot_ids : ::Array(::String), "SnapshotIds"

    # The filters structure. The supported names are `file-system-id` or
    # `volume-id`.
    member filters : ::Array(AWS::FSx::SnapshotFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    # Set to `false` (default) if you want to only see the snapshots owned
    # by your Amazon Web Services account. Set to `true` if you want to see
    # the snapshots in your account and the ones shared with you from
    # another account.
    member include_shared : ::Bool, "IncludeShared"

    define_shape_methods
  end

  class DescribeSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of snapshots.
    member snapshots : ::Array(AWS::FSx::Snapshot), "Snapshots"

    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshots="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeStorageVirtualMachinePeersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the SVM peers that you want to retrieve. If you also
    # specify `Filters`, only SVM peers that match both the IDs and the
    # filters are returned. If any IDs aren't found, or if a filter excludes
    # any of them, a `StorageVirtualMachinePeerNotFound` error occurs.
    member storage_virtual_machine_peer_ids : ::Array(::String), "StorageVirtualMachinePeerIds"

    # The filters structure. The supported names are `file-system-id` or
    # `storage-virtual-machine-id`.
    member filters : ::Array(AWS::FSx::StorageVirtualMachinePeerFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStorageVirtualMachinePeersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes each SVM peer returned by the
    # `DescribeStorageVirtualMachinePeers` operation.
    member storage_virtual_machine_peers : ::Array(AWS::FSx::StorageVirtualMachinePeer), "StorageVirtualMachinePeers"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStorageVirtualMachinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enter the ID of one or more SVMs that you want to view.
    member storage_virtual_machine_ids : ::Array(::String), "StorageVirtualMachineIds"

    # Enter a filter name:value pair to view a select set of SVMs.
    member filters : ::Array(AWS::FSx::StorageVirtualMachineFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeStorageVirtualMachinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `DescribeStorageVirtualMachines`
    # operation, describing each SVM.
    member storage_virtual_machines : ::Array(AWS::FSx::StorageVirtualMachine), "StorageVirtualMachines"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeVolumesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the volumes whose descriptions you want to retrieve.
    member volume_ids : ::Array(::String), "VolumeIds"

    # Enter a filter `Name` and `Values` pair to view a select set of
    # volumes.
    member filters : ::Array(AWS::FSx::VolumeFilter), "Filters"

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeVolumesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `DescribeVolumes` operation, describing
    # each volume.
    member volumes : ::Array(AWS::FSx::Volume), "Volumes"

    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volumes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DetachAndDeleteS3AccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The name of the S3 access point attachment that you want to delete.
    member name : ::String, "Name", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DetachAndDeleteS3AccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lifecycle status of the S3 access point attachment.
    member lifecycle : (AWS::FSx::S3AccessPointAttachmentLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::S3AccessPointAttachmentLifecycle

    # The name of the S3 access point attachment being deleted.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The request object of DNS aliases to disassociate from an Amazon FSx for
  # Windows File Server file system.
  class DisassociateFileSystemAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies the file system from which to disassociate the DNS aliases.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # An array of one or more DNS alias names to disassociate, or remove,
    # from the file system.
    member aliases : ::Array(::String), "Aliases", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The system generated response showing the DNS aliases that Amazon FSx is
  # attempting to disassociate from the file system. Use the API operation
  # to monitor the status of the aliases Amazon FSx is removing from the
  # file system.
  class DisassociateFileSystemAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of one or more DNS aliases that Amazon FSx is attempting to
    # disassociate from the file system.
    member aliases : ::Array(AWS::FSx::Alias), "Aliases"

    define_shape_methods
  end

  # The SSD IOPS (input/output operations per second) configuration for an
  # Amazon FSx for NetApp ONTAP, Amazon FSx for Windows File Server, or FSx
  # for OpenZFS file system. By default, Amazon FSx automatically provisions
  # 3 IOPS per GB of storage capacity. You can provision additional IOPS per
  # GB of storage. The configuration consists of the total number of
  # provisioned SSD IOPS and how it is was provisioned, or the mode (by the
  # customer or by Amazon FSx).
  class DiskIopsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the file system is using the `AUTOMATIC` setting of
    # SSD IOPS of 3 IOPS per GB of storage capacity, or if it using a
    # `USER_PROVISIONED` value.
    member mode : (AWS::FSx::DiskIopsConfigurationMode | ::String), "Mode", converter: AWS::FSx::Converters::DiskIopsConfigurationMode

    # The total number of SSD IOPS provisioned for the file system.
    #
    # The minimum and maximum values for this property depend on the value
    # of `HAPairs` and `StorageCapacity`. The minimum value is calculated as
    # `StorageCapacity` * 3 * `HAPairs` (3 IOPS per GB of
    # `StorageCapacity`). The maximum value is calculated as 200,000 *
    # `HAPairs`.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) if the
    # value of `Iops` is outside of the minimum or maximum values.
    member iops : ::Int64, "Iops"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::DiskIopsConfigurationMode, DiskIopsConfigurationMode,
    {Automatic, "AUTOMATIC", ""},
    {UserProvisioned, "USER_PROVISIONED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::DriveCacheType, DriveCacheType,
    {None, "NONE", ""},
    {Read, "READ", ""},
  )

  # Defines the minimum amount of time since last access for a file to be
  # eligible for release. Only files that have been exported to S3 and that
  # were last accessed or modified before this point-in-time are eligible to
  # be released from the Amazon FSx for Lustre file system.
  class DurationSinceLastAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unit of time used by the `Value` parameter to determine if a file
    # can be released, based on when it was last accessed. `DAYS` is the
    # only supported value. This is a required parameter.
    member unit : (AWS::FSx::Unit | ::String), "Unit", converter: AWS::FSx::Converters::Unit

    # An integer that represents the minimum amount of time (in days) since
    # a file was last accessed in the file system. Only exported files with
    # a `MAX(atime, ctime, mtime)` timestamp that is more than this amount
    # of time in the past (relative to the task create time) will be
    # released. The default of `Value` is `0`. This is a required parameter.
    #
    # **Note:**
    #
    # If an exported file meets the last accessed time criteria, its file or
    # directory path must also be specified in the `Paths` parameter of the
    # operation in order for the file to be released.
    member value : ::Int64, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::EventType, EventType,
    {New, "NEW", ""},
    {Changed, "CHANGED", ""},
    {Deleted, "DELETED", ""},
  )

  # A description of a specific Amazon File Cache resource, which is a
  # response object from the `DescribeFileCaches` operation.
  class FileCache
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member owner_id : ::String, "OwnerId"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The system-generated, unique ID of the cache.
    member file_cache_id : ::String, "FileCacheId"

    # The type of cache, which must be `LUSTRE`.
    member file_cache_type : (AWS::FSx::FileCacheType | ::String), "FileCacheType", converter: AWS::FSx::Converters::FileCacheType

    # The Lustre version of the cache, which must be `2.12`.
    member file_cache_type_version : ::String, "FileCacheTypeVersion"

    # The lifecycle status of the cache. The following are the possible
    # values and what they mean:
    #
    # - `AVAILABLE` - The cache is in a healthy state, and is reachable and
    #   available for use.
    # - `CREATING` - The new cache is being created.
    # - `DELETING` - An existing cache is being deleted.
    # - `UPDATING` - The cache is undergoing a customer-initiated update.
    # - `FAILED` - An existing cache has experienced an unrecoverable
    #   failure. When creating a new cache, the cache was unable to be
    #   created.
    member lifecycle : (AWS::FSx::FileCacheLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::FileCacheLifecycle

    # A structure providing details of any failures that occurred.
    member failure_details : AWS::FSx::FileCacheFailureDetails, "FailureDetails"

    # The storage capacity of the cache in gibibytes (GiB).
    member storage_capacity : ::Int32, "StorageCapacity"

    member vpc_id : ::String, "VpcId"

    member subnet_ids : ::Array(::String), "SubnetIds"

    member network_interface_ids : ::Array(::String), "NetworkInterfaceIds"

    # The Domain Name System (DNS) name for the cache.
    member dns_name : ::String, "DNSName"

    # Specifies the ID of the Key Management Service (KMS) key to use for
    # encrypting data on an Amazon File Cache. If a `KmsKeyId` isn't
    # specified, the Amazon FSx-managed KMS key for your account is used.
    # For more information, see
    # [Encrypt](https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html)
    # in the *Key Management Service API Reference*.
    member kms_key_id : ::String, "KmsKeyId"

    member resource_arn : ::String, "ResourceARN"

    # The configuration for the Amazon File Cache resource.
    member lustre_configuration : AWS::FSx::FileCacheLustreConfiguration, "LustreConfiguration"

    # A list of IDs of data repository associations that are associated with
    # this cache.
    member data_repository_association_ids : ::Array(::String), "DataRepositoryAssociationIds"

    define_shape_methods
  end

  # The response object for the Amazon File Cache resource being created in
  # the `CreateFileCache` operation.
  class FileCacheCreating
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member owner_id : ::String, "OwnerId"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The system-generated, unique ID of the cache.
    member file_cache_id : ::String, "FileCacheId"

    # The type of cache, which must be `LUSTRE`.
    member file_cache_type : (AWS::FSx::FileCacheType | ::String), "FileCacheType", converter: AWS::FSx::Converters::FileCacheType

    # The Lustre version of the cache, which must be `2.12`.
    member file_cache_type_version : ::String, "FileCacheTypeVersion"

    # The lifecycle status of the cache. The following are the possible
    # values and what they mean:
    #
    # - `AVAILABLE` - The cache is in a healthy state, and is reachable and
    #   available for use.
    # - `CREATING` - The new cache is being created.
    # - `DELETING` - An existing cache is being deleted.
    # - `UPDATING` - The cache is undergoing a customer-initiated update.
    # - `FAILED` - An existing cache has experienced an unrecoverable
    #   failure. When creating a new cache, the cache was unable to be
    #   created.
    member lifecycle : (AWS::FSx::FileCacheLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::FileCacheLifecycle

    # A structure providing details of any failures that occurred in
    # creating a cache.
    member failure_details : AWS::FSx::FileCacheFailureDetails, "FailureDetails"

    # The storage capacity of the cache in gibibytes (GiB).
    member storage_capacity : ::Int32, "StorageCapacity"

    member vpc_id : ::String, "VpcId"

    member subnet_ids : ::Array(::String), "SubnetIds"

    member network_interface_ids : ::Array(::String), "NetworkInterfaceIds"

    # The Domain Name System (DNS) name for the cache.
    member dns_name : ::String, "DNSName"

    # Specifies the ID of the Key Management Service (KMS) key to use for
    # encrypting data on an Amazon File Cache. If a `KmsKeyId` isn't
    # specified, the Amazon FSx-managed KMS key for your account is used.
    # For more information, see
    # [Encrypt](https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html)
    # in the *Key Management Service API Reference*.
    member kms_key_id : ::String, "KmsKeyId"

    member resource_arn : ::String, "ResourceARN"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # A boolean flag indicating whether tags for the cache should be copied
    # to data repository associations.
    member copy_tags_to_data_repository_associations : ::Bool, "CopyTagsToDataRepositoryAssociations"

    # The configuration for the Amazon File Cache resource.
    member lustre_configuration : AWS::FSx::FileCacheLustreConfiguration, "LustreConfiguration"

    # A list of IDs of data repository associations that are associated with
    # this cache.
    member data_repository_association_ids : ::Array(::String), "DataRepositoryAssociationIds"

    define_shape_methods
  end

  # The configuration for a data repository association (DRA) to be created
  # during the Amazon File Cache resource creation. The DRA links the cache
  # to either an Amazon S3 bucket or prefix, or a Network File System (NFS)
  # data repository that supports the NFSv3 protocol.
  #
  # The DRA does not support automatic import or automatic export.
  class FileCacheDataRepositoryAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A path on the cache that points to a high-level directory (such as
    # `/ns1/`) or subdirectory (such as `/ns1/subdir/`) that will be mapped
    # 1-1 with `DataRepositoryPath`. The leading forward slash in the name
    # is required. Two data repository associations cannot have overlapping
    # cache paths. For example, if a data repository is associated with
    # cache path `/ns1/`, then you cannot link another data repository with
    # cache path `/ns1/ns2`.
    #
    # This path specifies where in your cache files will be exported from.
    # This cache directory can be linked to only one data repository, and no
    # data repository other can be linked to the directory.
    #
    # **Note:**
    #
    # The cache path can only be set to root (/) on an NFS DRA when
    # `DataRepositorySubdirectories` is specified. If you specify root (/)
    # as the cache path, you can create only one DRA on the cache.
    #
    # The cache path cannot be set to root (/) for an S3 DRA.
    member file_cache_path : ::String, "FileCachePath", required: true

    # **Required.**
    # The path to the S3 or NFS data repository that links to the cache. You
    # must provide one of the following paths:
    #
    # - The path can be an NFS data repository that links to the cache. The
    #   path can be in one of two formats: If you are not using the
    #   `DataRepositorySubdirectories` parameter, the path is to an NFS
    #   Export directory (or one of its subdirectories) in the format
    #   `nfs://nfs-domain-name/exportpath`. You can therefore link a single
    #   NFS Export to a single data repository association.
    # - If you are using the `DataRepositorySubdirectories` parameter, the
    #   path is the domain name of the NFS file system in the format
    #   `nfs://filer-domain-name`, which indicates the root of the
    #   subdirectories specified with the `DataRepositorySubdirectories`
    #   parameter.
    #
    # The path can be an S3 bucket or prefix in the format
    # `s3://bucket-name/prefix/` (where `prefix` is optional).
    member data_repository_path : ::String, "DataRepositoryPath", required: true

    # A list of NFS Exports that will be linked with this data repository
    # association. The Export paths are in the format `/exportpath1`. To use
    # this parameter, you must configure `DataRepositoryPath` as the domain
    # name of the NFS file system. The NFS file system domain name in effect
    # is the root of the subdirectories. Note that
    # `DataRepositorySubdirectories` is not supported for S3 data
    # repositories.
    member data_repository_subdirectories : ::Array(::String), "DataRepositorySubdirectories"

    # The configuration for a data repository association that links an
    # Amazon File Cache resource to an NFS data repository.
    member nfs : AWS::FSx::FileCacheNFSConfiguration, "NFS"

    define_shape_methods
  end

  # A structure providing details of any failures that occurred.
  class FileCacheFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing any failures that occurred.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::FileCacheLifecycle, FileCacheLifecycle,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
  )

  # The configuration for the Amazon File Cache resource.
  class FileCacheLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Per unit storage throughput represents the megabytes per second of
    # read or write throughput per 1 tebibyte of storage provisioned. Cache
    # throughput capacity is equal to Storage capacity (TiB) *
    # PerUnitStorageThroughput (MB/s/TiB). The only supported value is
    # `1000`.
    member per_unit_storage_throughput : ::Int32, "PerUnitStorageThroughput"

    # The deployment type of the Amazon File Cache resource, which must be
    # `CACHE_1`.
    member deployment_type : (AWS::FSx::FileCacheLustreDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::FileCacheLustreDeploymentType

    # You use the `MountName` value when mounting the cache. If you pass a
    # cache ID to the `DescribeFileCaches` operation, it returns the the
    # `MountName` value as part of the cache's description.
    member mount_name : ::String, "MountName"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # The configuration for a Lustre MDT (Metadata Target) storage volume.
    member metadata_configuration : AWS::FSx::FileCacheLustreMetadataConfiguration, "MetadataConfiguration"

    # The configuration for Lustre logging used to write the enabled logging
    # events for your Amazon File Cache resource to Amazon CloudWatch Logs.
    member log_configuration : AWS::FSx::LustreLogConfiguration, "LogConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::FileCacheLustreDeploymentType, FileCacheLustreDeploymentType,
    {Cache1, "CACHE_1", ""},
  )

  # The configuration for a Lustre MDT (Metadata Target) storage volume. The
  # metadata on Amazon File Cache is managed by a Lustre Metadata Server
  # (MDS) while the actual metadata is persisted on an MDT.
  class FileCacheLustreMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage capacity of the Lustre MDT (Metadata Target) storage
    # volume in gibibytes (GiB). The only supported value is `2400` GiB.
    member storage_capacity : ::Int32, "StorageCapacity", required: true

    define_shape_methods
  end

  # The configuration for an NFS data repository association (DRA) created
  # during the creation of the Amazon File Cache resource.
  class FileCacheNFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the NFS (Network File System) protocol of the NFS data
    # repository. The only supported value is `NFS3`, which indicates that
    # the data repository must support the NFSv3 protocol.
    member version : (AWS::FSx::NfsVersion | ::String), "Version", converter: AWS::FSx::Converters::NfsVersion, required: true

    # A list of up to 2 IP addresses of DNS servers used to resolve the NFS
    # file system domain name. The provided IP addresses can either be the
    # IP addresses of a DNS forwarder or resolver that the customer manages
    # and runs inside the customer VPC, or the IP addresses of the
    # on-premises DNS servers.
    member dns_ips : ::Array(::String), "DnsIps"

    define_shape_methods
  end

  struct FileCacheNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No caches were found based upon supplied parameters.
  class FileCacheNotFound < ServiceError
    json_error FileCacheNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::FileCacheType, FileCacheType,
    {Lustre, "LUSTRE", ""},
  )

  # A description of a specific Amazon FSx file system.
  class FileSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account that created the file system. If the
    # file system was created by a user in IAM Identity Center, the Amazon
    # Web Services account to which the IAM user belongs is the owner.
    member owner_id : ::String, "OwnerId"

    # The time that the file system was created, in seconds (since
    # 1970-01-01T00:00:00Z), also known as Unix time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The system-generated, unique 17-digit ID of the file system.
    member file_system_id : ::String, "FileSystemId"

    # The type of Amazon FSx file system, which can be `LUSTRE`, `WINDOWS`,
    # `ONTAP`, or `OPENZFS`.
    member file_system_type : (AWS::FSx::FileSystemType | ::String), "FileSystemType", converter: AWS::FSx::Converters::FileSystemType

    # The lifecycle status of the file system. The following are the
    # possible values and what they mean:
    #
    # - `AVAILABLE` - The file system is in a healthy state, and is
    #   reachable and available for use.
    # - `CREATING` - Amazon FSx is creating the new file system.
    # - `DELETING` - Amazon FSx is deleting an existing file system.
    # - `FAILED` - An existing file system has experienced an unrecoverable
    #   failure. When creating a new file system, Amazon FSx was unable to
    #   create the file system.
    # - `MISCONFIGURED` - The file system is in a failed but recoverable
    #   state.
    # - `MISCONFIGURED_UNAVAILABLE` - (Amazon FSx for Windows File Server
    #   only) The file system is currently unavailable due to a change in
    #   your Active Directory configuration.
    # - `UPDATING` - The file system is undergoing a customer-initiated
    #   update.
    member lifecycle : (AWS::FSx::FileSystemLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::FileSystemLifecycle

    member failure_details : AWS::FSx::FileSystemFailureDetails, "FailureDetails"

    # The storage capacity of the file system in gibibytes (GiB).
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) if the
    # value of `StorageCapacity` is outside of the minimum or maximum
    # values.
    member storage_capacity : ::Int32, "StorageCapacity"

    # The type of storage the file system is using.
    #
    # - If set to `SSD`, the file system uses solid state drive storage.
    # - If set to `HDD`, the file system uses hard disk drive storage.
    # - If set to `INTELLIGENT_TIERING`, the file system uses fully elastic,
    #   intelligently-tiered storage.
    member storage_type : (AWS::FSx::StorageType | ::String), "StorageType", converter: AWS::FSx::Converters::StorageType

    # The ID of the primary virtual private cloud (VPC) for the file system.
    member vpc_id : ::String, "VpcId"

    # Specifies the IDs of the subnets that the file system is accessible
    # from. For the Amazon FSx Windows and ONTAP `MULTI_AZ_1` file system
    # deployment type, there are two subnet IDs, one for the preferred file
    # server and one for the standby file server. The preferred file server
    # subnet identified in the `PreferredSubnetID` property. All other file
    # systems have only one subnet ID.
    #
    # For FSx for Lustre file systems, and Single-AZ Windows file systems,
    # this is the ID of the subnet that contains the file system's endpoint.
    # For `MULTI_AZ_1` Windows and ONTAP file systems, the file system
    # endpoint is available in the `PreferredSubnetID`.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IDs of the elastic network interfaces from which a specific file
    # system is accessible. The elastic network interface is automatically
    # created in the same virtual private cloud (VPC) that the Amazon FSx
    # file system was created in. For more information, see [Elastic Network
    # Interfaces](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html)
    # in the *Amazon EC2 User Guide.*
    #
    # For an Amazon FSx for Windows File Server file system, you can have
    # one network interface ID. For an Amazon FSx for Lustre file system,
    # you can have more than one.
    member network_interface_ids : ::Array(::String), "NetworkInterfaceIds"

    # The Domain Name System (DNS) name for the file system.
    member dns_name : ::String, "DNSName"

    # The ID of the Key Management Service (KMS) key used to encrypt Amazon
    # FSx file system data. Used as follows with Amazon FSx file system
    # types:
    #
    # - Amazon FSx for Lustre `PERSISTENT_1` and `PERSISTENT_2` deployment
    #   types only. `SCRATCH_1` and `SCRATCH_2` types are encrypted using
    #   the Amazon FSx service KMS key for your account.
    # - Amazon FSx for NetApp ONTAP
    # - Amazon FSx for OpenZFS
    # - Amazon FSx for Windows File Server
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon Resource Name (ARN) of the file system resource.
    member resource_arn : ::String, "ResourceARN"

    # The tags to associate with the file system. For more information, see
    # [Tagging your Amazon FSx
    # resources](https://docs.aws.amazon.com/fsx/latest/LustreGuide/tag-resources.html)
    # in the *Amazon FSx for Lustre User Guide*.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The configuration for this Amazon FSx for Windows File Server file
    # system.
    member windows_configuration : AWS::FSx::WindowsFileSystemConfiguration, "WindowsConfiguration"

    member lustre_configuration : AWS::FSx::LustreFileSystemConfiguration, "LustreConfiguration"

    # A list of administrative actions for the file system that are in
    # process or waiting to be processed. Administrative actions describe
    # changes to the Amazon FSx system that you have initiated using the
    # `UpdateFileSystem` operation.
    member administrative_actions : ::Array(AWS::FSx::AdministrativeAction), "AdministrativeActions"

    # The configuration for this Amazon FSx for NetApp ONTAP file system.
    member ontap_configuration : AWS::FSx::OntapFileSystemConfiguration, "OntapConfiguration"

    # The Lustre version of the Amazon FSx for Lustre file system, which can
    # be `2.10`, `2.12`, or `2.15`.
    member file_system_type_version : ::String, "FileSystemTypeVersion"

    # The configuration for this Amazon FSx for OpenZFS file system.
    member open_zfs_configuration : AWS::FSx::OpenZFSFileSystemConfiguration, "OpenZFSConfiguration"

    # The network type of the file system.
    member network_type : (AWS::FSx::NetworkType | ::String), "NetworkType", converter: AWS::FSx::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " owner_id="
      @owner_id.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", file_system_id="
      @file_system_id.inspect(io)
      io << ", file_system_type="
      @file_system_type.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", storage_capacity="
      @storage_capacity.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", network_interface_ids="
      @network_interface_ids.inspect(io)
      io << ", dns_name="
      @dns_name.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", windows_configuration="
      @windows_configuration.inspect(io)
      io << ", lustre_configuration="
      @lustre_configuration.inspect(io)
      io << ", administrative_actions="
      io << "[REDACTED]"
      io << ", ontap_configuration="
      io << "[REDACTED]"
      io << ", file_system_type_version="
      @file_system_type_version.inspect(io)
      io << ", open_zfs_configuration="
      @open_zfs_configuration.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # An Amazon FSx for NetApp ONTAP file system has two endpoints that are
  # used to access data or to manage the file system using the NetApp ONTAP
  # CLI, REST API, or NetApp SnapMirror. They are the `Management` and
  # `Intercluster` endpoints.
  class FileSystemEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member dns_name : ::String, "DNSName"

    # The IPv4 addresses of the file system endpoint.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # The IPv6 addresses of the file system endpoint.
    member ipv6_addresses : ::Array(::String), "Ipv6Addresses"

    define_shape_methods
  end

  # An Amazon FSx for NetApp ONTAP file system has the following endpoints
  # that are used to access data or to manage the file system using the
  # NetApp ONTAP CLI, REST API, or NetApp SnapMirror.
  class FileSystemEndpoints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An endpoint for managing your file system by setting up NetApp
    # SnapMirror with other ONTAP systems.
    member intercluster : AWS::FSx::FileSystemEndpoint, "Intercluster"

    # An endpoint for managing your file system using the NetApp ONTAP CLI
    # and NetApp ONTAP API.
    member management : AWS::FSx::FileSystemEndpoint, "Management"

    define_shape_methods
  end

  # A structure providing details of any failures that occurred.
  class FileSystemFailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing any failures that occurred.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The lifecycle status of the file system.
  ::AWS::Core.define_aws_enum(::AWS::FSx::FileSystemLifecycle, FileSystemLifecycle,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Misconfigured, "MISCONFIGURED", ""},
    {Updating, "UPDATING", ""},
    {MisconfiguredUnavailable, "MISCONFIGURED_UNAVAILABLE", ""},
  )

  # The Lustre metadata performance configuration of an Amazon FSx for
  # Lustre file system using a `PERSISTENT_2` deployment type. The
  # configuration enables the file system to support increasing metadata
  # performance.
  class FileSystemLustreMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Metadata IOPS provisioned for the file system.
    #
    # - For SSD file systems, valid values are `1500`, `3000`, `6000`,
    #   `12000`, and multiples of `12000` up to a maximum of `192000`.
    # - For Intelligent-Tiering file systems, valid values are `1500`,
    #   `3000`, `6000`, `12000`, and multiples of `12000` up to a maximum of
    #   `192000`.
    member iops : ::Int32, "Iops"

    # **Required.**
    # The metadata configuration mode for provisioning Metadata IOPS for the
    # file system.
    #
    # - In AUTOMATIC mode, FSx for Lustre provisions and scales Metadata
    #   IOPS for you. For SSD file systems, the number is based on storage
    #   capacity. For Intelligent-Tiering file systems, it is based on
    #   throughput capacity.
    # - In USER_PROVISIONED mode, you can choose to specify the number of
    #   Metadata IOPS to provision for your file system.
    member mode : (AWS::FSx::MetadataConfigurationMode | ::String), "Mode", converter: AWS::FSx::Converters::MetadataConfigurationMode, required: true

    define_shape_methods
  end

  # An enumeration specifying the currently ongoing maintenance operation.
  ::AWS::Core.define_aws_enum(::AWS::FSx::FileSystemMaintenanceOperation, FileSystemMaintenanceOperation,
    {Patching, "PATCHING", ""},
    {BackingUp, "BACKING_UP", ""},
  )

  struct FileSystemNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx file systems were found based upon supplied parameters.
  class FileSystemNotFound < ServiceError
    json_error FileSystemNotFoundPayload, message: message, message_key: "Message"
  end

  # The type of Amazon FSx file system.
  ::AWS::Core.define_aws_enum(::AWS::FSx::FileSystemType, FileSystemType,
    {Windows, "WINDOWS", ""},
    {Lustre, "LUSTRE", ""},
    {Ontap, "ONTAP", ""},
    {Openzfs, "OPENZFS", ""},
  )

  # A filter used to restrict the results of describe calls. You can use
  # multiple filters to return results that meet all applied filter
  # requirements.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::FilterName | ::String), "Name", converter: AWS::FSx::Converters::FilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # The name for a filter.
  ::AWS::Core.define_aws_enum(::AWS::FSx::FilterName, FilterName,
    {FileSystemId, "file-system-id", ""},
    {BackupType, "backup-type", ""},
    {FileSystemType, "file-system-type", ""},
    {VolumeId, "volume-id", ""},
    {DataRepositoryType, "data-repository-type", ""},
    {FileCacheId, "file-cache-id", ""},
    {FileCacheType, "file-cache-type", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::FlexCacheEndpointType, FlexCacheEndpointType,
    {None, "NONE", ""},
    {Origin, "ORIGIN", ""},
    {Cache, "CACHE", ""},
  )

  struct IncompatibleParameterErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A parameter that is incompatible with the earlier request.
    member parameter : ::String, "Parameter"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The error returned when a second request is received with the same
  # client request token but different parameters settings. A client request
  # token should always uniquely identify a single request.
  class IncompatibleParameterError < ServiceError
    json_error IncompatibleParameterErrorPayload, message: message, message_key: "Message"
  end

  struct IncompatibleRegionForMultiAZPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Amazon FSx doesn't support Multi-AZ Windows File Server copy backup in
  # the destination Region, so the copied backup can't be restored.
  class IncompatibleRegionForMultiAZ < ServiceError
    json_error IncompatibleRegionForMultiAZPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::InputOntapVolumeType, InputOntapVolumeType,
    {Rw, "RW", ""},
    {Dp, "DP", ""},
  )

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A generic error indicating a server-side failure.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidAccessPointPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error code indicating that the access point specified doesn't
    # exist.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The access point specified doesn't exist.
  class InvalidAccessPoint < ServiceError
    json_error InvalidAccessPointPayload, message: message, message_key: "Message"
  end

  struct InvalidDataRepositoryTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have filtered the response to a data repository type that is not
  # supported.
  class InvalidDataRepositoryType < ServiceError
    json_error InvalidDataRepositoryTypePayload, message: message, message_key: "Message"
  end

  struct InvalidDestinationKmsKeyPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Key Management Service (KMS) key of the destination backup is not
  # valid.
  class InvalidDestinationKmsKey < ServiceError
    json_error InvalidDestinationKmsKeyPayload, message: message, message_key: "Message"
  end

  struct InvalidExportPathPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The path provided for data repository export isn't valid.
  class InvalidExportPath < ServiceError
    json_error InvalidExportPathPayload, message: message, message_key: "Message"
  end

  struct InvalidImportPathPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The path provided for data repository import isn't valid.
  class InvalidImportPath < ServiceError
    json_error InvalidImportPathPayload, message: message, message_key: "Message"
  end

  struct InvalidNetworkSettingsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message explaining what's wrong with network settings.
    member message : ::String, "Message"

    # The subnet ID that is either invalid or not part of the VPC specified.
    member invalid_subnet_id : ::String, "InvalidSubnetId"

    # The security group ID is either invalid or not part of the VPC
    # specified.
    member invalid_security_group_id : ::String, "InvalidSecurityGroupId"

    # The route table ID is either invalid or not part of the VPC specified.
    member invalid_route_table_id : ::String, "InvalidRouteTableId"

    define_shape_methods
  end

  # One or more network settings specified in the request are invalid.
  class InvalidNetworkSettings < ServiceError
    json_error InvalidNetworkSettingsPayload, message: message, message_key: "Message"
  end

  struct InvalidPerUnitStorageThroughputPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An invalid value for `PerUnitStorageThroughput` was provided. Please
  # create your file system again, using a valid value.
  class InvalidPerUnitStorageThroughput < ServiceError
    json_error InvalidPerUnitStorageThroughputPayload, message: message, message_key: "Message"
  end

  struct InvalidRegionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Region provided for `SourceRegion` is not valid or is in a different
  # Amazon Web Services partition.
  class InvalidRegion < ServiceError
    json_error InvalidRegionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error code indicating that the action or operation requested is
    # invalid.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The action or operation requested is invalid. Verify that the action is
  # typed correctly.
  class InvalidRequest < ServiceError
    json_error InvalidRequestPayload, message: message, message_key: "Message"
  end

  struct InvalidSourceKmsKeyPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Key Management Service (KMS) key of the source backup is not valid.
  class InvalidSourceKmsKey < ServiceError
    json_error InvalidSourceKmsKeyPayload, message: message, message_key: "Message"
  end

  # Describes why a resource lifecycle state changed.
  class LifecycleTransitionReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The error returned by ONTAP when an operation on the resource fails.
    # Returned only for certain FSx for ONTAP resources.
    member ontap_error : AWS::FSx::OntapError, "OntapError"

    define_shape_methods
  end

  # The request object for `ListTagsForResource` operation.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon FSx resource that will have its tags listed.
    member resource_arn : ::String, "ResourceARN", required: true

    # Maximum number of tags to return in the response (integer). This
    # parameter value must be greater than 0. The number of items that
    # Amazon FSx returns is the minimum of the `MaxResults` parameter
    # specified in the request and the service's internal maximum number of
    # items per page.
    member max_results : ::Int32, "MaxResults"

    # Opaque pagination token returned from a previous `ListTagsForResource`
    # operation (String). If a token present, the action continues the list
    # from where the returning call left off.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The response object for `ListTagsForResource` operation.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags on the resource.
    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # This is present if there are more tags than returned in the response
    # (String). You can use the `NextToken` value in the later request to
    # fetch the tags.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::LustreAccessAuditLogLevel, LustreAccessAuditLogLevel,
    {Disabled, "DISABLED", ""},
    {WarnOnly, "WARN_ONLY", ""},
    {ErrorOnly, "ERROR_ONLY", ""},
    {WarnError, "WARN_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::LustreDeploymentType, LustreDeploymentType,
    {Scratch1, "SCRATCH_1", ""},
    {Scratch2, "SCRATCH_2", ""},
    {Persistent1, "PERSISTENT_1", ""},
    {Persistent2, "PERSISTENT_2", ""},
  )

  # The configuration for the Amazon FSx for Lustre file system.
  class LustreFileSystemConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferred start time to perform weekly maintenance, formatted
    # d:HH:MM in the UTC time zone. Here, `d` is the weekday number, from 1
    # through 7, beginning with Monday and ending with Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    member data_repository_configuration : AWS::FSx::DataRepositoryConfiguration, "DataRepositoryConfiguration"

    # The deployment type of the FSx for Lustre file system. *Scratch
    # deployment type* is designed for temporary storage and shorter-term
    # processing of data.
    #
    # `SCRATCH_1` and `SCRATCH_2` deployment types are best suited for when
    # you need temporary storage and shorter-term processing of data. The
    # `SCRATCH_2` deployment type provides in-transit encryption of data and
    # higher burst throughput capacity than `SCRATCH_1`.
    #
    # The `PERSISTENT_1` and `PERSISTENT_2` deployment type is used for
    # longer-term storage and workloads and encryption of data in transit.
    # `PERSISTENT_2` offers higher `PerUnitStorageThroughput` (up to 1000
    # MB/s/TiB) along with a lower minimum storage capacity requirement (600
    # GiB). To learn more about FSx for Lustre deployment types, see
    # [Deployment and storage class options for FSx for Lustre file
    # systems](https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html).
    #
    # The default is `SCRATCH_1`.
    member deployment_type : (AWS::FSx::LustreDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::LustreDeploymentType

    # Per unit storage throughput represents the megabytes per second of
    # read or write throughput per 1 tebibyte of storage provisioned. File
    # system throughput capacity is equal to Storage capacity (TiB) *
    # PerUnitStorageThroughput (MB/s/TiB). This option is only valid for
    # `PERSISTENT_1` and `PERSISTENT_2` deployment types.
    #
    # Valid values:
    #
    # - For `PERSISTENT_1` SSD storage: 50, 100, 200.
    # - For `PERSISTENT_1` HDD storage: 12, 40.
    # - For `PERSISTENT_2` SSD storage: 125, 250, 500, 1000.
    member per_unit_storage_throughput : ::Int32, "PerUnitStorageThroughput"

    # You use the `MountName` value when mounting the file system.
    #
    # For the `SCRATCH_1` deployment type, this value is always "`fsx`". For
    # `SCRATCH_2`, `PERSISTENT_1`, and `PERSISTENT_2` deployment types, this
    # value is a string that is unique within an Amazon Web Services Region.
    member mount_name : ::String, "MountName"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A boolean flag indicating whether tags on the file system are copied
    # to backups. If it's set to true, all tags on the file system are
    # copied to all automatic backups and any user-initiated backups where
    # the user doesn't specify any tags. If this value is true, and you
    # specify one or more tags, only the specified tags are copied to
    # backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the file system,
    # regardless of this value. (Default = false)
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # The type of drive cache used by `PERSISTENT_1` file systems that are
    # provisioned with HDD storage devices. This parameter is required when
    # `StorageType` is HDD. When set to `READ` the file system has an SSD
    # storage cache that is sized to 20% of the file system's storage
    # capacity. This improves the performance for frequently accessed files
    # by caching up to 20% of the total storage capacity.
    #
    # This parameter is required when `StorageType` is set to HDD.
    member drive_cache_type : (AWS::FSx::DriveCacheType | ::String), "DriveCacheType", converter: AWS::FSx::Converters::DriveCacheType

    # The data compression configuration for the file system.
    # `DataCompressionType` can have the following values:
    #
    # - `NONE` - Data compression is turned off for the file system.
    # - `LZ4` - Data compression is turned on with the LZ4 algorithm.
    #
    # For more information, see [Lustre data
    # compression](https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html).
    member data_compression_type : (AWS::FSx::DataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::DataCompressionType

    # The Lustre logging configuration. Lustre logging writes the enabled
    # log events for your file system to Amazon CloudWatch Logs.
    member log_configuration : AWS::FSx::LustreLogConfiguration, "LogConfiguration"

    # The Lustre root squash configuration for an Amazon FSx for Lustre file
    # system. When enabled, root squash restricts root-level access from
    # clients that try to access your file system as a root user.
    member root_squash_configuration : AWS::FSx::LustreRootSquashConfiguration, "RootSquashConfiguration"

    # The Lustre metadata performance configuration for an Amazon FSx for
    # Lustre file system using a `PERSISTENT_2` deployment type.
    member metadata_configuration : AWS::FSx::FileSystemLustreMetadataConfiguration, "MetadataConfiguration"

    # Specifies whether Elastic Fabric Adapter (EFA) and GPUDirect Storage
    # (GDS) support is enabled for the Amazon FSx for Lustre file system.
    member efa_enabled : ::Bool, "EfaEnabled"

    # The throughput of an Amazon FSx for Lustre file system using the
    # Intelligent-Tiering storage class, measured in megabytes per second
    # (MBps).
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # Required when `StorageType` is set to `INTELLIGENT_TIERING`. Specifies
    # the optional provisioned SSD read cache.
    member data_read_cache_configuration : AWS::FSx::LustreReadCacheConfiguration, "DataReadCacheConfiguration"

    define_shape_methods
  end

  # The configuration for Lustre logging used to write the enabled logging
  # events for your Amazon FSx for Lustre file system or Amazon File Cache
  # resource to Amazon CloudWatch Logs.
  class LustreLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data repository events that are logged by Amazon FSx.
    #
    # - `WARN_ONLY` - only warning events are logged.
    # - `ERROR_ONLY` - only error events are logged.
    # - `WARN_ERROR` - both warning events and error events are logged.
    # - `DISABLED` - logging of data repository events is turned off.
    #
    # Note that Amazon File Cache uses a default setting of `WARN_ERROR`,
    # which can't be changed.
    member level : (AWS::FSx::LustreAccessAuditLogLevel | ::String), "Level", converter: AWS::FSx::Converters::LustreAccessAuditLogLevel, required: true

    # The Amazon Resource Name (ARN) that specifies the destination of the
    # logs. The destination can be any Amazon CloudWatch Logs log group ARN.
    # The destination ARN must be in the same Amazon Web Services partition,
    # Amazon Web Services Region, and Amazon Web Services account as your
    # Amazon FSx file system.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  # The Lustre logging configuration used when creating or updating an
  # Amazon FSx for Lustre file system. An Amazon File Cache is created with
  # Lustre logging enabled by default, with a setting of `WARN_ERROR` for
  # the logging events. which can't be changed.
  #
  # Lustre logging writes the enabled logging events for your file system or
  # cache to Amazon CloudWatch Logs.
  class LustreLogCreateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets which data repository events are logged by Amazon FSx.
    #
    # - `WARN_ONLY` - only warning events are logged.
    # - `ERROR_ONLY` - only error events are logged.
    # - `WARN_ERROR` - both warning events and error events are logged.
    # - `DISABLED` - logging of data repository events is turned off.
    member level : (AWS::FSx::LustreAccessAuditLogLevel | ::String), "Level", converter: AWS::FSx::Converters::LustreAccessAuditLogLevel, required: true

    # The Amazon Resource Name (ARN) that specifies the destination of the
    # logs.
    #
    # The destination can be any Amazon CloudWatch Logs log group ARN, with
    # the following requirements:
    #
    # - The destination ARN that you provide must be in the same Amazon Web
    #   Services partition, Amazon Web Services Region, and Amazon Web
    #   Services account as your Amazon FSx file system.
    # - The name of the Amazon CloudWatch Logs log group must begin with the
    #   `/aws/fsx` prefix.
    # - If you do not provide a destination, Amazon FSx will create and use
    #   a log stream in the CloudWatch Logs `/aws/fsx/lustre` log group (for
    #   Amazon FSx for Lustre) or `/aws/fsx/filecache` (for Amazon File
    #   Cache).
    # - If `Destination` is provided and the resource does not exist, the
    #   request will fail with a `BadRequest` error.
    # - If `Level` is set to `DISABLED`, you cannot specify a destination in
    #   `Destination`.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  # The configuration for the optional provisioned SSD read cache on Amazon
  # FSx for Lustre file systems that use the Intelligent-Tiering storage
  # class.
  class LustreReadCacheConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies how the provisioned SSD read cache is sized, as follows:
    #
    # - Set to `NO_CACHE` if you do not want to use an SSD read cache with
    #   your Intelligent-Tiering file system.
    # - Set to `USER_PROVISIONED` to specify the exact size of your SSD read
    #   cache.
    # - Set to `PROPORTIONAL_TO_THROUGHPUT_CAPACITY` to have your SSD read
    #   cache automatically sized based on your throughput capacity.
    member sizing_mode : (AWS::FSx::LustreReadCacheSizingMode | ::String), "SizingMode", converter: AWS::FSx::Converters::LustreReadCacheSizingMode

    # Required if `SizingMode` is set to `USER_PROVISIONED`. Specifies the
    # size of the file system's SSD read cache, in gibibytes (GiB).
    #
    # The SSD read cache size is distributed across provisioned file servers
    # in your file system. Intelligent-Tiering file systems support a
    # minimum of 8 GiB and maximum of 32768 GiB for SSD read cache size for
    # every 1000 MBps of throughput capacity provisioned.
    member size_gi_b : ::Int32, "SizeGiB"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::LustreReadCacheSizingMode, LustreReadCacheSizingMode,
    {NoCache, "NO_CACHE", ""},
    {UserProvisioned, "USER_PROVISIONED", ""},
    {ProportionalToThroughputCapacity, "PROPORTIONAL_TO_THROUGHPUT_CAPACITY", ""},
  )

  # The configuration for Lustre root squash used to restrict root-level
  # access from clients that try to access your FSx for Lustre file system
  # as root. Use the `RootSquash` parameter to enable root squash. To learn
  # more about Lustre root squash, see [Lustre root
  # squash](https://docs.aws.amazon.com/fsx/latest/LustreGuide/root-squash.html).
  #
  # You can also use the `NoSquashNids` parameter to provide an array of
  # clients who are not affected by the root squash setting. These clients
  # will access the file system as root, with unrestricted privileges.
  class LustreRootSquashConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You enable root squash by setting a user ID (UID) and group ID (GID)
    # for the file system in the format `UID:GID` (for example,
    # `365534:65534`). The UID and GID values can range from `0` to
    # `4294967294`:
    #
    # - A non-zero value for UID and GID enables root squash. The UID and
    #   GID values can be different, but each must be a non-zero value.
    # - A value of `0` (zero) for UID and GID indicates root, and therefore
    #   disables root squash.
    #
    # When root squash is enabled, the user ID and group ID of a root user
    # accessing the file system are re-mapped to the UID and GID you
    # provide.
    member root_squash : ::String, "RootSquash"

    # When root squash is enabled, you can optionally specify an array of
    # NIDs of clients for which root squash does not apply. A client NID is
    # a Lustre Network Identifier used to uniquely identify a client. You
    # can specify the NID as either a single address or a range of
    # addresses:
    #
    # - A single address is described in standard Lustre NID format by
    #   specifying the client’s IP address followed by the Lustre network
    #   ID (for example, `10.0.1.6@tcp`).
    # - An address range is described using a dash to separate the range
    #   (for example, `10.0.[2-10].[1-255]@tcp`).
    member no_squash_nids : ::Array(::String), "NoSquashNids"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::MetadataConfigurationMode, MetadataConfigurationMode,
    {Automatic, "AUTOMATIC", ""},
    {UserProvisioned, "USER_PROVISIONED", ""},
  )

  struct MissingFileCacheConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A cache configuration is required for this operation.
  class MissingFileCacheConfiguration < ServiceError
    json_error MissingFileCacheConfigurationPayload, message: message, message_key: "Message"
  end

  struct MissingFileSystemConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A file system configuration is required for this operation.
  class MissingFileSystemConfiguration < ServiceError
    json_error MissingFileSystemConfigurationPayload, message: message, message_key: "Message"
  end

  struct MissingVolumeConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A volume configuration is required for this operation.
  class MissingVolumeConfiguration < ServiceError
    json_error MissingVolumeConfigurationPayload, message: message, message_key: "Message"
  end

  # The configuration for a data repository association that links an Amazon
  # File Cache resource to an NFS data repository.
  class NFSDataRepositoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the NFS (Network File System) protocol of the NFS data
    # repository. Currently, the only supported value is `NFS3`, which
    # indicates that the data repository must support the NFSv3 protocol.
    member version : (AWS::FSx::NfsVersion | ::String), "Version", converter: AWS::FSx::Converters::NfsVersion, required: true

    # A list of up to 2 IP addresses of DNS servers used to resolve the NFS
    # file system domain name. The provided IP addresses can either be the
    # IP addresses of a DNS forwarder or resolver that the customer manages
    # and runs inside the customer VPC, or the IP addresses of the
    # on-premises DNS servers.
    member dns_ips : ::Array(::String), "DnsIps"

    # This parameter is not supported for Amazon File Cache.
    member auto_export_policy : AWS::FSx::AutoExportPolicy, "AutoExportPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dual, "DUAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::NfsVersion, NfsVersion,
    {Nfs3, "NFS3", ""},
  )

  struct NotServiceResourceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the non-Amazon FSx resource.
    member resource_arn : ::String, "ResourceARN"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified for the tagging operation is not a resource type
  # owned by Amazon FSx. Use the API of the relevant service to perform the
  # operation.
  class NotServiceResourceError < ServiceError
    json_error NotServiceResourceErrorPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OntapDeploymentType, OntapDeploymentType,
    {MultiAz1, "MULTI_AZ_1", ""},
    {SingleAz1, "SINGLE_AZ_1", ""},
    {SingleAz2, "SINGLE_AZ_2", ""},
    {MultiAz2, "MULTI_AZ_2", ""},
    {SingleAz3, "SINGLE_AZ_3", ""},
    {MultiAz3, "MULTI_AZ_3", ""},
  )

  # An error returned by ONTAP for an operation on an Amazon FSx for NetApp
  # ONTAP resource.
  class OntapError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message returned by ONTAP.
    member message : ::String, "Message"

    # The error code returned by ONTAP.
    member code : ::String, "Code"

    define_shape_methods
  end

  # Configuration for the FSx for NetApp ONTAP file system.
  class OntapFileSystemConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups and deletes all existing automatic
    # backups for the file system's volumes. You can retain automatic
    # backups for a maximum of 90 days. The default is `30`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # Specifies the FSx for ONTAP file system deployment type in use in the
    # file system.
    #
    # - `MULTI_AZ_1` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary Availability Zone (AZ)
    #   unavailability. This is a first-generation FSx for ONTAP file
    #   system.
    # - `MULTI_AZ_2` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary AZ unavailability. This is
    #   a second-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_1` - A file system configured for Single-AZ redundancy.
    #   This is a first-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_2` - A file system configured with multiple
    #   high-availability (HA) pairs for Single-AZ redundancy. This is a
    #   second-generation FSx for ONTAP file system.
    # - `MULTI_AZ_3` - A high availability file system configured for
    #   Multi-AZ redundancy to tolerate temporary AZ unavailability. This is
    #   a third-generation FSx for ONTAP file system.
    # - `SINGLE_AZ_3` - A file system configured with multiple
    #   high-availability (HA) pairs for Single-AZ redundancy. This is a
    #   third-generation FSx for ONTAP file system.
    #
    # For information about the use cases for Multi-AZ and Single-AZ
    # deployments, refer to [Choosing Multi-AZ or Single-AZ file system
    # deployment](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-multiAZ.html).
    member deployment_type : (AWS::FSx::OntapDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::OntapDeploymentType

    # (Multi-AZ only) Specifies the IPv4 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API, Amazon FSx selects an unused IP address range for
    # you from the 198.19.* range. By default in the Amazon FSx console,
    # Amazon FSx chooses the last 64 IP addresses from the VPC’s primary
    # CIDR range to use as the endpoint IP address range for the file
    # system. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables.
    member endpoint_ip_address_range : ::String, "EndpointIpAddressRange"

    # The `Management` and `Intercluster` endpoints that are used to access
    # data or to manage the file system using the NetApp ONTAP CLI, REST
    # API, or NetApp SnapMirror.
    member endpoints : AWS::FSx::FileSystemEndpoints, "Endpoints"

    # The SSD IOPS configuration for the ONTAP file system, specifying the
    # number of provisioned IOPS and the provision mode.
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # (Multi-AZ only) The VPC route tables in which your file system's
    # endpoints are created.
    member route_table_ids : ::Array(::String), "RouteTableIds"

    member throughput_capacity : ::Int32, "ThroughputCapacity"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # You can use the `fsxadmin` user account to access the NetApp ONTAP CLI
    # and REST API. The password value is always redacted in the response.
    member fsx_admin_password : ::String, "FsxAdminPassword"

    # Specifies how many high-availability (HA) file server pairs the file
    # system will have. The default value is 1. The value of this property
    # affects the values of `StorageCapacity`, `Iops`, and
    # `ThroughputCapacity`. For more information, see [High-availability
    # (HA)
    # pairs](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/HA-pairs.html)
    # in the FSx for ONTAP user guide.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `HAPairs` is less than 1 or greater than 12.
    # - The value of `HAPairs` is greater than 1 and the value of
    #   `DeploymentType` is `SINGLE_AZ_1`, `MULTI_AZ_1`, `MULTI_AZ_2`, or
    #   `MULTI_AZ_3`.
    member ha_pairs : ::Int32, "HAPairs"

    # Use to choose the throughput capacity per HA pair. When the value of
    # `HAPairs` is equal to 1, the value of `ThroughputCapacityPerHAPair` is
    # the total throughput for the file system.
    #
    # This field and `ThroughputCapacity` cannot be defined in the same API
    # call, but one is required.
    #
    # This field and `ThroughputCapacity` are the same for file systems with
    # one HA pair.
    #
    # - For `SINGLE_AZ_1` and `MULTI_AZ_1` file systems, valid values are
    #   128, 256, 512, 1024, 2048, or 4096 MBps.
    # - For `SINGLE_AZ_2`, valid values are 1536, 3072, or 6144 MBps.
    # - For `MULTI_AZ_2`, valid values are 384, 768, 1536, 3072, or 6144
    #   MBps.
    # - For `SINGLE_AZ_3`, valid values are 1536, 3072, 6144, 12288, or
    #   18432 MBps.
    # - For `MULTI_AZ_3`, valid values are 384, 768, 1536, 3072, 6144,
    #   12288, or 18432 MBps.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `ThroughputCapacity` and `ThroughputCapacityPerHAPair`
    #   are not the same value.
    # - The value of deployment type is `SINGLE_AZ_2` or `SINGLE_AZ_3` and
    #   `ThroughputCapacity` / `ThroughputCapacityPerHAPair` is not a valid
    #   HA pair (a value between 1 and 12).
    # - The value of `ThroughputCapacityPerHAPair` is not a valid value.
    member throughput_capacity_per_ha_pair : ::Int32, "ThroughputCapacityPerHAPair"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " automatic_backup_retention_days="
      @automatic_backup_retention_days.inspect(io)
      io << ", daily_automatic_backup_start_time="
      @daily_automatic_backup_start_time.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", endpoint_ip_address_range="
      @endpoint_ip_address_range.inspect(io)
      io << ", endpoints="
      @endpoints.inspect(io)
      io << ", disk_iops_configuration="
      @disk_iops_configuration.inspect(io)
      io << ", preferred_subnet_id="
      @preferred_subnet_id.inspect(io)
      io << ", route_table_ids="
      @route_table_ids.inspect(io)
      io << ", throughput_capacity="
      @throughput_capacity.inspect(io)
      io << ", weekly_maintenance_start_time="
      @weekly_maintenance_start_time.inspect(io)
      io << ", fsx_admin_password="
      io << "[REDACTED]"
      io << ", ha_pairs="
      @ha_pairs.inspect(io)
      io << ", throughput_capacity_per_ha_pair="
      @throughput_capacity_per_ha_pair.inspect(io)
      io << ", endpoint_ipv6_address_range="
      @endpoint_ipv6_address_range.inspect(io)
      io << ">"
    end
  end

  # Specifies the file system user identity that will be used for
  # authorizing all file access requests that are made using the S3 access
  # point. The identity can be either a UNIX user or a Windows user.
  class OntapFileSystemIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the FSx for ONTAP user identity type. Valid values are
    # `UNIX` and `WINDOWS`.
    member type_ : (AWS::FSx::OntapFileSystemUserType | ::String), "Type", converter: AWS::FSx::Converters::OntapFileSystemUserType, required: true

    # Specifies the UNIX user identity for file system operations.
    member unix_user : AWS::FSx::OntapUnixFileSystemUser, "UnixUser"

    # Specifies the Windows user identity for file system operations.
    member windows_user : AWS::FSx::OntapWindowsFileSystemUser, "WindowsUser"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OntapFileSystemUserType, OntapFileSystemUserType,
    {Unix, "UNIX", ""},
    {Windows, "WINDOWS", ""},
  )

  # The configuration of an Amazon FSx for NetApp ONTAP snapshot.
  class OntapSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configured size of the snapshot, in megabytes (MBs).
    member size_in_megabytes : ::Int64, "SizeInMegabytes"

    # The SnapMirror label of the snapshot. SnapMirror policies use labels
    # to select which snapshots to replicate to a destination volume.
    member snapmirror_label : ::String, "SnapmirrorLabel"

    # The date and time when the snapshot expires. You can't delete the
    # snapshot before this time.
    member expiry_time : ::Time, "ExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time until which the snapshot is locked. This setting
    # takes effect only if snapshot locking is enabled on the volume.
    # Snapshot locking is separate from SnapLock, and enabling SnapLock on a
    # volume doesn't enable snapshot locking. You can't delete the snapshot
    # before this time.
    member snaplock_expiry_time : ::Time, "SnaplockExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The snapshot's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    define_shape_methods
  end

  # The FSx for ONTAP UNIX file system user that is used for authorizing all
  # file access requests that are made using the S3 access point.
  class OntapUnixFileSystemUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the UNIX user. The name can be up to 256 characters long.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # The configuration of an Amazon FSx for NetApp ONTAP volume.
  class OntapVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the FlexCache endpoint type of the volume. Valid values are
    # the following:
    #
    # - `NONE` specifies that the volume doesn't have a FlexCache
    #   configuration. `NONE` is the default.
    # - `ORIGIN` specifies that the volume is the origin volume for a
    #   FlexCache volume.
    # - `CACHE` specifies that the volume is a FlexCache volume.
    member flex_cache_endpoint_type : (AWS::FSx::FlexCacheEndpointType | ::String), "FlexCacheEndpointType", converter: AWS::FSx::Converters::FlexCacheEndpointType

    # Specifies the directory that network-attached storage (NAS) clients
    # use to mount the volume, along with the storage virtual machine (SVM)
    # Domain Name System (DNS) name or IP address. You can create a
    # `JunctionPath` directly below a parent volume junction or on a
    # directory within a volume. A `JunctionPath` for a volume named `vol3`
    # might be `/vol1/vol2/vol3`, or `/vol1/dir2/vol3`, or even
    # `/dir1/dir2/vol3`.
    member junction_path : ::String, "JunctionPath"

    # The security style for the volume, which can be `UNIX`, `NTFS`, or
    # `MIXED`.
    member security_style : (AWS::FSx::SecurityStyle | ::String), "SecurityStyle", converter: AWS::FSx::Converters::SecurityStyle

    # The configured size of the volume, in megabytes (MBs).
    member size_in_megabytes : ::Int32, "SizeInMegabytes"

    # The volume's storage efficiency setting.
    member storage_efficiency_enabled : ::Bool, "StorageEfficiencyEnabled"

    # The ID of the volume's storage virtual machine.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # A Boolean flag indicating whether this volume is the root volume for
    # its storage virtual machine (SVM). Only one volume on an SVM can be
    # the root volume. This value defaults to `false`. If this value is
    # `true`, then this is the SVM root volume.
    #
    # This flag is useful when you're deleting an SVM, because you must
    # first delete all non-root volumes. This flag, when set to `false`,
    # helps you identify which volumes to delete before you can delete the
    # SVM.
    member storage_virtual_machine_root : ::Bool, "StorageVirtualMachineRoot"

    # The volume's `TieringPolicy` setting.
    member tiering_policy : AWS::FSx::TieringPolicy, "TieringPolicy"

    # The volume's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    # Specifies the type of volume. Valid values are the following:
    #
    # - `RW` specifies a read/write volume. `RW` is the default.
    # - `DP` specifies a data-protection volume. You can protect data by
    #   replicating it to data-protection mirror copies. If a disaster
    #   occurs, you can use these data-protection mirror copies to recover
    #   data.
    # - `LS` specifies a load-sharing mirror volume. A load-sharing mirror
    #   reduces the network traffic to a FlexVol volume by providing
    #   additional read-only access to clients.
    member ontap_volume_type : (AWS::FSx::OntapVolumeType | ::String), "OntapVolumeType", converter: AWS::FSx::Converters::OntapVolumeType

    # Specifies the snapshot policy for the volume. There are three built-in
    # snapshot policies:
    #
    # - `default`: This is the default policy. A maximum of six hourly
    #   snapshots taken five minutes past the hour. A maximum of two daily
    #   snapshots taken Monday through Saturday at 10 minutes after
    #   midnight. A maximum of two weekly snapshots taken every Sunday at 15
    #   minutes after midnight.
    # - `default-1weekly`: This policy is the same as the `default` policy
    #   except that it only retains one snapshot from the weekly schedule.
    # - `none`: This policy does not take any snapshots. This policy can be
    #   assigned to volumes to prevent automatic snapshots from being taken.
    #
    # You can also provide the name of a custom policy that you created with
    # the ONTAP CLI or REST API.
    #
    # For more information, see [Snapshot
    # policies](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    member snapshot_policy : ::String, "SnapshotPolicy"

    # A boolean flag indicating whether tags for the volume should be copied
    # to backups. This value defaults to false. If it's set to true, all
    # tags for the volume are copied to all automatic and user-initiated
    # backups where the user doesn't specify tags. If this value is true,
    # and you specify one or more tags, only the specified tags are copied
    # to backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the volume, regardless
    # of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # The SnapLock configuration object for an FSx for ONTAP SnapLock
    # volume.
    member snaplock_configuration : AWS::FSx::SnaplockConfiguration, "SnaplockConfiguration"

    # Use to specify the style of an ONTAP volume. For more information
    # about FlexVols and FlexGroups, see [Volume
    # types](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/volume-types.html)
    # in Amazon FSx for NetApp ONTAP User Guide.
    member volume_style : (AWS::FSx::VolumeStyle | ::String), "VolumeStyle", converter: AWS::FSx::Converters::VolumeStyle

    # This structure specifies configuration options for a volume’s
    # storage aggregate or aggregates.
    member aggregate_configuration : AWS::FSx::AggregateConfiguration, "AggregateConfiguration"

    # The configured size of the volume, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes"

    # The clone configuration of the volume, if the volume is a clone. This
    # property doesn't appear for a volume that isn't a clone, or for a
    # clone that has been split from its parent volume.
    member clone_configuration : AWS::FSx::CloneConfiguration, "CloneConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OntapVolumeType, OntapVolumeType,
    {Rw, "RW", ""},
    {Dp, "DP", ""},
    {Ls, "LS", ""},
  )

  # The FSx for ONTAP Windows file system user that is used for authorizing
  # all file access requests that are made using the S3 access point.
  class OntapWindowsFileSystemUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Windows user. The name can be up to 256 characters
    # long and supports Active Directory users.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Specifies who can mount an OpenZFS file system and the options available
  # while mounting the file system.
  class OpenZFSClientConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that specifies who can mount the file system. You can provide
    # a wildcard character (`*`), an IP address (`0.0.0.0`), or a CIDR
    # address (`192.0.2.0/24`). By default, Amazon FSx uses the wildcard
    # character when specifying the client.
    member clients : ::String, "Clients", required: true

    # **Required.**
    # The options to use when mounting the file system. For a list of
    # options that you can use with Network File System (NFS), see the
    # [exports(5) - Linux man page](https://linux.die.net/man/5/exports).
    # When choosing your options, consider the following:
    #
    # - `crossmnt` is used by default. If you don't specify `crossmnt` when
    #   changing the client configuration, you won't be able to see or
    #   access snapshots in your file system's snapshot directory.
    # - `sync` is used by default. If you instead specify `async`, the
    #   system acknowledges writes before writing to disk. If the system
    #   crashes before the writes are finished, you lose the unwritten data.
    member options : ::Array(::String), "Options", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSCopyStrategy, OpenZFSCopyStrategy,
    {Clone, "CLONE", ""},
    {FullCopy, "FULL_COPY", ""},
    {IncrementalCopy, "INCREMENTAL_COPY", ""},
  )

  # The configuration of an Amazon FSx for OpenZFS root volume.
  class OpenZFSCreateRootVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the record size of an OpenZFS root volume, in kibibytes
    # (KiB). Valid values are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB.
    # The default is 128 KiB. Most workloads should use the default record
    # size. Database workflows can benefit from a smaller record size, while
    # streaming workflows can benefit from a larger record size. For
    # additional guidance on setting a custom record size, see [Tips for
    # maximizing
    # performance](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member record_size_ki_b : ::Int32, "RecordSizeKiB"

    # Specifies the method used to compress the data on the volume. The
    # compression type is `NONE` by default.
    #
    # - `NONE` - Doesn't compress the data on the volume. `NONE` is the
    #   default.
    # - `ZSTD` - Compresses the data in the volume using the Zstandard
    #   (ZSTD) compression algorithm. Compared to LZ4, Z-Standard provides a
    #   better compression ratio to minimize on-disk storage utilization.
    # - `LZ4` - Compresses the data in the volume using the LZ4 compression
    #   algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and
    #   delivers higher write throughput speeds.
    member data_compression_type : (AWS::FSx::OpenZFSDataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::OpenZFSDataCompressionType

    # The configuration object for mounting a file system.
    member nfs_exports : ::Array(AWS::FSx::OpenZFSNfsExport), "NfsExports"

    # An object specifying how much storage users or groups can use on the
    # volume.
    member user_and_group_quotas : ::Array(AWS::FSx::OpenZFSUserOrGroupQuota), "UserAndGroupQuotas"

    # A Boolean value indicating whether tags for the volume should be
    # copied to snapshots of the volume. This value defaults to `false`. If
    # it's set to `true`, all tags for the volume are copied to snapshots
    # where the user doesn't specify tags. If this value is `true` and you
    # specify one or more tags, only the specified tags are copied to
    # snapshots. If you specify one or more tags when creating the snapshot,
    # no tags are copied from the volume, regardless of this value.
    member copy_tags_to_snapshots : ::Bool, "CopyTagsToSnapshots"

    # A Boolean value indicating whether the volume is read-only. Setting
    # this value to `true` can be useful after you have completed changes to
    # a volume and no longer want changes to occur.
    member read_only : ::Bool, "ReadOnly"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSDataCompressionType, OpenZFSDataCompressionType,
    {None, "NONE", ""},
    {Zstd, "ZSTD", ""},
    {Lz4, "LZ4", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSDeploymentType, OpenZFSDeploymentType,
    {SingleAz1, "SINGLE_AZ_1", ""},
    {SingleAz2, "SINGLE_AZ_2", ""},
    {SingleAzHa1, "SINGLE_AZ_HA_1", ""},
    {SingleAzHa2, "SINGLE_AZ_HA_2", ""},
    {MultiAz1, "MULTI_AZ_1", ""},
  )

  # The configuration for the Amazon FSx for OpenZFS file system.
  class OpenZFSFileSystemConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A Boolean value indicating whether tags on the file system should be
    # copied to backups. If it's set to `true`, all tags on the file system
    # are copied to all automatic backups and any user-initiated backups
    # where the user doesn't specify any tags. If this value is `true` and
    # you specify one or more tags, only the specified tags are copied to
    # backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the file system,
    # regardless of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # A Boolean value indicating whether tags for the volume should be
    # copied to snapshots. This value defaults to `false`. If it's set to
    # `true`, all tags for the volume are copied to snapshots where the user
    # doesn't specify tags. If this value is `true` and you specify one or
    # more tags, only the specified tags are copied to snapshots. If you
    # specify one or more tags when creating the snapshot, no tags are
    # copied from the volume, regardless of this value.
    member copy_tags_to_volumes : ::Bool, "CopyTagsToVolumes"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # Specifies the file-system deployment type. Amazon FSx for OpenZFS
    # supports  `MULTI_AZ_1`, `SINGLE_AZ_HA_2`, `SINGLE_AZ_HA_1`,
    # `SINGLE_AZ_2`, and `SINGLE_AZ_1`.
    member deployment_type : (AWS::FSx::OpenZFSDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::OpenZFSDeploymentType

    # The throughput of an Amazon FSx file system, measured in megabytes per
    # second (MBps).
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # The ID of the root volume of the OpenZFS file system.
    member root_volume_id : ::String, "RootVolumeId"

    # Required when `DeploymentType` is set to `MULTI_AZ_1`. This specifies
    # the subnet in which you want the preferred file server to be located.
    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # (Multi-AZ only) Specifies the IPv4 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /28 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables.
    member endpoint_ip_address_range : ::String, "EndpointIpAddressRange"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    # (Multi-AZ only) The VPC route tables in which your file system's
    # endpoints are created.
    member route_table_ids : ::Array(::String), "RouteTableIds"

    # The IPv4 address of the endpoint that is used to access data or to
    # manage the file system.
    member endpoint_ip_address : ::String, "EndpointIpAddress"

    # The IPv6 address of the endpoint that is used to access data or to
    # manage the file system.
    member endpoint_ipv6_address : ::String, "EndpointIpv6Address"

    # Required when `StorageType` is set to `INTELLIGENT_TIERING`. Specifies
    # the optional provisioned SSD read cache.
    member read_cache_configuration : AWS::FSx::OpenZFSReadCacheConfiguration, "ReadCacheConfiguration"

    define_shape_methods
  end

  # Specifies the file system user identity that will be used for
  # authorizing all file access requests that are made using the S3 access
  # point.
  class OpenZFSFileSystemIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the FSx for OpenZFS user identity type, accepts only
    # `POSIX`.
    member type_ : (AWS::FSx::OpenZFSFileSystemUserType | ::String), "Type", converter: AWS::FSx::Converters::OpenZFSFileSystemUserType, required: true

    # Specifies the UID and GIDs of the file system POSIX user.
    member posix_user : AWS::FSx::OpenZFSPosixFileSystemUser, "PosixUser"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSFileSystemUserType, OpenZFSFileSystemUserType,
    {Posix, "POSIX", ""},
  )

  # The Network File System (NFS) configurations for mounting an Amazon FSx
  # for OpenZFS file system.
  class OpenZFSNfsExport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of configuration objects that contain the client and options
    # for mounting the OpenZFS file system.
    member client_configurations : ::Array(AWS::FSx::OpenZFSClientConfiguration), "ClientConfigurations", required: true

    define_shape_methods
  end

  # The snapshot configuration used when creating an Amazon FSx for OpenZFS
  # volume from a snapshot.
  class OpenZFSOriginSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member snapshot_arn : ::String, "SnapshotARN"

    # The strategy used when copying data from the snapshot to the new
    # volume.
    #
    # - `CLONE` - The new volume references the data in the origin snapshot.
    #   Cloning a snapshot is faster than copying the data from a snapshot
    #   to a new volume and doesn't consume disk throughput. However, the
    #   origin snapshot can't be deleted if there is a volume using its
    #   copied data.
    # - `FULL_COPY` - Copies all data from the snapshot to the new volume.
    #
    # **Note:**
    #
    # The `INCREMENTAL_COPY` option is only for updating an existing volume
    # by using a snapshot from another FSx for OpenZFS file system. For more
    # information, see
    # [CopySnapshotAndUpdateVolume](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html).
    member copy_strategy : (AWS::FSx::OpenZFSCopyStrategy | ::String), "CopyStrategy", converter: AWS::FSx::Converters::OpenZFSCopyStrategy

    define_shape_methods
  end

  # The FSx for OpenZFS file system user that is used for authorizing all
  # file access requests that are made using the S3 access point.
  class OpenZFSPosixFileSystemUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The UID of the file system user.
    member uid : ::Int64, "Uid", required: true

    # **Required.**
    # The GID of the file system user.
    member gid : ::Int64, "Gid", required: true

    # The list of secondary GIDs for the file system user.
    member secondary_gids : ::Array(::Int64), "SecondaryGids"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSQuotaType, OpenZFSQuotaType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  # The configuration for the optional provisioned SSD read cache on Amazon
  # FSx for OpenZFS file systems that use the Intelligent-Tiering storage
  # class.
  class OpenZFSReadCacheConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies how the provisioned SSD read cache is sized, as follows:
    #
    # - Set to `NO_CACHE` if you do not want to use an SSD read cache with
    #   your Intelligent-Tiering file system.
    # - Set to `USER_PROVISIONED` to specify the exact size of your SSD read
    #   cache.
    # - Set to `PROPORTIONAL_TO_THROUGHPUT_CAPACITY` to have your SSD read
    #   cache automatically sized based on your throughput capacity.
    member sizing_mode : (AWS::FSx::OpenZFSReadCacheSizingMode | ::String), "SizingMode", converter: AWS::FSx::Converters::OpenZFSReadCacheSizingMode

    # Required if `SizingMode` is set to `USER_PROVISIONED`. Specifies the
    # size of the file system's SSD read cache, in gibibytes (GiB).
    member size_gi_b : ::Int32, "SizeGiB"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::OpenZFSReadCacheSizingMode, OpenZFSReadCacheSizingMode,
    {NoCache, "NO_CACHE", ""},
    {UserProvisioned, "USER_PROVISIONED", ""},
    {ProportionalToThroughputCapacity, "PROPORTIONAL_TO_THROUGHPUT_CAPACITY", ""},
  )

  # Used to configure quotas that define how much storage a user or group
  # can use on an FSx for OpenZFS volume. For more information, see [Volume
  # properties](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties)
  # in the FSx for OpenZFS User Guide.
  class OpenZFSUserOrGroupQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the quota applies to a user or group.
    member type_ : (AWS::FSx::OpenZFSQuotaType | ::String), "Type", converter: AWS::FSx::Converters::OpenZFSQuotaType, required: true

    # **Required.**
    # The ID of the user or group that the quota applies to.
    member id : ::Int32, "Id", required: true

    # **Required.**
    # The user or group's storage quota, in gibibytes (GiB).
    member storage_capacity_quota_gi_b : ::Int32, "StorageCapacityQuotaGiB", required: true

    define_shape_methods
  end

  # The configuration of an Amazon FSx for OpenZFS volume.
  class OpenZFSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the parent volume.
    member parent_volume_id : ::String, "ParentVolumeId"

    # The path to the volume from the root volume. For example,
    # `fsx/parentVolume/volume1`.
    member volume_path : ::String, "VolumePath"

    # The amount of storage in gibibytes (GiB) to reserve from the parent
    # volume. You can't reserve more storage than the parent volume has
    # reserved.
    member storage_capacity_reservation_gi_b : ::Int32, "StorageCapacityReservationGiB"

    # The maximum amount of storage in gibibytes (GiB) that the volume can
    # use from its parent. You can specify a quota larger than the storage
    # on the parent volume.
    member storage_capacity_quota_gi_b : ::Int32, "StorageCapacityQuotaGiB"

    # The record size of an OpenZFS volume, in kibibytes (KiB). Valid values
    # are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB. The default is 128
    # KiB. Most workloads should use the default record size. For guidance
    # on when to set a custom record size, see the *Amazon FSx for OpenZFS
    # User Guide*.
    member record_size_ki_b : ::Int32, "RecordSizeKiB"

    # Specifies the method used to compress the data on the volume. The
    # compression type is `NONE` by default.
    #
    # - `NONE` - Doesn't compress the data on the volume. `NONE` is the
    #   default.
    # - `ZSTD` - Compresses the data in the volume using the Zstandard
    #   (ZSTD) compression algorithm. Compared to LZ4, Z-Standard provides a
    #   better compression ratio to minimize on-disk storage utilization.
    # - `LZ4` - Compresses the data in the volume using the LZ4 compression
    #   algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and
    #   delivers higher write throughput speeds.
    member data_compression_type : (AWS::FSx::OpenZFSDataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::OpenZFSDataCompressionType

    # A Boolean value indicating whether tags for the volume should be
    # copied to snapshots. This value defaults to `false`. If it's set to
    # `true`, all tags for the volume are copied to snapshots where the user
    # doesn't specify tags. If this value is `true` and you specify one or
    # more tags, only the specified tags are copied to snapshots. If you
    # specify one or more tags when creating the snapshot, no tags are
    # copied from the volume, regardless of this value.
    member copy_tags_to_snapshots : ::Bool, "CopyTagsToSnapshots"

    # The configuration object that specifies the snapshot to use as the
    # origin of the data for the volume.
    member origin_snapshot : AWS::FSx::OpenZFSOriginSnapshotConfiguration, "OriginSnapshot"

    # A Boolean value indicating whether the volume is read-only.
    member read_only : ::Bool, "ReadOnly"

    # The configuration object for mounting a Network File System (NFS) file
    # system.
    member nfs_exports : ::Array(AWS::FSx::OpenZFSNfsExport), "NfsExports"

    # An object specifying how much storage users or groups can use on the
    # volume.
    member user_and_group_quotas : ::Array(AWS::FSx::OpenZFSUserOrGroupQuota), "UserAndGroupQuotas"

    # Specifies the ID of the snapshot to which the volume was restored.
    member restore_to_snapshot : ::String, "RestoreToSnapshot"

    # A Boolean value indicating whether snapshots between the current state
    # and the specified snapshot should be deleted when a volume is restored
    # from snapshot.
    member delete_intermediate_snaphots : ::Bool, "DeleteIntermediateSnaphots"

    # A Boolean value indicating whether dependent clone volumes created
    # from intermediate snapshots should be deleted when a volume is
    # restored from snapshot.
    member delete_cloned_volumes : ::Bool, "DeleteClonedVolumes"

    # A Boolean value indicating whether snapshot data that differs between
    # the current state and the specified snapshot should be overwritten
    # when a volume is restored from a snapshot.
    member delete_intermediate_data : ::Bool, "DeleteIntermediateData"

    member source_snapshot_arn : ::String, "SourceSnapshotARN"

    # The ID of the snapshot that's being copied or was most recently copied
    # to the destination volume.
    member destination_snapshot : ::String, "DestinationSnapshot"

    # Specifies the strategy used when copying data from the snapshot to the
    # new volume.
    #
    # - `CLONE` - The new volume references the data in the origin snapshot.
    #   Cloning a snapshot is faster than copying data from the snapshot to
    #   a new volume and doesn't consume disk throughput. However, the
    #   origin snapshot can't be deleted if there is a volume using its
    #   copied data.
    # - `FULL_COPY` - Copies all data from the snapshot to the new volume.
    #   Specify this option to create the volume from a snapshot on another
    #   FSx for OpenZFS file system.
    #
    # **Note:**
    #
    # The `INCREMENTAL_COPY` option is only for updating an existing volume
    # by using a snapshot from another FSx for OpenZFS file system. For more
    # information, see
    # [CopySnapshotAndUpdateVolume](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html).
    member copy_strategy : (AWS::FSx::OpenZFSCopyStrategy | ::String), "CopyStrategy", converter: AWS::FSx::Converters::OpenZFSCopyStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::PrivilegedDelete, PrivilegedDelete,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {PermanentlyDisabled, "PERMANENTLY_DISABLED", ""},
  )

  # The configuration that specifies a minimum amount of time since last
  # access for an exported file to be eligible for release from an Amazon
  # FSx for Lustre file system. Only files that were last accessed before
  # this point-in-time can be released. For example, if you specify a last
  # accessed time criteria of 9 days, only files that were last accessed
  # 9.00001 or more days ago can be released.
  #
  # Only file data that has been exported to S3 can be released. Files that
  # have not yet been exported to S3, such as new or changed files that have
  # not been exported, are not eligible for release. When files are
  # released, their metadata stays on the file system, so they can still be
  # accessed later. Users and applications can access a released file by
  # reading the file again, which restores data from Amazon S3 to the FSx
  # for Lustre file system.
  #
  # **Note:**
  #
  # If a file meets the last accessed time criteria, its file or directory
  # path must also be specified with the `Paths` parameter of the operation
  # in order for the file to be released.
  class ReleaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines the point-in-time since an exported file was last accessed, in
    # order for that file to be eligible for release. Only files that were
    # last accessed before this point-in-time are eligible to be released
    # from the file system.
    member duration_since_last_access : AWS::FSx::DurationSinceLastAccess, "DurationSinceLastAccess"

    define_shape_methods
  end

  class ReleaseFileSystemNfsV3LocksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member file_system_id : ::String, "FileSystemId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ReleaseFileSystemNfsV3LocksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_system : AWS::FSx::FileSystem, "FileSystem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::ReportFormat, ReportFormat,
    {ReportCsv20191124, "REPORT_CSV_20191124", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::ReportScope, ReportScope,
    {FailedFilesOnly, "FAILED_FILES_ONLY", ""},
  )

  struct ResourceDoesNotSupportTaggingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that doesn't support
    # tagging.
    member resource_arn : ::String, "ResourceARN"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified does not support tagging.
  class ResourceDoesNotSupportTagging < ServiceError
    json_error ResourceDoesNotSupportTaggingPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN of the resource that can't be found.
    member resource_arn : ::String, "ResourceARN"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified by the Amazon Resource Name (ARN) can't be found.
  class ResourceNotFound < ServiceError
    json_error ResourceNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::ResourceType, ResourceType,
    {FileSystem, "FILE_SYSTEM", ""},
    {Volume, "VOLUME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::RestoreOpenZFSVolumeOption, RestoreOpenZFSVolumeOption,
    {DeleteIntermediateSnapshots, "DELETE_INTERMEDIATE_SNAPSHOTS", ""},
    {DeleteClonedVolumes, "DELETE_CLONED_VOLUMES", ""},
  )

  class RestoreVolumeFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the volume that you are restoring.
    member volume_id : ::String, "VolumeId", required: true

    # **Required.**
    # The ID of the source snapshot. Specifies the snapshot that you are
    # restoring from.
    member snapshot_id : ::String, "SnapshotId", required: true

    # The settings used when restoring the specified volume from snapshot.
    #
    # - `DELETE_INTERMEDIATE_SNAPSHOTS` - Deletes snapshots between the
    #   current state and the specified snapshot. If there are intermediate
    #   snapshots and this option isn't used, `RestoreVolumeFromSnapshot`
    #   fails.
    # - `DELETE_CLONED_VOLUMES` - Deletes any dependent clone volumes
    #   created from intermediate snapshots. If there are any dependent
    #   clone volumes and this option isn't used,
    #   `RestoreVolumeFromSnapshot` fails.
    member options : ::Array((AWS::FSx::RestoreOpenZFSVolumeOption | ::String)), "Options", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::RestoreOpenZFSVolumeOption)

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RestoreVolumeFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the volume that you restored.
    member volume_id : ::String, "VolumeId"

    # The lifecycle state of the volume being restored.
    member lifecycle : (AWS::FSx::VolumeLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::VolumeLifecycle

    # A list of administrative actions for the file system that are in
    # process or waiting to be processed. Administrative actions describe
    # changes to the Amazon FSx system.
    member administrative_actions : ::Array(AWS::FSx::AdministrativeAction), "AdministrativeActions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume_id="
      @volume_id.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", administrative_actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the retention period of an FSx for ONTAP SnapLock volume.
  # After it is set, it can't be changed. Files can't be deleted or modified
  # during the retention period.
  #
  # For more information, see [Working with the retention period in
  # SnapLock](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-retention.html).
  class RetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines the type of time for the retention period of an FSx for ONTAP
    # SnapLock volume. Set it to one of the valid types. If you set it to
    # `INFINITE`, the files are retained forever. If you set it to
    # `UNSPECIFIED`, the files are retained until you set an explicit
    # retention period.
    member type_ : (AWS::FSx::RetentionPeriodType | ::String), "Type", converter: AWS::FSx::Converters::RetentionPeriodType, required: true

    # Defines the amount of time for the retention period of an FSx for
    # ONTAP SnapLock volume. You can't set a value for `INFINITE` or
    # `UNSPECIFIED`. For all other options, the following ranges are valid:
    #
    # - `Seconds`: 0 - 65,535
    # - `Minutes`: 0 - 65,535
    # - `Hours`: 0 - 24
    # - `Days`: 0 - 365
    # - `Months`: 0 - 12
    # - `Years`: 0 - 100
    member value : ::Int32, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::RetentionPeriodType, RetentionPeriodType,
    {Seconds, "SECONDS", ""},
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
    {Infinite, "INFINITE", ""},
    {Unspecified, "UNSPECIFIED", ""},
  )

  # Describes the S3 access point configuration of the S3 access point
  # attachment.
  class S3AccessPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # he S3 access point's ARN.
    member resource_arn : ::String, "ResourceARN"

    # The S3 access point's alias.
    member alias_ : ::String, "Alias"

    # The S3 access point's virtual private cloud (VPC) configuration.
    member vpc_configuration : AWS::FSx::S3AccessPointVpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  # An S3 access point attached to an Amazon FSx volume.
  class S3AccessPointAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lifecycle status of the S3 access point attachment. The lifecycle
    # can have the following values:
    #
    # - AVAILABLE - the S3 access point attachment is available for use
    # - CREATING - Amazon FSx is creating the S3 access point and attachment
    # - DELETING - Amazon FSx is deleting the S3 access point and attachment
    # - FAILED - The S3 access point attachment is in a failed state. Delete
    #   and detach the S3 access point attachment, and create a new one.
    # - MISCONFIGURED - The S3 access point attachment has a configuration
    #   issue that prevents it from serving requests. Amazon FSx
    #   periodically checks for this condition and automatically returns the
    #   access point to AVAILABLE when the issue is resolved.
    # - UPDATING - Amazon FSx is updating the S3 access point attachment
    member lifecycle : (AWS::FSx::S3AccessPointAttachmentLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::S3AccessPointAttachmentLifecycle

    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the S3 access point attachment; also used for the name of
    # the S3 access point.
    member name : ::String, "Name"

    # The type of Amazon FSx volume that the S3 access point is attached to.
    member type_ : (AWS::FSx::S3AccessPointAttachmentType | ::String), "Type", converter: AWS::FSx::Converters::S3AccessPointAttachmentType

    # The OpenZFSConfiguration of the S3 access point attachment.
    member open_zfs_configuration : AWS::FSx::S3AccessPointOpenZFSConfiguration, "OpenZFSConfiguration"

    # The ONTAP configuration of the S3 access point attachment.
    member ontap_configuration : AWS::FSx::S3AccessPointOntapConfiguration, "OntapConfiguration"

    # The S3 access point configuration of the S3 access point attachment.
    member s3_access_point : AWS::FSx::S3AccessPoint, "S3AccessPoint"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::S3AccessPointAttachmentLifecycle, S3AccessPointAttachmentLifecycle,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {Misconfigured, "MISCONFIGURED", ""},
  )

  struct S3AccessPointAttachmentNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The access point specified was not found.
  class S3AccessPointAttachmentNotFound < ServiceError
    json_error S3AccessPointAttachmentNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::S3AccessPointAttachmentType, S3AccessPointAttachmentType,
    {Openzfs, "OPENZFS", ""},
    {Ontap, "ONTAP", ""},
  )

  # A set of Name and Values pairs used to view a select set of S3 access
  # point attachments.
  class S3AccessPointAttachmentsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter.
    member name : (AWS::FSx::S3AccessPointAttachmentsFilterName | ::String), "Name", converter: AWS::FSx::Converters::S3AccessPointAttachmentsFilterName

    # The values of the filter.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::S3AccessPointAttachmentsFilterName, S3AccessPointAttachmentsFilterName,
    {FileSystemId, "file-system-id", ""},
    {VolumeId, "volume-id", ""},
    {Type, "type", ""},
  )

  # Describes the FSx for ONTAP attachment configuration of an S3 access
  # point attachment.
  class S3AccessPointOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the FSx for ONTAP volume that the S3 access point is
    # attached to.
    member volume_id : ::String, "VolumeId"

    # The file system identity used to authorize file access requests made
    # using the S3 access point.
    member file_system_identity : AWS::FSx::OntapFileSystemIdentity, "FileSystemIdentity"

    define_shape_methods
  end

  # Describes the FSx for OpenZFS attachment configuration of an S3 access
  # point attachment.
  class S3AccessPointOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the FSx for OpenZFS volume that the S3 access point is
    # attached to.
    member volume_id : ::String, "VolumeId"

    # The file system identity used to authorize file access requests made
    # using the S3 access point.
    member file_system_identity : AWS::FSx::OpenZFSFileSystemIdentity, "FileSystemIdentity"

    define_shape_methods
  end

  # If included, Amazon S3 restricts access to this access point to requests
  # from the specified virtual private cloud (VPC).
  class S3AccessPointVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the virtual private cloud (VPC) for the S3 access point VPC
    # configuration, if one exists.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  # The configuration for an Amazon S3 data repository linked to an Amazon
  # FSx for Lustre file system with a data repository association. The
  # configuration consists of an `AutoImportPolicy` that defines which file
  # events on the data repository are automatically imported to the file
  # system and an `AutoExportPolicy` that defines which file events on the
  # file system are automatically exported to the data repository. File
  # events are when files or directories are added, changed, or deleted on
  # the file system or the data repository.
  #
  # **Note:**
  #
  # Data repository associations on Amazon File Cache don't use
  # `S3DataRepositoryConfiguration` because they don't support automatic
  # import or automatic export.
  class S3DataRepositoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the type of updated objects (new, changed, deleted) that
    # will be automatically imported from the linked S3 bucket to your file
    # system.
    member auto_import_policy : AWS::FSx::AutoImportPolicy, "AutoImportPolicy"

    # Specifies the type of updated objects (new, changed, deleted) that
    # will be automatically exported from your file system to the linked S3
    # bucket.
    member auto_export_policy : AWS::FSx::AutoExportPolicy, "AutoExportPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SecurityStyle, SecurityStyle,
    {Unix, "UNIX", ""},
    {Ntfs, "NTFS", ""},
    {Mixed, "MIXED", ""},
  )

  # The configuration of the self-managed Microsoft Active Directory (AD)
  # directory to which the Windows File Server or ONTAP storage virtual
  # machine (SVM) instance is joined.
  class SelfManagedActiveDirectoryAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fully qualified domain name of the self-managed AD directory.
    member domain_name : ::String, "DomainName"

    # The fully qualified distinguished name of the organizational unit
    # within the self-managed AD directory to which the Windows File Server
    # or ONTAP storage virtual machine (SVM) instance is joined.
    member organizational_unit_distinguished_name : ::String, "OrganizationalUnitDistinguishedName"

    # The name of the domain group whose members have administrative
    # privileges for the FSx file system.
    member file_system_administrators_group : ::String, "FileSystemAdministratorsGroup"

    # The user name for the service account on your self-managed AD domain
    # that FSx uses to join to your AD domain.
    member user_name : ::String, "UserName"

    # A list of IP addresses of DNS servers or domain controllers in the
    # self-managed AD directory. FSx for ONTAP SVMs support up to three IP
    # addresses, FSx for Windows supports up to two.
    member dns_ips : ::Array(::String), "DnsIps"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret containing the service account credentials used to join
    # the file system to your self-managed Active Directory domain.
    member domain_join_service_account_secret : ::String, "DomainJoinServiceAccountSecret"

    define_shape_methods
  end

  # The configuration that Amazon FSx uses to join a FSx for Windows File
  # Server file system or an FSx for ONTAP storage virtual machine (SVM) to
  # a self-managed (including on-premises) Microsoft Active Directory (AD)
  # directory. For more information, see [Using Amazon FSx for Windows with
  # your self-managed Microsoft Active
  # Directory](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/self-managed-AD.html)
  # or [Managing FSx for ONTAP
  # SVMs](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-svms.html).
  class SelfManagedActiveDirectoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified domain name of the self-managed AD directory, such
    # as `corp.example.com`.
    member domain_name : ::String, "DomainName", required: true

    # (Optional) The fully qualified distinguished name of the
    # organizational unit within your self-managed AD directory. Amazon FSx
    # only accepts OU as the direct parent of the file system. An example is
    # `OU=FSx,DC=yourdomain,DC=corp,DC=com`. To learn more, see [RFC
    # 2253](https://tools.ietf.org/html/rfc2253). If none is provided, the
    # FSx file system is created in the default location of your
    # self-managed AD directory.
    #
    # **Important:**
    #
    # Only Organizational Unit (OU) objects can be the direct parent of the
    # file system that you're creating.
    member organizational_unit_distinguished_name : ::String, "OrganizationalUnitDistinguishedName"

    # (Optional) The name of the domain group whose members are granted
    # administrative privileges for the file system. Administrative
    # privileges include taking ownership of files and folders, setting
    # audit controls (audit ACLs) on files and folders, and administering
    # the file system remotely by using the FSx Remote PowerShell. The group
    # that you specify must already exist in your domain. If you don't
    # provide one, your AD domain's Domain Admins group is used.
    member file_system_administrators_group : ::String, "FileSystemAdministratorsGroup"

    # The user name for the service account on your self-managed AD domain
    # that Amazon FSx will use to join to your AD domain. This account must
    # have the permission to join computers to the domain in the
    # organizational unit provided in `OrganizationalUnitDistinguishedName`,
    # or in the default location of your AD domain.
    member user_name : ::String, "UserName"

    # The password for the service account on your self-managed AD domain
    # that Amazon FSx will use to join to your AD domain.
    member password : ::String, "Password"

    # **Required.**
    # A list of IP addresses of DNS servers or domain controllers in the
    # self-managed AD directory. FSx for ONTAP SVMs support up to three IP
    # addresses, FSx for Windows supports up to two.
    member dns_ips : ::Array(::String), "DnsIps", required: true

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret containing the self-managed Active Directory domain
    # join service account credentials. When provided, Amazon FSx uses the
    # credentials stored in this secret to join the file system to your
    # self-managed Active Directory domain.
    #
    # The secret must contain two key-value pairs:
    #
    # - `CUSTOMER_MANAGED_ACTIVE_DIRECTORY_USERNAME` - The username for the
    #   service account
    # - `CUSTOMER_MANAGED_ACTIVE_DIRECTORY_PASSWORD` - The password for the
    #   service account
    #
    # For more information, see [Using Amazon FSx for Windows with your
    # self-managed Microsoft Active
    # Directory](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/self-manage-prereqs.html)
    # or [Using Amazon FSx for ONTAP with your self-managed Microsoft Active
    # Directory](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/self-manage-prereqs.html).
    member domain_join_service_account_secret : ::String, "DomainJoinServiceAccountSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", organizational_unit_distinguished_name="
      @organizational_unit_distinguished_name.inspect(io)
      io << ", file_system_administrators_group="
      @file_system_administrators_group.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", dns_ips="
      @dns_ips.inspect(io)
      io << ", domain_join_service_account_secret="
      @domain_join_service_account_secret.inspect(io)
      io << ">"
    end
  end

  # Specifies changes you are making to the self-managed Microsoft Active
  # Directory configuration to which an FSx for Windows File Server file
  # system or an FSx for ONTAP SVM is joined.
  class SelfManagedActiveDirectoryConfigurationUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the updated user name for the service account on your
    # self-managed Active Directory domain. Amazon FSx uses this account to
    # join to your self-managed Active Directory domain.
    #
    # This account must have the permissions required to join computers to
    # the domain in the organizational unit provided in
    # `OrganizationalUnitDistinguishedName`.
    member user_name : ::String, "UserName"

    # Specifies the updated password for the service account on your
    # self-managed Active Directory domain. Amazon FSx uses this account to
    # join to your self-managed Active Directory domain.
    member password : ::String, "Password"

    # A list of IP addresses of DNS servers or domain controllers in the
    # self-managed AD directory. FSx for ONTAP SVMs support up to three IP
    # addresses, FSx for Windows supports up to two.
    member dns_ips : ::Array(::String), "DnsIps"

    # Specifies an updated fully qualified domain name of your self-managed
    # Active Directory configuration.
    member domain_name : ::String, "DomainName"

    # Specifies an updated fully qualified distinguished name of the
    # organization unit within your self-managed Active Directory.
    member organizational_unit_distinguished_name : ::String, "OrganizationalUnitDistinguishedName"

    # For FSx for ONTAP file systems only - Specifies the updated name of
    # the self-managed Active Directory domain group whose members are
    # granted administrative privileges for the Amazon FSx resource.
    member file_system_administrators_group : ::String, "FileSystemAdministratorsGroup"

    # Specifies the updated Amazon Resource Name (ARN) of the Amazon Web
    # Services Secrets Manager secret containing the self-managed Active
    # Directory domain join service account credentials. Amazon FSx uses
    # this account to join to your self-managed Active Directory domain.
    member domain_join_service_account_secret : ::String, "DomainJoinServiceAccountSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", dns_ips="
      @dns_ips.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", organizational_unit_distinguished_name="
      @organizational_unit_distinguished_name.inspect(io)
      io << ", file_system_administrators_group="
      @file_system_administrators_group.inspect(io)
      io << ", domain_join_service_account_secret="
      @domain_join_service_account_secret.inspect(io)
      io << ">"
    end
  end

  # The types of limits on your service utilization. Limits include file
  # system count, total throughput capacity, total storage, and total
  # user-initiated backups. These limits apply for a specific account in a
  # specific Amazon Web Services Region. You can increase some of them by
  # contacting Amazon Web Services Support.
  ::AWS::Core.define_aws_enum(::AWS::FSx::ServiceLimit, ServiceLimit,
    {FileSystemCount, "FILE_SYSTEM_COUNT", ""},
    {TotalThroughputCapacity, "TOTAL_THROUGHPUT_CAPACITY", ""},
    {TotalStorage, "TOTAL_STORAGE", ""},
    {TotalUserInitiatedBackups, "TOTAL_USER_INITIATED_BACKUPS", ""},
    {TotalUserTags, "TOTAL_USER_TAGS", ""},
    {TotalInProgressCopyBackups, "TOTAL_IN_PROGRESS_COPY_BACKUPS", ""},
    {StorageVirtualMachinesPerFileSystem, "STORAGE_VIRTUAL_MACHINES_PER_FILE_SYSTEM", ""},
    {VolumesPerFileSystem, "VOLUMES_PER_FILE_SYSTEM", ""},
    {TotalSsdIops, "TOTAL_SSD_IOPS", ""},
    {FileCacheCount, "FILE_CACHE_COUNT", ""},
  )

  struct ServiceLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Enumeration of the service limit that was exceeded.
    member limit : (AWS::FSx::ServiceLimit | ::String), "Limit", converter: AWS::FSx::Converters::ServiceLimit

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error indicating that a particular service limit was exceeded. You
  # can increase some service limits by contacting Amazon Web Services
  # Support.
  class ServiceLimitExceeded < ServiceError
    json_error ServiceLimitExceededPayload, message: message, message_key: "Message"
  end

  # Specifies the SnapLock configuration for an FSx for ONTAP SnapLock
  # volume.
  class SnaplockConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables or disables the audit log volume for an FSx for ONTAP SnapLock
    # volume. The default value is `false`. If you set `AuditLogVolume` to
    # `true`, the SnapLock volume is created as an audit log volume. The
    # minimum retention period for an audit log volume is six months.
    #
    # For more information, see [SnapLock audit log
    # volumes](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume).
    member audit_log_volume : ::Bool, "AuditLogVolume"

    # The configuration object for setting the autocommit period of files in
    # an FSx for ONTAP SnapLock volume.
    member autocommit_period : AWS::FSx::AutocommitPeriod, "AutocommitPeriod"

    # Enables, disables, or permanently disables privileged delete on an FSx
    # for ONTAP SnapLock Enterprise volume. Enabling privileged delete
    # allows SnapLock administrators to delete write once, read many (WORM)
    # files even if they have active retention periods.
    # `PERMANENTLY_DISABLED` is a terminal state. If privileged delete is
    # permanently disabled on a SnapLock volume, you can't re-enable it. The
    # default value is `DISABLED`.
    #
    # For more information, see [Privileged
    # delete](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete).
    member privileged_delete : (AWS::FSx::PrivilegedDelete | ::String), "PrivilegedDelete", converter: AWS::FSx::Converters::PrivilegedDelete

    # Specifies the retention period of an FSx for ONTAP SnapLock volume.
    member retention_period : AWS::FSx::SnaplockRetentionPeriod, "RetentionPeriod"

    # Specifies the retention mode of an FSx for ONTAP SnapLock volume.
    # After it is set, it can't be changed. You can choose one of the
    # following retention modes:
    #
    # - `COMPLIANCE`: Files transitioned to write once, read many (WORM) on
    #   a Compliance volume can't be deleted until their retention periods
    #   expire. This retention mode is used to address government or
    #   industry-specific mandates or to protect against ransomware attacks.
    #   For more information, see [SnapLock
    #   Compliance](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-compliance.html).
    # - `ENTERPRISE`: Files transitioned to WORM on an Enterprise volume can
    #   be deleted by authorized users before their retention periods expire
    #   using privileged delete. This retention mode is used to advance an
    #   organization's data integrity and internal compliance or to test
    #   retention settings before using SnapLock Compliance. For more
    #   information, see [SnapLock
    #   Enterprise](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html).
    member snaplock_type : (AWS::FSx::SnaplockType | ::String), "SnaplockType", converter: AWS::FSx::Converters::SnaplockType

    # Enables or disables volume-append mode on an FSx for ONTAP SnapLock
    # volume. Volume-append mode allows you to create WORM-appendable files
    # and write data to them incrementally. The default value is `false`.
    #
    # For more information, see [Volume-append
    # mode](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append).
    member volume_append_mode_enabled : ::Bool, "VolumeAppendModeEnabled"

    define_shape_methods
  end

  # The configuration to set the retention period of an FSx for ONTAP
  # SnapLock volume. The retention period includes default, maximum, and
  # minimum settings. For more information, see [Working with the retention
  # period in
  # SnapLock](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-retention.html).
  class SnaplockRetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retention period assigned to a write once, read many (WORM) file
    # by default if an explicit retention period is not set for an FSx for
    # ONTAP SnapLock volume. The default retention period must be greater
    # than or equal to the minimum retention period and less than or equal
    # to the maximum retention period.
    member default_retention : AWS::FSx::RetentionPeriod, "DefaultRetention", required: true

    # **Required.**
    # The shortest retention period that can be assigned to a WORM file on
    # an FSx for ONTAP SnapLock volume.
    member minimum_retention : AWS::FSx::RetentionPeriod, "MinimumRetention", required: true

    # **Required.**
    # The longest retention period that can be assigned to a WORM file on an
    # FSx for ONTAP SnapLock volume.
    member maximum_retention : AWS::FSx::RetentionPeriod, "MaximumRetention", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnaplockType, SnaplockType,
    {Compliance, "COMPLIANCE", ""},
    {Enterprise, "ENTERPRISE", ""},
  )

  # Describes the destination endpoint of an Amazon FSx for NetApp ONTAP
  # SnapMirror relationship. The destination volume is always an Amazon FSx
  # for NetApp ONTAP volume.
  class SnapmirrorDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the destination volume, in the format
    # `svm_name:volume_name`.
    member path : ::String, "Path"

    # The ID of the destination volume.
    member volume_id : ::String, "VolumeId"

    define_shape_methods
  end

  # Describes the latest snapshot that SnapMirror transferred to the
  # destination volume of an Amazon FSx for NetApp ONTAP SnapMirror
  # relationship.
  class SnapmirrorExportedSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the snapshot, if Amazon FSx manages the snapshot.
    member snapshot_id : ::String, "SnapshotId"

    # The name of the snapshot in ONTAP.
    member snapshot_name : ::String, "SnapshotName"

    define_shape_methods
  end

  # Describes an Amazon FSx for NetApp ONTAP SnapMirror policy.
  class SnapmirrorPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The system-generated, unique ID of the SnapMirror policy.
    member snapmirror_policy_id : ::String, "SnapmirrorPolicyId"

    # The globally unique ID of the file system, assigned by Amazon FSx.
    member file_system_id : ::String, "FileSystemId"

    # The ID of the SnapMirror policy's storage virtual machine, if you
    # created the SnapMirror policy on a storage virtual machine.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # The name of the SnapMirror policy.
    member name : ::String, "Name"

    # The snapshot copy mode of the SnapMirror policy, which determines
    # which snapshots SnapMirror transfers to the destination volume.
    member snapshot_copy_mode : (AWS::FSx::SnapmirrorPolicySnapshotCopyMode | ::String), "SnapshotCopyMode", converter: AWS::FSx::Converters::SnapmirrorPolicySnapshotCopyMode

    # The rules that determine which snapshots SnapMirror retains on the
    # destination volume.
    member retention_rules : ::Array(AWS::FSx::SnapmirrorPolicyRetentionRule), "RetentionRules"

    # The name of the ONTAP schedule that determines when SnapMirror
    # transfers data.
    member transfer_schedule : ::String, "TransferSchedule"

    # Specifies whether SnapMirror compresses data when it transfers the
    # data over the network. This value defaults to `false`.
    member network_compression_enabled : ::Bool, "NetworkCompressionEnabled"

    # The maximum bandwidth, in kilobytes per second (KBps), that SnapMirror
    # uses to transfer data. A value of `0` means that the bandwidth is
    # unlimited.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    # The scope of the SnapMirror policy can be one of the following:
    #
    # - `FILESYSTEM` – The SnapMirror policy was created on the file
    #   system.
    # - `SVM` – The SnapMirror policy was created on an SVM.
    member scope : (AWS::FSx::SnapmirrorPolicyScope | ::String), "Scope", converter: AWS::FSx::Converters::SnapmirrorPolicyScope

    # The lifecycle status of the SnapMirror policy can be one of the
    # following:
    #
    # - `CREATED` – The SnapMirror policy is fully available for use.
    # - `CREATING` – Amazon FSx is creating the SnapMirror policy.
    # - `DELETING` – Amazon FSx is deleting the SnapMirror policy.
    # - `FAILED` – Amazon FSx was unable to create the SnapMirror policy.
    member lifecycle : (AWS::FSx::SnapmirrorPolicyLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapmirrorPolicyLifecycle

    # The SnapMirror policy's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    # The reason why the SnapMirror policy lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP SnapMirror policies.
  class SnapmirrorPolicyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::SnapmirrorPolicyFilterName | ::String), "Name", converter: AWS::FSx::Converters::SnapmirrorPolicyFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorPolicyFilterName, SnapmirrorPolicyFilterName,
    {FileSystemId, "file-system-id", ""},
    {StorageVirtualMachineId, "storage-virtual-machine-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorPolicyLifecycle, SnapmirrorPolicyLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct SnapmirrorPolicyNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx SnapMirror policies were found based on the supplied
  # parameters.
  class SnapmirrorPolicyNotFound < ServiceError
    json_error SnapmirrorPolicyNotFoundPayload, message: message, message_key: "Message"
  end

  # Specifies a snapshot retention rule for an Amazon FSx for NetApp ONTAP
  # SnapMirror policy.
  class SnapmirrorPolicyRetentionRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SnapMirror label of the snapshots that the rule applies to.
    member label : ::String, "Label", required: true

    # **Required.**
    # The number of snapshots with the label to retain on the destination
    # volume.
    member count : ::Int32, "Count", required: true

    # The name of the ONTAP schedule on which SnapMirror creates snapshots
    # with the label directly on the destination volume.
    member creation_schedule : ::String, "CreationSchedule"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorPolicyScope, SnapmirrorPolicyScope,
    {Filesystem, "FILESYSTEM", ""},
    {Svm, "SVM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorPolicySnapshotCopyMode, SnapmirrorPolicySnapshotCopyMode,
    {CopyAllSourceSnapshots, "COPY_ALL_SOURCE_SNAPSHOTS", ""},
    {CopyLatestSourceSnapshot, "COPY_LATEST_SOURCE_SNAPSHOT", ""},
    {NoCreateSnapshotOnSource, "NO_CREATE_SNAPSHOT_ON_SOURCE", ""},
  )

  # Describes an Amazon FSx for NetApp ONTAP SnapMirror relationship.
  class SnapmirrorRelationship
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The system-generated, unique ID of the SnapMirror relationship.
    member snapmirror_relationship_id : ::String, "SnapmirrorRelationshipId"

    # The globally unique ID of the file system that the destination volume
    # is on, assigned by Amazon FSx.
    member file_system_id : ::String, "FileSystemId"

    # The lifecycle status of the SnapMirror relationship can be one of the
    # following:
    #
    # - `CREATED` – The SnapMirror relationship is fully available for
    #   use.
    # - `CREATING` – Amazon FSx is creating the SnapMirror relationship.
    # - `DELETING` – Amazon FSx is deleting the SnapMirror relationship.
    # - `FAILED` – Amazon FSx was unable to create the SnapMirror
    #   relationship.
    member lifecycle : (AWS::FSx::SnapmirrorRelationshipLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapmirrorRelationshipLifecycle

    # The reason why the SnapMirror relationship lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The source endpoint of the SnapMirror relationship.
    member source : AWS::FSx::SnapmirrorSource, "Source"

    # The destination endpoint of the SnapMirror relationship.
    member destination : AWS::FSx::SnapmirrorDestination, "Destination"

    # The SnapMirror policy that the SnapMirror relationship uses.
    member snapmirror_policy : AWS::FSx::SnapmirrorRelationshipPolicy, "SnapmirrorPolicy"

    # The name of the ONTAP schedule that determines when SnapMirror
    # transfers data for the relationship. This schedule overrides the
    # transfer schedule of the SnapMirror policy.
    member transfer_schedule : ::String, "TransferSchedule"

    # The maximum bandwidth, in kilobytes per second (KBps), that SnapMirror
    # uses to transfer data for the relationship. A value of `0` means that
    # the bandwidth is unlimited. This value overrides the throttle of the
    # SnapMirror policy.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    # The state of the SnapMirror relationship in ONTAP can be one of the
    # following:
    #
    # - `UNINITIALIZED` – SnapMirror hasn't transferred the baseline copy
    #   of the source volume to the destination volume.
    # - `TRANSFERRING` – SnapMirror is transferring data to the
    #   destination volume.
    # - `SNAPMIRRORED` – SnapMirror transferred the baseline copy, and the
    #   destination volume receives updates from the source volume.
    # - `PAUSED` – SnapMirror transfers for the relationship are paused.
    # - `BROKEN_OFF` – The relationship is broken off, and the destination
    #   volume is writable. SnapMirror doesn't transfer data to the
    #   destination volume.
    member state : (AWS::FSx::SnapmirrorRelationshipState | ::String), "State", converter: AWS::FSx::Converters::SnapmirrorRelationshipState

    # Indicates whether ONTAP reports the SnapMirror relationship as
    # healthy.
    member healthy : ::Bool, "Healthy"

    # The reason that ONTAP reports for why the SnapMirror relationship is
    # unhealthy, if `Healthy` is `false`.
    member unhealthy_reason : ::String, "UnhealthyReason"

    # The time, in minutes, since ONTAP created the latest snapshot that
    # SnapMirror transferred to the destination volume.
    member lag_time_in_minutes : ::Int64, "LagTimeInMinutes"

    # The latest snapshot that SnapMirror transferred to the destination
    # volume.
    member exported_snapshot : AWS::FSx::SnapmirrorExportedSnapshot, "ExportedSnapshot"

    # The latest SnapMirror transfer for the relationship. If a transfer is
    # in progress, this is the in-progress transfer. Otherwise, it's the
    # most recently completed transfer.
    member transfer_state : AWS::FSx::SnapmirrorTransferState, "TransferState"

    # The SnapMirror relationship's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    define_shape_methods
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP SnapMirror relationships.
  class SnapmirrorRelationshipFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::SnapmirrorRelationshipFilterName | ::String), "Name", converter: AWS::FSx::Converters::SnapmirrorRelationshipFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorRelationshipFilterName, SnapmirrorRelationshipFilterName,
    {FileSystemId, "file-system-id", ""},
    {DestinationVolumeId, "destination-volume-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorRelationshipLifecycle, SnapmirrorRelationshipLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct SnapmirrorRelationshipNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx SnapMirror relationships were found based on the supplied
  # parameters.
  class SnapmirrorRelationshipNotFound < ServiceError
    json_error SnapmirrorRelationshipNotFoundPayload, message: message, message_key: "Message"
  end

  # Describes the SnapMirror policy that an Amazon FSx for NetApp ONTAP
  # SnapMirror relationship uses.
  class SnapmirrorRelationshipPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the SnapMirror policy.
    member policy_id : ::String, "PolicyId"

    # The name of the SnapMirror policy in ONTAP.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapmirrorRelationshipState, SnapmirrorRelationshipState,
    {Uninitialized, "UNINITIALIZED", ""},
    {Transferring, "TRANSFERRING", ""},
    {Snapmirrored, "SNAPMIRRORED", ""},
    {Paused, "PAUSED", ""},
    {BrokenOff, "BROKEN_OFF", ""},
  )

  # Describes the source endpoint of an Amazon FSx for NetApp ONTAP
  # SnapMirror relationship. The source volume can be on an Amazon FSx for
  # NetApp ONTAP file system or on another ONTAP cluster.
  class SnapmirrorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the source volume, in the format `svm_name:volume_name`.
    member path : ::String, "Path"

    define_shape_methods
  end

  # Describes the latest transfer of an Amazon FSx for NetApp ONTAP
  # SnapMirror relationship.
  class SnapmirrorTransferState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the transfer that ONTAP reports.
    member state : ::String, "State"

    # The type of the transfer that ONTAP reports.
    member type_ : ::String, "Type"

    # The number of bytes that the transfer transferred.
    member bytes_transferred : ::Int64, "BytesTransferred"

    # The duration of the transfer, in ISO 8601 duration format.
    member duration : ::String, "Duration"

    # The time that the transfer ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A snapshot of an Amazon FSx for OpenZFS or Amazon FSx for NetApp ONTAP
  # volume.
  class Snapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The ID of the snapshot.
    member snapshot_id : ::String, "SnapshotId"

    # The name of the snapshot.
    member name : ::String, "Name"

    # The ID of the volume that the snapshot is of.
    member volume_id : ::String, "VolumeId"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle status of the snapshot.
    #
    # - `PENDING` - Amazon FSx hasn't started creating the snapshot.
    # - `CREATING` - Amazon FSx is creating the snapshot.
    # - `DELETING` - Amazon FSx is deleting the snapshot.
    # - `AVAILABLE` - The snapshot is fully available.
    # - `FAILED` - Amazon FSx was unable to create the snapshot.
    member lifecycle : (AWS::FSx::SnapshotLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapshotLifecycle

    # The type of the snapshot.
    member snapshot_type : (AWS::FSx::SnapshotType | ::String), "SnapshotType", converter: AWS::FSx::Converters::SnapshotType

    # The reason why the snapshot lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # A list of administrative actions for the file system that are in
    # process or waiting to be processed. Administrative actions describe
    # changes to the Amazon FSx system.
    member administrative_actions : ::Array(AWS::FSx::AdministrativeAction), "AdministrativeActions"

    # The configuration of an Amazon FSx for NetApp ONTAP snapshot.
    member ontap_configuration : AWS::FSx::OntapSnapshotConfiguration, "OntapConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", snapshot_id="
      @snapshot_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", volume_id="
      @volume_id.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", snapshot_type="
      @snapshot_type.inspect(io)
      io << ", lifecycle_transition_reason="
      @lifecycle_transition_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", administrative_actions="
      io << "[REDACTED]"
      io << ", ontap_configuration="
      @ontap_configuration.inspect(io)
      io << ">"
    end
  end

  # A filter used to restrict the results of `DescribeSnapshots` calls. You
  # can use multiple filters to return results that meet all applied filter
  # requirements.
  class SnapshotFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter to use. You can filter by the `file-system-id`
    # or by `volume-id`.
    member name : (AWS::FSx::SnapshotFilterName | ::String), "Name", converter: AWS::FSx::Converters::SnapshotFilterName

    # The `file-system-id` or `volume-id` that you are filtering for.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotFilterName, SnapshotFilterName,
    {FileSystemId, "file-system-id", ""},
    {VolumeId, "volume-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotLifecycle, SnapshotLifecycle,
    {Pending, "PENDING", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Available, "AVAILABLE", ""},
    {Failed, "FAILED", ""},
  )

  struct SnapshotNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx snapshots were found based on the supplied parameters.
  class SnapshotNotFound < ServiceError
    json_error SnapshotNotFoundPayload, message: message, message_key: "Message"
  end

  # Describes an Amazon FSx for NetApp ONTAP snapshot policy.
  class SnapshotPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The system-generated, unique ID of the snapshot policy.
    member snapshot_policy_id : ::String, "SnapshotPolicyId"

    # The globally unique ID of the file system, assigned by Amazon FSx.
    member file_system_id : ::String, "FileSystemId"

    # The ID of the snapshot policy's storage virtual machine, if you
    # created the snapshot policy on a storage virtual machine.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # The name of the snapshot policy.
    member name : ::String, "Name"

    # Specifies whether the snapshot policy is enabled. This value defaults
    # to `true`.
    member enabled : ::Bool, "Enabled"

    # The schedules on which ONTAP creates snapshots for the snapshot
    # policy.
    member schedules : ::Array(AWS::FSx::SnapshotPolicySchedule), "Schedules"

    # The scope of the snapshot policy can be one of the following:
    #
    # - `FILESYSTEM` – The snapshot policy was created on the file system.
    # - `SVM` – The snapshot policy was created on an SVM.
    member scope : (AWS::FSx::SnapshotPolicyScope | ::String), "Scope", converter: AWS::FSx::Converters::SnapshotPolicyScope

    # The lifecycle status of the snapshot policy can be one of the
    # following:
    #
    # - `CREATED` – The snapshot policy is fully available for use.
    # - `CREATING` – Amazon FSx is creating the snapshot policy.
    # - `DELETING` – Amazon FSx is deleting the snapshot policy.
    # - `FAILED` – Amazon FSx was unable to create the snapshot policy.
    member lifecycle : (AWS::FSx::SnapshotPolicyLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::SnapshotPolicyLifecycle

    # The snapshot policy's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    # The reason why the snapshot policy lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    define_shape_methods
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP snapshot policies.
  class SnapshotPolicyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::SnapshotPolicyFilterName | ::String), "Name", converter: AWS::FSx::Converters::SnapshotPolicyFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotPolicyFilterName, SnapshotPolicyFilterName,
    {FileSystemId, "file-system-id", ""},
    {StorageVirtualMachineId, "storage-virtual-machine-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotPolicyLifecycle, SnapshotPolicyLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct SnapshotPolicyNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx snapshot policies were found based on the supplied
  # parameters.
  class SnapshotPolicyNotFound < ServiceError
    json_error SnapshotPolicyNotFoundPayload, message: message, message_key: "Message"
  end

  # The length of time that snapshots created by this schedule are locked.
  # This setting applies only to volumes that have snapshot locking enabled.
  class SnapshotPolicyRetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unit of time for the retention period. If you set it to
    # `INFINITE`, the snapshots are retained forever.
    member type_ : (AWS::FSx::SnapshotPolicyRetentionPeriodType | ::String), "Type", converter: AWS::FSx::Converters::SnapshotPolicyRetentionPeriodType, required: true

    # Defines the amount of time for the retention period. You can't set a
    # value for `INFINITE`.
    member value : ::Int32, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotPolicyRetentionPeriodType, SnapshotPolicyRetentionPeriodType,
    {Seconds, "SECONDS", ""},
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
    {Infinite, "INFINITE", ""},
  )

  # Specifies a schedule for an Amazon FSx for NetApp ONTAP snapshot policy.
  class SnapshotPolicySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ONTAP schedule that determines when snapshots are
    # created.
    member name : ::String, "Name", required: true

    # **Required.**
    # The number of snapshots to retain for the schedule.
    member count : ::Int32, "Count", required: true

    # The prefix for the schedule to use when creating snapshots.
    member prefix : ::String, "Prefix"

    # The SnapMirror label to assign to the snapshots that the schedule
    # creates. SnapMirror policies use labels to select which snapshots to
    # replicate to a destination volume.
    member snapmirror_label : ::String, "SnapmirrorLabel"

    # The length of time that the snapshots that the schedule creates are
    # locked. This setting applies only to volumes that have snapshot
    # locking enabled.
    member retention_period : AWS::FSx::SnapshotPolicyRetentionPeriod, "RetentionPeriod"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotPolicyScope, SnapshotPolicyScope,
    {Filesystem, "FILESYSTEM", ""},
    {Svm, "SVM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::SnapshotType, SnapshotType,
    {Ontap, "ONTAP", ""},
    {Openzfs, "OPENZFS", ""},
  )

  struct SourceBackupUnavailablePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member backup_id : ::String, "BackupId"

    define_shape_methods
  end

  # The request was rejected because the lifecycle status of the source
  # backup isn't `AVAILABLE`.
  class SourceBackupUnavailable < ServiceError
    json_error SourceBackupUnavailablePayload, message: message, message_key: "Message"
  end

  class StartMisconfiguredStateRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    member file_system_id : ::String, "FileSystemId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMisconfiguredStateRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_system : AWS::FSx::FileSystem, "FileSystem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::Status, Status,
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Pending, "PENDING", ""},
    {Completed, "COMPLETED", ""},
    {UpdatedOptimizing, "UPDATED_OPTIMIZING", ""},
    {Optimizing, "OPTIMIZING", ""},
    {Paused, "PAUSED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Specifies the file system's storage type.
  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageType, StorageType,
    {Ssd, "SSD", ""},
    {Hdd, "HDD", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
  )

  # Describes the Amazon FSx for NetApp ONTAP storage virtual machine (SVM)
  # configuration.
  class StorageVirtualMachine
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the Microsoft Active Directory configuration to which the
    # SVM is joined, if applicable.
    member active_directory_configuration : AWS::FSx::SvmActiveDirectoryConfiguration, "ActiveDirectoryConfiguration"

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The endpoints that are used to access data or to manage the SVM using
    # the NetApp ONTAP CLI, REST API, or NetApp CloudManager. They are the
    # `Iscsi`, `Management`, `Nfs`, and `Smb` endpoints.
    member endpoints : AWS::FSx::SvmEndpoints, "Endpoints"

    member file_system_id : ::String, "FileSystemId"

    # Describes the SVM's lifecycle status.
    #
    # - `CREATED` - The SVM is fully available for use.
    # - `CREATING` - Amazon FSx is creating the new SVM.
    # - `DELETING` - Amazon FSx is deleting an existing SVM.
    # - `FAILED` - Amazon FSx was unable to create the SVM.
    # - `MISCONFIGURED` - The SVM is in a failed but recoverable state.
    # - `PENDING` - Amazon FSx has not started creating the SVM.
    member lifecycle : (AWS::FSx::StorageVirtualMachineLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::StorageVirtualMachineLifecycle

    # The name of the SVM, if provisioned.
    member name : ::String, "Name"

    member resource_arn : ::String, "ResourceARN"

    # The SVM's system generated unique ID.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # Describes the SVM's subtype.
    member subtype : (AWS::FSx::StorageVirtualMachineSubtype | ::String), "Subtype", converter: AWS::FSx::Converters::StorageVirtualMachineSubtype

    # The SVM's UUID (universally unique identifier).
    member uuid : ::String, "UUID"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # Describes why the SVM lifecycle state changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    # The security style of the root volume of the SVM.
    member root_volume_security_style : (AWS::FSx::StorageVirtualMachineRootVolumeSecurityStyle | ::String), "RootVolumeSecurityStyle", converter: AWS::FSx::Converters::StorageVirtualMachineRootVolumeSecurityStyle

    define_shape_methods
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP storage virtual machines (SVMs). You can use multiple
  # filters to return results that meet all applied filter requirements.
  class StorageVirtualMachineFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::StorageVirtualMachineFilterName | ::String), "Name", converter: AWS::FSx::Converters::StorageVirtualMachineFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachineFilterName, StorageVirtualMachineFilterName,
    {FileSystemId, "file-system-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachineLifecycle, StorageVirtualMachineLifecycle,
    {Created, "CREATED", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Misconfigured, "MISCONFIGURED", ""},
    {Pending, "PENDING", ""},
  )

  struct StorageVirtualMachineNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No FSx for ONTAP SVMs were found based upon the supplied parameters.
  class StorageVirtualMachineNotFound < ServiceError
    json_error StorageVirtualMachineNotFoundPayload, message: message, message_key: "Message"
  end

  # Describes an Amazon FSx for NetApp ONTAP storage virtual machine (SVM)
  # peer relationship.
  class StorageVirtualMachinePeer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_arn : ::String, "ResourceARN"

    # The system-generated, unique ID of the SVM peer.
    member storage_virtual_machine_peer_id : ::String, "StorageVirtualMachinePeerId"

    # The ID of the SVM on the file system that the SVM peer relationship
    # belongs to.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId"

    # The globally unique ID of the file system, assigned by Amazon FSx.
    member file_system_id : ::String, "FileSystemId"

    # The lifecycle status of the SVM peer can be one of the following:
    #
    # - `CREATED` – The SVM peer is fully available for use.
    # - `CREATING` – Amazon FSx is creating the SVM peer.
    # - `DELETING` – Amazon FSx is deleting the SVM peer.
    # - `FAILED` – Amazon FSx was unable to create the SVM peer.
    member lifecycle : (AWS::FSx::StorageVirtualMachinePeerLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::StorageVirtualMachinePeerLifecycle

    # The reason why the SVM peer lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The name of the SVM on the peer cluster.
    member peer_svm_name : ::String, "PeerSvmName"

    # The name that the local cluster uses to identify the peer SVM.
    member peer_svm_alias : ::String, "PeerSvmAlias"

    # The name of the peer cluster that the peer SVM is on.
    member peer_cluster_name : ::String, "PeerClusterName"

    # The applications that the SVM peer relationship authorizes. The
    # applications can be one or more of the following:
    #
    # - `SNAPMIRROR` – SnapMirror replication.
    # - `FILE_COPY` – File copy.
    # - `LUN_COPY` – LUN copy.
    # - `FLEXCACHE` – FlexCache.
    member applications : ::Array((AWS::FSx::StorageVirtualMachinePeerApplication | ::String)), "Applications", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::StorageVirtualMachinePeerApplication)

    # The state of the SVM peer relationship in ONTAP can be one of the
    # following:
    #
    # - `PEERED` – The SVM peer relationship is established.
    # - `INITIATED` – The local cluster sent a peering request to the peer
    #   SVM.
    # - `PENDING` – A peering request from the peer SVM is waiting for
    #   acceptance.
    # - `INITIALIZING` – ONTAP is setting up the SVM peer relationship.
    # - `SUSPENDED` – The SVM peer relationship is suspended.
    # - `REJECTED` – The peering request was rejected.
    member state : (AWS::FSx::StorageVirtualMachinePeerState | ::String), "State", converter: AWS::FSx::Converters::StorageVirtualMachinePeerState

    # The SVM peer's universally unique identifier (UUID).
    member uuid : ::String, "UUID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachinePeerApplication, StorageVirtualMachinePeerApplication,
    {Snapmirror, "SNAPMIRROR", ""},
    {FileCopy, "FILE_COPY", ""},
    {LunCopy, "LUN_COPY", ""},
    {Flexcache, "FLEXCACHE", ""},
  )

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP storage virtual machine (SVM) peers.
  class StorageVirtualMachinePeerFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::StorageVirtualMachinePeerFilterName | ::String), "Name", converter: AWS::FSx::Converters::StorageVirtualMachinePeerFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachinePeerFilterName, StorageVirtualMachinePeerFilterName,
    {FileSystemId, "file-system-id", ""},
    {StorageVirtualMachineId, "storage-virtual-machine-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachinePeerLifecycle, StorageVirtualMachinePeerLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct StorageVirtualMachinePeerNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx storage virtual machine (SVM) peers were found based on
  # the supplied parameters.
  class StorageVirtualMachinePeerNotFound < ServiceError
    json_error StorageVirtualMachinePeerNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachinePeerState, StorageVirtualMachinePeerState,
    {Peered, "PEERED", ""},
    {Rejected, "REJECTED", ""},
    {Suspended, "SUSPENDED", ""},
    {Initiated, "INITIATED", ""},
    {Pending, "PENDING", ""},
    {Initializing, "INITIALIZING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachinePeerUpdateState, StorageVirtualMachinePeerUpdateState,
    {Peered, "PEERED", ""},
    {Rejected, "REJECTED", ""},
    {Suspended, "SUSPENDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachineRootVolumeSecurityStyle, StorageVirtualMachineRootVolumeSecurityStyle,
    {Unix, "UNIX", ""},
    {Ntfs, "NTFS", ""},
    {Mixed, "MIXED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::StorageVirtualMachineSubtype, StorageVirtualMachineSubtype,
    {Default, "DEFAULT", ""},
    {DpDestination, "DP_DESTINATION", ""},
    {SyncDestination, "SYNC_DESTINATION", ""},
    {SyncSource, "SYNC_SOURCE", ""},
  )

  # Describes the Microsoft Active Directory (AD) directory configuration to
  # which the FSx for ONTAP storage virtual machine (SVM) is joined. Note
  # that account credentials are not returned in the response payload.
  class SvmActiveDirectoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The NetBIOS name of the AD computer object to which the SVM is joined.
    member net_bios_name : ::String, "NetBiosName"

    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryAttributes, "SelfManagedActiveDirectoryConfiguration"

    define_shape_methods
  end

  # An Amazon FSx for NetApp ONTAP storage virtual machine (SVM) has four
  # endpoints that are used to access data or to manage the SVM using the
  # NetApp ONTAP CLI, REST API, or NetApp CloudManager. They are the
  # `Iscsi`, `Management`, `Nfs`, and `Smb` endpoints.
  class SvmEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member dns_name : ::String, "DNSName"

    # The SVM endpoint's IPv4 addresses.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # The SVM endpoint's IPv6 addresses.
    member ipv6_addresses : ::Array(::String), "Ipv6Addresses"

    define_shape_methods
  end

  # An Amazon FSx for NetApp ONTAP storage virtual machine (SVM) has the
  # following endpoints that are used to access data or to manage the SVM
  # using the NetApp ONTAP CLI, REST API, or NetApp CloudManager.
  class SvmEndpoints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An endpoint for connecting using the Internet Small Computer Systems
    # Interface (iSCSI) protocol.
    member iscsi : AWS::FSx::SvmEndpoint, "Iscsi"

    # An endpoint for managing SVMs using the NetApp ONTAP CLI, NetApp ONTAP
    # API, or NetApp CloudManager.
    member management : AWS::FSx::SvmEndpoint, "Management"

    # An endpoint for connecting using the Network File System (NFS)
    # protocol.
    member nfs : AWS::FSx::SvmEndpoint, "Nfs"

    # An endpoint for connecting using the Server Message Block (SMB)
    # protocol.
    member smb : AWS::FSx::SvmEndpoint, "Smb"

    define_shape_methods
  end

  # Specifies a key-value pair for a resource tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that specifies the `TagKey`, the name of the tag. Tag keys
    # must be unique for the resource to which they are attached.
    member key : ::String, "Key", required: true

    # **Required.**
    # A value that specifies the `TagValue`, the value assigned to the
    # corresponding tag key. Tag values can be null and don't have to be
    # unique in a tag set. For example, you can have a key-value pair in a
    # tag set of `finances : April` and also of `payroll : April`.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The request object for the `TagResource` operation.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon FSx resource that you
    # want to tag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags for the resource. If a tag with a given key already
    # exists, the value is replaced by the one specified in this parameter.
    member tags : ::Array(AWS::FSx::Tag), "Tags", required: true

    define_shape_methods
  end

  # The response object for the `TagResource` operation.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes the data tiering policy for an ONTAP volume. When enabled,
  # Amazon FSx for ONTAP's intelligent tiering automatically transitions a
  # volume's data between the file system's primary storage and capacity
  # pool storage based on your access patterns.
  #
  # Valid tiering policies are the following:
  #
  # - `SNAPSHOT_ONLY` - (Default value) moves cold snapshots to the capacity
  #   pool storage tier.
  #
  # - `AUTO` - moves cold user data and snapshots to the capacity pool
  #   storage tier based on your access patterns.
  #
  # - `ALL` - moves all user data blocks in both the active file system and
  #   Snapshot copies to the storage pool tier.
  #
  # - `NONE` - keeps a volume's data in the primary storage tier, preventing
  #   it from being moved to the capacity pool tier.
  class TieringPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of days that user data in a volume must remain
    # inactive before it is considered "cold" and moved to the capacity
    # pool. Used with the `AUTO` and `SNAPSHOT_ONLY` tiering policies. Enter
    # a whole number between 2 and 183. Default values are 31 days for
    # `AUTO` and 2 days for `SNAPSHOT_ONLY`.
    member cooling_period : ::Int32, "CoolingPeriod"

    # Specifies the tiering policy used to transition data. Default value is
    # `SNAPSHOT_ONLY`.
    #
    # - `SNAPSHOT_ONLY` - moves cold snapshots to the capacity pool storage
    #   tier.
    # - `AUTO` - moves cold user data and snapshots to the capacity pool
    #   storage tier based on your access patterns.
    # - `ALL` - moves all user data blocks in both the active file system
    #   and Snapshot copies to the storage pool tier.
    # - `NONE` - keeps a volume's data in the primary storage tier,
    #   preventing it from being moved to the capacity pool tier.
    member name : (AWS::FSx::TieringPolicyName | ::String), "Name", converter: AWS::FSx::Converters::TieringPolicyName

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::TieringPolicyName, TieringPolicyName,
    {SnapshotOnly, "SNAPSHOT_ONLY", ""},
    {Auto, "AUTO", ""},
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  struct TooManyAccessPointsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error code indicating that you have reached the maximum number of
    # S3 access points attachments allowed for your account in this Amazon
    # Web Services Region, or for the file system.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have reached the maximum number of S3 access points attachments
  # allowed for your account in this Amazon Web Services Region, or for the
  # file system. For more information, or to request an increase, see
  # [Service quotas on FSx
  # resources](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/limits.html)
  # in the FSx for OpenZFS User Guide.
  class TooManyAccessPoints < ServiceError
    json_error TooManyAccessPointsPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::Unit, Unit,
    {Days, "DAYS", ""},
  )

  struct UnsupportedOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation is not supported for this resource or API.
  class UnsupportedOperation < ServiceError
    json_error UnsupportedOperationPayload, message: message, message_key: "Message"
  end

  # The request object for `UntagResource` action.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon FSx resource to untag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of keys of tags on the resource to untag. In case the tag key
    # doesn't exist, the call will still succeed to be idempotent.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # The response object for `UntagResource` action.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::UpdatableSnapmirrorRelationshipState, UpdatableSnapmirrorRelationshipState,
    {Snapmirrored, "SNAPMIRRORED", ""},
    {Paused, "PAUSED", ""},
    {BrokenOff, "BROKEN_OFF", ""},
  )

  # Specifies changes to the clone configuration of an FSx for ONTAP volume.
  class UpdateCloneConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set to `START` to split the clone from its parent volume. Splitting
    # copies the data that the clone shares with the parent volume, so that
    # the clone becomes an independent volume that no longer depends on the
    # parent. After the split, the volume uses storage for all of its data.
    #
    # When you split a clone, keep the following in mind:
    #
    # - `SplitAction` must be the only property that you change in the
    #   `UpdateVolume` request.
    # - You can't split a data protection (`DP`) clone.
    # - The split fails if the clone has locked snapshots, such as snapshots
    #   that a SnapMirror relationship uses or that a retention period
    #   protects, or if a backup of the clone is in progress. To allow the
    #   split, Amazon FSx deletes the snapshots that it created for backups
    #   of the clone, so the next backup transfers more data. Amazon FSx
    #   doesn't delete snapshots that you created.
    #
    # The split runs in the background. To monitor its progress, use the
    # `VOLUME_CLONE_SPLIT` administrative action in the volume's
    # `AdministrativeActions`. When the split completes, the volume no
    # longer has a `CloneConfiguration`.
    member split_action : (AWS::FSx::CloneSplitAction | ::String), "SplitAction", converter: AWS::FSx::Converters::CloneSplitAction

    define_shape_methods
  end

  class UpdateClusterPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the cluster peer that you want to update.
    member cluster_peer_id : ::String, "ClusterPeerId", required: true

    # Specifies the name that the file system uses to identify the peer
    # cluster.
    member peer_cluster_name : ::String, "PeerClusterName"

    # Specifies the IP addresses of the intercluster logical interfaces
    # (LIFs) on the peer cluster. The addresses that you specify replace the
    # existing peer addresses.
    member peer_addresses : ::Array(::String), "PeerAddresses"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateClusterPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the cluster peer that was just updated.
    member cluster_peer : AWS::FSx::ClusterPeer, "ClusterPeer"

    define_shape_methods
  end

  class UpdateDataRepositoryAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the data repository association that you are updating.
    member association_id : ::String, "AssociationId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    # For files imported from a data repository, this value determines the
    # stripe count and maximum amount of data per file (in MiB) stored on a
    # single physical disk. The maximum number of disks that a single file
    # can be striped across is limited by the total number of disks that
    # make up the file system.
    #
    # The default chunk size is 1,024 MiB (1 GiB) and can go as high as
    # 512,000 MiB (500 GiB). Amazon S3 objects have a maximum size of 5 TB.
    member imported_file_chunk_size : ::Int32, "ImportedFileChunkSize"

    # The configuration for an Amazon S3 data repository linked to an Amazon
    # FSx Lustre file system with a data repository association. The
    # configuration defines which file events (new, changed, or deleted
    # files or directories) are automatically imported from the linked data
    # repository to the file system or automatically exported from the file
    # system to the data repository.
    member s3 : AWS::FSx::S3DataRepositoryConfiguration, "S3"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDataRepositoryAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object returned after the data repository association is
    # updated.
    member association : AWS::FSx::DataRepositoryAssociation, "Association"

    define_shape_methods
  end

  # The configuration update for an Amazon File Cache resource.
  class UpdateFileCacheLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    define_shape_methods
  end

  class UpdateFileCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cache that you are updating.
    member file_cache_id : ::String, "FileCacheId", required: true

    member client_request_token : ::String, "ClientRequestToken"

    # The configuration updates for an Amazon File Cache resource.
    member lustre_configuration : AWS::FSx::UpdateFileCacheLustreConfiguration, "LustreConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFileCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the cache that was updated.
    member file_cache : AWS::FSx::FileCache, "FileCache"

    define_shape_methods
  end

  # The configuration object for Amazon FSx for Lustre file systems used in
  # the `UpdateFileSystem` operation.
  class UpdateFileSystemLustreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) The preferred start time to perform weekly maintenance,
    # formatted d:HH:MM in the UTC time zone. d is the weekday number, from
    # 1 through 7, beginning with Monday and ending with Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups. You can retain automatic backups
    # for a maximum of 90 days. The default is `0`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # (Optional) When you create your file system, your existing S3 objects
    # appear as file and directory listings. Use this property to choose how
    # Amazon FSx keeps your file and directory listing up to date as you add
    # or modify objects in your linked S3 bucket. `AutoImportPolicy` can
    # have the following values:
    #
    # - `NONE` - (Default) AutoImport is off. Amazon FSx only updates file
    #   and directory listings from the linked S3 bucket when the file
    #   system is created. FSx does not update the file and directory
    #   listing for any new or changed objects after choosing this option.
    # - `NEW` - AutoImport is on. Amazon FSx automatically imports directory
    #   listings of any new objects added to the linked S3 bucket that do
    #   not currently exist in the FSx file system.
    # - `NEW_CHANGED` - AutoImport is on. Amazon FSx automatically imports
    #   file and directory listings of any new objects added to the S3
    #   bucket and any existing objects that are changed in the S3 bucket
    #   after you choose this option.
    # - `NEW_CHANGED_DELETED` - AutoImport is on. Amazon FSx automatically
    #   imports file and directory listings of any new objects added to the
    #   S3 bucket, any existing objects that are changed in the S3 bucket,
    #   and any objects that were deleted in the S3 bucket.
    #
    # This parameter is not supported for file systems with a data
    # repository association.
    member auto_import_policy : (AWS::FSx::AutoImportPolicyType | ::String), "AutoImportPolicy", converter: AWS::FSx::Converters::AutoImportPolicyType

    # Sets the data compression configuration for the file system.
    # `DataCompressionType` can have the following values:
    #
    # - `NONE` - Data compression is turned off for the file system.
    # - `LZ4` - Data compression is turned on with the LZ4 algorithm.
    #
    # If you don't use `DataCompressionType`, the file system retains its
    # current data compression configuration.
    #
    # For more information, see [Lustre data
    # compression](https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html).
    member data_compression_type : (AWS::FSx::DataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::DataCompressionType

    # The Lustre logging configuration used when updating an Amazon FSx for
    # Lustre file system. When logging is enabled, Lustre logs error and
    # warning events for data repositories associated with your file system
    # to Amazon CloudWatch Logs.
    member log_configuration : AWS::FSx::LustreLogCreateConfiguration, "LogConfiguration"

    # The Lustre root squash configuration used when updating an Amazon FSx
    # for Lustre file system. When enabled, root squash restricts root-level
    # access from clients that try to access your file system as a root
    # user.
    member root_squash_configuration : AWS::FSx::LustreRootSquashConfiguration, "RootSquashConfiguration"

    # The throughput of an Amazon FSx for Lustre Persistent SSD-based file
    # system, measured in megabytes per second per tebibyte (MB/s/TiB). You
    # can increase or decrease your file system's throughput. Valid values
    # depend on the deployment type of the file system, as follows:
    #
    # - For `PERSISTENT_1` SSD-based deployment types, valid values are 50,
    #   100, and 200 MB/s/TiB.
    # - For `PERSISTENT_2` SSD-based deployment types, valid values are 125,
    #   250, 500, and 1000 MB/s/TiB.
    #
    # For more information, see [Managing throughput
    # capacity](https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-throughput-capacity.html).
    member per_unit_storage_throughput : ::Int32, "PerUnitStorageThroughput"

    # The Lustre metadata performance configuration for an Amazon FSx for
    # Lustre file system using a `PERSISTENT_2` deployment type. When this
    # configuration is enabled, the file system supports increasing metadata
    # performance.
    member metadata_configuration : AWS::FSx::UpdateFileSystemLustreMetadataConfiguration, "MetadataConfiguration"

    # The throughput of an FSx for Lustre file system using the
    # Intelligent-Tiering storage class, measured in megabytes per second
    # (MBps). You can only increase your file system's throughput capacity.
    # Valid values are 1000 MBps, 2000 MBps, and multiples of 4000 MBps, up
    # to a maximum of 2000000 MBps.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # Specifies the optional provisioned SSD read cache on Amazon FSx for
    # Lustre file systems that use the Intelligent-Tiering storage class.
    member data_read_cache_configuration : AWS::FSx::LustreReadCacheConfiguration, "DataReadCacheConfiguration"

    define_shape_methods
  end

  # The Lustre metadata performance configuration update for an Amazon FSx
  # for Lustre file system using a `PERSISTENT_2` deployment type. You can
  # request an increase in your file system's Metadata IOPS and/or switch
  # your file system's metadata configuration mode. For more information,
  # see [Managing metadata
  # performance](https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-metadata-performance.html)
  # in the *Amazon FSx for Lustre User Guide*.
  class UpdateFileSystemLustreMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (USER_PROVISIONED mode only) Specifies the number of Metadata IOPS to
    # provision for your file system.
    #
    # - For SSD file systems, valid values are `1500`, `3000`, `6000`,
    #   `12000`, and multiples of `12000` up to a maximum of `192000`.
    # - For Intelligent-Tiering file systems, valid values are `1500`,
    #   `3000`, `6000`, `12000`, and multiples of `12000` up to a maximum of
    #   `192000`.
    #
    # The value you provide must be greater than or equal to the current
    # number of Metadata IOPS provisioned for the file system. You can't
    # provision fewer Metadata IOPS than AUTOMATIC mode provisions for your
    # file system.
    member iops : ::Int32, "Iops"

    # The metadata configuration mode for provisioning Metadata IOPS for an
    # FSx for Lustre file system using a `PERSISTENT_2` deployment type.
    #
    # - To increase the Metadata IOPS or to switch from AUTOMATIC mode,
    #   specify `USER_PROVISIONED` as the value for this parameter. Then use
    #   the Iops parameter to provide a Metadata IOPS value that is greater
    #   than or equal to the current number of Metadata IOPS provisioned for
    #   the file system.
    # - To switch from USER_PROVISIONED mode, specify `AUTOMATIC` as the
    #   value for this parameter, but do not input a value for Iops. FSx for
    #   Lustre rejects a switch to AUTOMATIC mode when your current Metadata
    #   IOPS value is greater than what AUTOMATIC mode provisions, because
    #   decreasing Metadata IOPS is not supported. To unblock the switch,
    #   increase storage capacity for SSD file systems, or throughput
    #   capacity for Intelligent-Tiering file systems, until AUTOMATIC mode
    #   provisions at least your current Metadata IOPS.
    member mode : (AWS::FSx::MetadataConfigurationMode | ::String), "Mode", converter: AWS::FSx::Converters::MetadataConfigurationMode

    define_shape_methods
  end

  # The configuration updates for an Amazon FSx for NetApp ONTAP file
  # system.
  class UpdateFileSystemOntapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups and deletes all existing automatic
    # backups for the file system's volumes. You can retain automatic
    # backups for a maximum of 90 days. The default is `30`.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # Update the password for the `fsxadmin` user by entering a new
    # password. You use the `fsxadmin` user to access the NetApp ONTAP CLI
    # and REST API to manage your file system resources. For more
    # information, see [Managing resources using NetApp
    # Application](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-resources-ontap-apps.html).
    member fsx_admin_password : ::String, "FsxAdminPassword"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # The SSD IOPS (input output operations per second) configuration for an
    # Amazon FSx for NetApp ONTAP file system. The default is 3 IOPS per GB
    # of storage capacity, but you can provision additional IOPS per GB of
    # storage. The configuration consists of an IOPS mode (`AUTOMATIC` or
    # `USER_PROVISIONED`), and in the case of `USER_PROVISIONED` IOPS, the
    # total number of SSD IOPS provisioned. For more information, see [File
    # system storage capacity and
    # IOPS](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/storage-capacity-and-IOPS.html).
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # Enter a new value to change the amount of throughput capacity for the
    # file system in megabytes per second (MBps). For more information, see
    # [Managing throughput
    # capacity](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-throughput-capacity.html)
    # in the FSx for ONTAP User Guide.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `ThroughputCapacity` and `ThroughputCapacityPerHAPair`
    #   are not the same value.
    # - The value of `ThroughputCapacity` when divided by the value of
    #   `HAPairs` is outside of the valid range for `ThroughputCapacity`.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # (Multi-AZ only) A list of IDs of new virtual private cloud (VPC) route
    # tables to associate (add) with your Amazon FSx for NetApp ONTAP file
    # system.
    member add_route_table_ids : ::Array(::String), "AddRouteTableIds"

    # (Multi-AZ only) A list of IDs of existing virtual private cloud (VPC)
    # route tables to disassociate (remove) from your Amazon FSx for NetApp
    # ONTAP file system. You can use the API operation to retrieve the list
    # of VPC route table IDs for a file system.
    member remove_route_table_ids : ::Array(::String), "RemoveRouteTableIds"

    # Use to choose the throughput capacity per HA pair, rather than the
    # total throughput for the file system.
    #
    # This field and `ThroughputCapacity` cannot be defined in the same API
    # call, but one is required.
    #
    # This field and `ThroughputCapacity` are the same for file systems with
    # one HA pair.
    #
    # - For `SINGLE_AZ_1` and `MULTI_AZ_1` file systems, valid values are
    #   128, 256, 512, 1024, 2048, or 4096 MBps.
    # - For `SINGLE_AZ_2`, valid values are 1536, 3072, or 6144 MBps.
    # - For `MULTI_AZ_2`, valid values are 384, 768, 1536, 3072, or 6144
    #   MBps.
    # - For `SINGLE_AZ_3`, valid values are 1536, 3072, 6144, 12288, or
    #   18432 MBps.
    # - For `MULTI_AZ_3`, valid values are 384, 768, 1536, 3072, 6144,
    #   12288, or 18432 MBps.
    #
    # Amazon FSx responds with an HTTP status code 400 (Bad Request) for the
    # following conditions:
    #
    # - The value of `ThroughputCapacity` and `ThroughputCapacityPerHAPair`
    #   are not the same value for file systems with one HA pair.
    # - The value of deployment type is `SINGLE_AZ_2` or `SINGLE_AZ_3` and
    #   `ThroughputCapacity` / `ThroughputCapacityPerHAPair` is not a valid
    #   HA pair (a value between 1 and 12).
    # - The value of `ThroughputCapacityPerHAPair` is not a valid value.
    member throughput_capacity_per_ha_pair : ::Int32, "ThroughputCapacityPerHAPair"

    # Use to update the number of high-availability (HA) pairs for a
    # second-generation or third-generation single-AZ file system. If you
    # increase the number of HA pairs for your file system, you must specify
    # proportional increases for `StorageCapacity`, `Iops`, and
    # `ThroughputCapacity`. For more information, see [High-availability
    # (HA)
    # pairs](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/administering-file-systems.html#HA-pairs)
    # in the FSx for ONTAP user guide. Block storage protocol support (iSCSI
    # and NVMe over TCP) is disabled on file systems with more than 6 HA
    # pairs. For more information, see [Using block storage
    # protocols](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/supported-fsx-clients.html#using-block-storage).
    member ha_pairs : ::Int32, "HAPairs"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " automatic_backup_retention_days="
      @automatic_backup_retention_days.inspect(io)
      io << ", daily_automatic_backup_start_time="
      @daily_automatic_backup_start_time.inspect(io)
      io << ", fsx_admin_password="
      io << "[REDACTED]"
      io << ", weekly_maintenance_start_time="
      @weekly_maintenance_start_time.inspect(io)
      io << ", disk_iops_configuration="
      @disk_iops_configuration.inspect(io)
      io << ", throughput_capacity="
      @throughput_capacity.inspect(io)
      io << ", add_route_table_ids="
      @add_route_table_ids.inspect(io)
      io << ", remove_route_table_ids="
      @remove_route_table_ids.inspect(io)
      io << ", throughput_capacity_per_ha_pair="
      @throughput_capacity_per_ha_pair.inspect(io)
      io << ", ha_pairs="
      @ha_pairs.inspect(io)
      io << ", endpoint_ipv6_address_range="
      @endpoint_ipv6_address_range.inspect(io)
      io << ">"
    end
  end

  # The configuration updates for an Amazon FSx for OpenZFS file system.
  class UpdateFileSystemOpenZFSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A Boolean value indicating whether tags for the file system should be
    # copied to backups. This value defaults to `false`. If it's set to
    # `true`, all tags for the file system are copied to all automatic and
    # user-initiated backups where the user doesn't specify tags. If this
    # value is `true` and you specify one or more tags, only the specified
    # tags are copied to backups. If you specify one or more tags when
    # creating a user-initiated backup, no tags are copied from the file
    # system, regardless of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # A Boolean value indicating whether tags for the volume should be
    # copied to snapshots. This value defaults to `false`. If it's set to
    # `true`, all tags for the volume are copied to snapshots where the user
    # doesn't specify tags. If this value is `true` and you specify one or
    # more tags, only the specified tags are copied to snapshots. If you
    # specify one or more tags when creating the snapshot, no tags are
    # copied from the volume, regardless of this value.
    member copy_tags_to_volumes : ::Bool, "CopyTagsToVolumes"

    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The throughput of an Amazon FSx for OpenZFS file system, measured in
    # megabytes per second  (MB/s). Valid values depend on the
    # DeploymentType you choose, as follows:
    #
    # - For `MULTI_AZ_1` and `SINGLE_AZ_2`, valid values are 160, 320, 640,
    #   1280, 2560, 3840, 5120, 7680, or 10240 MB/s.
    # - For `SINGLE_AZ_1`, valid values are 64, 128, 256, 512, 1024, 2048,
    #   3072, or 4096 MB/s.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # (Multi-AZ only) A list of IDs of new virtual private cloud (VPC) route
    # tables to associate (add) with your Amazon FSx for OpenZFS file
    # system.
    member add_route_table_ids : ::Array(::String), "AddRouteTableIds"

    # (Multi-AZ only) A list of IDs of existing virtual private cloud (VPC)
    # route tables to disassociate (remove) from your Amazon FSx for OpenZFS
    # file system. You can use the API operation to retrieve the list of VPC
    # route table IDs for a file system.
    member remove_route_table_ids : ::Array(::String), "RemoveRouteTableIds"

    # The configuration for the optional provisioned SSD read cache on file
    # systems that use the Intelligent-Tiering storage class.
    member read_cache_configuration : AWS::FSx::OpenZFSReadCacheConfiguration, "ReadCacheConfiguration"

    # (Multi-AZ only) Specifies the IPv6 address range in which the
    # endpoints to access your file system will be created. By default in
    # the Amazon FSx API and Amazon FSx console, Amazon FSx selects an
    # available /118 IP address range for you from one of the VPC's CIDR
    # ranges. You can have overlapping endpoint IP addresses for file
    # systems deployed in the same VPC/route tables, as long as they don't
    # overlap with any subnet.
    member endpoint_ipv6_address_range : ::String, "EndpointIpv6AddressRange"

    define_shape_methods
  end

  # The request object for the `UpdateFileSystem` operation.
  class UpdateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the file system that you are updating.
    member file_system_id : ::String, "FileSystemId", required: true

    # A string of up to 63 ASCII characters that Amazon FSx uses to ensure
    # idempotent updates. This string is automatically filled on your behalf
    # when you use the Command Line Interface (CLI) or an Amazon Web
    # Services SDK.
    member client_request_token : ::String, "ClientRequestToken"

    # Use this parameter to increase the storage capacity of an FSx for
    # Windows File Server, FSx for Lustre, FSx for OpenZFS, or FSx for ONTAP
    # file system. For second-generation and third-generation FSx for ONTAP
    # file systems, you can also decrease the storage capacity. Specifies
    # the storage capacity target value, in GiB, for the file system that
    # you're updating.
    #
    # **Note:**
    #
    # You can't make a storage capacity increase request if there is an
    # existing storage capacity increase request in progress.
    #
    # For Lustre file systems, the storage capacity target value can be the
    # following:
    #
    # - For `SCRATCH_2`, `PERSISTENT_1`, and `PERSISTENT_2 SSD` deployment
    #   types, valid values are in multiples of 2400 GiB. The value must be
    #   greater than the current storage capacity.
    # - For `PERSISTENT HDD` file systems, valid values are multiples of
    #   6000 GiB for 12-MBps throughput per TiB file systems and multiples
    #   of 1800 GiB for 40-MBps throughput per TiB file systems. The values
    #   must be greater than the current storage capacity.
    # - For `SCRATCH_1` file systems, you can't increase the storage
    #   capacity.
    #
    # For more information, see [Managing storage and throughput
    # capacity](https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-storage-capacity.html)
    # in the *FSx for Lustre User Guide*.
    #
    # For FSx for OpenZFS file systems, the storage capacity target value
    # must be at least 10 percent greater than the current storage capacity
    # value. For more information, see [Managing storage
    # capacity](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-storage-capacity.html)
    # in the *FSx for OpenZFS User Guide*.
    #
    # For Windows file systems, the storage capacity target value must be at
    # least 10 percent greater than the current storage capacity value. To
    # increase storage capacity, the file system must have at least 16 MBps
    # of throughput capacity. For more information, see [Managing storage
    # capacity](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-storage-capacity.html)
    # in the *Amazon FSxfor Windows File Server User Guide*.
    #
    # For ONTAP file systems, when increasing storage capacity, the storage
    # capacity target value must be at least 10 percent greater than the
    # current storage capacity value. If that increase would reach or exceed
    # the maximum SSD storage capacity for your file system's configuration,
    # you can specify any greater value up to that maximum. When decreasing
    # storage capacity on second-generation and third-generation file
    # systems, the target value must be at least 9 percent smaller than the
    # current SSD storage capacity. For more information, see [File system
    # storage capacity and
    # IOPS](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/storage-capacity-and-IOPS.html)
    # in the Amazon FSx for NetApp ONTAP User Guide.
    member storage_capacity : ::Int32, "StorageCapacity"

    # The configuration updates for an Amazon FSx for Windows File Server
    # file system.
    member windows_configuration : AWS::FSx::UpdateFileSystemWindowsConfiguration, "WindowsConfiguration"

    member lustre_configuration : AWS::FSx::UpdateFileSystemLustreConfiguration, "LustreConfiguration"

    member ontap_configuration : AWS::FSx::UpdateFileSystemOntapConfiguration, "OntapConfiguration"

    # The configuration updates for an FSx for OpenZFS file system.
    member open_zfs_configuration : AWS::FSx::UpdateFileSystemOpenZFSConfiguration, "OpenZFSConfiguration"

    member storage_type : (AWS::FSx::StorageType | ::String), "StorageType", converter: AWS::FSx::Converters::StorageType

    # The Lustre version you are updating an FSx for Lustre file system to.
    # Valid values are `2.12` and `2.15`. The value you choose must be newer
    # than the file system's current Lustre version.
    member file_system_type_version : ::String, "FileSystemTypeVersion"

    # Changes the network type of an FSx for OpenZFS file system.
    member network_type : (AWS::FSx::NetworkType | ::String), "NetworkType", converter: AWS::FSx::Converters::NetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system_id="
      @file_system_id.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", storage_capacity="
      @storage_capacity.inspect(io)
      io << ", windows_configuration="
      io << "[REDACTED]"
      io << ", lustre_configuration="
      @lustre_configuration.inspect(io)
      io << ", ontap_configuration="
      io << "[REDACTED]"
      io << ", open_zfs_configuration="
      @open_zfs_configuration.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", file_system_type_version="
      @file_system_type_version.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # The response object for the `UpdateFileSystem` operation.
  class UpdateFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the file system that was updated.
    member file_system : AWS::FSx::FileSystem, "FileSystem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Updates the configuration for an existing Amazon FSx for Windows File
  # Server file system. Amazon FSx only overwrites existing properties with
  # non-null values provided in the request.
  class UpdateFileSystemWindowsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferred start time to perform weekly maintenance, formatted
    # d:HH:MM in the UTC time zone. Where d is the weekday number, from 1
    # through 7, with 1 = Monday and 7 = Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # The preferred time to start the daily automatic backup, in the UTC
    # time zone, for example, `02:00`
    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The number of days to retain automatic backups. Setting this property
    # to `0` disables automatic backups. You can retain automatic backups
    # for a maximum of 90 days. The default is `30`. For more information,
    # see [Working with Automatic Daily
    # Backups](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-backups.html#automatic-backups).
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # Sets the target value for a file system's throughput capacity, in
    # MB/s, that you are updating the file system to. Valid values are 8,
    # 16, 32, 64, 128, 256, 512, 1024, 2048. You cannot make a throughput
    # capacity update request if there is an existing throughput capacity
    # update request in progress. For more information, see [Managing
    # Throughput
    # Capacity](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-throughput-capacity.html).
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # The configuration Amazon FSx uses to join the Windows File Server
    # instance to the self-managed Microsoft AD directory. You cannot make a
    # self-managed Microsoft AD update request if there is an existing
    # self-managed Microsoft AD update request in progress.
    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryConfigurationUpdates, "SelfManagedActiveDirectoryConfiguration"

    # The configuration that Amazon FSx for Windows File Server uses to
    # audit and log user accesses of files, folders, and file shares on the
    # Amazon FSx for Windows File Server file system..
    member audit_log_configuration : AWS::FSx::WindowsAuditLogCreateConfiguration, "AuditLogConfiguration"

    # The SSD IOPS (input/output operations per second) configuration for an
    # Amazon FSx for Windows file system. By default, Amazon FSx
    # automatically provisions 3 IOPS per GiB of storage capacity. You can
    # provision additional IOPS per GiB of storage, up to the maximum limit
    # associated with your chosen throughput capacity.
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # The File Server Resource Manager (FSRM) configuration that Amazon FSx
    # for Windows File Server uses for the file system. FSRM is disabled by
    # default.
    member fsrm_configuration : AWS::FSx::WindowsFsrmConfiguration, "FsrmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " weekly_maintenance_start_time="
      @weekly_maintenance_start_time.inspect(io)
      io << ", daily_automatic_backup_start_time="
      @daily_automatic_backup_start_time.inspect(io)
      io << ", automatic_backup_retention_days="
      @automatic_backup_retention_days.inspect(io)
      io << ", throughput_capacity="
      @throughput_capacity.inspect(io)
      io << ", self_managed_active_directory_configuration="
      io << "[REDACTED]"
      io << ", audit_log_configuration="
      @audit_log_configuration.inspect(io)
      io << ", disk_iops_configuration="
      @disk_iops_configuration.inspect(io)
      io << ", fsrm_configuration="
      @fsrm_configuration.inspect(io)
      io << ">"
    end
  end

  # Used to specify changes to the ONTAP configuration for the snapshot you
  # are updating.
  class UpdateOntapSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the SnapMirror label for the snapshot. SnapMirror policies
    # use labels to select which snapshots to replicate to a destination
    # volume.
    member snapmirror_label : ::String, "SnapmirrorLabel"

    # Specifies the date and time when the snapshot expires. You can't
    # delete the snapshot before this time.
    member expiry_time : ::Time, "ExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the date and time until which the snapshot is locked. This
    # setting takes effect only if snapshot locking is enabled on the
    # volume. Snapshot locking is separate from SnapLock, and enabling
    # SnapLock on a volume doesn't enable snapshot locking. You can't delete
    # the snapshot before this time.
    member snaplock_expiry_time : ::Time, "SnaplockExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Used to specify changes to the ONTAP configuration for the volume you
  # are updating.
  class UpdateOntapVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the location in the SVM's namespace where the volume is
    # mounted. The `JunctionPath` must have a leading forward slash, such as
    # `/vol3`.
    member junction_path : ::String, "JunctionPath"

    # The security style for the volume, which can be `UNIX`, `NTFS`, or
    # `MIXED`.
    member security_style : (AWS::FSx::SecurityStyle | ::String), "SecurityStyle", converter: AWS::FSx::Converters::SecurityStyle

    # Specifies the size of the volume in megabytes.
    member size_in_megabytes : ::Int32, "SizeInMegabytes"

    # Default is `false`. Set to true to enable the deduplication,
    # compression, and compaction storage efficiency features on the volume.
    member storage_efficiency_enabled : ::Bool, "StorageEfficiencyEnabled"

    # Update the volume's data tiering policy.
    member tiering_policy : AWS::FSx::TieringPolicy, "TieringPolicy"

    # Specifies the snapshot policy for the volume. There are three built-in
    # snapshot policies:
    #
    # - `default`: This is the default policy. A maximum of six hourly
    #   snapshots taken five minutes past the hour. A maximum of two daily
    #   snapshots taken Monday through Saturday at 10 minutes after
    #   midnight. A maximum of two weekly snapshots taken every Sunday at 15
    #   minutes after midnight.
    # - `default-1weekly`: This policy is the same as the `default` policy
    #   except that it only retains one snapshot from the weekly schedule.
    # - `none`: This policy does not take any snapshots. This policy can be
    #   assigned to volumes to prevent automatic snapshots from being taken.
    #
    # You can also provide the name of a custom policy that you created with
    # the ONTAP CLI or REST API.
    #
    # For more information, see [Snapshot
    # policies](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies)
    # in the *Amazon FSx for NetApp ONTAP User Guide*.
    member snapshot_policy : ::String, "SnapshotPolicy"

    # A boolean flag indicating whether tags for the volume should be copied
    # to backups. This value defaults to false. If it's set to true, all
    # tags for the volume are copied to all automatic and user-initiated
    # backups where the user doesn't specify tags. If this value is true,
    # and you specify one or more tags, only the specified tags are copied
    # to backups. If you specify one or more tags when creating a
    # user-initiated backup, no tags are copied from the volume, regardless
    # of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    # The configuration object for updating the SnapLock configuration of an
    # FSx for ONTAP SnapLock volume.
    member snaplock_configuration : AWS::FSx::UpdateSnaplockConfiguration, "SnaplockConfiguration"

    # The configured size of the volume, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes"

    # Specifies the clone configuration changes to make to the volume. Use
    # this property to split a clone from its parent volume.
    member clone_configuration : AWS::FSx::UpdateCloneConfiguration, "CloneConfiguration"

    define_shape_methods
  end

  # Used to specify changes to the OpenZFS configuration for the volume that
  # you are updating.
  class UpdateOpenZFSVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of storage in gibibytes (GiB) to reserve from the parent
    # volume. You can't reserve more storage than the parent volume has
    # reserved. You can specify a value of `-1` to unset a volume's storage
    # capacity reservation.
    member storage_capacity_reservation_gi_b : ::Int32, "StorageCapacityReservationGiB"

    # The maximum amount of storage in gibibytes (GiB) that the volume can
    # use from its parent. You can specify a quota larger than the storage
    # on the parent volume. You can specify a value of `-1` to unset a
    # volume's storage capacity quota.
    member storage_capacity_quota_gi_b : ::Int32, "StorageCapacityQuotaGiB"

    # Specifies the record size of an OpenZFS volume, in kibibytes (KiB).
    # Valid values are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB. The
    # default is 128 KiB. Most workloads should use the default record size.
    # Database workflows can benefit from a smaller record size, while
    # streaming workflows can benefit from a larger record size. For
    # additional guidance on when to set a custom record size, see [Tips for
    # maximizing
    # performance](https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs)
    # in the *Amazon FSx for OpenZFS User Guide*.
    member record_size_ki_b : ::Int32, "RecordSizeKiB"

    # Specifies the method used to compress the data on the volume. The
    # compression type is `NONE` by default.
    #
    # - `NONE` - Doesn't compress the data on the volume. `NONE` is the
    #   default.
    # - `ZSTD` - Compresses the data in the volume using the Zstandard
    #   (ZSTD) compression algorithm. Compared to LZ4, Z-Standard provides a
    #   better compression ratio to minimize on-disk storage utilization.
    # - `LZ4` - Compresses the data in the volume using the LZ4 compression
    #   algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and
    #   delivers higher write throughput speeds.
    member data_compression_type : (AWS::FSx::OpenZFSDataCompressionType | ::String), "DataCompressionType", converter: AWS::FSx::Converters::OpenZFSDataCompressionType

    # The configuration object for mounting a Network File System (NFS) file
    # system.
    member nfs_exports : ::Array(AWS::FSx::OpenZFSNfsExport), "NfsExports"

    # An object specifying how much storage users or groups can use on the
    # volume.
    member user_and_group_quotas : ::Array(AWS::FSx::OpenZFSUserOrGroupQuota), "UserAndGroupQuotas"

    # A Boolean value indicating whether the volume is read-only.
    member read_only : ::Bool, "ReadOnly"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::UpdateOpenZFSVolumeOption, UpdateOpenZFSVolumeOption,
    {DeleteIntermediateSnapshots, "DELETE_INTERMEDIATE_SNAPSHOTS", ""},
    {DeleteClonedVolumes, "DELETE_CLONED_VOLUMES", ""},
    {DeleteIntermediateData, "DELETE_INTERMEDIATE_DATA", ""},
  )

  class UpdateSharedVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether participant accounts can create FSx for ONTAP
    # Multi-AZ file systems in shared subnets. Set to `true` to enable or
    # `false` to disable.
    member enable_fsx_route_table_updates_from_participant_accounts : ::String, "EnableFsxRouteTableUpdatesFromParticipantAccounts"

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSharedVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether participant accounts can create FSx for ONTAP
    # Multi-AZ file systems in shared subnets.
    member enable_fsx_route_table_updates_from_participant_accounts : ::String, "EnableFsxRouteTableUpdatesFromParticipantAccounts"

    define_shape_methods
  end

  # Updates the SnapLock configuration for an existing FSx for ONTAP volume.
  class UpdateSnaplockConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables or disables the audit log volume for an FSx for ONTAP SnapLock
    # volume. The default value is `false`. If you set `AuditLogVolume` to
    # `true`, the SnapLock volume is created as an audit log volume. The
    # minimum retention period for an audit log volume is six months.
    #
    # For more information, see [SnapLock audit log
    # volumes](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume).
    member audit_log_volume : ::Bool, "AuditLogVolume"

    # The configuration object for setting the autocommit period of files in
    # an FSx for ONTAP SnapLock volume.
    member autocommit_period : AWS::FSx::AutocommitPeriod, "AutocommitPeriod"

    # Enables, disables, or permanently disables privileged delete on an FSx
    # for ONTAP SnapLock Enterprise volume. Enabling privileged delete
    # allows SnapLock administrators to delete write once, read many (WORM)
    # files even if they have active retention periods.
    # `PERMANENTLY_DISABLED` is a terminal state. If privileged delete is
    # permanently disabled on a SnapLock volume, you can't re-enable it. The
    # default value is `DISABLED`.
    #
    # For more information, see [Privileged
    # delete](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete).
    member privileged_delete : (AWS::FSx::PrivilegedDelete | ::String), "PrivilegedDelete", converter: AWS::FSx::Converters::PrivilegedDelete

    # Specifies the retention period of an FSx for ONTAP SnapLock volume.
    member retention_period : AWS::FSx::SnaplockRetentionPeriod, "RetentionPeriod"

    # Enables or disables volume-append mode on an FSx for ONTAP SnapLock
    # volume. Volume-append mode allows you to create WORM-appendable files
    # and write data to them incrementally. The default value is `false`.
    #
    # For more information, see [Volume-append
    # mode](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append).
    member volume_append_mode_enabled : ::Bool, "VolumeAppendModeEnabled"

    define_shape_methods
  end

  class UpdateSnapmirrorPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SnapMirror policy that you want to update.
    member snapmirror_policy_id : ::String, "SnapmirrorPolicyId", required: true

    # Specifies the rules that determine which snapshots SnapMirror retains
    # on the destination volume, based on their SnapMirror labels. The rules
    # that you specify replace all the SnapMirror policy's existing
    # retention rules. To keep an existing rule, include it in the list. To
    # remove all retention rules, specify an empty list.
    member retention_rules : ::Array(AWS::FSx::SnapmirrorPolicyRetentionRule), "RetentionRules"

    # Specifies the name of the ONTAP schedule that determines when
    # SnapMirror transfers data. To remove the transfer schedule, specify an
    # empty string.
    member transfer_schedule : ::String, "TransferSchedule"

    # Specifies whether SnapMirror compresses data when it transfers the
    # data over the network.
    member network_compression_enabled : ::Bool, "NetworkCompressionEnabled"

    # Specifies the maximum bandwidth, in kilobytes per second (KBps), that
    # SnapMirror uses to transfer data. A value of `0` means that the
    # bandwidth is unlimited.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSnapmirrorPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SnapMirror policy that was just updated.
    member snapmirror_policy : AWS::FSx::SnapmirrorPolicy, "SnapmirrorPolicy"

    define_shape_methods
  end

  class UpdateSnapmirrorRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SnapMirror relationship that you want to update.
    member snapmirror_relationship_id : ::String, "SnapmirrorRelationshipId", required: true

    # Specifies the ID of the SnapMirror policy that the SnapMirror
    # relationship uses.
    member policy_id : ::String, "PolicyId"

    # Specifies the name of the ONTAP schedule that determines when
    # SnapMirror transfers data for the relationship. This schedule
    # overrides the transfer schedule of the SnapMirror policy.
    member transfer_schedule : ::String, "TransferSchedule"

    # Specifies the maximum bandwidth, in kilobytes per second (KBps), that
    # SnapMirror uses to transfer data for the relationship. A value of `0`
    # means that the bandwidth is unlimited. This value overrides the
    # throttle of the SnapMirror policy.
    member throttle_in_kbps : ::Int64, "ThrottleInKbps"

    # Specifies the state to set for the SnapMirror relationship:
    #
    # - `SNAPMIRRORED` – Resumes a paused SnapMirror relationship, or
    #   resynchronizes a broken-off SnapMirror relationship.
    # - `PAUSED` – Pauses SnapMirror transfers for the relationship.
    # - `BROKEN_OFF` – Breaks off the SnapMirror relationship, which makes
    #   the destination volume writable.
    #
    # **Important:**
    #
    # Setting `State` to `SNAPMIRRORED` on a relationship that is
    # `BROKEN_OFF` might resynchronize the relationship. A resync overwrites
    # the destination volume with data from the source volume, and discards
    # any data written to the destination volume that isn't present on the
    # source volume. Use caution when you resynchronize a relationship.
    member state : (AWS::FSx::UpdatableSnapmirrorRelationshipState | ::String), "State", converter: AWS::FSx::Converters::UpdatableSnapmirrorRelationshipState

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSnapmirrorRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SnapMirror relationship that was just updated.
    member snapmirror_relationship : AWS::FSx::SnapmirrorRelationship, "SnapmirrorRelationship"

    define_shape_methods
  end

  class UpdateSnapshotPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the snapshot policy that you want to update.
    member snapshot_policy_id : ::String, "SnapshotPolicyId", required: true

    # Specifies whether the snapshot policy is enabled.
    member enabled : ::Bool, "Enabled"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSnapshotPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the snapshot policy that was just updated.
    member snapshot_policy : AWS::FSx::SnapshotPolicy, "SnapshotPolicy"

    define_shape_methods
  end

  class UpdateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # The name of the snapshot to update.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the snapshot that you want to update, in the format
    # `fsvolsnap-0123456789abcdef0`.
    member snapshot_id : ::String, "SnapshotId", required: true

    # The configuration of the ONTAP snapshot that you are updating.
    member ontap_configuration : AWS::FSx::UpdateOntapSnapshotConfiguration, "OntapConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned after a successful `UpdateSnapshot` operation, describing the
    # snapshot that you updated.
    member snapshot : AWS::FSx::Snapshot, "Snapshot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateStorageVirtualMachinePeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SVM peer that you want to update.
    member storage_virtual_machine_peer_id : ::String, "StorageVirtualMachinePeerId", required: true

    # Specifies the applications that the SVM peer relationship authorizes.
    # The applications that you specify replace the existing applications.
    member applications : ::Array((AWS::FSx::StorageVirtualMachinePeerApplication | ::String)), "Applications", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::StorageVirtualMachinePeerApplication)

    # Specifies the name that the local cluster uses to identify the peer
    # SVM.
    member peer_svm_alias : ::String, "PeerSvmAlias"

    # Specifies the state to set for the SVM peer relationship:
    #
    # - `PEERED` – Accepts a pending peering request, or resumes a
    #   suspended SVM peer relationship.
    # - `SUSPENDED` – Suspends the SVM peer relationship.
    # - `REJECTED` – Rejects a pending peering request.
    member state : (AWS::FSx::StorageVirtualMachinePeerUpdateState | ::String), "State", converter: AWS::FSx::Converters::StorageVirtualMachinePeerUpdateState

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateStorageVirtualMachinePeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the SVM peer that was just updated.
    member storage_virtual_machine_peer : AWS::FSx::StorageVirtualMachinePeer, "StorageVirtualMachinePeer"

    define_shape_methods
  end

  class UpdateStorageVirtualMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies updates to an SVM's Microsoft Active Directory (AD)
    # configuration.
    member active_directory_configuration : AWS::FSx::UpdateSvmActiveDirectoryConfiguration, "ActiveDirectoryConfiguration"

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the SVM that you want to update, in the format
    # `svm-0123456789abcdef0`.
    member storage_virtual_machine_id : ::String, "StorageVirtualMachineId", required: true

    # Specifies a new SvmAdminPassword.
    member svm_admin_password : ::String, "SvmAdminPassword"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " active_directory_configuration="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", storage_virtual_machine_id="
      @storage_virtual_machine_id.inspect(io)
      io << ", svm_admin_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateStorageVirtualMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member storage_virtual_machine : AWS::FSx::StorageVirtualMachine, "StorageVirtualMachine"

    define_shape_methods
  end

  # Specifies updates to an FSx for ONTAP storage virtual machine's (SVM)
  # Microsoft Active Directory (AD) configuration. Note that account
  # credentials are not returned in the response payload.
  class UpdateSvmActiveDirectoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryConfigurationUpdates, "SelfManagedActiveDirectoryConfiguration"

    # Specifies an updated NetBIOS name of the AD computer object
    # `NetBiosName` to which an SVM is joined.
    member net_bios_name : ::String, "NetBiosName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " self_managed_active_directory_configuration="
      io << "[REDACTED]"
      io << ", net_bios_name="
      @net_bios_name.inspect(io)
      io << ">"
    end
  end

  class UpdateVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The ID of the volume that you want to update, in the format
    # `fsvol-0123456789abcdef0`.
    member volume_id : ::String, "VolumeId", required: true

    # The configuration of the ONTAP volume that you are updating.
    member ontap_configuration : AWS::FSx::UpdateOntapVolumeConfiguration, "OntapConfiguration"

    # The name of the OpenZFS volume. OpenZFS root volumes are automatically
    # named `FSX`. Child volume names must be unique among their parent
    # volume's children. The name of the volume is part of the mount string
    # for the OpenZFS volume.
    member name : ::String, "Name"

    # The configuration of the OpenZFS volume that you are updating.
    member open_zfs_configuration : AWS::FSx::UpdateOpenZFSVolumeConfiguration, "OpenZFSConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the volume just updated. Returned after a successful
    # `UpdateVolume` API operation.
    member volume : AWS::FSx::Volume, "Volume"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes an Amazon FSx volume.
  class Volume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    member file_system_id : ::String, "FileSystemId"

    # The lifecycle status of the volume.
    #
    # - `AVAILABLE` - The volume is fully available for use.
    # - `CREATED` - The volume has been created.
    # - `CREATING` - Amazon FSx is creating the new volume.
    # - `DELETING` - Amazon FSx is deleting an existing volume.
    # - `FAILED` - Amazon FSx was unable to create the volume.
    # - `MISCONFIGURED` - The volume is in a failed but recoverable state.
    # - `PENDING` - Amazon FSx hasn't started creating the volume.
    member lifecycle : (AWS::FSx::VolumeLifecycle | ::String), "Lifecycle", converter: AWS::FSx::Converters::VolumeLifecycle

    # The name of the volume.
    member name : ::String, "Name"

    member ontap_configuration : AWS::FSx::OntapVolumeConfiguration, "OntapConfiguration"

    member resource_arn : ::String, "ResourceARN"

    member tags : ::Array(AWS::FSx::Tag), "Tags"

    # The system-generated, unique ID of the volume.
    member volume_id : ::String, "VolumeId"

    # The type of the volume.
    member volume_type : (AWS::FSx::VolumeType | ::String), "VolumeType", converter: AWS::FSx::Converters::VolumeType

    # The reason why the volume lifecycle status changed.
    member lifecycle_transition_reason : AWS::FSx::LifecycleTransitionReason, "LifecycleTransitionReason"

    # A list of administrative actions for the volume that are in process or
    # waiting to be processed. Administrative actions describe changes to
    # the volume that you have initiated using the `UpdateVolume` action.
    member administrative_actions : ::Array(AWS::FSx::AdministrativeAction), "AdministrativeActions"

    # The configuration of an Amazon FSx for OpenZFS volume.
    member open_zfs_configuration : AWS::FSx::OpenZFSVolumeConfiguration, "OpenZFSConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", file_system_id="
      @file_system_id.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ontap_configuration="
      @ontap_configuration.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", volume_id="
      @volume_id.inspect(io)
      io << ", volume_type="
      @volume_type.inspect(io)
      io << ", lifecycle_transition_reason="
      @lifecycle_transition_reason.inspect(io)
      io << ", administrative_actions="
      io << "[REDACTED]"
      io << ", open_zfs_configuration="
      @open_zfs_configuration.inspect(io)
      io << ">"
    end
  end

  # A filter used to restrict the results of describe calls for Amazon FSx
  # for NetApp ONTAP or Amazon FSx for OpenZFS volumes. You can use multiple
  # filters to return results that meet all applied filter requirements.
  class VolumeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for this filter.
    member name : (AWS::FSx::VolumeFilterName | ::String), "Name", converter: AWS::FSx::Converters::VolumeFilterName

    # The values of the filter. These are all the values for any of the
    # applied filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::VolumeFilterName, VolumeFilterName,
    {FileSystemId, "file-system-id", ""},
    {StorageVirtualMachineId, "storage-virtual-machine-id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::VolumeLifecycle, VolumeLifecycle,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Misconfigured, "MISCONFIGURED", ""},
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
  )

  struct VolumeNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No Amazon FSx volumes were found based upon the supplied parameters.
  class VolumeNotFound < ServiceError
    json_error VolumeNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::VolumeStyle, VolumeStyle,
    {Flexvol, "FLEXVOL", ""},
    {Flexgroup, "FLEXGROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::VolumeType, VolumeType,
    {Ontap, "ONTAP", ""},
    {Openzfs, "OPENZFS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FSx::WindowsAccessAuditLogLevel, WindowsAccessAuditLogLevel,
    {Disabled, "DISABLED", ""},
    {SuccessOnly, "SUCCESS_ONLY", ""},
    {FailureOnly, "FAILURE_ONLY", ""},
    {SuccessAndFailure, "SUCCESS_AND_FAILURE", ""},
  )

  # The configuration that Amazon FSx for Windows File Server uses to audit
  # and log user accesses of files, folders, and file shares on the Amazon
  # FSx for Windows File Server file system. For more information, see [File
  # access
  # auditing](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/file-access-auditing.html).
  class WindowsAuditLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets which attempt type is logged by Amazon FSx for file and folder
    # accesses.
    #
    # - `SUCCESS_ONLY` - only successful attempts to access files or folders
    #   are logged.
    # - `FAILURE_ONLY` - only failed attempts to access files or folders are
    #   logged.
    # - `SUCCESS_AND_FAILURE` - both successful attempts and failed attempts
    #   to access files or folders are logged.
    # - `DISABLED` - access auditing of files and folders is turned off.
    member file_access_audit_log_level : (AWS::FSx::WindowsAccessAuditLogLevel | ::String), "FileAccessAuditLogLevel", converter: AWS::FSx::Converters::WindowsAccessAuditLogLevel, required: true

    # **Required.**
    # Sets which attempt type is logged by Amazon FSx for file share
    # accesses.
    #
    # - `SUCCESS_ONLY` - only successful attempts to access file shares are
    #   logged.
    # - `FAILURE_ONLY` - only failed attempts to access file shares are
    #   logged.
    # - `SUCCESS_AND_FAILURE` - both successful attempts and failed attempts
    #   to access file shares are logged.
    # - `DISABLED` - access auditing of file shares is turned off.
    member file_share_access_audit_log_level : (AWS::FSx::WindowsAccessAuditLogLevel | ::String), "FileShareAccessAuditLogLevel", converter: AWS::FSx::Converters::WindowsAccessAuditLogLevel, required: true

    # The Amazon Resource Name (ARN) for the destination of the audit logs.
    # The destination can be any Amazon CloudWatch Logs log group ARN or
    # Amazon Kinesis Data Firehose delivery stream ARN.
    #
    # The name of the Amazon CloudWatch Logs log group must begin with the
    # `/aws/fsx` prefix. The name of the Amazon Kinesis Data Firehose
    # delivery stream must begin with the `aws-fsx` prefix.
    #
    # The destination ARN (either CloudWatch Logs log group or Kinesis Data
    # Firehose delivery stream) must be in the same Amazon Web Services
    # partition, Amazon Web Services Region, and Amazon Web Services account
    # as your Amazon FSx file system.
    member audit_log_destination : ::String, "AuditLogDestination"

    define_shape_methods
  end

  # The Windows file access auditing configuration used when creating or
  # updating an Amazon FSx for Windows File Server file system.
  class WindowsAuditLogCreateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets which attempt type is logged by Amazon FSx for file and folder
    # accesses.
    #
    # - `SUCCESS_ONLY` - only successful attempts to access files or folders
    #   are logged.
    # - `FAILURE_ONLY` - only failed attempts to access files or folders are
    #   logged.
    # - `SUCCESS_AND_FAILURE` - both successful attempts and failed attempts
    #   to access files or folders are logged.
    # - `DISABLED` - access auditing of files and folders is turned off.
    member file_access_audit_log_level : (AWS::FSx::WindowsAccessAuditLogLevel | ::String), "FileAccessAuditLogLevel", converter: AWS::FSx::Converters::WindowsAccessAuditLogLevel, required: true

    # **Required.**
    # Sets which attempt type is logged by Amazon FSx for file share
    # accesses.
    #
    # - `SUCCESS_ONLY` - only successful attempts to access file shares are
    #   logged.
    # - `FAILURE_ONLY` - only failed attempts to access file shares are
    #   logged.
    # - `SUCCESS_AND_FAILURE` - both successful attempts and failed attempts
    #   to access file shares are logged.
    # - `DISABLED` - access auditing of file shares is turned off.
    member file_share_access_audit_log_level : (AWS::FSx::WindowsAccessAuditLogLevel | ::String), "FileShareAccessAuditLogLevel", converter: AWS::FSx::Converters::WindowsAccessAuditLogLevel, required: true

    # The Amazon Resource Name (ARN) that specifies the destination of the
    # audit logs.
    #
    # The destination can be any Amazon CloudWatch Logs log group ARN or
    # Amazon Kinesis Data Firehose delivery stream ARN, with the following
    # requirements:
    #
    # - The destination ARN that you provide (either CloudWatch Logs log
    #   group or Kinesis Data Firehose delivery stream) must be in the same
    #   Amazon Web Services partition, Amazon Web Services Region, and
    #   Amazon Web Services account as your Amazon FSx file system.
    # - The name of the Amazon CloudWatch Logs log group must begin with the
    #   `/aws/fsx` prefix. The name of the Amazon Kinesis Data Firehose
    #   delivery stream must begin with the `aws-fsx` prefix.
    # - If you do not provide a destination in `AuditLogDestination`, Amazon
    #   FSx will create and use a log stream in the CloudWatch Logs
    #   `/aws/fsx/windows` log group.
    # - If `AuditLogDestination` is provided and the resource does not
    #   exist, the request will fail with a `BadRequest` error.
    # - If `FileAccessAuditLogLevel` and `FileShareAccessAuditLogLevel` are
    #   both set to `DISABLED`, you cannot specify a destination in
    #   `AuditLogDestination`.
    member audit_log_destination : ::String, "AuditLogDestination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FSx::WindowsDeploymentType, WindowsDeploymentType,
    {MultiAz1, "MULTI_AZ_1", ""},
    {SingleAz1, "SINGLE_AZ_1", ""},
    {SingleAz2, "SINGLE_AZ_2", ""},
  )

  # The configuration for this Microsoft Windows file system.
  class WindowsFileSystemConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for an existing Amazon Web Services Managed Microsoft Active
    # Directory instance that the file system is joined to.
    member active_directory_id : ::String, "ActiveDirectoryId"

    member self_managed_active_directory_configuration : AWS::FSx::SelfManagedActiveDirectoryAttributes, "SelfManagedActiveDirectoryConfiguration"

    # Specifies the file system deployment type, valid values are the
    # following:
    #
    # - `MULTI_AZ_1` - Specifies a high availability file system that is
    #   configured for Multi-AZ redundancy to tolerate temporary
    #   Availability Zone (AZ) unavailability, and supports SSD and HDD
    #   storage.
    # - `SINGLE_AZ_1` - (Default) Specifies a file system that is configured
    #   for single AZ redundancy, only supports SSD storage.
    # - `SINGLE_AZ_2` - Latest generation Single AZ file system. Specifies a
    #   file system that is configured for single AZ redundancy and supports
    #   SSD and HDD storage.
    #
    # For more information, see [Single-AZ and Multi-AZ File
    # Systems](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html).
    member deployment_type : (AWS::FSx::WindowsDeploymentType | ::String), "DeploymentType", converter: AWS::FSx::Converters::WindowsDeploymentType

    # For `MULTI_AZ_1` deployment types, use this endpoint when performing
    # administrative tasks on the file system using Amazon FSx Remote
    # PowerShell.
    #
    # For `SINGLE_AZ_1` and `SINGLE_AZ_2` deployment types, this is the DNS
    # name of the file system.
    #
    # This endpoint is temporarily unavailable when the file system is
    # undergoing maintenance.
    member remote_administration_endpoint : ::String, "RemoteAdministrationEndpoint"

    # For `MULTI_AZ_1` deployment types, it specifies the ID of the subnet
    # where the preferred file server is located. Must be one of the two
    # subnet IDs specified in `SubnetIds` property. Amazon FSx serves
    # traffic from this subnet except in the event of a failover to the
    # secondary file server.
    #
    # For `SINGLE_AZ_1` and `SINGLE_AZ_2` deployment types, this value is
    # the same as that for `SubnetIDs`. For more information, see
    # [Availability and durability: Single-AZ and Multi-AZ file
    # systems](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html#single-multi-az-resources).
    member preferred_subnet_id : ::String, "PreferredSubnetId"

    # For `MULTI_AZ_1` deployment types, the IPv4 address of the primary, or
    # preferred, file server.
    #
    # Use this IP address when mounting the file system on Linux SMB clients
    # or Windows SMB clients that are not joined to a Microsoft Active
    # Directory. Applicable for all Windows file system deployment types.
    # This IPv4 address is temporarily unavailable when the file system is
    # undergoing maintenance. For Linux and Windows SMB clients that are
    # joined to an Active Directory, use the file system's DNSName instead.
    # For more information on mapping and mounting file shares, see
    # [Accessing data using file
    # shares](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-file-shares.html).
    member preferred_file_server_ip : ::String, "PreferredFileServerIp"

    # The throughput of the Amazon FSx file system, measured in megabytes
    # per second.
    member throughput_capacity : ::Int32, "ThroughputCapacity"

    # The list of maintenance operations in progress for this file system.
    member maintenance_operations_in_progress : ::Array((AWS::FSx::FileSystemMaintenanceOperation | ::String)), "MaintenanceOperationsInProgress", converter: ::JSON::ArrayConverter(AWS::FSx::Converters::FileSystemMaintenanceOperation)

    # The preferred start time to perform weekly maintenance, formatted
    # d:HH:MM in the UTC time zone. d is the weekday number, from 1 through
    # 7, beginning with Monday and ending with Sunday.
    member weekly_maintenance_start_time : ::String, "WeeklyMaintenanceStartTime"

    # The preferred time to take daily automatic backups, in the UTC time
    # zone.
    member daily_automatic_backup_start_time : ::String, "DailyAutomaticBackupStartTime"

    # The number of days to retain automatic backups. Setting this to 0
    # disables automatic backups. You can retain automatic backups for a
    # maximum of 90 days.
    member automatic_backup_retention_days : ::Int32, "AutomaticBackupRetentionDays"

    # A boolean flag indicating whether tags on the file system should be
    # copied to backups. This value defaults to false. If it's set to true,
    # all tags on the file system are copied to all automatic backups and
    # any user-initiated backups where the user doesn't specify any tags. If
    # this value is true, and you specify one or more tags, only the
    # specified tags are copied to backups. If you specify one or more tags
    # when creating a user-initiated backup, no tags are copied from the
    # file system, regardless of this value.
    member copy_tags_to_backups : ::Bool, "CopyTagsToBackups"

    member aliases : ::Array(AWS::FSx::Alias), "Aliases"

    # The configuration that Amazon FSx for Windows File Server uses to
    # audit and log user accesses of files, folders, and file shares on the
    # Amazon FSx for Windows File Server file system.
    member audit_log_configuration : AWS::FSx::WindowsAuditLogConfiguration, "AuditLogConfiguration"

    # The SSD IOPS (input/output operations per second) configuration for an
    # Amazon FSx for Windows file system. By default, Amazon FSx
    # automatically provisions 3 IOPS per GiB of storage capacity. You can
    # provision additional IOPS per GiB of storage, up to the maximum limit
    # associated with your chosen throughput capacity.
    member disk_iops_configuration : AWS::FSx::DiskIopsConfiguration, "DiskIopsConfiguration"

    # For MULTI_AZ_1 deployment types, the IPv6 address of the primary, or
    # preferred, file server. Use this IP address when mounting the file
    # system on Linux SMB clients or Windows SMB clients that are not joined
    # to a Microsoft Active Directory. Applicable for all Windows file
    # system deployment types. This IPv6 address is temporarily unavailable
    # when the file system is undergoing maintenance. For Linux and Windows
    # SMB clients that are joined to an Active Directory, use the file
    # system's DNSName instead.
    member preferred_file_server_ipv6 : ::String, "PreferredFileServerIpv6"

    # The File Server Resource Manager (FSRM) configuration that Amazon FSx
    # for Windows File Server uses for the file system. FSRM is disabled by
    # default.
    member fsrm_configuration : AWS::FSx::WindowsFsrmConfiguration, "FsrmConfiguration"

    define_shape_methods
  end

  # The File Server Resource Manager (FSRM) configuration that Amazon FSx
  # for Windows File Server uses for the file system. When FSRM is enabled,
  # you can manage and monitor storage quotas, file screening, storage
  # reports, and file classification.
  class WindowsFsrmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether FSRM is enabled or disabled on the file system. When
    # `TRUE`, the FSRM service is enabled and monitor file operations
    # according to configured policies. When `FALSE` or omitted, FSRM is
    # disabled. The default value is `FALSE`.
    member fsrm_service_enabled : ::Bool, "FsrmServiceEnabled", required: true

    # The Amazon Resource Name (ARN) for the destination of the FSRM event
    # logs. The destination can be any Amazon CloudWatch Logs log group ARN
    # or Amazon Kinesis Data Firehose delivery stream ARN.
    #
    # The name of the Amazon CloudWatch Logs log group must begin with the
    # `/aws/fsx` prefix. The name of the Amazon Kinesis Data Firehose
    # delivery stream must begin with the `aws-fsx` prefix.
    #
    # The destination ARN (either CloudWatch Logs log group or Kinesis Data
    # Firehose delivery stream) must be in the same Amazon Web Services
    # partition, Amazon Web Services Region, and Amazon Web Services account
    # as your Amazon FSx file system.
    member event_log_destination : ::String, "EventLogDestination"

    define_shape_methods
  end
end
