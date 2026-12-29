require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::S3Files
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. This can
  # occur when trying to create a resource that already exists or delete a
  # resource that is in use.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Web Services ignores the request, but does not return
    # an error.
    member client_token : ::String, "clientToken"

    # An array of key-value pairs to apply to the access point for resource
    # tagging.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System.
    member file_system_id : ::String, "fileSystemId", required: true

    # The POSIX identity with uid, gid, and secondary group IDs for user
    # enforcement when accessing the file system through this access point.
    member posix_user : AWS::S3Files::PosixUser, "posixUser"

    # The root directory path for the access point, with optional creation
    # permissions for newly created directories.
    member root_directory : AWS::S3Files::RootDirectory, "rootDirectory"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access point.
    member access_point_arn : ::String, "accessPointArn", required: true

    # **Required.**
    # The ID of the access point.
    member access_point_id : ::String, "accessPointId", required: true

    # **Required.**
    # The client token that was provided in the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The ID of the S3 File System.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The current status of the access point.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState, required: true

    # **Required.**
    # The Amazon Web Services account ID of the access point owner.
    member owner_id : ::String, "ownerId", required: true

    # The POSIX identity configured for this access point.
    member posix_user : AWS::S3Files::PosixUser, "posixUser"

    # The root directory configuration for this access point.
    member root_directory : AWS::S3Files::RootDirectory, "rootDirectory"

    # The tags associated with the access point.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # The name of the access point.
    member name : ::String, "name"

    define_shape_methods
  end

  class CreateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that will be
    # accessible through the file system. The bucket must exist and be in
    # the same Amazon Web Services Region as the file system.
    member bucket : ::String, "bucket", required: true

    # An optional prefix within the S3 bucket to scope the file system
    # access. If specified, the file system provides access only to objects
    # with keys that begin with this prefix. If not specified, the file
    # system provides access to the entire bucket.
    member prefix : ::String, "prefix"

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotent creation. Up to 64 ASCII characters are allowed. If you
    # don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken"

    # The ARN, key ID, or alias of the KMS key to use for encryption. If not
    # specified, the service uses a service-owned key for encryption. You
    # can specify a KMS key using the following formats: key ID, ARN, key
    # alias, or key alias ARN. If you use `KmsKeyId`, the file system will
    # be encrypted.
    member kms_key_id : ::String, "kmsKeyId"

    # **Required.**
    # The ARN of the IAM role that grants the S3 Files service permission to
    # read and write data between the file system and the S3 bucket. This
    # role must have the necessary permissions to access the specified
    # bucket and prefix.
    member role_arn : ::String, "roleArn", required: true

    # An array of key-value pairs to apply as tags to the file system
    # resource. Each tag is a user-defined key-value pair. You can use tags
    # to categorize and manage your file systems. Each key must be unique
    # for the resource.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # Set to true to acknowledge and accept any warnings about the bucket
    # configuration. If not specified, the operation may fail if there are
    # bucket configuration warnings.
    member accept_bucket_warning : ::Bool, "acceptBucketWarning"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the file system was created, in seconds since
    # 1970-01-01T00:00:00Z (Unix epoch time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN for the S3 file system, in the format
    # `arn:aws:s3files:region:account-id:file-system/file-system-id`.
    member file_system_arn : ::String, "fileSystemArn"

    # The ID of the file system, assigned by S3 Files. This ID is used to
    # reference the file system in subsequent API calls.
    member file_system_id : ::String, "fileSystemId"

    # The Amazon Resource Name (ARN) of the S3 bucket associated with the
    # file system.
    member bucket : ::String, "bucket"

    # The prefix within the S3 bucket that scopes the file system access.
    member prefix : ::String, "prefix", default: ""

    # The client token used for idempotency.
    member client_token : ::String, "clientToken"

    # The ARN or alias of the KMS key used for encryption.
    member kms_key_id : ::String, "kmsKeyId"

    # The lifecycle state of the file system. Valid values are: `AVAILABLE`
    # (the file system is available for use), `CREATING` (the file system is
    # being created), `DELETING` (the file system is being deleted),
    # `DELETED` (the file system has been deleted), `ERROR` (the file system
    # is in an error state), `MISCONFIGURED` (the file system has a
    # misconfiguration), or `UPDATING` (the file system is being updated).
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the file system status. This field
    # provides more details when the status is `ERROR`, or during state
    # transitions.
    member status_message : ::String, "statusMessage"

    # The ARN of the IAM role used for S3 access.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the file system owner.
    member owner_id : ::String, "ownerId"

    # The tags associated with the file system.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # The name of the file system, derived from the `Name` tag if present.
    member name : ::String, "name"

    define_shape_methods
  end

  class CreateMountSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the S3 File System for which to create the mount session.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    # The ID of the Availability Zone (for example, `use1-az1`) in which you
    # prefer the returned endpoints to be located. The Availability Zone
    # must be in the same Amazon Web Services Region as the file system.
    # This preference is best effort: if an endpoint in the preferred
    # Availability Zone isn't available, endpoints in another Availability
    # Zone are returned instead of failing the request. If you don't specify
    # a value, endpoints are returned without an Availability Zone
    # preference.
    member preferred_availability_zone_id : ::String, "preferredAvailabilityZoneId"

    # Indicates whether the client connects to the file system from within
    # the Amazon Web Services Cloud (`AWS_NETWORK`). External network
    # (`EXTERNAL_NETWORK`) connections are not supported.
    member network_origin : (AWS::S3Files::NetworkOrigin | ::String), "networkOrigin", converter: AWS::S3Files::Converters::NetworkOrigin

    define_shape_methods
  end

  class CreateMountSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the S3 File System that the mount session applies to.
    member file_system_id : ::String, "fileSystemId"

    # The ID of the preferred Availability Zone that was specified in the
    # request, if any. The Availability Zone of an individual endpoint can
    # differ from this value.
    member preferred_availability_zone_id : ::String, "preferredAvailabilityZoneId"

    # The endpoints that you can use to mount the file system. Each endpoint
    # includes an IP address, a port, and a mount token.
    member endpoints : ::Array(AWS::S3Files::MountSessionEndpoint), "endpoints"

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
    # The ID or Amazon Resource Name (ARN) of the S3 File System to create
    # the mount target for.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The ID of the subnet where the mount target will be created. The
    # subnet must be in the same Amazon Web Services Region as the file
    # system. For file systems with regional availability, you can create
    # mount targets in any subnet within the Region. The subnet determines
    # the Availability Zone where the mount target will be located.
    member subnet_id : ::String, "subnetId", required: true

    # A specific IPv4 address to assign to the mount target. If not
    # specified and the IP address type supports IPv4, an address is
    # automatically assigned from the subnet's available IPv4 address range.
    # The address must be within the subnet's CIDR block and not already in
    # use.
    member ipv4_address : ::String, "ipv4Address"

    # A specific IPv6 address to assign to the mount target. If not
    # specified and the IP address type supports IPv6, an address is
    # automatically assigned from the subnet's available IPv6 address range.
    # The address must be within the subnet's IPv6 CIDR block and not
    # already in use.
    member ipv6_address : ::String, "ipv6Address"

    # The IP address type for the mount target. If not specified,
    # `IPV4_ONLY` is used. The IP address type must match the IP
    # configuration of the specified subnet.
    member ip_address_type : (AWS::S3Files::IpAddressType | ::String), "ipAddressType", converter: AWS::S3Files::Converters::IpAddressType

    # An array of VPC security group IDs to associate with the mount
    # target's network interface. These security groups control network
    # access to the mount target. If not specified, the default security
    # group for the subnet's VPC is used. All security groups must belong to
    # the same VPC as the subnet.
    member security_groups : ::Array(::String), "securityGroups"

    define_shape_methods
  end

  class CreateMountTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the mount target owner.
    member owner_id : ::String, "ownerId", required: true

    # **Required.**
    # The ID of the mount target, assigned by S3 Files. This ID is used to
    # reference the mount target in subsequent API calls.
    member mount_target_id : ::String, "mountTargetId", required: true

    # **Required.**
    # The ID of the subnet where the mount target is located.
    member subnet_id : ::String, "subnetId", required: true

    # The unique and consistent identifier of the Availability Zone where
    # the mount target is located. For example, `use1-az1` is an
    # Availability Zone ID for the `us-east-1` Amazon Web Services Region,
    # and it has the same location in every Amazon Web Services account.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The ID of the S3 File System associated with the mount target.
    member file_system_id : ::String, "fileSystemId"

    # The IPv4 address assigned to the mount target.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address assigned to the mount target.
    member ipv6_address : ::String, "ipv6Address"

    # The ID of the network interface that S3 Files created when it created
    # the mount target. This network interface is managed by the service.
    member network_interface_id : ::String, "networkInterfaceId"

    # The ID of the VPC where the mount target is located.
    member vpc_id : ::String, "vpcId"

    # The security groups associated with the mount target's network
    # interface.
    member security_groups : ::Array(::String), "securityGroups"

    # The lifecycle state of the mount target. Valid values are: `AVAILABLE`
    # (the mount target is available for use), `CREATING` (the mount target
    # is being created), `DELETING` (the mount target is being deleted),
    # `DELETED` (the mount target has been deleted), or `ERROR` (the mount
    # target is in an error state), or `UPDATING` (the mount target is being
    # updated).
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the mount target status. This field
    # provides more details when the status is `ERROR`, or during state
    # transitions.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Specifies the permissions to set on newly created directories within the
  # file system.
  class CreationPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The POSIX user ID to assign to newly created directories.
    member owner_uid : ::Int64, "ownerUid", required: true

    # **Required.**
    # The POSIX group ID to assign to newly created directories.
    member owner_gid : ::Int64, "ownerGid", required: true

    # **Required.**
    # The octal permissions to assign to newly created directories.
    member permissions : ::String, "permissions", required: true

    define_shape_methods
  end

  class DeleteAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the access point to delete.
    member access_point_id : ::String, "accessPointId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessPointId"}

    define_shape_methods
  end

  class DeleteFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System whose
    # resource policy to delete.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    define_shape_methods
  end

  class DeleteFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to delete.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    # If true, allows deletion of a file system that contains data pending
    # export to S3. If false (the default), the deletion will fail if there
    # is data that has not yet been exported to the S3 bucket. Use this
    # parameter with caution as it may result in data loss.
    member force_delete : ::Bool, "forceDelete", ignore_serialize: true, http: {location: :query, wire: "forceDelete"}

    define_shape_methods
  end

  class DeleteMountTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target to delete.
    member mount_target_id : ::String, "mountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "mountTargetId"}

    define_shape_methods
  end

  # Specifies a rule that controls when cached data expires from the file
  # system based on last access time.
  class ExpirationDataRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of days after last access before cached data expires from
    # the file system.
    member days_after_last_access : ::Int32, "daysAfterLastAccess", required: true

    define_shape_methods
  end

  class GetAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the access point to retrieve
    # information for.
    member access_point_id : ::String, "accessPointId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessPointId"}

    define_shape_methods
  end

  class GetAccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access point.
    member access_point_arn : ::String, "accessPointArn", required: true

    # **Required.**
    # The ID of the access point.
    member access_point_id : ::String, "accessPointId", required: true

    # **Required.**
    # The client token used for idempotency when the access point was
    # created.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The ID of the S3 File System.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The current status of the access point.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState, required: true

    # **Required.**
    # The Amazon Web Services account ID of the access point owner.
    member owner_id : ::String, "ownerId", required: true

    # The POSIX identity configured for this access point.
    member posix_user : AWS::S3Files::PosixUser, "posixUser"

    # The root directory configuration for this access point.
    member root_directory : AWS::S3Files::RootDirectory, "rootDirectory"

    # The tags associated with the access point.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # The name of the access point.
    member name : ::String, "name"

    define_shape_methods
  end

  class GetFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System whose
    # resource policy to retrieve.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    define_shape_methods
  end

  class GetFileSystemPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the file system.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The JSON-formatted resource policy for the file system.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class GetFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to retrieve
    # information for.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    define_shape_methods
  end

  class GetFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the file system was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the file system.
    member file_system_arn : ::String, "fileSystemArn"

    # The ID of the file system.
    member file_system_id : ::String, "fileSystemId"

    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket : ::String, "bucket"

    # The prefix in the S3 bucket that the file system provides access to.
    member prefix : ::String, "prefix", default: ""

    # The client token used for idempotency when the file system was
    # created.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the Amazon Web Services KMS key used
    # for encryption.
    member kms_key_id : ::String, "kmsKeyId"

    # The current status of the file system.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the file system status.
    member status_message : ::String, "statusMessage"

    # The Amazon Resource Name (ARN) of the IAM role used for S3 access.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the file system owner.
    member owner_id : ::String, "ownerId"

    # The tags associated with the file system.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # The name of the file system.
    member name : ::String, "name"

    define_shape_methods
  end

  class GetMountTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target to retrieve information for.
    member mount_target_id : ::String, "mountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "mountTargetId"}

    define_shape_methods
  end

  class GetMountTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the mount target owner.
    member owner_id : ::String, "ownerId", required: true

    # **Required.**
    # The ID of the mount target.
    member mount_target_id : ::String, "mountTargetId", required: true

    # **Required.**
    # The ID of the subnet where the mount target is located.
    member subnet_id : ::String, "subnetId", required: true

    # The Availability Zone ID where the mount target is located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The ID of the file system.
    member file_system_id : ::String, "fileSystemId"

    # The IPv4 address of the mount target.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address of the mount target.
    member ipv6_address : ::String, "ipv6Address"

    # The ID of the network interface associated with the mount target.
    member network_interface_id : ::String, "networkInterfaceId"

    # The ID of the VPC where the mount target is located.
    member vpc_id : ::String, "vpcId"

    # The security groups associated with the mount target.
    member security_groups : ::Array(::String), "securityGroups"

    # The current status of the mount target.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the mount target status.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  class GetSynchronizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to retrieve
    # the synchronization configuration for.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    define_shape_methods
  end

  class GetSynchronizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of import data rules that control how data is imported from
    # S3 into the file system.
    member import_data_rules : ::Array(AWS::S3Files::ImportDataRule), "importDataRules", required: true

    # **Required.**
    # An array of expiration data rules that control when cached data
    # expires from the file system.
    member expiration_data_rules : ::Array(AWS::S3Files::ExpirationDataRule), "expirationDataRules", required: true

    # The version number of the synchronization configuration. Use this
    # value with `PutSynchronizationConfiguration` to ensure optimistic
    # concurrency control.
    member latest_version_number : ::Int32, "latestVersionNumber"

    define_shape_methods
  end

  # Specifies a rule that controls how data is imported from S3 into the
  # file system.
  class ImportDataRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 key prefix that scopes this import rule. Only objects with keys
    # beginning with this prefix are subject to the rule.
    member prefix : ::String, "prefix", required: true

    # **Required.**
    # The event that triggers data import. Valid values are
    # `ON_DIRECTORY_FIRST_ACCESS` (import when a directory is first
    # accessed) and `ON_FILE_ACCESS` (import when a file is accessed).
    member trigger : (AWS::S3Files::ImportTrigger | ::String), "trigger", converter: AWS::S3Files::Converters::ImportTrigger, required: true

    # **Required.**
    # The upper size limit in bytes for this import rule. Only objects with
    # a size strictly less than this value will have data imported into the
    # file system.
    member size_less_than : ::Int64, "sizeLessThan", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Files::ImportTrigger, ImportTrigger,
    {OnDirectoryFirstAccess, "ON_DIRECTORY_FIRST_ACCESS", ""},
    {OnFileAccess, "ON_FILE_ACCESS", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Files::IpAddressType, IpAddressType,
    {Ipv4Only, "IPV4_ONLY", ""},
    {Ipv6Only, "IPV6_ONLY", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::S3Files::LifeCycleState, LifeCycleState,
    {Available, "available", ""},
    {Creating, "creating", ""},
    {Deleting, "deleting", ""},
    {Deleted, "deleted", ""},
    {Error, "error", ""},
    {Updating, "updating", ""},
    {Misconfigured, "misconfigured", ""},
  )

  # Contains information about an S3 File System Access Point returned in
  # list operations.
  class ListAccessPointsDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access point.
    member access_point_arn : ::String, "accessPointArn", required: true

    # **Required.**
    # The ID of the access point.
    member access_point_id : ::String, "accessPointId", required: true

    # **Required.**
    # The ID of the S3 File System.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The current status of the access point.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState, required: true

    # **Required.**
    # The Amazon Web Services account ID of the access point owner.
    member owner_id : ::String, "ownerId", required: true

    # The POSIX identity configured for this access point.
    member posix_user : AWS::S3Files::PosixUser, "posixUser"

    # The root directory configuration for this access point.
    member root_directory : AWS::S3Files::RootDirectory, "rootDirectory"

    # The name of the access point.
    member name : ::String, "name"

    define_shape_methods
  end

  class ListAccessPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to list
    # access points for.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :query, wire: "fileSystemId"}

    # The maximum number of access points to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue listing
    # access points.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAccessPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of access point descriptions.
    member access_points : ::Array(AWS::S3Files::ListAccessPointsDescription), "accessPoints", required: true

    # A pagination token to use in a subsequent request if more results are
    # available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information about an S3 File System returned in list
  # operations.
  class ListFileSystemsDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the file system was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the file system.
    member file_system_arn : ::String, "fileSystemArn", required: true

    # **Required.**
    # The ID of the file system.
    member file_system_id : ::String, "fileSystemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The current status of the file system.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used for S3 access.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The Amazon Web Services account ID of the file system owner.
    member owner_id : ::String, "ownerId", required: true

    # The name of the file system.
    member name : ::String, "name"

    # Additional information about the file system status.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  class ListFileSystemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter to list only file systems associated with the
    # specified S3 bucket Amazon Resource Name (ARN). If provided, only file
    # systems that provide access to this bucket will be returned in the
    # response.
    member bucket : ::String, "bucket", ignore_serialize: true, http: {location: :query, wire: "bucket"}

    # The maximum number of file systems to return in a single response. If
    # not specified, up to 100 file systems are returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue listing
    # file systems.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFileSystemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of file system descriptions.
    member file_systems : ::Array(AWS::S3Files::ListFileSystemsDescription), "fileSystems", required: true

    # A pagination token to use in a subsequent request if more results are
    # available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information about a mount target returned in list operations.
  class ListMountTargetsDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the mount target.
    member mount_target_id : ::String, "mountTargetId", required: true

    # **Required.**
    # The Amazon Web Services account ID of the mount target owner.
    member owner_id : ::String, "ownerId", required: true

    # **Required.**
    # The ID of the subnet where the mount target is located.
    member subnet_id : ::String, "subnetId", required: true

    # The Availability Zone ID where the mount target is located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The ID of the S3 File System.
    member file_system_id : ::String, "fileSystemId"

    # The IPv4 address of the mount target.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address of the mount target.
    member ipv6_address : ::String, "ipv6Address"

    # The current status of the mount target.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the mount target status.
    member status_message : ::String, "statusMessage"

    # The ID of the network interface associated with the mount target.
    member network_interface_id : ::String, "networkInterfaceId"

    # The ID of the VPC where the mount target is located.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  class ListMountTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter to list only mount targets associated with the
    # specified S3 File System ID or Amazon Resource Name (ARN). If
    # provided, only mount targets for this file system will be returned in
    # the response.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, http: {location: :query, wire: "fileSystemId"}

    # Optional filter to list only mount targets associated with the
    # specified access point ID or Amazon Resource Name (ARN).
    member access_point_id : ::String, "accessPointId", ignore_serialize: true, http: {location: :query, wire: "accessPointId"}

    # The maximum number of mount targets to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue listing
    # mount targets.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMountTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of mount target descriptions.
    member mount_targets : ::Array(AWS::S3Files::ListMountTargetsDescription), "mountTargets", required: true

    # A pagination token to use in a subsequent request if more results are
    # available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # The maximum number of tags to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A pagination token returned from a previous call to continue listing
    # tags.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of tags associated with the resource.
    member tags : ::Array(AWS::S3Files::Tag), "tags"

    # A pagination token to use in a subsequent request if more results are
    # available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Describes a single endpoint that a client can use to mount an S3 File
  # System. An endpoint includes the network address, port, and mount token
  # for the connection.
  class MountSessionEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Availability Zone in which the endpoint is located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The IPv4 address to connect to for this endpoint.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address to connect to for this endpoint.
    member ipv6_address : ::String, "ipv6Address"

    # The port to connect to for this endpoint.
    member port : ::Int32, "port"

    # An opaque token that the client presents when it connects to this
    # endpoint to mount the file system. Treat the mount token as a
    # credential and keep it secret.
    member mount_token : ::String, "mountToken"

    # The time at which this endpoint was issued.
    member issued_at : ::Time, "issuedAt", converter: AWS::JSON::EpochSecondsConverter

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

  # Indicates whether the client connects to the file system from within the
  # Amazon Web Services Cloud (`AWS_NETWORK`). External network
  # (`EXTERNAL_NETWORK`) connections are not supported.
  ::AWS::Core.define_aws_enum(::AWS::S3Files::NetworkOrigin, NetworkOrigin,
    {AwsNetwork, "AWS_NETWORK", ""},
    {ExternalNetwork, "EXTERNAL_NETWORK", ""},
  )

  # Specifies the POSIX identity with uid, gid, and secondary group IDs for
  # user enforcement.
  class PosixUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The POSIX user ID.
    member uid : ::Int64, "uid", required: true

    # **Required.**
    # The POSIX group ID.
    member gid : ::Int64, "gid", required: true

    # An array of secondary POSIX group IDs.
    member secondary_gids : ::Array(::Int64), "secondaryGids"

    define_shape_methods
  end

  class PutFileSystemPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to apply
    # the resource policy to.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    # **Required.**
    # The JSON-formatted resource policy to apply to the file system. The
    # policy defines the permissions for accessing the file system. The
    # policy must be a valid JSON document that follows IAM policy syntax.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutFileSystemPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutSynchronizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the S3 File System to
    # configure synchronization for.
    member file_system_id : ::String, "fileSystemId", ignore_serialize: true, required: true, http: {location: :label, wire: "fileSystemId"}

    # The version number of the current synchronization configuration. Omit
    # this value when creating a synchronization configuration for the first
    # time. For subsequent updates, provide this value for optimistic
    # concurrency control. If the version number does not match the current
    # configuration, the request fails with a `ConflictException`.
    member latest_version_number : ::Int32, "latestVersionNumber"

    # **Required.**
    # An array of import data rules that control how data is imported from
    # S3 into the file system.
    member import_data_rules : ::Array(AWS::S3Files::ImportDataRule), "importDataRules", required: true

    # **Required.**
    # An array of expiration data rules that control when cached data
    # expires from the file system.
    member expiration_data_rules : ::Array(AWS::S3Files::ExpirationDataRule), "expirationDataRules", required: true

    define_shape_methods
  end

  class PutSynchronizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found. Verify that the resource exists
  # and that you have permission to access it.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the root directory path and optional creation permissions for
  # newly created directories.
  class RootDirectory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path to use as the root directory for the access point.
    member path : ::String, "path"

    # The permissions to set on newly created directories.
    member creation_permissions : AWS::S3Files::CreationPermissions, "creationPermissions"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service quota. Review your service quotas and
  # either delete resources or request a quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # A key-value pair for resource tagging.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key. The key can't start with `aws:`.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the resource to add tags to.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # An array of key-value pairs to add as tags to the resource.
    member tags : ::Array(AWS::S3Files::Tag), "tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled. Retry your request using exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the resource to remove tags
    # from.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # An array of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateMountTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the mount target to update.
    member mount_target_id : ::String, "mountTargetId", ignore_serialize: true, required: true, http: {location: :label, wire: "mountTargetId"}

    # **Required.**
    # An array of VPC security group IDs to associate with the mount
    # target's network interface. This replaces the existing security
    # groups. All security groups must belong to the same VPC as the mount
    # target's subnet.
    member security_groups : ::Array(::String), "securityGroups", required: true

    define_shape_methods
  end

  class UpdateMountTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the mount target owner.
    member owner_id : ::String, "ownerId", required: true

    # **Required.**
    # The ID of the mount target.
    member mount_target_id : ::String, "mountTargetId", required: true

    # **Required.**
    # The ID of the subnet where the mount target is located.
    member subnet_id : ::String, "subnetId", required: true

    # The Availability Zone ID where the mount target is located.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The ID of the S3 File System.
    member file_system_id : ::String, "fileSystemId"

    # The IPv4 address of the mount target.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address of the mount target.
    member ipv6_address : ::String, "ipv6Address"

    # The ID of the network interface associated with the mount target.
    member network_interface_id : ::String, "networkInterfaceId"

    # The ID of the VPC where the mount target is located.
    member vpc_id : ::String, "vpcId"

    # The security groups associated with the mount target.
    member security_groups : ::Array(::String), "securityGroups"

    # The current status of the mount target.
    member status : (AWS::S3Files::LifeCycleState | ::String), "status", converter: AWS::S3Files::Converters::LifeCycleState

    # Additional information about the mount target status.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the exception.
    member error_code : ::String, "errorCode"

    member message : ::String, "message"

    define_shape_methods
  end

  # The input parameters are not valid. Check the parameter values and try
  # again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
