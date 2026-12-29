require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EFS
  struct AccessPointAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    # **Required.**
    member access_point_id : ::String, "AccessPointId"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the access point that you are trying to create already
  # exists, with the creation token you provided in the request.
  class AccessPointAlreadyExists < ServiceError
    json_error AccessPointAlreadyExistsPayload, message: message, message_key: "Message"
  end

  # Provides a description of an EFS file system access point.
  class AccessPointDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The opaque string specified in the request to ensure idempotent
    # creation.
    member client_token : ::String, "ClientToken"

    # The name of the access point. This is the value of the `Name` tag.
    member name : ::String, "Name"

    # The tags associated with the access point, presented as an array of
    # Tag objects.
    member tags : ::Array(AWS::EFS::Tag), "Tags"

    # The ID of the access point, assigned by Amazon EFS.
    member access_point_id : ::String, "AccessPointId"

    # The unique Amazon Resource Name (ARN) associated with the access
    # point.
    member access_point_arn : ::String, "AccessPointArn"

    # The ID of the EFS file system that the access point applies to.
    member file_system_id : ::String, "FileSystemId"

    # The full POSIX identity, including the user ID, group ID, and
    # secondary group IDs on the access point that is used for all file
    # operations by NFS clients using the access point.
    member posix_user : AWS::EFS::PosixUser, "PosixUser"

    # The directory on the EFS file system that the access point exposes as
    # the root directory to NFS clients using the access point.
    member root_directory : AWS::EFS::RootDirectory, "RootDirectory"

    # Identifies the Amazon Web Services account that owns the access point
    # resource.
    member owner_id : ::String, "OwnerId"

    # Identifies the lifecycle phase of the access point.
    member life_cycle_state : (AWS::EFS::LifeCycleState | ::String), "LifeCycleState", converter: AWS::EFS::Converters::LifeCycleState

    define_shape_methods
  end

  struct AccessPointLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the Amazon Web Services account has already created the
  # maximum number of access points allowed per file system. For more
  # informaton, see
  # [https://docs.aws.amazon.com/efs/latest/ug/limits.html#limits-efs-resources-per-account-per-region](https://docs.aws.amazon.com/efs/latest/ug/limits.html#limits-efs-resources-per-account-per-region).
  class AccessPointLimitExceeded < ServiceError
    json_error AccessPointLimitExceededPayload, message: message, message_key: "Message"
  end

  struct AccessPointNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the specified `AccessPointId` value doesn't exist in the
  # requester's Amazon Web Services account.
  class AccessPointNotFound < ServiceError
    json_error AccessPointNotFoundPayload, message: message, message_key: "Message"
  end

  struct AvailabilityZonesMismatchPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the Availability Zone that was specified for the mount
  # target is different from the file system's Availability Zone. For more
  # information, see [Regional and One Zone storage
  # redundancy](https://docs.aws.amazon.com/efs/latest/ug/accessing-fs).
  class AvailabilityZonesMismatch < ServiceError
    json_error AvailabilityZonesMismatchPayload, message: message, message_key: "Message"
  end

  # The backup policy for the file system used to create automatic daily
  # backups. If status has a value of `ENABLED`, the file system is being
  # automatically backed up. For more information, see [Automatic
  # backups](https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#automatic-backups).
  class BackupPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes the status of the file system's backup policy.
    #
    # - **`ENABLED`** – EFS is automatically backing up the file system.
    # - **`ENABLING`** – EFS is turning on automatic backups for the file
    #   system.
    # - **`DISABLED`** – Automatic back ups are turned off for the file
    #   system.
    # - **`DISABLING`** – EFS is turning off automatic backups for the
    #   file system.
    member status : (AWS::EFS::Status | ::String), "Status", converter: AWS::EFS::Converters::Status, required: true

    define_shape_methods
  end

  class BackupPolicyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the file system's backup policy, indicating whether
    # automatic backups are turned on or off.
    member backup_policy : AWS::EFS::BackupPolicy, "BackupPolicy"

    define_shape_methods
  end

  struct BadRequestPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the request is malformed or contains an error such as an
  # invalid parameter value or a missing required parameter.
  class BadRequest < ServiceError
    json_error BadRequestPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the source file system in a replication is encrypted but the
  # destination file system is unencrypted.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string of up to 64 ASCII characters that Amazon EFS uses to ensure
    # idempotent creation.
    member client_token : ::String, "ClientToken", required: true

    # Creates tags associated with the access point. Each tag is a key-value
    # pair, each key must be unique. For more information, see [Tagging
    # Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference Guide*.
    member tags : ::Array(AWS::EFS::Tag), "Tags"

    # **Required.**
    # The ID of the EFS file system that the access point provides access
    # to.
    member file_system_id : ::String, "FileSystemId", required: true

    # The operating system user and group applied to all file system
    # requests made using the access point.
    member posix_user : AWS::EFS::PosixUser, "PosixUser"

    # Specifies the directory on the EFS file system that the access point
    # exposes as the root directory of your file system to NFS clients using
    # the access point. The clients using the access point can only access
    # the root directory and below. If the `RootDirectory` > `Path`
    # specified does not exist, Amazon EFS creates it and applies the
    # `CreationInfo` settings when a client connects to an access point.
    # When specifying a `RootDirectory`, you must provide the `Path`, and
    # the `CreationInfo`.
    #
    # Amazon EFS creates a root directory only if you have provided the
    # CreationInfo: OwnUid, OwnGID, and permissions for the directory. If
    # you do not provide this information, Amazon EFS does not create the
    # root directory. If the root directory does not exist, attempts to
    # mount using the access point will fail.
    member root_directory : AWS::EFS::RootDirectory, "RootDirectory"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string of up to 64 ASCII characters. Amazon EFS uses this to ensure
    # idempotent creation.
    member creation_token : ::String, "CreationToken", required: true

    # The performance mode of the file system. We recommend `generalPurpose`
    # performance mode for all file systems. File systems using the `maxIO`
    # performance mode can scale to higher levels of aggregate throughput
    # and operations per second with a tradeoff of slightly higher latencies
    # for most file operations. The performance mode can't be changed after
    # the file system has been created. The `maxIO` mode is not supported on
    # One Zone file systems.
    #
    # **Important:**
    #
    # Due to the higher per-operation latencies with Max I/O, we recommend
    # using General Purpose performance mode for all file systems.
    #
    # Default is `generalPurpose`.
    member performance_mode : (AWS::EFS::PerformanceMode | ::String), "PerformanceMode", converter: AWS::EFS::Converters::PerformanceMode

    # Specifies whether the file system is encrypted. Starting in December
    # 2026, Amazon EFS encrypts all new file systems. The file system is
    # encrypted even if you set this value to `false`. When creating a file
    # system, you can specify an existing Key Management Service key (KMS
    # key). If you don't specify a KMS key, then the default KMS key for
    # Amazon EFS, `/aws/elasticfilesystem`, protects the file system.
    member encrypted : ::Bool, "Encrypted"

    # The ID of the KMS key that you want to use to protect the encrypted
    # file system. This parameter is required only if you want to use a
    # non-default KMS key. If this parameter is not specified, the default
    # KMS key for Amazon EFS is used. You can specify a KMS key ID using the
    # following formats:
    #
    # - Key ID - A unique identifier of the key, for example
    #   `1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - ARN - An Amazon Resource Name (ARN) for the key, for example
    #   `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Key alias - A previously created display name for a key, for example
    #   `alias/projectKey1`.
    # - Key alias ARN - An ARN for a key alias, for example
    #   `arn:aws:kms:us-west-2:444455556666:alias/projectKey1`.
    #
    # **Important:**
    #
    # EFS accepts only symmetric KMS keys. You cannot use asymmetric KMS
    # keys with Amazon EFS file systems.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies the throughput mode for the file system. The mode can be
    # `bursting`, `provisioned`, or `elastic`. If you set `ThroughputMode`
    # to `provisioned`, you must also set a value for
    # `ProvisionedThroughputInMibps`. After you create the file system, you
    # can decrease your file system's Provisioned throughput or change
    # between the throughput modes, with certain time restrictions. For more
    # information, see [Specifying throughput with provisioned
    # mode](https://docs.aws.amazon.com/efs/latest/ug/performance.html#provisioned-throughput)
    # in the *Amazon EFS User Guide*.
    #
    # Default is `bursting`.
    member throughput_mode : (AWS::EFS::ThroughputMode | ::String), "ThroughputMode", converter: AWS::EFS::Converters::ThroughputMode

    # The throughput, measured in mebibytes per second (MiBps), that you
    # want to provision for a file system that you're creating. Required if
    # `ThroughputMode` is set to `provisioned`. Valid values are 1-3414
    # MiBps, with the upper limit depending on Region. To increase this
    # limit, contact Amazon Web Services Support. For more information, see
    # [Amazon EFS quotas that you can
    # increase](https://docs.aws.amazon.com/efs/latest/ug/limits.html#soft-limits)
    # in the *Amazon EFS User Guide*.
    member provisioned_throughput_in_mibps : ::Float64, "ProvisionedThroughputInMibps", converter: AWS::JSON::Float64Converter

    # For One Zone file systems, specify the Amazon Web Services
    # Availability Zone in which to create the file system. Use the format
    # `us-east-1a` to specify the Availability Zone. For more information
    # about One Zone file systems, see [EFS file system
    # types](https://docs.aws.amazon.com/efs/latest/ug/availability-durability.html#file-system-type)
    # in the *Amazon EFS User Guide*.
    #
    # **Note:**
    #
    # One Zone file systems are not available in all Availability Zones in
    # Amazon Web Services Regions where Amazon EFS is available.
    member availability_zone_name : ::String, "AvailabilityZoneName"

    # Specifies whether automatic backups are enabled on the file system
    # that you are creating. Set the value to `true` to enable automatic
    # backups. If you are creating a One Zone file system, automatic backups
    # are enabled by default. For more information, see [Automatic
    # backups](https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#automatic-backups)
    # in the *Amazon EFS User Guide*.
    #
    # Default is `false`. However, if you specify an `AvailabilityZoneName`,
    # the default is `true`.
    #
    # **Note:**
    #
    # Backup is not available in all Amazon Web Services Regions where
    # Amazon EFS is available.
    member backup : ::Bool, "Backup"

    # Use to create one or more tags associated with the file system. Each
    # tag is a user-defined key-value pair. Name your file system on
    # creation by including a `"Key":"Name","Value":"{value}"` key-value
    # pair. Each key must be unique. For more information, see [Tagging
    # Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference Guide*.
    member tags : ::Array(AWS::EFS::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creation_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The parameters for creating a mount session for an Amazon EFS file
  # system.
  class CreateMountSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system for which to create the mount session.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # The ID of the Availability Zone (for example, `use1-az1`) in which you
    # prefer the returned endpoints to be located. The Availability Zone
    # must be in the same Amazon Web Services Region as the file system.
    # This preference is best effort: if Amazon EFS can't provide an
    # endpoint in the preferred Availability Zone, it returns endpoints in
    # another Availability Zone instead of failing the request. If you don't
    # specify a value, Amazon EFS returns endpoints without an Availability
    # Zone preference.
    member preferred_availability_zone_id : ::String, "PreferredAvailabilityZoneId"

    # Indicates whether the client connects to the file system from within
    # the Amazon Web Services Cloud (`AWS_NETWORK`). External network
    # (`EXTERNAL_NETWORK`) connections are not supported.
    member network_origin : (AWS::EFS::NetworkOrigin | ::String), "NetworkOrigin", converter: AWS::EFS::Converters::NetworkOrigin

    define_shape_methods
  end

  # The endpoints that you can use to mount the file system, and the file
  # system and Availability Zone that they apply to.
  class CreateMountSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the file system that the mount session applies to.
    member file_system_id : ::String, "FileSystemId"

    # The ID of the preferred Availability Zone that was specified in the
    # request, if any. The Availability Zone of an individual endpoint can
    # differ from this value.
    member preferred_availability_zone_id : ::String, "PreferredAvailabilityZoneId"

    # The endpoints that you can use to mount the file system. Each endpoint
    # includes an IP address, a port, and a mount token.
    member endpoints : ::Array(AWS::EFS::MountSessionEndpoint), "Endpoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system_id="
      @file_system_id.inspect(io)
      io << ", preferred_availability_zone_id="
      @preferred_availability_zone_id.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMountTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system for which to create the mount target.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The ID of the subnet to add the mount target in. For One Zone file
    # systems, use the subnet that is associated with the file system's
    # Availability Zone. The subnet type must be the same type as the
    # `IpAddressType`.
    member subnet_id : ::String, "SubnetId", required: true

    # If the `IpAddressType` for the mount target is IPv4 ( `IPV4_ONLY` or
    # `DUAL_STACK`), then specify the IPv4 address to use. If you do not
    # specify an `IpAddress`, then Amazon EFS selects an unused IP address
    # from the subnet specified for `SubnetId`.
    member ip_address : ::String, "IpAddress"

    # If the `IPAddressType` for the mount target is IPv6 (`IPV6_ONLY` or
    # `DUAL_STACK`), then specify the IPv6 address to use. If you do not
    # specify an `Ipv6Address`, then Amazon EFS selects an unused IP address
    # from the subnet specified for `SubnetId`.
    member ipv6_address : ::String, "Ipv6Address"

    # The IP address type for the mount target. The possible values are
    # `IPV4_ONLY` (only IPv4 addresses), `IPV6_ONLY` (only IPv6 addresses),
    # and `DUAL_STACK` (dual-stack, both IPv4 and IPv6 addresses). If you
    # don’t specify an `IpAddressType`, then `IPV4_ONLY` is used.
    #
    # **Note:**
    #
    # The `IPAddressType` must match the IP type of the subnet.
    # Additionally, the `IPAddressType` parameter overrides the value set as
    # the default IP address for the subnet in the VPC. For example, if the
    # `IPAddressType` is `IPV4_ONLY` and `AssignIpv6AddressOnCreation` is
    # `true`, then IPv4 is used for the mount target. For more information,
    # see [Modify the IP addressing attributes of your
    # subnet](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-public-ip.html).
    member ip_address_type : (AWS::EFS::IpAddressType | ::String), "IpAddressType", converter: AWS::EFS::Converters::IpAddressType

    # VPC security group IDs, of the form `sg-xxxxxxxx`. These must be for
    # the same VPC as the subnet specified. The maximum number of security
    # groups depends on account quota. For more information, see [Amazon VPC
    # Quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html)
    # in the *Amazon VPC User Guide* (see the **Security Groups** table). If
    # you don't specify a security group, then Amazon EFS uses the default
    # security group for the subnet's VPC.
    member security_groups : ::Array(::String), "SecurityGroups"

    define_shape_methods
  end

  class CreateReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the Amazon EFS file system that you want to replicate. This
    # file system cannot already be a source or destination file system in
    # another replication configuration.
    member source_file_system_id : ::String, "SourceFileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceFileSystemId"}

    # **Required.**
    # An array of destination configuration objects. Only one destination
    # configuration object is supported.
    member destinations : ::Array(AWS::EFS::DestinationToCreate), "Destinations", required: true

    define_shape_methods
  end

  class CreateTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system whose tags you want to modify (String). This
    # operation modifies the tags only, not the file system.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # **Required.**
    # An array of `Tag` objects to add. Each `Tag` object is a key-value
    # pair.
    member tags : ::Array(AWS::EFS::Tag), "Tags", required: true

    define_shape_methods
  end

  # Required if the `RootDirectory` > `Path` specified does not exist.
  # Specifies the POSIX IDs and permissions to apply to the access point's
  # `RootDirectory` > `Path`. If the access point root directory does not
  # exist, EFS creates it with these settings when a client connects to the
  # access point. When specifying `CreationInfo`, you must include values
  # for all properties.
  #
  # Amazon EFS creates a root directory only if you have provided the
  # CreationInfo: OwnUid, OwnGID, and permissions for the directory. If you
  # do not provide this information, Amazon EFS does not create the root
  # directory. If the root directory does not exist, attempts to mount using
  # the access point will fail.
  #
  # **Important:**
  #
  # If you do not provide `CreationInfo` and the specified `RootDirectory`
  # does not exist, attempts to mount the file system using the access point
  # will fail.
  class CreationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the POSIX user ID to apply to the `RootDirectory`. Accepts
    # values from 0 to 2^32 (4294967295).
    member owner_uid : ::Int64, "OwnerUid", required: true

    # **Required.**
    # Specifies the POSIX group ID to apply to the `RootDirectory`. Accepts
    # values from 0 to 2^32 (4294967295).
    member owner_gid : ::Int64, "OwnerGid", required: true

    # **Required.**
    # Specifies the POSIX permissions to apply to the `RootDirectory`, in
    # the format of an octal number representing the file's mode bits.
    member permissions : ::String, "Permissions", required: true

    define_shape_methods
  end

  class DeleteAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the access point that you want to delete.
    member access_point_id : ::String, "AccessPointId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccessPointId"}

    define_shape_methods
  end

  class DeleteFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the EFS file system for which to delete the
    # `FileSystemPolicy`.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DeleteFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system you want to delete.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DeleteMountTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target to delete (String).
    member mount_target_id : ::String, "MountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "MountTargetId"}

    define_shape_methods
  end

  class DeleteReplicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source file system in the replication configuration.
    member source_file_system_id : ::String, "SourceFileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceFileSystemId"}

    # When replicating across Amazon Web Services accounts or across Amazon
    # Web Services Regions, Amazon EFS deletes the replication configuration
    # from both the source and destination account or Region
    # (`ALL_CONFIGURATIONS`) by default. If there's a configuration or
    # permissions issue that prevents Amazon EFS from deleting the
    # replication configuration from both sides, you can use the
    # `LOCAL_CONFIGURATION_ONLY` mode to delete the replication
    # configuration from only the local side (the account or Region from
    # which the delete is performed).
    #
    # **Note:**
    #
    # Only use the `LOCAL_CONFIGURATION_ONLY` mode in the case that Amazon
    # EFS is unable to delete the replication configuration in both the
    # source and destination account or Region. Deleting the local
    # configuration leaves the configuration in the other account or Region
    # unrecoverable.
    #
    # Additionally, do not use this mode for same-account, same-region
    # replication as doing so results in a BadRequest exception error.
    member deletion_mode : (AWS::EFS::DeletionMode | ::String), "DeletionMode", converter: AWS::EFS::Converters::DeletionMode, ignore_serialize: true, http: {location: :query, wire: "deletionMode"}

    define_shape_methods
  end

  class DeleteTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system whose tags you want to delete (String).
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # **Required.**
    # A list of tag keys to delete.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::DeletionMode, DeletionMode,
    {AllConfigurations, "ALL_CONFIGURATIONS", ""},
    {LocalConfigurationOnly, "LOCAL_CONFIGURATION_ONLY", ""},
  )

  struct DependencyTimeoutPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service timed out trying to fulfill the request, and the client
  # should try the call again.
  class DependencyTimeout < ServiceError
    json_error DependencyTimeoutPayload, message: message, message_key: "Message"
  end

  class DescribeAccessPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) When retrieving all access points for a file system, you
    # can optionally specify the `MaxItems` parameter to limit the number of
    # objects returned in a response. The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # `NextToken` is present if the response is paginated. You can use
    # `NextMarker` in the subsequent request to fetch the next page of
    # access point descriptions.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # (Optional) Specifies an EFS access point to describe in the response;
    # mutually exclusive with `FileSystemId`.
    member access_point_id : ::String, "AccessPointId", ignore_serialize: true, http: {location: :query, wire: "AccessPointId"}

    # (Optional) If you provide a `FileSystemId`, EFS returns all access
    # points for that file system; mutually exclusive with `AccessPointId`.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, http: {location: :query, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeAccessPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of access point descriptions.
    member access_points : ::Array(AWS::EFS::AccessPointDescription), "AccessPoints"

    # Present if there are more access points than returned in the response.
    # You can use the NextMarker in the subsequent request to fetch the
    # additional descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAccountPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) You can use `NextToken` in a subsequent request to fetch
    # the next page of Amazon Web Services account preferences if the
    # response payload was paginated.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # (Optional) When retrieving account preferences, you can optionally
    # specify the `MaxItems` parameter to limit the number of objects
    # returned in a response. The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class DescribeAccountPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the resource ID preference setting for the Amazon Web
    # Services account associated with the user making the request, in the
    # current Amazon Web Services Region.
    member resource_id_preference : AWS::EFS::ResourceIdPreference, "ResourceIdPreference"

    # Present if there are more records than returned in the response. You
    # can use the `NextToken` in the subsequent request to fetch the
    # additional descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeBackupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which EFS file system for which to retrieve the
    # `BackupPolicy`.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which EFS file system to retrieve the `FileSystemPolicy`
    # for.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeFileSystemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) Specifies the maximum number of file systems to return in
    # the response (integer). This number is automatically set to 100. The
    # response is paginated at 100 per page if you have more than 100 file
    # systems.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    # (Optional) Opaque pagination token returned from a previous
    # `DescribeFileSystems` operation (String). If present, specifies to
    # continue the list from where the returning call had left off.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # (Optional) Restricts the list to the file system with this creation
    # token (String). You specify a creation token when you create an Amazon
    # EFS file system.
    member creation_token : ::String, "CreationToken", ignore_serialize: true, http: {location: :query, wire: "CreationToken"}

    # (Optional) ID of the file system whose description you want to
    # retrieve (String).
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, http: {location: :query, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeFileSystemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Present if provided by caller in the request (String).
    member marker : ::String, "Marker"

    # An array of file system descriptions.
    member file_systems : ::Array(AWS::EFS::FileSystemDescription), "FileSystems"

    # Present if there are more file systems than returned in the response
    # (String). You can use the `NextMarker` in the subsequent request to
    # fetch the descriptions.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class DescribeLifecycleConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system whose `LifecycleConfiguration` object you
    # want to retrieve (String).
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeMountTargetSecurityGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target whose security groups you want to retrieve.
    member mount_target_id : ::String, "MountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "MountTargetId"}

    define_shape_methods
  end

  class DescribeMountTargetSecurityGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of security groups.
    member security_groups : ::Array(::String), "SecurityGroups", required: true

    define_shape_methods
  end

  class DescribeMountTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) Maximum number of mount targets to return in the response.
    # Currently, this number is automatically set to 10, and other values
    # are ignored. The response is paginated at 100 per page if you have
    # more than 100 mount targets.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    # (Optional) Opaque pagination token returned from a previous
    # `DescribeMountTargets` operation (String). If present, it specifies to
    # continue the list from where the previous returning call left off.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # (Optional) ID of the file system whose mount targets you want to list
    # (String). It must be included in your request if an `AccessPointId` or
    # `MountTargetId` is not included. Accepts either a file system ID or
    # ARN as input.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, http: {location: :query, wire: "FileSystemId"}

    # (Optional) ID of the mount target that you want to have described
    # (String). It must be included in your request if `FileSystemId` is not
    # included. Accepts either a mount target ID or ARN as input.
    member mount_target_id : ::String, "MountTargetId", ignore_serialize: true, http: {location: :query, wire: "MountTargetId"}

    # (Optional) The ID of the access point whose mount targets that you
    # want to list. It must be included in your request if a `FileSystemId`
    # or `MountTargetId` is not included in your request. Accepts either an
    # access point ID or ARN as input.
    member access_point_id : ::String, "AccessPointId", ignore_serialize: true, http: {location: :query, wire: "AccessPointId"}

    define_shape_methods
  end

  class DescribeMountTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request included the `Marker`, the response returns that value
    # in this field.
    member marker : ::String, "Marker"

    # Returns the file system's mount targets as an array of
    # `MountTargetDescription` objects.
    member mount_targets : ::Array(AWS::EFS::MountTargetDescription), "MountTargets"

    # If a value is present, there are more mount targets to return. In a
    # subsequent request, you can provide `Marker` in your request with this
    # value to retrieve the next set of mount targets.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class DescribeReplicationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can retrieve the replication configuration for a specific file
    # system by providing its file system ID. For cross-account,cross-region
    # replication, an account can only describe the replication
    # configuration for a file system in its own Region.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, http: {location: :query, wire: "FileSystemId"}

    # `NextToken` is present if the response is paginated. You can use
    # `NextToken` in a subsequent request to fetch the next page of output.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # (Optional) To limit the number of objects returned in a response, you
    # can specify the `MaxItems` parameter. The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class DescribeReplicationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of replication configurations that is returned.
    member replications : ::Array(AWS::EFS::ReplicationConfigurationDescription), "Replications"

    # You can use the `NextToken` from the previous response in a subsequent
    # request to fetch the additional descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) The maximum number of file system tags to return in the
    # response. Currently, this number is automatically set to 100, and
    # other values are ignored. The response is paginated at 100 per page if
    # you have more than 100 tags.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    # (Optional) An opaque pagination token returned from a previous
    # `DescribeTags` operation (String). If present, it specifies to
    # continue the list from where the previous call left off.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # **Required.**
    # The ID of the file system whose tag set you want to retrieve.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns tags associated with the file system as an array of `Tag`
    # objects.
    member tags : ::Array(AWS::EFS::Tag), "Tags", required: true

    # If the request included a `Marker`, the response returns that value in
    # this field.
    member marker : ::String, "Marker"

    # If a value is present, there are more tags to return. In a subsequent
    # request, you can provide the value of `NextMarker` as the value of the
    # `Marker` parameter in your next request to retrieve the next set of
    # tags.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  # Describes the destination file system in the replication configuration.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the status of the replication configuration. For more
    # information about replication status, see [Viewing replication
    # details](https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#restoring-backup-efsmonitoring-replication-status.html)
    # in the *Amazon EFS User Guide*.
    member status : (AWS::EFS::ReplicationStatus | ::String), "Status", converter: AWS::EFS::Converters::ReplicationStatus, required: true

    # **Required.**
    # The ID of the destination Amazon EFS file system.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The Amazon Web Services Region in which the destination file system is
    # located.
    member region : ::String, "Region", required: true

    # The time when the most recent sync was successfully completed on the
    # destination file system. Any changes to data on the source file system
    # that occurred before this time have been successfully replicated to
    # the destination file system. Any changes that occurred after this time
    # might not be fully replicated.
    member last_replicated_timestamp : ::Time, "LastReplicatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # ID of the Amazon Web Services account in which the destination file
    # system resides.
    member owner_id : ::String, "OwnerId"

    # Message that provides details about the `PAUSED` or `ERRROR` state of
    # the replication destination configuration. For more information about
    # replication status messages, see [Viewing replication
    # details](https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#restoring-backup-efsmonitoring-replication-status.html)
    # in the *Amazon EFS User Guide*.
    member status_message : ::String, "StatusMessage"

    # Amazon Resource Name (ARN) of the IAM role in the source account that
    # allows Amazon EFS to perform replication on its behalf. This is
    # optional for same-account replication and required for cross-account
    # replication.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Describes the new or existing destination file system for the
  # replication configuration.
  #
  # - If you want to replicate to a new file system, do not specify the File
  #   System ID for the destination file system. Amazon EFS creates a new,
  #   empty file system. For One Zone storage, specify the Availability Zone
  #   to create the file system in. To use an Key Management Service key
  #   other than the default KMS key, then specify it. For more information,
  #   see [Configuring replication to new Amazon EFS file
  #   system](https://docs.aws.amazon.com/efs/latest/ug/create-replication.html)
  #   in the *Amazon EFS User Guide*. After the file system is created, you
  #   cannot change the KMS key or the performance mode.
  # - If you want to replicate to an existing file system that's in the same
  #   account as the source file system, then you need to provide the ID or
  #   Amazon Resource Name (ARN) of the file system to which to replicate.
  #   The file system's replication overwrite protection must be disabled.
  #   For more information, see [Replicating to an existing file
  #   system](https://docs.aws.amazon.com/efs/latest/ug/efs-replication#replicate-existing-destination)
  #   in the *Amazon EFS User Guide*.
  # - If you are replicating the file system to a file system that's in a
  #   different account than the source file system (cross-account
  #   replication), you need to provide the ARN for the file system and the
  #   IAM role that allows Amazon EFS to perform replication on the
  #   destination account. The file system's replication overwrite
  #   protection must be disabled. For more information, see [Replicating
  #   across Amazon Web Services
  #   accounts](https://docs.aws.amazon.com/efs/latest/ug/cross-account-replication.html)
  #   in the *Amazon EFS User Guide*.
  class DestinationToCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To create a file system that uses Regional storage, specify the Amazon
    # Web Services Region in which to create the destination file system.
    # The Region must be enabled for the Amazon Web Services account that
    # owns the source file system. For more information, see [Managing
    # Amazon Web Services
    # Regions](https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-enable)
    # in the *Amazon Web Services General Reference Reference Guide*.
    member region : ::String, "Region"

    # To create a file system that uses One Zone storage, specify the name
    # of the Availability Zone in which to create the destination file
    # system.
    member availability_zone_name : ::String, "AvailabilityZoneName"

    # Specify the Key Management Service (KMS) key that you want to use to
    # encrypt the destination file system. If you do not specify a KMS key,
    # Amazon EFS uses your default KMS key for Amazon EFS,
    # `/aws/elasticfilesystem`. This ID can be in one of the following
    # formats:
    #
    # - Key ID - The unique identifier of the key, for example
    #   `1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - ARN - The ARN for the key, for example
    #   `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Key alias - A previously created display name for a key, for example
    #   `alias/projectKey1`.
    # - Key alias ARN - The ARN for a key alias, for example
    #   `arn:aws:kms:us-west-2:444455556666:alias/projectKey1`.
    member kms_key_id : ::String, "KmsKeyId"

    # The ID or ARN of the file system to use for the destination. For
    # cross-account replication, this must be an ARN. The file system's
    # replication overwrite replication must be disabled. If no ID or ARN is
    # specified, then a new file system is created.
    #
    # **Note:**
    #
    # When you initially configure replication to an existing file system,
    # Amazon EFS writes data to or removes existing data from the
    # destination file system to match data in the source file system. If
    # you don't want to change data in the destination file system, then you
    # should replicate to a new file system instead. For more information,
    # see
    # [https://docs.aws.amazon.com/efs/latest/ug/create-replication.html](https://docs.aws.amazon.com/efs/latest/ug/create-replication.html).
    member file_system_id : ::String, "FileSystemId"

    # Amazon Resource Name (ARN) of the IAM role in the source account that
    # allows Amazon EFS to perform replication on its behalf. This is
    # optional for same-account replication and required for cross-account
    # replication.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  struct FileSystemAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    # **Required.**
    member file_system_id : ::String, "FileSystemId"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the file system you are trying to create already exists,
  # with the creation token you provided.
  class FileSystemAlreadyExists < ServiceError
    json_error FileSystemAlreadyExistsPayload, message: message, message_key: "Message"
  end

  # A description of the file system.
  class FileSystemDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account that created the file system.
    member owner_id : ::String, "OwnerId", required: true

    # **Required.**
    # The opaque string specified in the request.
    member creation_token : ::String, "CreationToken", required: true

    # **Required.**
    # The ID of the file system, assigned by Amazon EFS.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The time that the file system was created, in seconds (since
    # 1970-01-01T00:00:00Z).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The lifecycle phase of the file system.
    member life_cycle_state : (AWS::EFS::LifeCycleState | ::String), "LifeCycleState", converter: AWS::EFS::Converters::LifeCycleState, required: true

    # **Required.**
    # The current number of mount targets that the file system has. For more
    # information, see CreateMountTarget.
    member number_of_mount_targets : ::Int32, "NumberOfMountTargets", default: 0, required: true

    # **Required.**
    # The latest known metered size (in bytes) of data stored in the file
    # system, in its `Value` field, and the time at which that size was
    # determined in its `Timestamp` field. The `Timestamp` value is the
    # integer number of seconds since 1970-01-01T00:00:00Z. The
    # `SizeInBytes` value doesn't represent the size of a consistent
    # snapshot of the file system, but it is eventually consistent when
    # there are no writes to the file system. That is, `SizeInBytes`
    # represents actual size only if the file system is not modified for a
    # period longer than a couple of hours. Otherwise, the value is not the
    # exact size that the file system was at any point in time.
    member size_in_bytes : AWS::EFS::FileSystemSize, "SizeInBytes", required: true

    # **Required.**
    # The performance mode of the file system.
    member performance_mode : (AWS::EFS::PerformanceMode | ::String), "PerformanceMode", converter: AWS::EFS::Converters::PerformanceMode, required: true

    # **Required.**
    # The tags associated with the file system, presented as an array of
    # `Tag` objects.
    member tags : ::Array(AWS::EFS::Tag), "Tags", required: true

    # The Amazon Resource Name (ARN) for the EFS file system, in the format
    # `arn:aws:elasticfilesystem:region:account-id:file-system/file-system-id`.
    # Example with sample data:
    # `arn:aws:elasticfilesystem:us-west-2:1111333322228888:file-system/fs-01234567`
    member file_system_arn : ::String, "FileSystemArn"

    # You can add tags to a file system, including a `Name` tag. For more
    # information, see CreateFileSystem. If the file system has a `Name`
    # tag, Amazon EFS returns the value in this field.
    member name : ::String, "Name"

    # Specifies whether the file system is encrypted. Starting in December
    # 2026, Amazon EFS encrypts all new file systems.
    member encrypted : ::Bool, "Encrypted"

    # The ID of an KMS key used to protect the encrypted file system.
    member kms_key_id : ::String, "KmsKeyId"

    # Displays the file system's throughput mode. For more information, see
    # [Throughput
    # modes](https://docs.aws.amazon.com/efs/latest/ug/performance.html#throughput-modes)
    # in the *Amazon EFS User Guide*.
    member throughput_mode : (AWS::EFS::ThroughputMode | ::String), "ThroughputMode", converter: AWS::EFS::Converters::ThroughputMode

    # The amount of provisioned throughput, measured in MiBps, for the file
    # system. Valid for file systems using `ThroughputMode` set to
    # `provisioned`.
    member provisioned_throughput_in_mibps : ::Float64, "ProvisionedThroughputInMibps", converter: AWS::JSON::Float64Converter

    # Describes the Amazon Web Services Availability Zone in which the file
    # system is located, and is valid only for One Zone file systems. For
    # more information, see [Using EFS storage
    # classes](https://docs.aws.amazon.com/efs/latest/ug/storage-classes.html)
    # in the *Amazon EFS User Guide*.
    member availability_zone_name : ::String, "AvailabilityZoneName"

    # The unique and consistent identifier of the Availability Zone in which
    # the file system is located, and is valid only for One Zone file
    # systems. For example, `use1-az1` is an Availability Zone ID for the
    # us-east-1 Amazon Web Services Region, and it has the same location in
    # every Amazon Web Services account.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # Describes the protection on the file system.
    member file_system_protection : AWS::EFS::FileSystemProtectionDescription, "FileSystemProtection"

    define_shape_methods
  end

  struct FileSystemInUsePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if a file system has mount targets.
  class FileSystemInUse < ServiceError
    json_error FileSystemInUsePayload, message: message, message_key: "Message"
  end

  struct FileSystemLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the Amazon Web Services account has already created the
  # maximum number of file systems allowed per account.
  class FileSystemLimitExceeded < ServiceError
    json_error FileSystemLimitExceededPayload, message: message, message_key: "Message"
  end

  struct FileSystemNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the specified `FileSystemId` value doesn't exist in the
  # requester's Amazon Web Services account.
  class FileSystemNotFound < ServiceError
    json_error FileSystemNotFoundPayload, message: message, message_key: "Message"
  end

  class FileSystemPolicyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the EFS file system to which the `FileSystemPolicy` applies.
    member file_system_id : ::String, "FileSystemId"

    # The JSON formatted `FileSystemPolicy` for the EFS file system.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # Describes the protection on a file system.
  class FileSystemProtectionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the file system's replication overwrite protection.
    #
    # - `ENABLED` – The file system cannot be used as the destination file
    #   system in a replication configuration. The file system is writeable.
    #   Replication overwrite protection is `ENABLED` by default.
    # - `DISABLED` – The file system can be used as the destination file
    #   system in a replication configuration. The file system is read-only
    #   and can only be modified by EFS replication.
    # - `REPLICATING` – The file system is being used as the destination
    #   file system in a replication configuration. The file system is
    #   read-only and is modified only by EFS replication.
    #
    # If the replication configuration is deleted, the file system's
    # replication overwrite protection is re-enabled, the file system
    # becomes writeable.
    member replication_overwrite_protection : (AWS::EFS::ReplicationOverwriteProtection | ::String), "ReplicationOverwriteProtection", converter: AWS::EFS::Converters::ReplicationOverwriteProtection

    define_shape_methods
  end

  # The latest known metered size (in bytes) of data stored in the file
  # system, in its `Value` field, and the time at which that size was
  # determined in its `Timestamp` field. The value doesn't represent the
  # size of a consistent snapshot of the file system, but it is eventually
  # consistent when there are no writes to the file system. That is, the
  # value represents the actual size only if the file system is not modified
  # for a period longer than a couple of hours. Otherwise, the value is not
  # necessarily the exact size the file system was at any instant in time.
  class FileSystemSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latest known metered size (in bytes) of data stored in the file
    # system.
    member value : ::Int64, "Value", default: 0_i64, required: true

    # The time at which the size of data, returned in the `Value` field, was
    # determined. The value is the integer number of seconds since
    # 1970-01-01T00:00:00Z.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The latest known metered size (in bytes) of data stored in the
    # Infrequent Access storage class.
    member value_in_ia : ::Int64, "ValueInIA"

    # The latest known metered size (in bytes) of data stored in the
    # Standard storage class.
    member value_in_standard : ::Int64, "ValueInStandard"

    # The latest known metered size (in bytes) of data stored in the Archive
    # storage class.
    member value_in_archive : ::Int64, "ValueInArchive"

    define_shape_methods
  end

  struct IncorrectFileSystemLifeCycleStatePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the file system's lifecycle state is not "available".
  class IncorrectFileSystemLifeCycleState < ServiceError
    json_error IncorrectFileSystemLifeCycleStatePayload, message: message, message_key: "Message"
  end

  struct IncorrectMountTargetStatePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the mount target is not in the correct state for the
  # operation.
  class IncorrectMountTargetState < ServiceError
    json_error IncorrectMountTargetStatePayload, message: message, message_key: "Message"
  end

  struct InsufficientThroughputCapacityPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if there's not enough capacity to provision additional
  # throughput. This value might be returned when you try to create a file
  # system in provisioned throughput mode, when you attempt to increase the
  # provisioned throughput of an existing file system, or when you attempt
  # to change an existing file system from Bursting Throughput to
  # Provisioned Throughput mode. Try again later.
  class InsufficientThroughputCapacity < ServiceError
    json_error InsufficientThroughputCapacityPayload, message: message, message_key: "Message"
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if an error occurred on the server side.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the `FileSystemPolicy` is malformed or contains an error
  # such as a parameter value that is not valid or a missing required
  # parameter. Returned in the case of a policy lockout safety check error.
  class InvalidPolicyException < ServiceError
    json_error InvalidPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct IpAddressInUsePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the request specified an IP address (`IpAddress` or
  # `Ipv6Address`) that is already in use in the subnet.
  class IpAddressInUse < ServiceError
    json_error IpAddressInUsePayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::IpAddressType, IpAddressType,
    {Ipv4Only, "IPV4_ONLY", ""},
    {Ipv6Only, "IPV6_ONLY", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EFS::LifeCycleState, LifeCycleState,
    {Creating, "creating", ""},
    {Available, "available", ""},
    {Updating, "updating", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Error, "error", ""},
  )

  class LifecycleConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of lifecycle management policies. EFS supports a maximum of
    # one policy per file system.
    member lifecycle_policies : ::Array(AWS::EFS::LifecyclePolicy), "LifecyclePolicies"

    define_shape_methods
  end

  # Describes a policy used by lifecycle management that specifies when to
  # transition files into and out of storage classes. For more information,
  # see [Managing file system
  # storage](https://docs.aws.amazon.com/efs/latest/ug/lifecycle-management-efs.html).
  #
  # **Note:**
  #
  # When using the `put-lifecycle-configuration` CLI command or the
  # `PutLifecycleConfiguration` API action, Amazon EFS requires that each
  # `LifecyclePolicy` object have only a single transition. This means that
  # in a request body, `LifecyclePolicies` must be structured as an array of
  # `LifecyclePolicy` objects, one object for each transition. For more
  # information, see the request examples in PutLifecycleConfiguration.
  class LifecyclePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days after files were last accessed in primary storage
    # (the Standard storage class) at which to move them to Infrequent
    # Access (IA) storage. Metadata operations such as listing the contents
    # of a directory don't count as file access events.
    member transition_to_ia : (AWS::EFS::TransitionToIARules | ::String), "TransitionToIA", converter: AWS::EFS::Converters::TransitionToIARules

    # Whether to move files back to primary (Standard) storage after they
    # are accessed in IA or Archive storage. Metadata operations such as
    # listing the contents of a directory don't count as file access events.
    member transition_to_primary_storage_class : (AWS::EFS::TransitionToPrimaryStorageClassRules | ::String), "TransitionToPrimaryStorageClass", converter: AWS::EFS::Converters::TransitionToPrimaryStorageClassRules

    # The number of days after files were last accessed in primary storage
    # (the Standard storage class) at which to move them to Archive storage.
    # Metadata operations such as listing the contents of a directory don't
    # count as file access events.
    member transition_to_archive : (AWS::EFS::TransitionToArchiveRules | ::String), "TransitionToArchive", converter: AWS::EFS::Converters::TransitionToArchiveRules

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the EFS resource you want to retrieve tags for. You can
    # retrieve tags for EFS file systems and access points using this API
    # endpoint.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # (Optional) Specifies the maximum number of tag objects to return in
    # the response. The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # (Optional) You can use `NextToken` in a subsequent request to fetch
    # the next page of access point descriptions if the response payload was
    # paginated.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the tags for the specified EFS resource.
    member tags : ::Array(AWS::EFS::Tag), "Tags"

    # `NextToken` is present if the response payload is paginated. You can
    # use `NextToken` in a subsequent request to fetch the next page of
    # access point descriptions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ModifyMountTargetSecurityGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target whose security groups you want to modify.
    member mount_target_id : ::String, "MountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "MountTargetId"}

    # An array of VPC security group IDs.
    member security_groups : ::Array(::String), "SecurityGroups"

    define_shape_methods
  end

  # Describes a single endpoint that a client can use to mount an Amazon EFS
  # file system. An endpoint includes the network address, port, and mount
  # token for the connection.
  class MountSessionEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Availability Zone in which the endpoint is located.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The IPv4 address to connect to for this endpoint.
    member ipv4_address : ::String, "Ipv4Address"

    # The IPv6 address to connect to for this endpoint.
    member ipv6_address : ::String, "Ipv6Address"

    # The port to connect to for this endpoint.
    member port : ::Int32, "Port", default: 0

    # An opaque token that the client presents when it connects to this
    # endpoint to mount the file system. Treat the mount token as a
    # credential and keep it secret.
    member mount_token : ::String, "MountToken"

    # The time at which this endpoint was issued.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " availability_zone_id="
      @availability_zone_id.inspect(io)
      io << ", ipv4_address="
      @ipv4_address.inspect(io)
      io << ", ipv6_address="
      @ipv6_address.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", mount_token="
      io << "[REDACTED]"
      io << ", issued_at="
      @issued_at.inspect(io)
      io << ">"
    end
  end

  struct MountTargetConflictPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the mount target would violate one of the specified
  # restrictions based on the file system's existing mount targets.
  class MountTargetConflict < ServiceError
    json_error MountTargetConflictPayload, message: message, message_key: "Message"
  end

  # Provides a description of a mount target.
  class MountTargetDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # System-assigned mount target ID.
    member mount_target_id : ::String, "MountTargetId", required: true

    # **Required.**
    # The ID of the file system for which the mount target is intended.
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The ID of the mount target's subnet.
    member subnet_id : ::String, "SubnetId", required: true

    # **Required.**
    # Lifecycle state of the mount target.
    member life_cycle_state : (AWS::EFS::LifeCycleState | ::String), "LifeCycleState", converter: AWS::EFS::Converters::LifeCycleState, required: true

    # Amazon Web Services account ID that owns the resource.
    member owner_id : ::String, "OwnerId"

    # The IPv4 address for the mount target.
    member ip_address : ::String, "IpAddress"

    # The IPv6 address for the mount target.
    member ipv6_address : ::String, "Ipv6Address"

    # The ID of the network interface that Amazon EFS created when it
    # created the mount target.
    member network_interface_id : ::String, "NetworkInterfaceId"

    # The unique and consistent identifier of the Availability Zone that the
    # mount target resides in. For example, `use1-az1` is an AZ ID for the
    # us-east-1 Region and it has the same location in every Amazon Web
    # Services account.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    # The name of the Availability Zone in which the mount target is
    # located. Availability Zones are independently mapped to names for each
    # Amazon Web Services account. For example, the Availability Zone
    # `us-east-1a` for your Amazon Web Services account might not be the
    # same location as `us-east-1a` for another Amazon Web Services account.
    member availability_zone_name : ::String, "AvailabilityZoneName"

    # The virtual private cloud (VPC) ID that the mount target is configured
    # in.
    member vpc_id : ::String, "VpcId"

    # Message that provides details about the current lifecycle state of the
    # mount target, such as the reason a mount target is in the `error`
    # state. This field is returned only when a message is available.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct MountTargetNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if there is no mount target with the specified ID found in the
  # caller's Amazon Web Services account.
  class MountTargetNotFound < ServiceError
    json_error MountTargetNotFoundPayload, message: message, message_key: "Message"
  end

  struct NetworkInterfaceLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The calling account has reached the limit for elastic network interfaces
  # for the specific Amazon Web Services Region. Either delete some network
  # interfaces or request that the account quota be raised. For more
  # information, see [Amazon VPC
  # Quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html)
  # in the *Amazon VPC User Guide* (see the **Network interfaces per
  # Region** entry in the **Network interfaces** table).
  class NetworkInterfaceLimitExceeded < ServiceError
    json_error NetworkInterfaceLimitExceededPayload, message: message, message_key: "Message"
  end

  # Indicates whether the client connects to the file system from within the
  # Amazon Web Services Cloud (`AWS_NETWORK`). External network
  # (`EXTERNAL_NETWORK`) connections are not supported.
  ::AWS::Core.define_aws_enum(::AWS::EFS::NetworkOrigin, NetworkOrigin,
    {AwsNetwork, "AWS_NETWORK", ""},
    {ExternalNetwork, "EXTERNAL_NETWORK", ""},
  )

  struct NoFreeAddressesInSubnetPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned no `IpAddress` or `Ipv6Address` was provided in the request and
  # there are no free IP addresses in the specified subnet.
  class NoFreeAddressesInSubnet < ServiceError
    json_error NoFreeAddressesInSubnetPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::PerformanceMode, PerformanceMode,
    {GeneralPurpose, "generalPurpose", ""},
    {MaxIo, "maxIO", ""},
  )

  struct PolicyNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the specified IAM policy or resource policy cannot be
  # located or accessed. Depending on the action being performed, the error
  # may also be returned if the default file system policy is in effect for
  # the EFS file system or if no backup policy is specified.
  class PolicyNotFound < ServiceError
    json_error PolicyNotFoundPayload, message: message, message_key: "Message"
  end

  # The full POSIX identity, including the user ID, group ID, and any
  # secondary group IDs, on the access point that is used for all file
  # system operations performed by NFS clients using the access point.
  class PosixUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The POSIX user ID used for all file system operations using this
    # access point.
    member uid : ::Int64, "Uid", required: true

    # **Required.**
    # The POSIX group ID used for all file system operations using this
    # access point.
    member gid : ::Int64, "Gid", required: true

    # Secondary POSIX group IDs used for all file system operations using
    # this access point.
    member secondary_gids : ::Array(::Int64), "SecondaryGids"

    define_shape_methods
  end

  class PutAccountPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the EFS resource ID preference to set for the user's Amazon
    # Web Services account, in the current Amazon Web Services Region,
    # either `LONG_ID` (17 characters), or `SHORT_ID` (8 characters).
    #
    # **Note:**
    #
    # Starting in October, 2021, you will receive an error when setting the
    # account preference to `SHORT_ID`. Contact Amazon Web Services support
    # if you receive an error and must use short IDs for file system and
    # mount target resources.
    member resource_id_type : (AWS::EFS::ResourceIdType | ::String), "ResourceIdType", converter: AWS::EFS::Converters::ResourceIdType, required: true

    define_shape_methods
  end

  class PutAccountPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_id_preference : AWS::EFS::ResourceIdPreference, "ResourceIdPreference"

    define_shape_methods
  end

  class PutBackupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which EFS file system to update the backup policy for.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # **Required.**
    # The backup policy included in the `PutBackupPolicy` request.
    member backup_policy : AWS::EFS::BackupPolicy, "BackupPolicy", required: true

    define_shape_methods
  end

  class PutFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the EFS file system that you want to create or update the
    # `FileSystemPolicy` for.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # **Required.**
    # The `FileSystemPolicy` that you're creating. Accepts a JSON formatted
    # policy definition. EFS file system policies have a 20,000 character
    # limit. To find out more about the elements that make up a file system
    # policy, see [Resource-based policies within Amazon
    # EFS](https://docs.aws.amazon.com/efs/latest/ug/security_iam_service-with-iam.html#security_iam_service-with-iam-resource-based-policies).
    member policy : ::String, "Policy", required: true

    # (Optional) A boolean that specifies whether or not to bypass the
    # `FileSystemPolicy` lockout safety check. The lockout safety check
    # determines whether the policy in the request will lock out, or
    # prevent, the IAM principal that is making the request from making
    # future `PutFileSystemPolicy` requests on this file system. Set
    # `BypassPolicyLockoutSafetyCheck` to `True` only when you intend to
    # prevent the IAM principal that is making the request from making
    # subsequent `PutFileSystemPolicy` requests on this file system. The
    # default value is `False`.
    member bypass_policy_lockout_safety_check : ::Bool, "BypassPolicyLockoutSafetyCheck"

    define_shape_methods
  end

  class PutLifecycleConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system for which you are creating the
    # `LifecycleConfiguration` object (String).
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # **Required.**
    # An array of `LifecyclePolicy` objects that define the file system's
    # `LifecycleConfiguration` object. A `LifecycleConfiguration` object
    # informs lifecycle management of the following:
    #
    # - **`TransitionToIA`** – When to move files in the file system from
    #   primary storage (Standard storage class) into the Infrequent Access
    #   (IA) storage.
    # - **`TransitionToArchive`** – When to move files in the file system
    #   from their current storage class (either IA or Standard storage)
    #   into the Archive storage. File systems cannot transition into
    #   Archive storage before transitioning into IA storage. Therefore,
    #   TransitionToArchive must either not be set or must be later than
    #   TransitionToIA. The Archive storage class is available only for file
    #   systems that use the Elastic throughput mode and the General Purpose
    #   performance mode.
    # - **`TransitionToPrimaryStorageClass`** – Whether to move files in
    #   the file system back to primary storage (Standard storage class)
    #   after they are accessed in IA or Archive storage.
    #
    # **Note:**
    #
    # When using the `put-lifecycle-configuration` CLI command or the
    # `PutLifecycleConfiguration` API action, Amazon EFS requires that each
    # `LifecyclePolicy` object have only a single transition. This means
    # that in a request body, `LifecyclePolicies` must be structured as an
    # array of `LifecyclePolicy` objects, one object for each storage
    # transition. See the example requests in the following section for more
    # information.
    member lifecycle_policies : ::Array(AWS::EFS::LifecyclePolicy), "LifecyclePolicies", required: true

    define_shape_methods
  end

  struct ReplicationAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the file system is already included in a replication
  # configuration.>
  class ReplicationAlreadyExists < ServiceError
    json_error ReplicationAlreadyExistsPayload, message: message, message_key: "Message"
  end

  # Describes the replication configuration for a specific file system.
  class ReplicationConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source Amazon EFS file system that is being replicated.
    member source_file_system_id : ::String, "SourceFileSystemId", required: true

    # **Required.**
    # The Amazon Web Services Region in which the source EFS file system is
    # located.
    member source_file_system_region : ::String, "SourceFileSystemRegion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the current source file system in
    # the replication configuration.
    member source_file_system_arn : ::String, "SourceFileSystemArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the original source EFS file system
    # in the replication configuration.
    member original_source_file_system_arn : ::String, "OriginalSourceFileSystemArn", required: true

    # **Required.**
    # Describes when the replication configuration was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of destination objects. Only one destination object is
    # supported.
    member destinations : ::Array(AWS::EFS::Destination), "Destinations", required: true

    # ID of the Amazon Web Services account in which the source file system
    # resides.
    member source_file_system_owner_id : ::String, "SourceFileSystemOwnerId"

    define_shape_methods
  end

  struct ReplicationNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ReplicationNotFound
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the specified file system does not have a replication
  # configuration.
  class ReplicationNotFound < ServiceError
    json_error ReplicationNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::ReplicationOverwriteProtection, ReplicationOverwriteProtection,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Replicating, "REPLICATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EFS::ReplicationStatus, ReplicationStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
    {Paused, "PAUSED", ""},
    {Pausing, "PAUSING", ""},
  )

  # An EFS resource, for example a file system or a mount target.
  ::AWS::Core.define_aws_enum(::AWS::EFS::Resource, Resource,
    {FileSystem, "FILE_SYSTEM", ""},
    {MountTarget, "MOUNT_TARGET", ""},
  )

  # Describes the resource type and its ID preference for the user's Amazon
  # Web Services account, in the current Amazon Web Services Region.
  class ResourceIdPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the EFS resource ID preference, either `LONG_ID` (17
    # characters) or `SHORT_ID` (8 characters).
    member resource_id_type : (AWS::EFS::ResourceIdType | ::String), "ResourceIdType", converter: AWS::EFS::Converters::ResourceIdType

    # Identifies the Amazon EFS resources to which the ID preference setting
    # applies, `FILE_SYSTEM` and `MOUNT_TARGET`.
    member resources : ::Array((AWS::EFS::Resource | ::String)), "Resources", converter: ::JSON::ArrayConverter(AWS::EFS::Converters::Resource)

    define_shape_methods
  end

  # A preference indicating a choice to use 63bit/32bit IDs for all
  # applicable resources.
  ::AWS::Core.define_aws_enum(::AWS::EFS::ResourceIdType, ResourceIdType,
    {LongId, "LONG_ID", ""},
    {ShortId, "SHORT_ID", ""},
  )

  # Specifies the directory on the Amazon EFS file system that the access
  # point provides access to. The access point exposes the specified file
  # system path as the root directory of your file system to applications
  # using the access point. NFS clients using the access point can only
  # access data in the access point's `RootDirectory` and its
  # subdirectories.
  class RootDirectory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the path on the EFS file system to expose as the root
    # directory to NFS clients using the access point to access the EFS file
    # system. A path can have up to four subdirectories. If the specified
    # path does not exist, you are required to provide the `CreationInfo`.
    member path : ::String, "Path"

    # (Optional) Specifies the POSIX IDs and permissions to apply to the
    # access point's `RootDirectory`. If the `RootDirectory` > `Path`
    # specified does not exist, EFS creates the root directory using the
    # `CreationInfo` settings when a client connects to an access point.
    # When specifying the `CreationInfo`, you must provide values for all
    # properties.
    #
    # **Important:**
    #
    # If you do not provide `CreationInfo` and the specified `RootDirectory`
    # > `Path` does not exist, attempts to mount the file system using the
    # access point will fail.
    member creation_info : AWS::EFS::CreationInfo, "CreationInfo"

    define_shape_methods
  end

  struct SecurityGroupLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the number of `SecurityGroups` specified in the request is
  # greater than the limit, which is based on account quota. Either delete
  # some security groups or request that the account quota be raised. For
  # more information, see [Amazon VPC
  # Quotas](https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html)
  # in the *Amazon VPC User Guide* (see the **Security Groups** table).
  class SecurityGroupLimitExceeded < ServiceError
    json_error SecurityGroupLimitExceededPayload, message: message, message_key: "Message"
  end

  struct SecurityGroupNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if one of the specified security groups doesn't exist in the
  # subnet's virtual private cloud (VPC).
  class SecurityGroupNotFound < ServiceError
    json_error SecurityGroupNotFoundPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::Status, Status,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabled, "DISABLED", ""},
    {Disabling, "DISABLING", ""},
  )

  struct SubnetNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if there is no subnet with ID `SubnetId` provided in the
  # request.
  class SubnetNotFound < ServiceError
    json_error SubnetNotFoundPayload, message: message, message_key: "Message"
  end

  # A tag is a key-value pair. Allowed characters are letters, white space,
  # and numbers that can be represented in UTF-8, and the following
  # characters:`+ - = . _ : /`.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key (String). The key can't start with `aws:`.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID specifying the EFS resource that you want to create a tag for.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # **Required.**
    # An array of `Tag` objects to add. Each `Tag` object is a key-value
    # pair.
    member tags : ::Array(AWS::EFS::Tag), "Tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned when the `CreateAccessPoint` API action is called too quickly
  # and the number of Access Points on the file system is nearing the [limit
  # of
  # 120](https://docs.aws.amazon.com/efs/latest/ug/limits.html#limits-efs-resources-per-account-per-region).
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ThroughputLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the throughput mode or amount of provisioned throughput
  # can't be changed because the throughput limit of 1024 MiB/s has been
  # reached.
  class ThroughputLimitExceeded < ServiceError
    json_error ThroughputLimitExceededPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::ThroughputMode, ThroughputMode,
    {Bursting, "bursting", ""},
    {Provisioned, "provisioned", ""},
    {Elastic, "elastic", ""},
  )

  struct TooManyRequestsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if you don’t wait at least 24 hours before either changing
  # the throughput mode, or decreasing the Provisioned Throughput value.
  class TooManyRequests < ServiceError
    json_error TooManyRequestsPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EFS::TransitionToArchiveRules, TransitionToArchiveRules,
    {After1Day, "AFTER_1_DAY", ""},
    {After7Days, "AFTER_7_DAYS", ""},
    {After14Days, "AFTER_14_DAYS", ""},
    {After30Days, "AFTER_30_DAYS", ""},
    {After60Days, "AFTER_60_DAYS", ""},
    {After90Days, "AFTER_90_DAYS", ""},
    {After180Days, "AFTER_180_DAYS", ""},
    {After270Days, "AFTER_270_DAYS", ""},
    {After365Days, "AFTER_365_DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EFS::TransitionToIARules, TransitionToIARules,
    {After7Days, "AFTER_7_DAYS", ""},
    {After14Days, "AFTER_14_DAYS", ""},
    {After30Days, "AFTER_30_DAYS", ""},
    {After60Days, "AFTER_60_DAYS", ""},
    {After90Days, "AFTER_90_DAYS", ""},
    {After1Day, "AFTER_1_DAY", ""},
    {After180Days, "AFTER_180_DAYS", ""},
    {After270Days, "AFTER_270_DAYS", ""},
    {After365Days, "AFTER_365_DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EFS::TransitionToPrimaryStorageClassRules, TransitionToPrimaryStorageClassRules,
    {After1Access, "AFTER_1_ACCESS", ""},
  )

  struct UnsupportedAvailabilityZonePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the requested Amazon EFS functionality is not available in
  # the specified Availability Zone.
  class UnsupportedAvailabilityZone < ServiceError
    json_error UnsupportedAvailabilityZonePayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the EFS resource that you want to remove tags from.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # **Required.**
    # The keys of the key-value tag pairs that you want to remove from the
    # specified EFS resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateFileSystemProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system to update.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # The status of the file system's replication overwrite protection.
    #
    # - `ENABLED` – The file system cannot be used as the destination file
    #   system in a replication configuration. The file system is writeable.
    #   Replication overwrite protection is `ENABLED` by default.
    # - `DISABLED` – The file system can be used as the destination file
    #   system in a replication configuration. The file system is read-only
    #   and can only be modified by EFS replication.
    # - `REPLICATING` – The file system is being used as the destination
    #   file system in a replication configuration. The file system is
    #   read-only and is only modified only by EFS replication.
    #
    # If the replication configuration is deleted, the file system's
    # replication overwrite protection is re-enabled and the file system
    # becomes writeable.
    member replication_overwrite_protection : (AWS::EFS::ReplicationOverwriteProtection | ::String), "ReplicationOverwriteProtection", converter: AWS::EFS::Converters::ReplicationOverwriteProtection

    define_shape_methods
  end

  class UpdateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the file system that you want to update.
    member file_system_id : ::String, "FileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "FileSystemId"}

    # (Optional) Updates the file system's throughput mode. If you're not
    # updating your throughput mode, you don't need to provide this value in
    # your request. If you are changing the `ThroughputMode` to
    # `provisioned`, you must also set a value for
    # `ProvisionedThroughputInMibps`.
    member throughput_mode : (AWS::EFS::ThroughputMode | ::String), "ThroughputMode", converter: AWS::EFS::Converters::ThroughputMode

    # (Optional) The throughput, measured in mebibytes per second (MiBps),
    # that you want to provision for a file system that you're creating.
    # Required if `ThroughputMode` is set to `provisioned`. Valid values are
    # 1-3414 MiBps, with the upper limit depending on Region. To increase
    # this limit, contact Amazon Web Services Support. For more information,
    # see [Amazon EFS quotas that you can
    # increase](https://docs.aws.amazon.com/efs/latest/ug/limits.html#soft-limits)
    # in the *Amazon EFS User Guide*.
    member provisioned_throughput_in_mibps : ::Float64, "ProvisionedThroughputInMibps", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Returned if the Backup service is not available in the Amazon Web
  # Services Region in which the request was made.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
