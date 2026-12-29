require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudHSMV2
  # Contains information about a backup of an CloudHSM cluster. All backup
  # objects contain the `BackupId`, `BackupState`, `ClusterId`, and
  # `CreateTimestamp` parameters. Backups that were copied into a
  # destination region additionally contain the `CopyTimestamp`,
  # `SourceBackup`, `SourceCluster`, and `SourceRegion` parameters. A backup
  # that is pending deletion will include the `DeleteTimestamp` parameter.
  class Backup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the backup.
    member backup_id : ::String, "BackupId", required: true

    # The Amazon Resource Name (ARN) of the backup.
    member backup_arn : ::String, "BackupArn"

    # The state of the backup.
    member backup_state : (AWS::CloudHSMV2::BackupState | ::String), "BackupState", converter: AWS::CloudHSMV2::Converters::BackupState

    # The identifier (ID) of the cluster that was backed up.
    member cluster_id : ::String, "ClusterId"

    # The date and time when the backup was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the backup was copied from a source backup.
    member copy_timestamp : ::Time, "CopyTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the service should exempt a backup from the
    # retention policy for the cluster. `True` exempts a backup from the
    # retention policy. `False` means the service applies the backup
    # retention policy defined at the cluster.
    member never_expires : ::Bool, "NeverExpires"

    # The AWS Region that contains the source backup from which the new
    # backup was copied.
    member source_region : ::String, "SourceRegion"

    # The identifier (ID) of the source backup from which the new backup was
    # copied.
    member source_backup : ::String, "SourceBackup"

    # The identifier (ID) of the cluster containing the source backup from
    # which the new backup was copied.
    member source_cluster : ::String, "SourceCluster"

    # The date and time when the backup will be permanently deleted.
    member delete_timestamp : ::Time, "DeleteTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The list of tags for the backup.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList"

    # The HSM type used to create the backup.
    member hsm_type : ::String, "HsmType"

    # The mode of the cluster that was backed up.
    member mode : (AWS::CloudHSMV2::ClusterMode | ::String), "Mode", converter: AWS::CloudHSMV2::Converters::ClusterMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::BackupPolicy, BackupPolicy,
    {Default, "DEFAULT", ""},
  )

  # A policy that defines the number of days to retain backups.
  class BackupRetentionPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of backup retention policy. For the `DAYS` type, the value is
    # the number of days to retain backups.
    member type_ : (AWS::CloudHSMV2::BackupRetentionType | ::String), "Type", converter: AWS::CloudHSMV2::Converters::BackupRetentionType

    # Use a value between 7 - 379.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::BackupRetentionType, BackupRetentionType,
    {Days, "DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::BackupState, BackupState,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {Ready, "READY", ""},
    {Deleted, "DELETED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
  )

  # Contains one or more certificates or a certificate signing request
  # (CSR).
  class Certificates
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cluster's certificate signing request (CSR). The CSR exists only
    # when the cluster's state is `UNINITIALIZED`.
    member cluster_csr : ::String, "ClusterCsr"

    # The HSM certificate issued (signed) by the HSM hardware.
    member hsm_certificate : ::String, "HsmCertificate"

    # The HSM hardware certificate issued (signed) by CloudHSM.
    member aws_hardware_certificate : ::String, "AwsHardwareCertificate"

    # The HSM hardware certificate issued (signed) by the hardware
    # manufacturer.
    member manufacturer_hardware_certificate : ::String, "ManufacturerHardwareCertificate"

    # The cluster certificate issued (signed) by the issuing certificate
    # authority (CA) of the cluster's owner.
    member cluster_certificate : ::String, "ClusterCertificate"

    define_shape_methods
  end

  struct CloudHsmAccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because the requester does not have permission
  # to perform the requested operation.
  class CloudHsmAccessDeniedException < ServiceError
    cbor_error CloudHsmAccessDeniedExceptionPayload, message: message
  end

  struct CloudHsmInternalFailureExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because of an CloudHSM internal failure. The
  # request can be retried.
  class CloudHsmInternalFailureException < ServiceError
    cbor_error CloudHsmInternalFailureExceptionPayload, message: message
  end

  struct CloudHsmInvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because it is not a valid request.
  class CloudHsmInvalidRequestException < ServiceError
    cbor_error CloudHsmInvalidRequestExceptionPayload, message: message
  end

  struct CloudHsmResourceLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because it exceeds an CloudHSM limit.
  class CloudHsmResourceLimitExceededException < ServiceError
    cbor_error CloudHsmResourceLimitExceededExceptionPayload, message: message
  end

  struct CloudHsmResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because it refers to a resource that cannot be
  # found.
  class CloudHsmResourceNotFoundException < ServiceError
    cbor_error CloudHsmResourceNotFoundExceptionPayload, message: message
  end

  struct CloudHsmServiceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because an error occurred.
  class CloudHsmServiceException < ServiceError
    cbor_error CloudHsmServiceExceptionPayload, message: message
  end

  struct CloudHsmTagExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because of a tagging failure. Verify the tag
  # conditions in all applicable policies, and then retry the request.
  class CloudHsmTagException < ServiceError
    cbor_error CloudHsmTagExceptionPayload, message: message
  end

  # Contains information about an CloudHSM cluster.
  class Cluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cluster's backup policy.
    member backup_policy : (AWS::CloudHSMV2::BackupPolicy | ::String), "BackupPolicy", converter: AWS::CloudHSMV2::Converters::BackupPolicy

    # A policy that defines how the service retains backups.
    member backup_retention_policy : AWS::CloudHSMV2::BackupRetentionPolicy, "BackupRetentionPolicy"

    # The cluster's identifier (ID).
    member cluster_id : ::String, "ClusterId"

    # The date and time when the cluster was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Contains information about the HSMs in the cluster.
    member hsms : ::Array(AWS::CloudHSMV2::Hsm), "Hsms"

    # The type of HSM that the cluster contains.
    member hsm_type : ::String, "HsmType"

    # The timestamp until when the cluster can be rolled back to its
    # original HSM type.
    member hsm_type_rollback_expiration : ::Time, "HsmTypeRollbackExpiration", converter: AWS::JSON::EpochSecondsConverter

    # The default password for the cluster's Pre-Crypto Officer (PRECO)
    # user.
    member pre_co_password : ::String, "PreCoPassword"

    # The identifier (ID) of the cluster's security group.
    member security_group : ::String, "SecurityGroup"

    # The identifier (ID) of the backup used to create the cluster. This
    # value exists only when the cluster was created from a backup.
    member source_backup_id : ::String, "SourceBackupId"

    # The cluster's state.
    member state : (AWS::CloudHSMV2::ClusterState | ::String), "State", converter: AWS::CloudHSMV2::Converters::ClusterState

    # A description of the cluster's state.
    member state_message : ::String, "StateMessage"

    # A map from availability zone to the cluster’s subnet in that
    # availability zone.
    member subnet_mapping : ::Hash(::String, ::String), "SubnetMapping"

    # The identifier (ID) of the virtual private cloud (VPC) that contains
    # the cluster.
    member vpc_id : ::String, "VpcId"

    # The cluster's NetworkType can be IPv4 (the default) or DUALSTACK. The
    # IPv4 NetworkType restricts communication between your application and
    # the hardware security modules (HSMs) to the IPv4 protocol only. The
    # DUALSTACK NetworkType enables communication over both IPv4 and IPv6
    # protocols. To use DUALSTACK, configure your virtual private cloud
    # (VPC) and subnets to support both IPv4 and IPv6. This configuration
    # involves adding IPv6 Classless Inter-Domain Routing (CIDR) blocks to
    # the existing IPv4 CIDR blocks in your subnets. The NetworkType you
    # choose affects the network addressing options for your cluster.
    # DUALSTACK provides more flexibility by supporting both IPv4 and IPv6
    # communication.
    member network_type : (AWS::CloudHSMV2::NetworkType | ::String), "NetworkType", converter: AWS::CloudHSMV2::Converters::NetworkType

    # Contains one or more certificates or a certificate signing request
    # (CSR).
    member certificates : AWS::CloudHSMV2::Certificates, "Certificates"

    # The list of tags for the cluster.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList"

    # The mode of the cluster.
    member mode : (AWS::CloudHSMV2::ClusterMode | ::String), "Mode", converter: AWS::CloudHSMV2::Converters::ClusterMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::ClusterMode, ClusterMode,
    {Fips, "FIPS", ""},
    {NonFips, "NON_FIPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::ClusterState, ClusterState,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {Uninitialized, "UNINITIALIZED", ""},
    {InitializeInProgress, "INITIALIZE_IN_PROGRESS", ""},
    {Initialized, "INITIALIZED", ""},
    {Active, "ACTIVE", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {ModifyInProgress, "MODIFY_IN_PROGRESS", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {PendingRollback, "PENDING_ROLLBACK", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Deleted, "DELETED", ""},
    {Degraded, "DEGRADED", ""},
  )

  class CopyBackupToRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS region that will contain your copied CloudHSM cluster backup.
    member destination_region : ::String, "DestinationRegion", required: true

    # **Required.**
    # The ID of the backup that will be copied to the destination region.
    member backup_id : ::String, "BackupId", required: true

    # Tags to apply to the destination backup during creation. If you
    # specify tags, only these tags will be applied to the destination
    # backup. If you do not specify tags, the service copies tags from the
    # source backup to the destination backup.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList"

    define_shape_methods
  end

  class CopyBackupToRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information on the backup that will be copied to the destination
    # region, including CreateTimestamp, SourceBackup, SourceCluster, and
    # Source Region. CreateTimestamp of the destination backup will be the
    # same as that of the source backup.
    #
    # You will need to use the `sourceBackupID` returned in this operation
    # to use the DescribeBackups operation on the backup that will be copied
    # to the destination region.
    member destination_backup : AWS::CloudHSMV2::DestinationBackup, "DestinationBackup"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A policy that defines how the service retains backups.
    member backup_retention_policy : AWS::CloudHSMV2::BackupRetentionPolicy, "BackupRetentionPolicy"

    # **Required.**
    # The type of HSM to use in the cluster. The allowed values are
    # `hsm1.medium` and `hsm2m.medium`.
    member hsm_type : ::String, "HsmType", required: true

    # The identifier (ID) or the Amazon Resource Name (ARN) of the cluster
    # backup to restore. Use this value to restore the cluster from a backup
    # instead of creating a new cluster. To find the backup ID or ARN, use
    # DescribeBackups. *If using a backup in another account, the full ARN
    # must be supplied.*
    member source_backup_id : ::String, "SourceBackupId"

    # **Required.**
    # The identifiers (IDs) of the subnets where you are creating the
    # cluster. You must specify at least one subnet. If you specify multiple
    # subnets, they must meet the following criteria:
    #
    # - All subnets must be in the same virtual private cloud (VPC).
    # - You can specify only one subnet per Availability Zone.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # The NetworkType to create a cluster with. The allowed values are
    # `IPV4` and `DUALSTACK`.
    member network_type : (AWS::CloudHSMV2::NetworkType | ::String), "NetworkType", converter: AWS::CloudHSMV2::Converters::NetworkType

    # Tags to apply to the CloudHSM cluster during creation.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList"

    # The mode to use in the cluster. The allowed values are `FIPS` and
    # `NON_FIPS`.
    member mode : (AWS::CloudHSMV2::ClusterMode | ::String), "Mode", converter: AWS::CloudHSMV2::Converters::ClusterMode

    define_shape_methods
  end

  class CreateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the cluster that was created.
    member cluster : AWS::CloudHSMV2::Cluster, "Cluster"

    define_shape_methods
  end

  class CreateHsmRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the HSM's cluster. To find the cluster ID, use
    # DescribeClusters.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The Availability Zone where you are creating the HSM. To find the
    # cluster's Availability Zones, use DescribeClusters.
    member availability_zone : ::String, "AvailabilityZone", required: true

    # The HSM's IP address. If you specify an IP address, use an available
    # address from the subnet that maps to the Availability Zone where you
    # are creating the HSM. If you don't specify an IP address, one is
    # chosen for you from that subnet.
    member ip_address : ::String, "IpAddress"

    define_shape_methods
  end

  class CreateHsmResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the HSM that was created.
    member hsm : AWS::CloudHSMV2::Hsm, "Hsm"

    define_shape_methods
  end

  class DeleteBackupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the backup to be deleted. To find the ID of a backup, use
    # the DescribeBackups operation.
    member backup_id : ::String, "BackupId", required: true

    define_shape_methods
  end

  class DeleteBackupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information on the `Backup` object deleted.
    member backup : AWS::CloudHSMV2::Backup, "Backup"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the cluster that you are deleting. To find the
    # cluster ID, use DescribeClusters.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the cluster that was deleted.
    member cluster : AWS::CloudHSMV2::Cluster, "Cluster"

    define_shape_methods
  end

  class DeleteHsmRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the cluster that contains the HSM that you are
    # deleting.
    member cluster_id : ::String, "ClusterId", required: true

    # The identifier (ID) of the HSM that you are deleting.
    member hsm_id : ::String, "HsmId"

    # The identifier (ID) of the elastic network interface (ENI) of the HSM
    # that you are deleting.
    member eni_id : ::String, "EniId"

    # The IP address of the elastic network interface (ENI) of the HSM that
    # you are deleting.
    member eni_ip : ::String, "EniIp"

    define_shape_methods
  end

  class DeleteHsmResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier (ID) of the HSM that was deleted.
    member hsm_id : ::String, "HsmId"

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the resource from which the policy will
    # be removed.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the resource from which the policy was
    # deleted.
    member resource_arn : ::String, "ResourceArn"

    # The policy previously attached to the resource.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class DescribeBackupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `NextToken` value that you received in the previous response. Use
    # this value to get more backups.
    member next_token : ::String, "NextToken"

    # The maximum number of backups to return in the response. When there
    # are more backups than the number you specify, the response contains a
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    # One or more filters to limit the items returned in the response.
    #
    # Use the `backupIds` filter to return only the specified backups.
    # Specify backups by their backup identifier (ID).
    #
    # Use the `sourceBackupIds` filter to return only the backups created
    # from a source backup. The `sourceBackupID` of a source backup is
    # returned by the CopyBackupToRegion operation.
    #
    # Use the `clusterIds` filter to return only the backups for the
    # specified clusters. Specify clusters by their cluster identifier (ID).
    #
    # Use the `states` filter to return only backups that match the
    # specified state.
    #
    # Use the `neverExpires` filter to return backups filtered by the value
    # in the `neverExpires` parameter. `True` returns all backups exempt
    # from the backup retention policy. `False` returns all backups with a
    # backup retention policy defined at the cluster.
    member filters : ::Hash(::String, ::Array(::String)), "Filters"

    # Describe backups that are shared with you.
    #
    # **Note:**
    #
    # By default when using this option, the command returns backups that
    # have been shared using a standard Resource Access Manager resource
    # share. In order for a backup that was shared using the
    # PutResourcePolicy command to be returned, the share must be promoted
    # to a standard resource share using the RAM
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/cli/latest/reference/ram/promote-resource-share-created-from-policy.html)
    # API operation.
    #
    # For more information about sharing backups, see [Working with shared
    # backups](https://docs.aws.amazon.com/cloudhsm/latest/userguide/sharing.html)
    # in the CloudHSM User Guide.
    member shared : ::Bool, "Shared"

    # Designates whether or not to sort the return backups by ascending
    # chronological order of generation.
    member sort_ascending : ::Bool, "SortAscending"

    define_shape_methods
  end

  class DescribeBackupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of backups.
    member backups : ::Array(AWS::CloudHSMV2::Backup), "Backups"

    # An opaque string that indicates that the response contains only a
    # subset of backups. Use this value in a subsequent `DescribeBackups`
    # request to get more backups.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeClustersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One or more filters to limit the items returned in the response.
    #
    # Use the `clusterIds` filter to return only the specified clusters.
    # Specify clusters by their cluster identifier (ID).
    #
    # Use the `vpcIds` filter to return only the clusters in the specified
    # virtual private clouds (VPCs). Specify VPCs by their VPC identifier
    # (ID).
    #
    # Use the `states` filter to return only clusters that match the
    # specified state.
    member filters : ::Hash(::String, ::Array(::String)), "Filters"

    # The `NextToken` value that you received in the previous response. Use
    # this value to get more clusters.
    member next_token : ::String, "NextToken"

    # The maximum number of clusters to return in the response. When there
    # are more clusters than the number you specify, the response contains a
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeClustersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of clusters.
    member clusters : ::Array(AWS::CloudHSMV2::Cluster), "Clusters"

    # An opaque string that indicates that the response contains only a
    # subset of clusters. Use this value in a subsequent `DescribeClusters`
    # request to get more clusters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains information about the backup that will be copied and created by
  # the CopyBackupToRegion operation.
  class DestinationBackup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The date and time when both the source backup was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The AWS region that contains the source backup from which the new
    # backup was copied.
    member source_region : ::String, "SourceRegion"

    # The identifier (ID) of the source backup from which the new backup was
    # copied.
    member source_backup : ::String, "SourceBackup"

    # The identifier (ID) of the cluster containing the source backup from
    # which the new backup was copied.
    member source_cluster : ::String, "SourceCluster"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the resource to which a policy is
    # attached.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The policy attached to a resource.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # Contains information about a hardware security module (HSM) in an
  # CloudHSM cluster.
  class Hsm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The HSM's identifier (ID).
    member hsm_id : ::String, "HsmId", required: true

    # The Availability Zone that contains the HSM.
    member availability_zone : ::String, "AvailabilityZone"

    # The identifier (ID) of the cluster that contains the HSM.
    member cluster_id : ::String, "ClusterId"

    # The subnet that contains the HSM's elastic network interface (ENI).
    member subnet_id : ::String, "SubnetId"

    # The identifier (ID) of the HSM's elastic network interface (ENI).
    member eni_id : ::String, "EniId"

    # The IP address of the HSM's elastic network interface (ENI).
    member eni_ip : ::String, "EniIp"

    # The IPv6 address (if any) of the HSM's elastic network interface
    # (ENI).
    member eni_ip_v6 : ::String, "EniIpV6"

    # The type of HSM.
    member hsm_type : ::String, "HsmType"

    # The HSM's state.
    member state : (AWS::CloudHSMV2::HsmState | ::String), "State", converter: AWS::CloudHSMV2::Converters::HsmState

    # A description of the HSM's state.
    member state_message : ::String, "StateMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::HsmState, HsmState,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {Degraded, "DEGRADED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Deleted, "DELETED", ""},
  )

  class InitializeClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the cluster that you are claiming. To find the
    # cluster ID, use DescribeClusters.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The cluster certificate issued (signed) by your issuing certificate
    # authority (CA). The certificate must be in PEM format and can contain
    # a maximum of 5000 characters.
    member signed_cert : ::String, "SignedCert", required: true

    # **Required.**
    # The issuing certificate of the issuing certificate authority (CA) that
    # issued (signed) the cluster certificate. You must use a self-signed
    # certificate. The certificate used to sign the HSM CSR must be directly
    # available, and thus must be the root certificate. The certificate must
    # be in PEM format and can contain a maximum of 5000 characters.
    member trust_anchor : ::String, "TrustAnchor", required: true

    define_shape_methods
  end

  class InitializeClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cluster's state.
    member state : (AWS::CloudHSMV2::ClusterState | ::String), "State", converter: AWS::CloudHSMV2::Converters::ClusterState

    # A description of the cluster's state.
    member state_message : ::String, "StateMessage"

    define_shape_methods
  end

  class ListTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster identifier (ID) for the cluster whose tags you are
    # getting. To find the cluster ID, use DescribeClusters.
    member resource_id : ::String, "ResourceId", required: true

    # The `NextToken` value that you received in the previous response. Use
    # this value to get more tags.
    member next_token : ::String, "NextToken"

    # The maximum number of tags to return in the response. When there are
    # more tags than the number you specify, the response contains a
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of tags.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList", required: true

    # An opaque string that indicates that the response contains only a
    # subset of tags. Use this value in a subsequent `ListTags` request to
    # get more tags.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ModifyBackupAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (ID) of the backup to modify. To find the ID of a
    # backup, use the DescribeBackups operation.
    member backup_id : ::String, "BackupId", required: true

    # **Required.**
    # Specifies whether the service should exempt a backup from the
    # retention policy for the cluster. `True` exempts a backup from the
    # retention policy. `False` means the service applies the backup
    # retention policy defined at the cluster.
    member never_expires : ::Bool, "NeverExpires", required: true

    define_shape_methods
  end

  class ModifyBackupAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member backup : AWS::CloudHSMV2::Backup, "Backup"

    define_shape_methods
  end

  class ModifyClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The desired HSM type of the cluster.
    member hsm_type : ::String, "HsmType"

    # A policy that defines how the service retains backups.
    member backup_retention_policy : AWS::CloudHSMV2::BackupRetentionPolicy, "BackupRetentionPolicy"

    # **Required.**
    # The identifier (ID) of the cluster that you want to modify. To find
    # the cluster ID, use DescribeClusters.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class ModifyClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member cluster : AWS::CloudHSMV2::Cluster, "Cluster"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSMV2::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the resource to which you want to attach
    # a policy.
    member resource_arn : ::String, "ResourceArn"

    # The policy you want to associate with a resource.
    #
    # For an example policy, see [Working with shared
    # backups](https://docs.aws.amazon.com/cloudhsm/latest/userguide/sharing.html)
    # in the CloudHSM User Guide
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the resource to which a policy is
    # attached.
    member resource_arn : ::String, "ResourceArn"

    # The policy attached to a resource.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class RestoreBackupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the backup to be restored. To find the ID of a backup, use
    # the DescribeBackups operation.
    member backup_id : ::String, "BackupId", required: true

    define_shape_methods
  end

  class RestoreBackupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information on the `Backup` object created.
    member backup : AWS::CloudHSMV2::Backup, "Backup"

    define_shape_methods
  end

  # Contains a tag. A tag is a key-value pair.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster identifier (ID) for the cluster that you are tagging. To
    # find the cluster ID, use DescribeClusters.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A list of one or more tags.
    member tag_list : ::Array(AWS::CloudHSMV2::Tag), "TagList", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster identifier (ID) for the cluster whose tags you are
    # removing. To find the cluster ID, use DescribeClusters.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A list of one or more tag keys for the tags that you are removing.
    # Specify only the tag keys, not the tag values.
    member tag_key_list : ::Array(::String), "TagKeyList", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end
end
