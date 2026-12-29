require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EFS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("elasticfilesystem", config, sdk_id: "EFS")
    end

    # Creates an EFS access point. An access point is an
    # application-specific view into an EFS file system that applies an
    # operating system user and group, and a file system path, to any file
    # system request made through the access point. The operating system
    # user and group override any identity information provided by the NFS
    # client. The file system path is exposed as the access point's root
    # directory. Applications using the access point can only access data in
    # the application's own directory and any subdirectories. A file system
    # can have a maximum of 10,000 access points unless you request an
    # increase. To learn more, see [Mounting a file system using EFS access
    # points](https://docs.aws.amazon.com/efs/latest/ug/efs-access-points.html).
    #
    # **Note:**
    #
    # If multiple requests to create access points on the same file system
    # are sent in quick succession, and the file system is near the limit of
    # access points, you may experience a throttling response for these
    # requests. This is to ensure that the file system does not exceed the
    # stated access point limit.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:CreateAccessPoint` action.
    #
    # Access points can be tagged on creation. If tags are specified in the
    # creation action, IAM performs additional authorization on the
    # `elasticfilesystem:TagResource` action to verify if users have
    # permissions to create tags. Therefore, you must grant explicit
    # permissions to use the `elasticfilesystem:TagResource` action. For
    # more information, see [Granting permissions to tag resources during
    # creation](https://docs.aws.amazon.com/efs/latest/ug/using-tags-efs.html#supported-iam-actions-tagging.html).
    rest_operation create_access_point, "CreateAccessPoint", ::AWS::EFS::CreateAccessPointRequest, ::AWS::EFS::AccessPointDescription, "POST", "/2015-02-01/access-points",
      body: input.to_json, content_type: "application/json",
      errors: [AccessPointAlreadyExists, AccessPointLimitExceeded, BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError, ThrottlingException],
      idempotency_token: true

    # Creates a new, empty file system. The operation requires a creation
    # token in the request that Amazon EFS uses to ensure idempotent
    # creation (calling the operation with same creation token has no
    # effect). If a file system does not currently exist that is owned by
    # the caller's Amazon Web Services account with the specified creation
    # token, this operation does the following:
    #
    # - Creates a new, empty file system. The file system will have an
    #   Amazon EFS assigned ID, and an initial lifecycle state `creating`.
    # - Returns with the description of the created file system.
    #
    # Otherwise, this operation returns a `FileSystemAlreadyExists` error
    # with the ID of the existing file system.
    #
    # **Note:**
    #
    # For basic use cases, you can use a randomly generated UUID for the
    # creation token.
    #
    # The idempotent operation allows you to retry a `CreateFileSystem` call
    # without risk of creating an extra file system. This can happen when an
    # initial call fails in a way that leaves it uncertain whether or not a
    # file system was actually created. An example might be that a transport
    # level timeout occurred or your connection was reset. As long as you
    # use the same creation token, if the initial call had succeeded in
    # creating a file system, the client can learn of its existence from the
    # `FileSystemAlreadyExists` error.
    #
    # For more information, see [Creating a file
    # system](https://docs.aws.amazon.com/efs/latest/ug/creating-using-create-fs.html#creating-using-create-fs-part1)
    # in the *Amazon EFS User Guide*.
    #
    # **Note:**
    #
    # The `CreateFileSystem` call returns while the file system's lifecycle
    # state is still `creating`. You can check the file system creation
    # status by calling the DescribeFileSystems operation, which among other
    # things returns the file system state.
    #
    # This operation accepts an optional `PerformanceMode` parameter that
    # you choose for your file system. We recommend `generalPurpose`
    # `PerformanceMode` for all file systems. The `maxIO` mode is a previous
    # generation performance type that is designed for highly parallelized
    # workloads that can tolerate higher latencies than the `generalPurpose`
    # mode. `MaxIO` mode is not supported for One Zone file systems or file
    # systems that use Elastic throughput.
    #
    # The `PerformanceMode` can't be changed after the file system has been
    # created. For more information, see [Amazon EFS performance
    # modes](https://docs.aws.amazon.com/efs/latest/ug/performance.html#performancemodes.html).
    #
    # You can set the throughput mode for the file system using the
    # `ThroughputMode` parameter.
    #
    # After the file system is fully created, Amazon EFS sets its lifecycle
    # state to `available`, at which point you can create one or more mount
    # targets for the file system in your VPC. For more information, see
    # CreateMountTarget. You mount your Amazon EFS file system on an EC2
    # instances in your VPC by using the mount target. For more information,
    # see [Amazon EFS: How it
    # Works](https://docs.aws.amazon.com/efs/latest/ug/how-it-works.html).
    #
    # This operation requires permissions for the
    # `elasticfilesystem:CreateFileSystem` action.
    #
    # File systems can be tagged on creation. If tags are specified in the
    # creation action, IAM performs additional authorization on the
    # `elasticfilesystem:TagResource` action to verify if users have
    # permissions to create tags. Therefore, you must grant explicit
    # permissions to use the `elasticfilesystem:TagResource` action. For
    # more information, see [Granting permissions to tag resources during
    # creation](https://docs.aws.amazon.com/efs/latest/ug/using-tags-efs.html#supported-iam-actions-tagging.html).
    rest_operation create_file_system, "CreateFileSystem", ::AWS::EFS::CreateFileSystemRequest, ::AWS::EFS::FileSystemDescription, "POST", "/2015-02-01/file-systems",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemAlreadyExists, FileSystemLimitExceeded, InsufficientThroughputCapacity, InternalServerError, ThrottlingException, ThroughputLimitExceeded, UnsupportedAvailabilityZone],
      idempotency_token: true

    # Creates a mount session for an Amazon EFS file system and returns a
    # set of endpoints that you can use to mount the file system. Each
    # endpoint includes an IP address, a port, and a mount token that a
    # client presents when it connects to the endpoint.
    #
    # To create a mount session, the file system's lifecycle state must be
    # `available`. For more information, see DescribeFileSystems.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:CreateMountSession` action.
    rest_operation create_mount_session, "CreateMountSession", ::AWS::EFS::CreateMountSessionRequest, ::AWS::EFS::CreateMountSessionResponse, "POST", "/2015-02-01/file-systems/{FileSystemId}/mount-sessions", path_shape: "CreateMountSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates a mount target for a file system. You can then mount the file
    # system on EC2 instances by using the mount target. For more
    # information about mount targets, see [Managing mount
    # targets](https://docs.aws.amazon.com/efs/latest/ug/accessing-fs.html).
    #
    # To create a mount target for an EFS file system, the file system's
    # lifecycle state must be `available`. For more information, see
    # DescribeFileSystems.
    #
    # After creating the mount target, Amazon EFS returns a response that
    # includes a `MountTargetId` and an IP address (`IpAddress` or
    # `Ipv6Address`). You use this IP address when mounting the file system
    # in an EC2 instance. You can also use the mount target's DNS name when
    # mounting the file system. The EC2 instance on which you mount the file
    # system by using the mount target can resolve the mount target's DNS
    # name to its IP address. For more information, see [How Amazon EFS
    # works](https://docs.aws.amazon.com/efs/latest/ug/how-it-works.html).
    #
    # Note that you can create mount targets for a file system in only one
    # VPC, and there can be only one mount target per Availability Zone. For
    # more information, see [Creating mount
    # targets](https://docs.aws.amazon.com/efs/latest/ug/manage-fs-access-create-delete-mount-targets.html).
    #
    # If the request satisfies the requirements, Amazon EFS does the
    # following:
    #
    # - Creates a new mount target in the specified subnet.
    # - Creates a new network interface in the subnet with the folowing: The
    #   description `Mount target fsmt-id for file system fs-id` where
    #   `fsmt-id` is the mount target ID, and `fs-id` is the `FileSystemId`.
    # - The `requesterManaged` property of the network interface set to
    #   `true`, and the `requesterId` value set to `EFS`.
    #
    # Each mount target has one corresponding requester-managed EC2 network
    # interface. After the network interface is created, Amazon EFS sets the
    # `NetworkInterfaceId` field in the mount target's description to the
    # network interface ID, and the IP address to its address. If network
    # interface creation fails, the entire `CreateMountTarget` operation
    # fails.
    #
    # **Note:**
    #
    # The `CreateMountTarget` call returns only after creating the network
    # interface, but while the mount target state is still `creating`, you
    # can check the mount target creation status by calling the
    # DescribeMountTargets operation, which among other things returns the
    # mount target state.
    #
    # This operation requires permissions for the following action on the
    # file system:
    #
    # - `elasticfilesystem:CreateMountTarget`
    #
    # Unless you use the [Amazon EFS service-linked
    # role](https://docs.aws.amazon.com/efs/latest/ug/using-service-linked-roles.html),
    # which performs these actions on your behalf by default, this operation
    # also requires permissions for the following Amazon EC2 actions:
    #
    # - `ec2:DescribeSubnets`
    # - `ec2:DescribeNetworkInterfaces`
    # - `ec2:CreateNetworkInterface`
    rest_operation create_mount_target, "CreateMountTarget", ::AWS::EFS::CreateMountTargetRequest, ::AWS::EFS::MountTargetDescription, "POST", "/2015-02-01/mount-targets",
      body: input.to_json, content_type: "application/json",
      errors: [AvailabilityZonesMismatch, BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError, IpAddressInUse, MountTargetConflict, NetworkInterfaceLimitExceeded, NoFreeAddressesInSubnet, SecurityGroupLimitExceeded, SecurityGroupNotFound, SubnetNotFound, ThrottlingException, UnsupportedAvailabilityZone]

    # Creates a replication conﬁguration to either a new or existing EFS
    # file system. For more information, see [Amazon EFS
    # replication](https://docs.aws.amazon.com/efs/latest/ug/efs-replication.html)
    # in the *Amazon EFS User Guide*. The replication configuration
    # specifies the following:
    #
    # - **Source file system** – The EFS file system that you want to
    #   replicate.
    # - **Destination file system** – The destination file system to which
    #   the source file system is replicated. There can only be one
    #   destination file system in a replication configuration. A file
    #   system can be part of only one replication configuration. The
    #   destination parameters for the replication configuration depend on
    #   whether you are replicating to a new file system or to an existing
    #   file system, and if you are replicating across Amazon Web Services
    #   accounts. See DestinationToCreate for more information.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:CreateReplicationConfiguration` action.
    # Additionally, other permissions are required depending on how you are
    # replicating file systems. For more information, see [Required
    # permissions for
    # replication](https://docs.aws.amazon.com/efs/latest/ug/efs-replication.html#efs-replication-permissions)
    # in the *Amazon EFS User Guide*.
    rest_operation create_replication_configuration, "CreateReplicationConfiguration", ::AWS::EFS::CreateReplicationConfigurationRequest, ::AWS::EFS::ReplicationConfigurationDescription, "POST", "/2015-02-01/file-systems/{SourceFileSystemId}/replication-configuration", path_shape: "CreateReplicationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, ConflictException, FileSystemLimitExceeded, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InsufficientThroughputCapacity, InternalServerError, ReplicationNotFound, ThroughputLimitExceeded, UnsupportedAvailabilityZone, ValidationException]

    # **Deprecated.** Use TagResource.
    #
    # **Note:**
    #
    # DEPRECATED - `CreateTags` is deprecated and not maintained. To create
    # tags for EFS resources, use the API action.
    #
    # Creates or overwrites tags associated with a file system. Each tag is
    # a key-value pair. If a tag key specified in the request already exists
    # on the file system, this operation overwrites its value with the value
    # provided in the request. If you add the `Name` tag to your file
    # system, Amazon EFS returns it in the response to the
    # DescribeFileSystems operation.
    #
    # This operation requires permission for the
    # `elasticfilesystem:CreateTags` action.
    @[Deprecated("Use TagResource.")]
    rest_operation create_tags, "CreateTags", ::AWS::EFS::CreateTagsRequest, nil, "POST", "/2015-02-01/create-tags/{FileSystemId}", return_type: Nil, path_shape: "CreateTagsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, InternalServerError]

    # Deletes the specified access point. After deletion is complete, new
    # clients can no longer connect to the access points. Clients connected
    # to the access point at the time of deletion will continue to function
    # until they terminate their connection.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DeleteAccessPoint` action.
    rest_operation delete_access_point, "DeleteAccessPoint", ::AWS::EFS::DeleteAccessPointRequest, nil, "DELETE", "/2015-02-01/access-points/{AccessPointId}", return_type: Nil, path_shape: "DeleteAccessPointRequest",
      errors: [AccessPointNotFound, BadRequest, InternalServerError]

    # Deletes a file system, permanently severing access to its contents.
    # Upon return, the file system no longer exists and you can't access any
    # contents of the deleted file system.
    #
    # You need to manually delete mount targets attached to a file system
    # before you can delete an EFS file system. This step is performed for
    # you when you use the Amazon Web Services console to delete a file
    # system.
    #
    # **Note:**
    #
    # You cannot delete a file system that is part of an EFS replication
    # configuration. You need to delete the replication configuration first.
    #
    # You can't delete a file system that is in use. That is, if the file
    # system has any mount targets, you must first delete them. For more
    # information, see DescribeMountTargets and DeleteMountTarget.
    #
    # **Note:**
    #
    # The `DeleteFileSystem` call returns while the file system state is
    # still `deleting`. You can check the file system deletion status by
    # calling the DescribeFileSystems operation, which returns a list of
    # file systems in your account. If you pass file system ID or creation
    # token for the deleted file system, the DescribeFileSystems returns a
    # `404 FileSystemNotFound` error.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DeleteFileSystem` action.
    rest_operation delete_file_system, "DeleteFileSystem", ::AWS::EFS::DeleteFileSystemRequest, nil, "DELETE", "/2015-02-01/file-systems/{FileSystemId}", return_type: Nil, path_shape: "DeleteFileSystemRequest",
      errors: [BadRequest, FileSystemInUse, FileSystemNotFound, InternalServerError]

    # Deletes the `FileSystemPolicy` for the specified file system. The
    # default `FileSystemPolicy` goes into effect once the existing policy
    # is deleted. For more information about the default file system policy,
    # see [Using Resource-based Policies with
    # EFS](https://docs.aws.amazon.com/efs/latest/ug/res-based-policies-efs.html).
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DeleteFileSystemPolicy` action.
    rest_operation delete_file_system_policy, "DeleteFileSystemPolicy", ::AWS::EFS::DeleteFileSystemPolicyRequest, nil, "DELETE", "/2015-02-01/file-systems/{FileSystemId}/policy", return_type: Nil, path_shape: "DeleteFileSystemPolicyRequest",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError]

    # Deletes the specified mount target.
    #
    # This operation forcibly breaks any mounts of the file system by using
    # the mount target that is being deleted, which might disrupt instances
    # or applications using those mounts. To avoid applications getting cut
    # off abruptly, you might consider unmounting any mounts of the mount
    # target, if feasible. The operation also deletes the associated network
    # interface. Uncommitted writes might be lost, but breaking a mount
    # target using this operation does not corrupt the file system itself.
    # The file system you created remains. You can mount an EC2 instance in
    # your VPC by using another mount target.
    #
    # This operation requires permissions for the following action on the
    # file system:
    #
    # - `elasticfilesystem:DeleteMountTarget`
    #
    # **Note:**
    #
    # The `DeleteMountTarget` call returns while the mount target state is
    # still `deleting`. You can check the mount target deletion by calling
    # the DescribeMountTargets operation, which returns a list of mount
    # target descriptions for the given file system.
    #
    # Unless you use the [Amazon EFS service-linked
    # role](https://docs.aws.amazon.com/efs/latest/ug/using-service-linked-roles.html),
    # which performs this action on your behalf by default, this operation
    # also requires permissions for the following Amazon EC2 action on the
    # mount target's network interface:
    #
    # - `ec2:DeleteNetworkInterface`
    rest_operation delete_mount_target, "DeleteMountTarget", ::AWS::EFS::DeleteMountTargetRequest, nil, "DELETE", "/2015-02-01/mount-targets/{MountTargetId}", return_type: Nil, path_shape: "DeleteMountTargetRequest",
      errors: [BadRequest, DependencyTimeout, InternalServerError, MountTargetNotFound, ThrottlingException]

    # Deletes a replication configuration. Deleting a replication
    # configuration ends the replication process. After a replication
    # configuration is deleted, the destination file system becomes
    # `Writeable` and its replication overwrite protection is re-enabled.
    # For more information, see [Delete a replication
    # configuration](https://docs.aws.amazon.com/efs/latest/ug/delete-replications.html).
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DeleteReplicationConfiguration` action.
    rest_operation delete_replication_configuration, "DeleteReplicationConfiguration", ::AWS::EFS::DeleteReplicationConfigurationRequest, nil, "DELETE", "/2015-02-01/file-systems/{SourceFileSystemId}/replication-configuration", return_type: Nil, path_shape: "DeleteReplicationConfigurationRequest",
      errors: [BadRequest, FileSystemNotFound, InternalServerError, ReplicationNotFound, ThrottlingException]

    # **Deprecated.** Use UntagResource.
    #
    # **Note:**
    #
    # DEPRECATED - `DeleteTags` is deprecated and not maintained. To remove
    # tags from EFS resources, use the API action.
    #
    # Deletes the specified tags from a file system. If the `DeleteTags`
    # request includes a tag key that doesn't exist, Amazon EFS ignores it
    # and doesn't cause an error. For more information about tags and
    # related restrictions, see [Tag
    # restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management User Guide*.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DeleteTags` action.
    @[Deprecated("Use UntagResource.")]
    rest_operation delete_tags, "DeleteTags", ::AWS::EFS::DeleteTagsRequest, nil, "POST", "/2015-02-01/delete-tags/{FileSystemId}", return_type: Nil, path_shape: "DeleteTagsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, InternalServerError]

    # Returns the description of a specific Amazon EFS access point if the
    # `AccessPointId` is provided. If you provide an EFS `FileSystemId`, it
    # returns descriptions of all access points for that file system. You
    # can provide either an `AccessPointId` or a `FileSystemId` in the
    # request, but not both.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeAccessPoints` action.
    rest_operation describe_access_points, "DescribeAccessPoints", ::AWS::EFS::DescribeAccessPointsRequest, ::AWS::EFS::DescribeAccessPointsResponse, "GET", "/2015-02-01/access-points",
      errors: [AccessPointNotFound, BadRequest, FileSystemNotFound, InternalServerError]

    # Returns the account preferences settings for the Amazon Web Services
    # account associated with the user making the request, in the current
    # Amazon Web Services Region.
    rest_operation describe_account_preferences, "DescribeAccountPreferences", ::AWS::EFS::DescribeAccountPreferencesRequest, ::AWS::EFS::DescribeAccountPreferencesResponse, "GET", "/2015-02-01/account-preferences",
      errors: [InternalServerError]

    # Returns the backup policy for the specified EFS file system.
    rest_operation describe_backup_policy, "DescribeBackupPolicy", ::AWS::EFS::DescribeBackupPolicyRequest, ::AWS::EFS::BackupPolicyDescription, "GET", "/2015-02-01/file-systems/{FileSystemId}/backup-policy", path_shape: "DescribeBackupPolicyRequest",
      errors: [BadRequest, FileSystemNotFound, InternalServerError, PolicyNotFound, ValidationException]

    # Returns the `FileSystemPolicy` for the specified EFS file system.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeFileSystemPolicy` action.
    rest_operation describe_file_system_policy, "DescribeFileSystemPolicy", ::AWS::EFS::DescribeFileSystemPolicyRequest, ::AWS::EFS::FileSystemPolicyDescription, "GET", "/2015-02-01/file-systems/{FileSystemId}/policy", path_shape: "DescribeFileSystemPolicyRequest",
      errors: [BadRequest, FileSystemNotFound, InternalServerError, PolicyNotFound]

    # Returns the description of a specific Amazon EFS file system if either
    # the file system `CreationToken` or the `FileSystemId` is provided.
    # Otherwise, it returns descriptions of all file systems owned by the
    # caller's Amazon Web Services account in the Amazon Web Services Region
    # of the endpoint that you're calling.
    #
    # When retrieving all file system descriptions, you can optionally
    # specify the `MaxItems` parameter to limit the number of descriptions
    # in a response. This number is automatically set to 100. If more file
    # system descriptions remain, Amazon EFS returns a `NextMarker`, an
    # opaque token, in the response. In this case, you should send a
    # subsequent request with the `Marker` request parameter set to the
    # value of `NextMarker`.
    #
    # To retrieve a list of your file system descriptions, this operation is
    # used in an iterative process, where `DescribeFileSystems` is called
    # first without the `Marker` and then the operation continues to call it
    # with the `Marker` parameter set to the value of the `NextMarker` from
    # the previous response until the response has no `NextMarker`.
    #
    # The order of file systems returned in the response of one
    # `DescribeFileSystems` call and the order of file systems returned
    # across the responses of a multi-call iteration is unspecified.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeFileSystems` action.
    rest_operation describe_file_systems, "DescribeFileSystems", ::AWS::EFS::DescribeFileSystemsRequest, ::AWS::EFS::DescribeFileSystemsResponse, "GET", "/2015-02-01/file-systems",
      errors: [BadRequest, FileSystemNotFound, InternalServerError]

    # Returns the current `LifecycleConfiguration` object for the specified
    # EFS file system. Lifecycle management uses the
    # `LifecycleConfiguration` object to identify when to move files between
    # storage classes. For a file system without a `LifecycleConfiguration`
    # object, the call returns an empty array in the response.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeLifecycleConfiguration` operation.
    rest_operation describe_lifecycle_configuration, "DescribeLifecycleConfiguration", ::AWS::EFS::DescribeLifecycleConfigurationRequest, ::AWS::EFS::LifecycleConfigurationDescription, "GET", "/2015-02-01/file-systems/{FileSystemId}/lifecycle-configuration", path_shape: "DescribeLifecycleConfigurationRequest",
      errors: [BadRequest, FileSystemNotFound, InternalServerError]

    # Returns the descriptions of all the current mount targets, or a
    # specific mount target, for a file system. When requesting all of the
    # current mount targets, the order of mount targets returned in the
    # response is unspecified.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeMountTargets` action, on either the file
    # system ID that you specify in `FileSystemId`, or on the file system of
    # the mount target that you specify in `MountTargetId`.
    #
    # The corresponding CLI command is `describe-mount-targets`.
    rest_operation describe_mount_targets, "DescribeMountTargets", ::AWS::EFS::DescribeMountTargetsRequest, ::AWS::EFS::DescribeMountTargetsResponse, "GET", "/2015-02-01/mount-targets",
      errors: [AccessPointNotFound, BadRequest, FileSystemNotFound, InternalServerError, MountTargetNotFound]

    # Returns the security groups currently in effect for a mount target.
    # This operation requires that the network interface of the mount target
    # has been created and the lifecycle state of the mount target is not
    # `deleted`.
    #
    # This operation requires permissions for the following actions:
    #
    # - `elasticfilesystem:DescribeMountTargetSecurityGroups` action on the
    #   mount target's file system.
    # - `ec2:DescribeNetworkInterfaceAttribute` action on the mount target's
    #   network interface.
    rest_operation describe_mount_target_security_groups, "DescribeMountTargetSecurityGroups", ::AWS::EFS::DescribeMountTargetSecurityGroupsRequest, ::AWS::EFS::DescribeMountTargetSecurityGroupsResponse, "GET", "/2015-02-01/mount-targets/{MountTargetId}/security-groups", path_shape: "DescribeMountTargetSecurityGroupsRequest",
      errors: [BadRequest, IncorrectMountTargetState, InternalServerError, MountTargetNotFound]

    # Retrieves the replication configuration for a specific file system. If
    # a file system is not specified, all of the replication configurations
    # for the Amazon Web Services account in an Amazon Web Services Region
    # are retrieved.
    rest_operation describe_replication_configurations, "DescribeReplicationConfigurations", ::AWS::EFS::DescribeReplicationConfigurationsRequest, ::AWS::EFS::DescribeReplicationConfigurationsResponse, "GET", "/2015-02-01/file-systems/replication-configurations",
      errors: [BadRequest, FileSystemNotFound, InternalServerError, ReplicationNotFound, ValidationException]

    # **Deprecated.** Use ListTagsForResource.
    #
    # **Note:**
    #
    # DEPRECATED - The `DescribeTags` action is deprecated and not
    # maintained. To view tags associated with EFS resources, use the
    # `ListTagsForResource` API action.
    #
    # Returns the tags associated with a file system. The order of tags
    # returned in the response of one `DescribeTags` call and the order of
    # tags returned across the responses of a multiple-call iteration (when
    # using pagination) is unspecified.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeTags` action.
    @[Deprecated("Use ListTagsForResource.")]
    rest_operation describe_tags, "DescribeTags", ::AWS::EFS::DescribeTagsRequest, ::AWS::EFS::DescribeTagsResponse, "GET", "/2015-02-01/tags/{FileSystemId}", path_shape: "DescribeTagsRequest",
      errors: [BadRequest, FileSystemNotFound, InternalServerError]

    # Lists all tags for a top-level EFS resource. You must provide the ID
    # of the resource that you want to retrieve the tags for.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:DescribeAccessPoints` action.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EFS::ListTagsForResourceRequest, ::AWS::EFS::ListTagsForResourceResponse, "GET", "/2015-02-01/resource-tags/{ResourceId}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessPointNotFound, BadRequest, FileSystemNotFound, InternalServerError]

    # Modifies the set of security groups in effect for a mount target.
    #
    # When you create a mount target, Amazon EFS also creates a new network
    # interface. For more information, see CreateMountTarget. This operation
    # replaces the security groups in effect for the network interface
    # associated with a mount target, with the `SecurityGroups` provided in
    # the request. This operation requires that the network interface of the
    # mount target has been created and the lifecycle state of the mount
    # target is not `deleted`.
    #
    # The operation requires permissions for the following actions:
    #
    # - `elasticfilesystem:ModifyMountTargetSecurityGroups` action on the
    #   mount target's file system.
    # - `ec2:ModifyNetworkInterfaceAttribute` action on the mount target's
    #   network interface. Unless you use the [Amazon EFS service-linked
    #   role](https://docs.aws.amazon.com/efs/latest/ug/using-service-linked-roles.html),
    #   which performs this action on your behalf by default, you must have
    #   this permission.
    rest_operation modify_mount_target_security_groups, "ModifyMountTargetSecurityGroups", ::AWS::EFS::ModifyMountTargetSecurityGroupsRequest, nil, "PUT", "/2015-02-01/mount-targets/{MountTargetId}/security-groups", return_type: Nil, path_shape: "ModifyMountTargetSecurityGroupsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, IncorrectMountTargetState, InternalServerError, MountTargetNotFound, SecurityGroupLimitExceeded, SecurityGroupNotFound, ThrottlingException]

    # Use this operation to set the account preference in the current Amazon
    # Web Services Region to use long 17 character (63 bit) or short 8
    # character (32 bit) resource IDs for new EFS file system and mount
    # target resources. All existing resource IDs are not affected by any
    # changes you make. You can set the ID preference during the opt-in
    # period as EFS transitions to long resource IDs. For more information,
    # see [Managing Amazon EFS resource
    # IDs](https://docs.aws.amazon.com/efs/latest/ug/manage-efs-resource-ids.html).
    #
    # **Note:**
    #
    # Starting in October, 2021, you will receive an error if you try to set
    # the account preference to use the short 8 character format resource
    # ID. Contact Amazon Web Services support if you receive an error and
    # must use short IDs for file system and mount target resources.
    rest_operation put_account_preferences, "PutAccountPreferences", ::AWS::EFS::PutAccountPreferencesRequest, ::AWS::EFS::PutAccountPreferencesResponse, "PUT", "/2015-02-01/account-preferences",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, InternalServerError]

    # Updates the file system's backup policy. Use this action to start or
    # stop automatic backups of the file system.
    rest_operation put_backup_policy, "PutBackupPolicy", ::AWS::EFS::PutBackupPolicyRequest, ::AWS::EFS::BackupPolicyDescription, "PUT", "/2015-02-01/file-systems/{FileSystemId}/backup-policy", path_shape: "PutBackupPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError, ValidationException]

    # Applies an Amazon EFS `FileSystemPolicy` to an Amazon EFS file system.
    # A file system policy is an IAM resource-based policy and can contain
    # multiple policy statements. A file system always has exactly one file
    # system policy, which can be the default policy or an explicit policy
    # set or updated using this API operation. EFS file system policies have
    # a 20,000 character limit. When an explicit policy is set, it overrides
    # the default policy. For more information about the default file system
    # policy, see [Default EFS file system
    # policy](https://docs.aws.amazon.com/efs/latest/ug/iam-access-control-nfs-efs.html#default-filesystempolicy).
    #
    # **Note:**
    #
    # EFS file system policies have a 20,000 character limit.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:PutFileSystemPolicy` action.
    rest_operation put_file_system_policy, "PutFileSystemPolicy", ::AWS::EFS::PutFileSystemPolicyRequest, ::AWS::EFS::FileSystemPolicyDescription, "PUT", "/2015-02-01/file-systems/{FileSystemId}/policy", path_shape: "PutFileSystemPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError, InvalidPolicyException]

    # Use this action to manage storage for your file system. A
    # `LifecycleConfiguration` consists of one or more `LifecyclePolicy`
    # objects that define the following:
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
    #
    # - **`TransitionToPrimaryStorageClass`** – Whether to move files in
    #   the file system back to primary storage (Standard storage class)
    #   after they are accessed in IA or Archive storage.
    #
    # For more information, see [Managing file system
    # storage](https://docs.aws.amazon.com/efs/latest/ug/lifecycle-management-efs.html).
    #
    # Each Amazon EFS file system supports one lifecycle configuration,
    # which applies to all files in the file system. If a
    # `LifecycleConfiguration` object already exists for the specified file
    # system, a `PutLifecycleConfiguration` call modifies the existing
    # configuration. A `PutLifecycleConfiguration` call with an empty
    # `LifecyclePolicies` array in the request body deletes any existing
    # `LifecycleConfiguration`. In the request, specify the following:
    #
    # - The ID for the file system for which you are enabling, disabling, or
    #   modifying lifecycle management.
    # - A `LifecyclePolicies` array of `LifecyclePolicy` objects that define
    #   when to move files to IA storage, to Archive storage, and back to
    #   primary storage. Amazon EFS requires that each `LifecyclePolicy`
    #   object have only have a single transition, so the
    #   `LifecyclePolicies` array needs to be structured with separate
    #   `LifecyclePolicy` objects. See the example requests in the following
    #   section for more information.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:PutLifecycleConfiguration` operation.
    #
    # To apply a `LifecycleConfiguration` object to an encrypted file
    # system, you need the same Key Management Service permissions as when
    # you created the encrypted file system.
    rest_operation put_lifecycle_configuration, "PutLifecycleConfiguration", ::AWS::EFS::PutLifecycleConfigurationRequest, ::AWS::EFS::LifecycleConfigurationDescription, "PUT", "/2015-02-01/file-systems/{FileSystemId}/lifecycle-configuration", path_shape: "PutLifecycleConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InternalServerError]

    # Creates a tag for an EFS resource. You can create tags for EFS file
    # systems and access points using this API operation.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:TagResource` action.
    rest_operation tag_resource, "TagResource", ::AWS::EFS::TagResourceRequest, nil, "POST", "/2015-02-01/resource-tags/{ResourceId}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessPointNotFound, BadRequest, FileSystemNotFound, InternalServerError]

    # Removes tags from an EFS resource. You can remove tags from EFS file
    # systems and access points using this API operation.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:UntagResource` action.
    rest_operation untag_resource, "UntagResource", ::AWS::EFS::UntagResourceRequest, nil, "DELETE", "/2015-02-01/resource-tags/{ResourceId}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessPointNotFound, BadRequest, FileSystemNotFound, InternalServerError]

    # Updates the throughput mode or the amount of provisioned throughput of
    # an existing file system.
    rest_operation update_file_system, "UpdateFileSystem", ::AWS::EFS::UpdateFileSystemRequest, ::AWS::EFS::FileSystemDescription, "PUT", "/2015-02-01/file-systems/{FileSystemId}", path_shape: "UpdateFileSystemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InsufficientThroughputCapacity, InternalServerError, ThroughputLimitExceeded, TooManyRequests]

    # Updates protection on the file system.
    #
    # This operation requires permissions for the
    # `elasticfilesystem:UpdateFileSystemProtection` action.
    rest_operation update_file_system_protection, "UpdateFileSystemProtection", ::AWS::EFS::UpdateFileSystemProtectionRequest, ::AWS::EFS::FileSystemProtectionDescription, "PUT", "/2015-02-01/file-systems/{FileSystemId}/protection", path_shape: "UpdateFileSystemProtectionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequest, FileSystemNotFound, IncorrectFileSystemLifeCycleState, InsufficientThroughputCapacity, InternalServerError, ReplicationAlreadyExists, ThroughputLimitExceeded, TooManyRequests]

    def describe_access_points_pages(input : DescribeAccessPointsRequest) : ::Iterator(DescribeAccessPointsResponse)
      Paginators::DescribeAccessPoints.new(self, input)
    end

    define_kwargs_overload(:describe_access_points_pages, DescribeAccessPointsRequest, ::Iterator(DescribeAccessPointsResponse))

    def describe_access_points_each_item(input : DescribeAccessPointsRequest) : ::Iterator(AccessPointDescription)
      describe_access_points_pages(input).flat_map do |page|
        page.access_points || ::Array(AccessPointDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_access_points_each_item, DescribeAccessPointsRequest, ::Iterator(AccessPointDescription))

    def describe_file_systems_pages(input : DescribeFileSystemsRequest) : ::Iterator(DescribeFileSystemsResponse)
      Paginators::DescribeFileSystems.new(self, input)
    end

    define_kwargs_overload(:describe_file_systems_pages, DescribeFileSystemsRequest, ::Iterator(DescribeFileSystemsResponse))

    def describe_file_systems_each_item(input : DescribeFileSystemsRequest) : ::Iterator(FileSystemDescription)
      describe_file_systems_pages(input).flat_map do |page|
        page.file_systems || ::Array(FileSystemDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_file_systems_each_item, DescribeFileSystemsRequest, ::Iterator(FileSystemDescription))

    def describe_mount_targets_pages(input : DescribeMountTargetsRequest) : ::Iterator(DescribeMountTargetsResponse)
      Paginators::DescribeMountTargets.new(self, input)
    end

    define_kwargs_overload(:describe_mount_targets_pages, DescribeMountTargetsRequest, ::Iterator(DescribeMountTargetsResponse))

    def describe_mount_targets_each_item(input : DescribeMountTargetsRequest) : ::Iterator(MountTargetDescription)
      describe_mount_targets_pages(input).flat_map do |page|
        page.mount_targets || ::Array(MountTargetDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_mount_targets_each_item, DescribeMountTargetsRequest, ::Iterator(MountTargetDescription))

    def describe_replication_configurations_pages(input : DescribeReplicationConfigurationsRequest) : ::Iterator(DescribeReplicationConfigurationsResponse)
      Paginators::DescribeReplicationConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_replication_configurations_pages, DescribeReplicationConfigurationsRequest, ::Iterator(DescribeReplicationConfigurationsResponse))

    def describe_replication_configurations_each_item(input : DescribeReplicationConfigurationsRequest) : ::Iterator(ReplicationConfigurationDescription)
      describe_replication_configurations_pages(input).flat_map do |page|
        page.replications || ::Array(ReplicationConfigurationDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_configurations_each_item, DescribeReplicationConfigurationsRequest, ::Iterator(ReplicationConfigurationDescription))

    def describe_tags_pages(input : DescribeTagsRequest) : ::Iterator(DescribeTagsResponse)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsRequest, ::Iterator(DescribeTagsResponse))

    def describe_tags_each_item(input : DescribeTagsRequest) : ::Iterator(Tag)
      describe_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsRequest, ::Iterator(Tag))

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
      {name: :create_access_point, input: CreateAccessPointRequest, output: AccessPointDescription, kind: :request},
      {name: :create_file_system, input: CreateFileSystemRequest, output: FileSystemDescription, kind: :request},
      {name: :create_mount_session, input: CreateMountSessionRequest, output: CreateMountSessionResponse, kind: :request},
      {name: :create_mount_target, input: CreateMountTargetRequest, output: MountTargetDescription, kind: :request},
      {name: :create_replication_configuration, input: CreateReplicationConfigurationRequest, output: ReplicationConfigurationDescription, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: Nil, kind: :request},
      {name: :delete_access_point, input: DeleteAccessPointRequest, output: Nil, kind: :request},
      {name: :delete_file_system, input: DeleteFileSystemRequest, output: Nil, kind: :request},
      {name: :delete_file_system_policy, input: DeleteFileSystemPolicyRequest, output: Nil, kind: :request},
      {name: :delete_mount_target, input: DeleteMountTargetRequest, output: Nil, kind: :request},
      {name: :delete_replication_configuration, input: DeleteReplicationConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: Nil, kind: :request},
      {name: :describe_access_points, input: DescribeAccessPointsRequest, output: DescribeAccessPointsResponse, kind: :request},
      {name: :describe_account_preferences, input: DescribeAccountPreferencesRequest, output: DescribeAccountPreferencesResponse, kind: :request},
      {name: :describe_backup_policy, input: DescribeBackupPolicyRequest, output: BackupPolicyDescription, kind: :request},
      {name: :describe_file_system_policy, input: DescribeFileSystemPolicyRequest, output: FileSystemPolicyDescription, kind: :request},
      {name: :describe_file_systems, input: DescribeFileSystemsRequest, output: DescribeFileSystemsResponse, kind: :request},
      {name: :describe_lifecycle_configuration, input: DescribeLifecycleConfigurationRequest, output: LifecycleConfigurationDescription, kind: :request},
      {name: :describe_mount_targets, input: DescribeMountTargetsRequest, output: DescribeMountTargetsResponse, kind: :request},
      {name: :describe_mount_target_security_groups, input: DescribeMountTargetSecurityGroupsRequest, output: DescribeMountTargetSecurityGroupsResponse, kind: :request},
      {name: :describe_replication_configurations, input: DescribeReplicationConfigurationsRequest, output: DescribeReplicationConfigurationsResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :modify_mount_target_security_groups, input: ModifyMountTargetSecurityGroupsRequest, output: Nil, kind: :request},
      {name: :put_account_preferences, input: PutAccountPreferencesRequest, output: PutAccountPreferencesResponse, kind: :request},
      {name: :put_backup_policy, input: PutBackupPolicyRequest, output: BackupPolicyDescription, kind: :request},
      {name: :put_file_system_policy, input: PutFileSystemPolicyRequest, output: FileSystemPolicyDescription, kind: :request},
      {name: :put_lifecycle_configuration, input: PutLifecycleConfigurationRequest, output: LifecycleConfigurationDescription, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_file_system, input: UpdateFileSystemRequest, output: FileSystemDescription, kind: :request},
      {name: :update_file_system_protection, input: UpdateFileSystemProtectionRequest, output: FileSystemProtectionDescription, kind: :request},
    }
  end
end
