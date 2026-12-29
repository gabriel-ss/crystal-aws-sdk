require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::StorageGateway
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("StorageGateway_20130630", "storagegateway", "1.1", config, sdk_id: "Storage Gateway")
    end

    # Activates the gateway you previously deployed on your host. In the
    # activation process, you specify information such as the Amazon Web
    # Services Region that you want to use for storing snapshots or tapes,
    # the time zone for scheduled snapshots the gateway snapshot schedule
    # window, an activation key, and a name for your gateway. The activation
    # process also associates your gateway with your account. For more
    # information, see UpdateGatewayInformation.
    #
    # **Note:**
    #
    # You must turn on the gateway VM before you can activate your gateway.
    json_operation activate_gateway, "ActivateGateway", ::AWS::StorageGateway::ActivateGatewayRequest, ::AWS::StorageGateway::ActivateGatewayResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Configures one or more gateway local disks as cache for a gateway.
    # This operation is only supported in the cached volume, tape, and file
    # gateway type (see [How Storage Gateway works
    # (architecture)](https://docs.aws.amazon.com/storagegateway/latest/userguide/StorageGatewayConcepts.html).
    #
    # In the request, you specify the gateway Amazon Resource Name (ARN) to
    # which you want to add cache, and one or more disk IDs that you want to
    # configure as cache.
    json_operation add_cache, "AddCache", ::AWS::StorageGateway::AddCacheRequest, ::AWS::StorageGateway::AddCacheResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Adds one or more tags to the specified resource. You use tags to add
    # metadata to resources, which you can use to categorize these
    # resources. For example, you can categorize resources by purpose,
    # owner, environment, or team. Each tag consists of a key and a value,
    # which you define. You can add tags to the following Storage Gateway
    # resources:
    #
    # - Storage gateways of all types
    # - Storage volumes
    # - Virtual tapes
    # - NFS and SMB file shares
    # - File System associations
    #
    # You can create a maximum of 50 tags for each resource. Virtual tapes
    # and storage volumes that are recovered to a new gateway maintain their
    # tags.
    json_operation add_tags_to_resource, "AddTagsToResource", ::AWS::StorageGateway::AddTagsToResourceRequest, ::AWS::StorageGateway::AddTagsToResourceResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Configures one or more gateway local disks as upload buffer for a
    # specified gateway. This operation is supported for the stored volume,
    # cached volume, and tape gateway types.
    #
    # In the request, you specify the gateway Amazon Resource Name (ARN) to
    # which you want to add upload buffer, and one or more disk IDs that you
    # want to configure as upload buffer.
    json_operation add_upload_buffer, "AddUploadBuffer", ::AWS::StorageGateway::AddUploadBufferRequest, ::AWS::StorageGateway::AddUploadBufferResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Configures one or more gateway local disks as working storage for a
    # gateway. This operation is only supported in the stored volume gateway
    # type. This operation is deprecated in cached volume API version
    # 20120630. Use AddUploadBuffer instead.
    #
    # **Note:**
    #
    # Working storage is also referred to as upload buffer. You can also use
    # the AddUploadBuffer operation to add upload buffer to a stored volume
    # gateway.
    #
    # In the request, you specify the gateway Amazon Resource Name (ARN) to
    # which you want to add working storage, and one or more disk IDs that
    # you want to configure as working storage.
    json_operation add_working_storage, "AddWorkingStorage", ::AWS::StorageGateway::AddWorkingStorageRequest, ::AWS::StorageGateway::AddWorkingStorageResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Assigns a tape to a tape pool for archiving. The tape assigned to a
    # pool is archived in the S3 storage class that is associated with the
    # pool. When you use your backup application to eject the tape, the tape
    # is archived directly into the S3 storage class (S3 Glacier or S3
    # Glacier Deep Archive) that corresponds to the pool.
    json_operation assign_tape_pool, "AssignTapePool", ::AWS::StorageGateway::AssignTapePoolRequest, ::AWS::StorageGateway::AssignTapePoolResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Associate an Amazon FSx file system with the FSx File Gateway. After
    # the association process is complete, the file shares on the Amazon FSx
    # file system are available for access through the gateway. This
    # operation only supports the FSx File Gateway type.
    json_operation associate_file_system, "AssociateFileSystem", ::AWS::StorageGateway::AssociateFileSystemRequest, ::AWS::StorageGateway::AssociateFileSystemResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Connects a volume to an iSCSI connection and then attaches the volume
    # to the specified gateway. Detaching and attaching a volume enables you
    # to recover your data from one gateway to a different gateway without
    # creating a snapshot. It also makes it easier to move your volumes from
    # an on-premises gateway to a gateway hosted on an Amazon EC2 instance.
    json_operation attach_volume, "AttachVolume", ::AWS::StorageGateway::AttachVolumeRequest, ::AWS::StorageGateway::AttachVolumeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Cancels archiving of a virtual tape to the virtual tape shelf (VTS)
    # after the archiving process is initiated. This operation is only
    # supported in the tape gateway type.
    json_operation cancel_archival, "CancelArchival", ::AWS::StorageGateway::CancelArchivalRequest, ::AWS::StorageGateway::CancelArchivalResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Cancels generation of a specified cache report. You can use this
    # operation to manually cancel an IN-PROGRESS report for any reason.
    # This action changes the report status from IN-PROGRESS to CANCELLED.
    # You can only cancel in-progress reports. If the the report you attempt
    # to cancel is in FAILED, ERROR, or COMPLETED state, the cancel
    # operation returns an error.
    json_operation cancel_cache_report, "CancelCacheReport", ::AWS::StorageGateway::CancelCacheReportRequest, ::AWS::StorageGateway::CancelCacheReportResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Cancels retrieval of a virtual tape from the virtual tape shelf (VTS)
    # to a gateway after the retrieval process is initiated. The virtual
    # tape is returned to the VTS. This operation is only supported in the
    # tape gateway type.
    json_operation cancel_retrieval, "CancelRetrieval", ::AWS::StorageGateway::CancelRetrievalRequest, ::AWS::StorageGateway::CancelRetrievalResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates a cached volume on a specified cached volume gateway. This
    # operation is only supported in the cached volume gateway type.
    #
    # **Note:**
    #
    # Cache storage must be allocated to the gateway before you can create a
    # cached volume. Use the AddCache operation to add cache storage to a
    # gateway.
    #
    # In the request, you must specify the gateway, size of the volume in
    # bytes, the iSCSI target name, an IP address on which to expose the
    # target, and a unique client token. In response, the gateway creates
    # the volume and returns information about it. This information includes
    # the volume Amazon Resource Name (ARN), its size, and the iSCSI target
    # ARN that initiators can use to connect to the volume target.
    #
    # Optionally, you can provide the ARN for an existing volume as the
    # `SourceVolumeARN` for this cached volume, which creates an exact copy
    # of the existing volume’s latest recovery point. The
    # `VolumeSizeInBytes` value must be equal to or larger than the size of
    # the copied volume, in bytes.
    json_operation create_cachedi_scsi_volume, "CreateCachediSCSIVolume", ::AWS::StorageGateway::CreateCachediSCSIVolumeRequest, ::AWS::StorageGateway::CreateCachediSCSIVolumeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates a Network File System (NFS) file share on an existing S3 File
    # Gateway. In Storage Gateway, a file share is a file system mount point
    # backed by Amazon S3 cloud storage. Storage Gateway exposes file shares
    # using an NFS interface. This operation is only supported for S3 File
    # Gateways.
    #
    # **Important:**
    #
    # S3 File gateway requires Security Token Service (Amazon Web Services
    # STS) to be activated to enable you to create a file share. Make sure
    # Amazon Web Services STS is activated in the Amazon Web Services Region
    # you are creating your S3 File Gateway in. If Amazon Web Services STS
    # is not activated in the Amazon Web Services Region, activate it. For
    # information about how to activate Amazon Web Services STS, see
    # [Activating and deactivating Amazon Web Services STS in an Amazon Web
    # Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *Identity and Access Management User Guide*.
    #
    # S3 File Gateways do not support creating hard or symbolic links on a
    # file share.
    json_operation create_nfs_file_share, "CreateNFSFileShare", ::AWS::StorageGateway::CreateNFSFileShareRequest, ::AWS::StorageGateway::CreateNFSFileShareResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates a Server Message Block (SMB) file share on an existing S3 File
    # Gateway. In Storage Gateway, a file share is a file system mount point
    # backed by Amazon S3 cloud storage. Storage Gateway exposes file shares
    # using an SMB interface. This operation is only supported for S3 File
    # Gateways.
    #
    # **Important:**
    #
    # S3 File Gateways require Security Token Service (Amazon Web Services
    # STS) to be activated to enable you to create a file share. Make sure
    # that Amazon Web Services STS is activated in the Amazon Web Services
    # Region you are creating your S3 File Gateway in. If Amazon Web
    # Services STS is not activated in this Amazon Web Services Region,
    # activate it. For information about how to activate Amazon Web Services
    # STS, see [Activating and deactivating Amazon Web Services STS in an
    # Amazon Web Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *Identity and Access Management User Guide*.
    #
    # File gateways don't support creating hard or symbolic links on a file
    # share.
    json_operation create_smb_file_share, "CreateSMBFileShare", ::AWS::StorageGateway::CreateSMBFileShareRequest, ::AWS::StorageGateway::CreateSMBFileShareResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Initiates a snapshot of a volume.
    #
    # Storage Gateway provides the ability to back up point-in-time
    # snapshots of your data to Amazon Simple Storage (Amazon S3) for
    # durable off-site recovery, and also import the data to an Amazon
    # Elastic Block Store (EBS) volume in Amazon Elastic Compute Cloud
    # (EC2). You can take snapshots of your gateway volume on a scheduled or
    # ad hoc basis. This API enables you to take an ad hoc snapshot. For
    # more information, see [Editing a snapshot
    # schedule](https://docs.aws.amazon.com/storagegateway/latest/userguide/managing-volumes.html#SchedulingSnapshot).
    #
    # In the `CreateSnapshot` request, you identify the volume by providing
    # its Amazon Resource Name (ARN). You must also provide description for
    # the snapshot. When Storage Gateway takes the snapshot of specified
    # volume, the snapshot and description appears in the Storage Gateway
    # console. In response, Storage Gateway returns you a snapshot ID. You
    # can use this snapshot ID to check the snapshot progress or later use
    # it when you want to create a volume from a snapshot. This operation is
    # only supported in stored and cached volume gateway type.
    #
    # **Note:**
    #
    # To list or delete a snapshot, you must use the Amazon EC2 API. For
    # more information, see
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeSnapshots.html)
    # or
    # [DeleteSnapshot](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DeleteSnapshot.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    #
    # **Important:**
    #
    # Volume and snapshot IDs are changing to a longer length ID format. For
    # more information, see the important note on the
    # [Welcome](https://docs.aws.amazon.com/storagegateway/latest/APIReference/Welcome.html)
    # page.
    json_operation create_snapshot, "CreateSnapshot", ::AWS::StorageGateway::CreateSnapshotRequest, ::AWS::StorageGateway::CreateSnapshotResponse,
      errors: [InternalServerError, InvalidGatewayRequestException, ServiceUnavailableError]

    # Initiates a snapshot of a gateway from a volume recovery point. This
    # operation is only supported in the cached volume gateway type.
    #
    # A volume recovery point is a point in time at which all data of the
    # volume is consistent and from which you can create a snapshot. To get
    # a list of volume recovery point for cached volume gateway, use
    # ListVolumeRecoveryPoints.
    #
    # In the `CreateSnapshotFromVolumeRecoveryPoint` request, you identify
    # the volume by providing its Amazon Resource Name (ARN). You must also
    # provide a description for the snapshot. When the gateway takes a
    # snapshot of the specified volume, the snapshot and its description
    # appear in the Storage Gateway console. In response, the gateway
    # returns you a snapshot ID. You can use this snapshot ID to check the
    # snapshot progress or later use it when you want to create a volume
    # from a snapshot.
    #
    # **Note:**
    #
    # To list or delete a snapshot, you must use the Amazon EC2 API. For
    # more information, see
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeSnapshots.html)
    # or
    # [DeleteSnapshot](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DeleteSnapshot.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    json_operation create_snapshot_from_volume_recovery_point, "CreateSnapshotFromVolumeRecoveryPoint", ::AWS::StorageGateway::CreateSnapshotFromVolumeRecoveryPointRequest, ::AWS::StorageGateway::CreateSnapshotFromVolumeRecoveryPointResponse,
      errors: [InternalServerError, InvalidGatewayRequestException, ServiceUnavailableError]

    # Creates a volume on a specified gateway. This operation is only
    # supported in the stored volume gateway type.
    #
    # The size of the volume to create is inferred from the disk size. You
    # can choose to preserve existing data on the disk, create volume from
    # an existing snapshot, or create an empty volume. If you choose to
    # create an empty gateway volume, then any existing data on the disk is
    # erased.
    #
    # In the request, you must specify the gateway and the disk information
    # on which you are creating the volume. In response, the gateway creates
    # the volume and returns volume information such as the volume Amazon
    # Resource Name (ARN), its size, and the iSCSI target ARN that
    # initiators can use to connect to the volume target.
    json_operation create_storedi_scsi_volume, "CreateStorediSCSIVolume", ::AWS::StorageGateway::CreateStorediSCSIVolumeRequest, ::AWS::StorageGateway::CreateStorediSCSIVolumeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates a new custom tape pool. You can use custom tape pool to enable
    # tape retention lock on tapes that are archived in the custom pool.
    json_operation create_tape_pool, "CreateTapePool", ::AWS::StorageGateway::CreateTapePoolRequest, ::AWS::StorageGateway::CreateTapePoolResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates one or more virtual tapes. You write data to the virtual tapes
    # and then archive the tapes. This operation is only supported in the
    # tape gateway type.
    #
    # **Note:**
    #
    # Cache storage must be allocated to the gateway before you can create
    # virtual tapes. Use the AddCache operation to add cache storage to a
    # gateway.
    json_operation create_tapes, "CreateTapes", ::AWS::StorageGateway::CreateTapesRequest, ::AWS::StorageGateway::CreateTapesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Creates a virtual tape by using your own barcode. You write data to
    # the virtual tape and then archive the tape. A barcode is unique and
    # cannot be reused if it has already been used on a tape. This applies
    # to barcodes used on deleted tapes. This operation is only supported in
    # the tape gateway type.
    #
    # **Note:**
    #
    # Cache storage must be allocated to the gateway before you can create a
    # virtual tape. Use the AddCache operation to add cache storage to a
    # gateway.
    json_operation create_tape_with_barcode, "CreateTapeWithBarcode", ::AWS::StorageGateway::CreateTapeWithBarcodeRequest, ::AWS::StorageGateway::CreateTapeWithBarcodeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the automatic tape creation policy of a gateway. If you delete
    # this policy, new virtual tapes must be created manually. Use the
    # Amazon Resource Name (ARN) of the gateway in your request to remove
    # the policy.
    json_operation delete_automatic_tape_creation_policy, "DeleteAutomaticTapeCreationPolicy", ::AWS::StorageGateway::DeleteAutomaticTapeCreationPolicyRequest, ::AWS::StorageGateway::DeleteAutomaticTapeCreationPolicyResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the bandwidth rate limits of a gateway. You can delete either
    # the upload and download bandwidth rate limit, or you can delete both.
    # If you delete only one of the limits, the other limit remains
    # unchanged. To specify which gateway to work with, use the Amazon
    # Resource Name (ARN) of the gateway in your request. This operation is
    # supported only for the stored volume, cached volume, and tape gateway
    # types.
    json_operation delete_bandwidth_rate_limit, "DeleteBandwidthRateLimit", ::AWS::StorageGateway::DeleteBandwidthRateLimitRequest, ::AWS::StorageGateway::DeleteBandwidthRateLimitResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the specified cache report and any associated tags from the
    # Storage Gateway database. You can only delete completed reports. If
    # the status of the report you attempt to delete still IN-PROGRESS, the
    # delete operation returns an error. You can use `CancelCacheReport` to
    # cancel an IN-PROGRESS report.
    #
    # **Note:**
    #
    # `DeleteCacheReport` does not delete the report object from your Amazon
    # S3 bucket.
    json_operation delete_cache_report, "DeleteCacheReport", ::AWS::StorageGateway::DeleteCacheReportRequest, ::AWS::StorageGateway::DeleteCacheReportResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes Challenge-Handshake Authentication Protocol (CHAP) credentials
    # for a specified iSCSI target and initiator pair. This operation is
    # supported in volume and tape gateway types.
    json_operation delete_chap_credentials, "DeleteChapCredentials", ::AWS::StorageGateway::DeleteChapCredentialsRequest, ::AWS::StorageGateway::DeleteChapCredentialsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes a file share from an S3 File Gateway. This operation is only
    # supported for S3 File Gateways.
    json_operation delete_file_share, "DeleteFileShare", ::AWS::StorageGateway::DeleteFileShareRequest, ::AWS::StorageGateway::DeleteFileShareResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes a gateway. To specify which gateway to delete, use the Amazon
    # Resource Name (ARN) of the gateway in your request. The operation
    # deletes the gateway; however, it does not delete the gateway virtual
    # machine (VM) from your host computer.
    #
    # After you delete a gateway, you cannot reactivate it. Completed
    # snapshots of the gateway volumes are not deleted upon deleting the
    # gateway, however, pending snapshots will not complete. After you
    # delete a gateway, your next step is to remove it from your
    # environment.
    #
    # **Important:**
    #
    # You no longer pay software charges after the gateway is deleted;
    # however, your existing Amazon EBS snapshots persist and you will
    # continue to be billed for these snapshots. You can choose to remove
    # all remaining Amazon EBS snapshots by canceling your Amazon EC2
    # subscription.  If you prefer not to cancel your Amazon EC2
    # subscription, you can delete your snapshots using the Amazon EC2
    # console. For more information, see the [Storage Gateway detail
    # page](http://aws.amazon.com/storagegateway).
    json_operation delete_gateway, "DeleteGateway", ::AWS::StorageGateway::DeleteGatewayRequest, ::AWS::StorageGateway::DeleteGatewayResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes a snapshot of a volume.
    #
    # You can take snapshots of your gateway volumes on a scheduled or ad
    # hoc basis. This API action enables you to delete a snapshot schedule
    # for a volume. For more information, see [Backing up your
    # volumes](https://docs.aws.amazon.com/storagegateway/latest/userguide/backing-up-volumes.html).
    # In the `DeleteSnapshotSchedule` request, you identify the volume by
    # providing its Amazon Resource Name (ARN). This operation is only
    # supported for cached volume gateway types.
    #
    # **Note:**
    #
    # To list or delete a snapshot, you must use the Amazon EC2 API. For
    # more information, go to
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeSnapshots.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    json_operation delete_snapshot_schedule, "DeleteSnapshotSchedule", ::AWS::StorageGateway::DeleteSnapshotScheduleRequest, ::AWS::StorageGateway::DeleteSnapshotScheduleResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the specified virtual tape. This operation is only supported
    # in the tape gateway type.
    json_operation delete_tape, "DeleteTape", ::AWS::StorageGateway::DeleteTapeRequest, ::AWS::StorageGateway::DeleteTapeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the specified virtual tape from the virtual tape shelf (VTS).
    # This operation is only supported in the tape gateway type.
    json_operation delete_tape_archive, "DeleteTapeArchive", ::AWS::StorageGateway::DeleteTapeArchiveRequest, ::AWS::StorageGateway::DeleteTapeArchiveResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Delete a custom tape pool. A custom tape pool can only be deleted if
    # there are no tapes in the pool and if there are no automatic tape
    # creation policies that reference the custom tape pool.
    json_operation delete_tape_pool, "DeleteTapePool", ::AWS::StorageGateway::DeleteTapePoolRequest, ::AWS::StorageGateway::DeleteTapePoolResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Deletes the specified storage volume that you previously created using
    # the CreateCachediSCSIVolume or CreateStorediSCSIVolume API. This
    # operation is only supported in the cached volume and stored volume
    # types. For stored volume gateways, the local disk that was configured
    # as the storage volume is not deleted. You can reuse the local disk to
    # create another storage volume.
    #
    # Before you delete a volume, make sure there are no iSCSI connections
    # to the volume you are deleting. You should also make sure there is no
    # snapshot in progress. You can use the Amazon Elastic Compute Cloud
    # (Amazon EC2) API to query snapshots on the volume you are deleting and
    # check the snapshot status. For more information, go to
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/ApiReference-query-DescribeSnapshots.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    #
    # In the request, you must provide the Amazon Resource Name (ARN) of the
    # storage volume you want to delete.
    json_operation delete_volume, "DeleteVolume", ::AWS::StorageGateway::DeleteVolumeRequest, ::AWS::StorageGateway::DeleteVolumeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the most recent high availability monitoring
    # test that was performed on the host in a cluster. If a test isn't
    # performed, the status and start time in the response would be null.
    json_operation describe_availability_monitor_test, "DescribeAvailabilityMonitorTest", ::AWS::StorageGateway::DescribeAvailabilityMonitorTestRequest, ::AWS::StorageGateway::DescribeAvailabilityMonitorTestResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns the bandwidth rate limits of a gateway. By default, these
    # limits are not set, which means no bandwidth rate limiting is in
    # effect. This operation is supported only for the stored volume, cached
    # volume, and tape gateway types. To describe bandwidth rate limits for
    # S3 file gateways, use DescribeBandwidthRateLimitSchedule.
    #
    # This operation returns a value for a bandwidth rate limit only if the
    # limit is set. If no limits are set for the gateway, then this
    # operation returns only the gateway ARN in the response body. To
    # specify which gateway to describe, use the Amazon Resource Name (ARN)
    # of the gateway in your request.
    json_operation describe_bandwidth_rate_limit, "DescribeBandwidthRateLimit", ::AWS::StorageGateway::DescribeBandwidthRateLimitRequest, ::AWS::StorageGateway::DescribeBandwidthRateLimitResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the bandwidth rate limit schedule of a
    # gateway. By default, gateways do not have bandwidth rate limit
    # schedules, which means no bandwidth rate limiting is in effect. This
    # operation is supported only for volume, tape and S3 file gateways. FSx
    # file gateways do not support bandwidth rate limits.
    #
    # This operation returns information about a gateway's bandwidth rate
    # limit schedule. A bandwidth rate limit schedule consists of one or
    # more bandwidth rate limit intervals. A bandwidth rate limit interval
    # defines a period of time on one or more days of the week, during which
    # bandwidth rate limits are specified for uploading, downloading, or
    # both.
    #
    # A bandwidth rate limit interval consists of one or more days of the
    # week, a start hour and minute, an ending hour and minute, and
    # bandwidth rate limits for uploading and downloading
    #
    # If no bandwidth rate limit schedule intervals are set for the gateway,
    # this operation returns an empty response. To specify which gateway to
    # describe, use the Amazon Resource Name (ARN) of the gateway in your
    # request.
    json_operation describe_bandwidth_rate_limit_schedule, "DescribeBandwidthRateLimitSchedule", ::AWS::StorageGateway::DescribeBandwidthRateLimitScheduleRequest, ::AWS::StorageGateway::DescribeBandwidthRateLimitScheduleResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the cache of a gateway. This operation is
    # only supported in the cached volume, tape, and file gateway types.
    #
    # The response includes disk IDs that are configured as cache, and it
    # includes the amount of cache allocated and used.
    json_operation describe_cache, "DescribeCache", ::AWS::StorageGateway::DescribeCacheRequest, ::AWS::StorageGateway::DescribeCacheResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a description of the gateway volumes specified in the request.
    # This operation is only supported in the cached volume gateway types.
    #
    # The list of gateway volumes in the request must be from one gateway.
    # In the response, Storage Gateway returns volume information sorted by
    # volume Amazon Resource Name (ARN).
    json_operation describe_cachedi_scsi_volumes, "DescribeCachediSCSIVolumes", ::AWS::StorageGateway::DescribeCachediSCSIVolumesRequest, ::AWS::StorageGateway::DescribeCachediSCSIVolumesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the specified cache report, including
    # completion status and generation progress.
    json_operation describe_cache_report, "DescribeCacheReport", ::AWS::StorageGateway::DescribeCacheReportRequest, ::AWS::StorageGateway::DescribeCacheReportResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns an array of Challenge-Handshake Authentication Protocol (CHAP)
    # credentials information for a specified iSCSI target, one for each
    # target-initiator pair. This operation is supported in the volume and
    # tape gateway types.
    json_operation describe_chap_credentials, "DescribeChapCredentials", ::AWS::StorageGateway::DescribeChapCredentialsRequest, ::AWS::StorageGateway::DescribeChapCredentialsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException],
      traits: {response_contains_sensitive: true}

    # Gets the file system association information. This operation is only
    # supported for FSx File Gateways.
    json_operation describe_file_system_associations, "DescribeFileSystemAssociations", ::AWS::StorageGateway::DescribeFileSystemAssociationsRequest, ::AWS::StorageGateway::DescribeFileSystemAssociationsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns metadata about a gateway such as its name, network interfaces,
    # time zone, status, and software version. To specify which gateway to
    # describe, use the Amazon Resource Name (ARN) of the gateway in your
    # request.
    json_operation describe_gateway_information, "DescribeGatewayInformation", ::AWS::StorageGateway::DescribeGatewayInformationRequest, ::AWS::StorageGateway::DescribeGatewayInformationResponse,
      errors: [InternalServerError, InvalidGatewayRequestException],
      traits: {response_contains_sensitive: true}

    # Returns your gateway's maintenance window schedule information, with
    # values for monthly or weekly cadence, specific day and time to begin
    # maintenance, and which types of updates to apply. Time values returned
    # are for the gateway's time zone.
    json_operation describe_maintenance_start_time, "DescribeMaintenanceStartTime", ::AWS::StorageGateway::DescribeMaintenanceStartTimeRequest, ::AWS::StorageGateway::DescribeMaintenanceStartTimeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Gets a description for one or more Network File System (NFS) file
    # shares from an S3 File Gateway. This operation is only supported for
    # S3 File Gateways.
    json_operation describe_nfs_file_shares, "DescribeNFSFileShares", ::AWS::StorageGateway::DescribeNFSFileSharesRequest, ::AWS::StorageGateway::DescribeNFSFileSharesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Gets a description for one or more Server Message Block (SMB) file
    # shares from a S3 File Gateway. This operation is only supported for S3
    # File Gateways.
    json_operation describe_smb_file_shares, "DescribeSMBFileShares", ::AWS::StorageGateway::DescribeSMBFileSharesRequest, ::AWS::StorageGateway::DescribeSMBFileSharesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Gets a description of a Server Message Block (SMB) file share settings
    # from a file gateway. This operation is only supported for file
    # gateways.
    json_operation describe_smb_settings, "DescribeSMBSettings", ::AWS::StorageGateway::DescribeSMBSettingsRequest, ::AWS::StorageGateway::DescribeSMBSettingsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Describes the snapshot schedule for the specified gateway volume. The
    # snapshot schedule information includes intervals at which snapshots
    # are automatically initiated on the volume. This operation is only
    # supported in the cached volume and stored volume types.
    json_operation describe_snapshot_schedule, "DescribeSnapshotSchedule", ::AWS::StorageGateway::DescribeSnapshotScheduleRequest, ::AWS::StorageGateway::DescribeSnapshotScheduleResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns the description of the gateway volumes specified in the
    # request. The list of gateway volumes in the request must be from one
    # gateway. In the response, Storage Gateway returns volume information
    # sorted by volume ARNs. This operation is only supported in stored
    # volume gateway type.
    json_operation describe_storedi_scsi_volumes, "DescribeStorediSCSIVolumes", ::AWS::StorageGateway::DescribeStorediSCSIVolumesRequest, ::AWS::StorageGateway::DescribeStorediSCSIVolumesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a description of specified virtual tapes in the virtual tape
    # shelf (VTS). This operation is only supported in the tape gateway
    # type.
    #
    # If a specific `TapeARN` is not specified, Storage Gateway returns a
    # description of all virtual tapes found in the VTS associated with your
    # account.
    json_operation describe_tape_archives, "DescribeTapeArchives", ::AWS::StorageGateway::DescribeTapeArchivesRequest, ::AWS::StorageGateway::DescribeTapeArchivesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a list of virtual tape recovery points that are available for
    # the specified tape gateway.
    #
    # A recovery point is a point-in-time view of a virtual tape at which
    # all the data on the virtual tape is consistent. If your gateway
    # crashes, virtual tapes that have recovery points can be recovered to a
    # new gateway. This operation is only supported in the tape gateway
    # type.
    json_operation describe_tape_recovery_points, "DescribeTapeRecoveryPoints", ::AWS::StorageGateway::DescribeTapeRecoveryPointsRequest, ::AWS::StorageGateway::DescribeTapeRecoveryPointsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a description of virtual tapes that correspond to the
    # specified Amazon Resource Names (ARNs). If `TapeARN` is not specified,
    # returns a description of the virtual tapes associated with the
    # specified gateway. This operation is only supported for the tape
    # gateway type.
    #
    # The operation supports pagination. By default, the operation returns a
    # maximum of up to 100 tapes. You can optionally specify the `Limit`
    # field in the body to limit the number of tapes in the response. If the
    # number of tapes returned in the response is truncated, the response
    # includes a `Marker` field. You can use this `Marker` value in your
    # subsequent request to retrieve the next set of tapes.
    json_operation describe_tapes, "DescribeTapes", ::AWS::StorageGateway::DescribeTapesRequest, ::AWS::StorageGateway::DescribeTapesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the upload buffer of a gateway. This
    # operation is supported for the stored volume, cached volume, and tape
    # gateway types.
    #
    # The response includes disk IDs that are configured as upload buffer
    # space, and it includes the amount of upload buffer space allocated and
    # used.
    json_operation describe_upload_buffer, "DescribeUploadBuffer", ::AWS::StorageGateway::DescribeUploadBufferRequest, ::AWS::StorageGateway::DescribeUploadBufferResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a description of virtual tape library (VTL) devices for the
    # specified tape gateway. In the response, Storage Gateway returns VTL
    # device information.
    #
    # This operation is only supported in the tape gateway type.
    json_operation describe_vtl_devices, "DescribeVTLDevices", ::AWS::StorageGateway::DescribeVTLDevicesRequest, ::AWS::StorageGateway::DescribeVTLDevicesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns information about the working storage of a gateway. This
    # operation is only supported in the stored volumes gateway type. This
    # operation is deprecated in cached volumes API version (20120630). Use
    # DescribeUploadBuffer instead.
    #
    # **Note:**
    #
    # Working storage is also referred to as upload buffer. You can also use
    # the DescribeUploadBuffer operation to add upload buffer to a stored
    # volume gateway.
    #
    # The response includes disk IDs that are configured as working storage,
    # and it includes the amount of working storage allocated and used.
    json_operation describe_working_storage, "DescribeWorkingStorage", ::AWS::StorageGateway::DescribeWorkingStorageRequest, ::AWS::StorageGateway::DescribeWorkingStorageResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Disconnects a volume from an iSCSI connection and then detaches the
    # volume from the specified gateway. Detaching and attaching a volume
    # enables you to recover your data from one gateway to a different
    # gateway without creating a snapshot. It also makes it easier to move
    # your volumes from an on-premises gateway to a gateway hosted on an
    # Amazon EC2 instance. This operation is only supported in the volume
    # gateway type.
    json_operation detach_volume, "DetachVolume", ::AWS::StorageGateway::DetachVolumeRequest, ::AWS::StorageGateway::DetachVolumeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Disables a tape gateway when the gateway is no longer functioning. For
    # example, if your gateway VM is damaged, you can disable the gateway so
    # you can recover virtual tapes.
    #
    # Use this operation for a tape gateway that is not reachable or not
    # functioning. This operation is only supported in the tape gateway
    # type.
    #
    # **Important:**
    #
    # After a gateway is disabled, it cannot be enabled.
    json_operation disable_gateway, "DisableGateway", ::AWS::StorageGateway::DisableGatewayRequest, ::AWS::StorageGateway::DisableGatewayResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Disassociates an Amazon FSx file system from the specified gateway.
    # After the disassociation process finishes, the gateway can no longer
    # access the Amazon FSx file system. This operation is only supported in
    # the FSx File Gateway type.
    json_operation disassociate_file_system, "DisassociateFileSystem", ::AWS::StorageGateway::DisassociateFileSystemRequest, ::AWS::StorageGateway::DisassociateFileSystemResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Starts a process that cleans the specified file share's cache of file
    # entries that are failing upload to Amazon S3. This API operation
    # reports success if the request is received with valid arguments, and
    # there are no other cache clean operations currently in-progress for
    # the specified file share. After a successful request, the cache clean
    # operation occurs asynchronously and reports progress using CloudWatch
    # logs and notifications.
    #
    # **Important:**
    #
    # If `ForceRemove` is set to `True`, the cache clean operation will
    # delete file data from the gateway which might otherwise be
    # recoverable. We recommend using this operation only after all other
    # methods to clear files failing upload have been exhausted, and if your
    # business need outweighs the potential data loss.
    json_operation evict_files_failing_upload, "EvictFilesFailingUpload", ::AWS::StorageGateway::EvictFilesFailingUploadRequest, ::AWS::StorageGateway::EvictFilesFailingUploadResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Adds a file gateway to an Active Directory domain. This operation is
    # only supported for file gateways that support the SMB file protocol.
    #
    # **Note:**
    #
    # Joining a domain creates an Active Directory computer account in the
    # default organizational unit, using the gateway's **Gateway ID** as the
    # account name (for example, SGW-1234ADE). If your Active Directory
    # environment requires that you pre-stage accounts to facilitate the
    # join domain process, you will need to create this account ahead of
    # time.
    #
    # To create the gateway's computer account in an organizational unit
    # other than the default, you must specify the organizational unit when
    # joining the domain.
    json_operation join_domain, "JoinDomain", ::AWS::StorageGateway::JoinDomainRequest, ::AWS::StorageGateway::JoinDomainResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists the automatic tape creation policies for a gateway. If there are
    # no automatic tape creation policies for the gateway, it returns an
    # empty list.
    #
    # This operation is only supported for tape gateways.
    json_operation list_automatic_tape_creation_policies, "ListAutomaticTapeCreationPolicies", ::AWS::StorageGateway::ListAutomaticTapeCreationPoliciesRequest, ::AWS::StorageGateway::ListAutomaticTapeCreationPoliciesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a list of existing cache reports for all file shares
    # associated with your Amazon Web Services account. This list includes
    # all information provided by the `DescribeCacheReport` action, such as
    # report name, status, completion progress, start time, end time,
    # filters, and tags.
    json_operation list_cache_reports, "ListCacheReports", ::AWS::StorageGateway::ListCacheReportsRequest, ::AWS::StorageGateway::ListCacheReportsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Gets a list of the file shares for a specific S3 File Gateway, or the
    # list of file shares that belong to the calling Amazon Web Services
    # account. This operation is only supported for S3 File Gateways.
    json_operation list_file_shares, "ListFileShares", ::AWS::StorageGateway::ListFileSharesRequest, ::AWS::StorageGateway::ListFileSharesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Gets a list of `FileSystemAssociationSummary` objects. Each object
    # contains a summary of a file system association. This operation is
    # only supported for FSx File Gateways.
    json_operation list_file_system_associations, "ListFileSystemAssociations", ::AWS::StorageGateway::ListFileSystemAssociationsRequest, ::AWS::StorageGateway::ListFileSystemAssociationsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists gateways owned by an Amazon Web Services account in an Amazon
    # Web Services Region specified in the request. The returned list is
    # ordered by gateway Amazon Resource Name (ARN).
    #
    # By default, the operation returns a maximum of 100 gateways. This
    # operation supports pagination that allows you to optionally reduce the
    # number of gateways returned in a response.
    #
    # If you have more gateways than are returned in a response (that is,
    # the response returns only a truncated list of your gateways), the
    # response contains a marker that you can specify in your next request
    # to fetch the next page of gateways.
    json_operation list_gateways, "ListGateways", ::AWS::StorageGateway::ListGatewaysRequest, ::AWS::StorageGateway::ListGatewaysResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Returns a list of the gateway's local disks. To specify which gateway
    # to describe, you use the Amazon Resource Name (ARN) of the gateway in
    # the body of the request.
    #
    # The request returns a list of all disks, specifying which are
    # configured as working storage, cache storage, or stored volume or not
    # configured at all. The response includes a `DiskStatus` field. This
    # field can have a value of present (the disk is available to use),
    # missing (the disk is no longer connected to the gateway), or mismatch
    # (the disk node is occupied by a disk that has incorrect metadata or
    # the disk content is corrupted).
    json_operation list_local_disks, "ListLocalDisks", ::AWS::StorageGateway::ListLocalDisksRequest, ::AWS::StorageGateway::ListLocalDisksResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists the tags that have been added to the specified resource. This
    # operation is supported in storage gateways of all types.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::StorageGateway::ListTagsForResourceRequest, ::AWS::StorageGateway::ListTagsForResourceResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists custom tape pools. You specify custom tape pools to list by
    # specifying one or more custom tape pool Amazon Resource Names (ARNs).
    # If you don't specify a custom tape pool ARN, the operation lists all
    # custom tape pools.
    #
    # This operation supports pagination. You can optionally specify the
    # `Limit` parameter in the body to limit the number of tape pools in the
    # response. If the number of tape pools returned in the response is
    # truncated, the response includes a `Marker` element that you can use
    # in your subsequent request to retrieve the next set of tape pools.
    json_operation list_tape_pools, "ListTapePools", ::AWS::StorageGateway::ListTapePoolsRequest, ::AWS::StorageGateway::ListTapePoolsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists virtual tapes in your virtual tape library (VTL) and your
    # virtual tape shelf (VTS). You specify the tapes to list by specifying
    # one or more tape Amazon Resource Names (ARNs). If you don't specify a
    # tape ARN, the operation lists all virtual tapes in both your VTL and
    # VTS.
    #
    # This operation supports pagination. By default, the operation returns
    # a maximum of up to 100 tapes. You can optionally specify the `Limit`
    # parameter in the body to limit the number of tapes in the response. If
    # the number of tapes returned in the response is truncated, the
    # response includes a `Marker` element that you can use in your
    # subsequent request to retrieve the next set of tapes. This operation
    # is only supported in the tape gateway type.
    json_operation list_tapes, "ListTapes", ::AWS::StorageGateway::ListTapesRequest, ::AWS::StorageGateway::ListTapesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists iSCSI initiators that are connected to a volume. You can use
    # this operation to determine whether a volume is being used or not.
    # This operation is only supported in the cached volume and stored
    # volume gateway types.
    json_operation list_volume_initiators, "ListVolumeInitiators", ::AWS::StorageGateway::ListVolumeInitiatorsRequest, ::AWS::StorageGateway::ListVolumeInitiatorsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists the recovery points for a specified gateway. This operation is
    # only supported in the cached volume gateway type.
    #
    # Each cache volume has one recovery point. A volume recovery point is a
    # point in time at which all data of the volume is consistent and from
    # which you can create a snapshot or clone a new cached volume from a
    # source volume. To create a snapshot from a volume recovery point use
    # the CreateSnapshotFromVolumeRecoveryPoint operation.
    json_operation list_volume_recovery_points, "ListVolumeRecoveryPoints", ::AWS::StorageGateway::ListVolumeRecoveryPointsRequest, ::AWS::StorageGateway::ListVolumeRecoveryPointsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Lists the iSCSI stored volumes of a gateway. Results are sorted by
    # volume ARN. The response includes only the volume ARNs. If you want
    # additional volume information, use the DescribeStorediSCSIVolumes or
    # the DescribeCachediSCSIVolumes API.
    #
    # The operation supports pagination. By default, the operation returns a
    # maximum of up to 100 volumes. You can optionally specify the `Limit`
    # field in the body to limit the number of volumes in the response. If
    # the number of volumes returned in the response is truncated, the
    # response includes a Marker field. You can use this Marker value in
    # your subsequent request to retrieve the next set of volumes. This
    # operation is only supported in the cached volume and stored volume
    # gateway types.
    json_operation list_volumes, "ListVolumes", ::AWS::StorageGateway::ListVolumesRequest, ::AWS::StorageGateway::ListVolumesResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Sends you notification through Amazon EventBridge when all files
    # written to your file share have been uploaded to Amazon S3.
    #
    # Storage Gateway can send a notification through Amazon EventBridge
    # when all files written to your file share up to that point in time
    # have been uploaded to Amazon S3. These files include files written to
    # the file share up to the time that you make a request for
    # notification. When the upload is done, Storage Gateway sends you
    # notification through EventBridge. You can configure EventBridge to
    # send the notification through event targets such as Amazon SNS or
    # Lambda function. This operation is only supported for S3 File
    # Gateways.
    #
    # For more information, see [Getting file upload
    # notification](https://docs.aws.amazon.com/filegateway/latest/files3/monitoring-file-gateway.html#get-notification)
    # in the *Amazon S3 File Gateway User Guide*.
    json_operation notify_when_uploaded, "NotifyWhenUploaded", ::AWS::StorageGateway::NotifyWhenUploadedRequest, ::AWS::StorageGateway::NotifyWhenUploadedResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Refreshes the cached inventory of objects for the specified file
    # share. This operation finds objects in the Amazon S3 bucket that were
    # added, removed, or replaced since the gateway last listed the bucket's
    # contents and cached the results. This operation does not import files
    # into the S3 File Gateway cache storage. It only updates the cached
    # inventory to reflect changes in the inventory of the objects in the S3
    # bucket. This operation is only supported in the S3 File Gateway types.
    #
    # You can subscribe to be notified through an Amazon CloudWatch event
    # when your `RefreshCache` operation completes. For more information,
    # see [Getting notified about file
    # operations](https://docs.aws.amazon.com/filegateway/latest/files3/monitoring-file-gateway.html#get-notification)
    # in the *Amazon S3 File Gateway User Guide*. This operation is Only
    # supported for S3 File Gateways.
    #
    # When this API is called, it only initiates the refresh operation. When
    # the API call completes and returns a success code, it doesn't
    # necessarily mean that the file refresh has completed. You should use
    # the refresh-complete notification to determine that the operation has
    # completed before you check for new files on the gateway file share.
    # You can subscribe to be notified through a CloudWatch event when your
    # `RefreshCache` operation completes.
    #
    # Throttle limit: This API is asynchronous, so the gateway will accept
    # no more than two refreshes at any time. We recommend using the
    # refresh-complete CloudWatch event notification before issuing
    # additional requests. For more information, see [Getting notified about
    # file
    # operations](https://docs.aws.amazon.com/filegateway/latest/files3/monitoring-file-gateway.html#get-notification)
    # in the *Amazon S3 File Gateway User Guide*.
    #
    # **Important:**
    #
    # - Wait at least 60 seconds between consecutive RefreshCache API
    #   requests.
    # - If you invoke the RefreshCache API when two requests are already
    #   being processed, any new request will cause an
    #   `InvalidGatewayRequestException` error because too many requests
    #   were sent to the server.
    #
    # **Note:**
    #
    # The S3 bucket name does not need to be included when entering the list
    # of folders in the FolderList parameter.
    #
    # For more information, see [Getting notified about file
    # operations](https://docs.aws.amazon.com/filegateway/latest/files3/monitoring-file-gateway.html#get-notification)
    # in the *Amazon S3 File Gateway User Guide*.
    json_operation refresh_cache, "RefreshCache", ::AWS::StorageGateway::RefreshCacheRequest, ::AWS::StorageGateway::RefreshCacheResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Removes one or more tags from the specified resource. This operation
    # is supported in storage gateways of all types.
    json_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::StorageGateway::RemoveTagsFromResourceRequest, ::AWS::StorageGateway::RemoveTagsFromResourceResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Resets all cache disks that have encountered an error and makes the
    # disks available for reconfiguration as cache storage. If your cache
    # disk encounters an error, the gateway prevents read and write
    # operations on virtual tapes in the gateway. For example, an error can
    # occur when a disk is corrupted or removed from the gateway. When a
    # cache is reset, the gateway loses its cache storage. At this point,
    # you can reconfigure the disks as cache disks. This operation is only
    # supported in the cached volume and tape types.
    #
    # **Important:**
    #
    # If the cache disk you are resetting contains data that has not been
    # uploaded to Amazon S3 yet, that data can be lost. After you reset
    # cache disks, there will be no configured cache disks left in the
    # gateway, so you must configure at least one new cache disk for your
    # gateway to function properly.
    json_operation reset_cache, "ResetCache", ::AWS::StorageGateway::ResetCacheRequest, ::AWS::StorageGateway::ResetCacheResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Retrieves an archived virtual tape from the virtual tape shelf (VTS)
    # to a tape gateway. Virtual tapes archived in the VTS are not
    # associated with any gateway. However after a tape is retrieved, it is
    # associated with a gateway, even though it is also listed in the VTS,
    # that is, archive. This operation is only supported in the tape gateway
    # type.
    #
    # Once a tape is successfully retrieved to a gateway, it cannot be
    # retrieved again to another gateway. You must archive the tape again
    # before you can retrieve it to another gateway. This operation is only
    # supported in the tape gateway type.
    json_operation retrieve_tape_archive, "RetrieveTapeArchive", ::AWS::StorageGateway::RetrieveTapeArchiveRequest, ::AWS::StorageGateway::RetrieveTapeArchiveResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Retrieves the recovery point for the specified virtual tape. This
    # operation is only supported in the tape gateway type.
    #
    # A recovery point is a point in time view of a virtual tape at which
    # all the data on the tape is consistent. If your gateway crashes,
    # virtual tapes that have recovery points can be recovered to a new
    # gateway.
    #
    # **Note:**
    #
    # The virtual tape can be retrieved to only one gateway. The retrieved
    # tape is read-only. The virtual tape can be retrieved to only a tape
    # gateway. There is no charge for retrieving recovery points.
    json_operation retrieve_tape_recovery_point, "RetrieveTapeRecoveryPoint", ::AWS::StorageGateway::RetrieveTapeRecoveryPointRequest, ::AWS::StorageGateway::RetrieveTapeRecoveryPointResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Sets the password for your VM local console. When you log in to the
    # local console for the first time, you log in to the VM with the
    # default credentials. We recommend that you set a new password. You
    # don't need to know the default password to set a new password.
    json_operation set_local_console_password, "SetLocalConsolePassword", ::AWS::StorageGateway::SetLocalConsolePasswordRequest, ::AWS::StorageGateway::SetLocalConsolePasswordResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Sets the password for the guest user `smbguest`. The `smbguest` user
    # is the user when the authentication method for the file share is set
    # to `GuestAccess`. This operation only supported for S3 File Gateways
    json_operation set_smb_guest_password, "SetSMBGuestPassword", ::AWS::StorageGateway::SetSMBGuestPasswordRequest, ::AWS::StorageGateway::SetSMBGuestPasswordResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Shuts down a Tape Gateway or Volume Gateway. To specify which gateway
    # to shut down, use the Amazon Resource Name (ARN) of the gateway in the
    # body of your request.
    #
    # **Note:**
    #
    # This API action cannot be used to shut down S3 File Gateway or FSx
    # File Gateway.
    #
    # The operation shuts down the gateway service component running in the
    # gateway's virtual machine (VM) and not the host VM.
    #
    # **Note:**
    #
    # If you want to shut down the VM, it is recommended that you first shut
    # down the gateway component in the VM to avoid unpredictable
    # conditions.
    #
    # After the gateway is shutdown, you cannot call any other API except
    # StartGateway, DescribeGatewayInformation, and ListGateways. For more
    # information, see ActivateGateway. Your applications cannot read from
    # or write to the gateway's storage volumes, and there are no snapshots
    # taken.
    #
    # **Note:**
    #
    # When you make a shutdown request, you will get a `200 OK` success
    # response immediately. However, it might take some time for the gateway
    # to shut down. You can call the DescribeGatewayInformation API to check
    # the status. For more information, see ActivateGateway.
    #
    # If do not intend to use the gateway again, you must delete the gateway
    # (using DeleteGateway) to no longer pay software charges associated
    # with the gateway.
    json_operation shutdown_gateway, "ShutdownGateway", ::AWS::StorageGateway::ShutdownGatewayRequest, ::AWS::StorageGateway::ShutdownGatewayResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Start a test that verifies that the specified gateway is configured
    # for High Availability monitoring in your host environment. This
    # request only initiates the test and that a successful response only
    # indicates that the test was started. It doesn't indicate that the test
    # passed. For the status of the test, invoke the
    # `DescribeAvailabilityMonitorTest` API.
    #
    # **Note:**
    #
    # Starting this test will cause your gateway to go offline for a brief
    # period.
    json_operation start_availability_monitor_test, "StartAvailabilityMonitorTest", ::AWS::StorageGateway::StartAvailabilityMonitorTestRequest, ::AWS::StorageGateway::StartAvailabilityMonitorTestResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Starts generating a report of the file metadata currently cached by an
    # S3 File Gateway for a specific file share. You can use this report to
    # identify and resolve issues if you have files failing upload from your
    # gateway to Amazon S3. The report is a CSV file containing a list of
    # files which match the set of filter parameters you specify in the
    # request.
    #
    # **Note:**
    #
    # The **Files Failing Upload** flag is reset every 24 hours and during
    # gateway reboot. If this report captures the files after the reset, but
    # before they become flagged again, they will not be reported as **Files
    # Failing Upload**.
    #
    # The following requirements must be met to successfully generate a
    # cache report:
    #
    # - You must have `s3:PutObject` and `s3:AbortMultipartUpload`
    #   permissions for the Amazon S3 bucket where you want to store the
    #   cache report.
    # - No other cache reports can currently be in-progress for the
    #   specified file share.
    # - There must be fewer than 10 existing cache reports for the specified
    #   file share.
    # - The gateway must be online and connected to Amazon Web Services.
    # - The root disk must have at least 20GB of free space when report
    #   generation starts.
    # - You must specify at least one value for `InclusionFilters` or
    #   `ExclusionFilters` in the request.
    json_operation start_cache_report, "StartCacheReport", ::AWS::StorageGateway::StartCacheReportRequest, ::AWS::StorageGateway::StartCacheReportResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Starts a gateway that you previously shut down (see ShutdownGateway).
    # After the gateway starts, you can then make other API calls, your
    # applications can read from or write to the gateway's storage volumes
    # and you will be able to take snapshot backups.
    #
    # **Note:**
    #
    # When you make a request, you will get a 200 OK success response
    # immediately. However, it might take some time for the gateway to be
    # ready. You should call DescribeGatewayInformation and check the status
    # before making any additional API calls. For more information, see
    # ActivateGateway.
    #
    # To specify which gateway to start, use the Amazon Resource Name (ARN)
    # of the gateway in your request.
    json_operation start_gateway, "StartGateway", ::AWS::StorageGateway::StartGatewayRequest, ::AWS::StorageGateway::StartGatewayResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the automatic tape creation policy of a gateway. Use this to
    # update the policy with a new set of automatic tape creation rules.
    # This is only supported for tape gateways.
    #
    # By default, there is no automatic tape creation policy.
    #
    # **Note:**
    #
    # A gateway can have only one automatic tape creation policy.
    json_operation update_automatic_tape_creation_policy, "UpdateAutomaticTapeCreationPolicy", ::AWS::StorageGateway::UpdateAutomaticTapeCreationPolicyRequest, ::AWS::StorageGateway::UpdateAutomaticTapeCreationPolicyResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the bandwidth rate limits of a gateway. You can update both
    # the upload and download bandwidth rate limit or specify only one of
    # the two. If you don't set a bandwidth rate limit, the existing rate
    # limit remains. This operation is supported only for the stored volume,
    # cached volume, and tape gateway types. To update bandwidth rate limits
    # for S3 file gateways, use UpdateBandwidthRateLimitSchedule.
    #
    # By default, a gateway's bandwidth rate limits are not set. If you
    # don't set any limit, the gateway does not have any limitations on its
    # bandwidth usage and could potentially use the maximum available
    # bandwidth.
    #
    # To specify which gateway to update, use the Amazon Resource Name (ARN)
    # of the gateway in your request.
    json_operation update_bandwidth_rate_limit, "UpdateBandwidthRateLimit", ::AWS::StorageGateway::UpdateBandwidthRateLimitRequest, ::AWS::StorageGateway::UpdateBandwidthRateLimitResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the bandwidth rate limit schedule for a specified gateway. By
    # default, gateways do not have bandwidth rate limit schedules, which
    # means no bandwidth rate limiting is in effect. Use this to initiate or
    # update a gateway's bandwidth rate limit schedule. This operation is
    # supported for volume, tape, and S3 file gateways. S3 file gateways
    # support bandwidth rate limits for upload only. FSx file gateways do
    # not support bandwidth rate limits.
    json_operation update_bandwidth_rate_limit_schedule, "UpdateBandwidthRateLimitSchedule", ::AWS::StorageGateway::UpdateBandwidthRateLimitScheduleRequest, ::AWS::StorageGateway::UpdateBandwidthRateLimitScheduleResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the Challenge-Handshake Authentication Protocol (CHAP)
    # credentials for a specified iSCSI target. By default, a gateway does
    # not have CHAP enabled; however, for added security, you might use it.
    # This operation is supported in the volume and tape gateway types.
    #
    # **Important:**
    #
    # When you update CHAP credentials, all existing connections on the
    # target are closed and initiators must reconnect with the new
    # credentials.
    json_operation update_chap_credentials, "UpdateChapCredentials", ::AWS::StorageGateway::UpdateChapCredentialsRequest, ::AWS::StorageGateway::UpdateChapCredentialsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a file system association. This operation is only supported in
    # the FSx File Gateways.
    json_operation update_file_system_association, "UpdateFileSystemAssociation", ::AWS::StorageGateway::UpdateFileSystemAssociationRequest, ::AWS::StorageGateway::UpdateFileSystemAssociationResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a gateway's metadata, which includes the gateway's name, time
    # zone, and metadata cache size. To specify which gateway to update, use
    # the Amazon Resource Name (ARN) of the gateway in your request.
    #
    # **Note:**
    #
    # For gateways activated after September 2, 2015, the gateway's ARN
    # contains the gateway ID rather than the gateway name. However,
    # changing the name of the gateway has no effect on the gateway's ARN.
    json_operation update_gateway_information, "UpdateGatewayInformation", ::AWS::StorageGateway::UpdateGatewayInformationRequest, ::AWS::StorageGateway::UpdateGatewayInformationResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the gateway virtual machine (VM) software. The request
    # immediately triggers the software update. By default, the gateway
    # updates to the latest software version that is available to it. To
    # update the gateway to a specific software version that was already
    # made available to it instead, specify `TargetSoftwareVersion`. You
    # can't specify `TargetSoftwareVersion` for Amazon FSx File Gateway.
    #
    # For information about the software versions for each gateway type, see
    # the release notes in the [Amazon S3 File Gateway User
    # Guide](https://docs.aws.amazon.com/filegateway/latest/files3/release-notes.html),
    # the [Volume Gateway User
    # Guide](https://docs.aws.amazon.com/storagegateway/latest/vgw/release-notes.html),
    # or the [Tape Gateway User
    # Guide](https://docs.aws.amazon.com/storagegateway/latest/tgw/release-notes.html).
    #
    # **Note:**
    #
    # When you make this request, you get a `200 OK` success response
    # immediately. However, it might take some time for the update to
    # complete. You can call DescribeGatewayInformation to verify the
    # gateway is in the `STATE_RUNNING` state.
    #
    # **Important:**
    #
    # A software update forces a system restart of your gateway. You can
    # minimize the chance of any disruption to your applications by
    # increasing your iSCSI Initiators' timeouts. For more information about
    # increasing iSCSI Initiator timeouts for Windows and Linux, see
    # [Customizing your Windows iSCSI
    # settings](https://docs.aws.amazon.com/storagegateway/latest/userguide/ConfiguringiSCSIClientInitiatorWindowsClient.html#CustomizeWindowsiSCSISettings)
    # and [Customizing your Linux iSCSI
    # settings](https://docs.aws.amazon.com/storagegateway/latest/userguide/ConfiguringiSCSIClientInitiatorRedHatClient.html#CustomizeLinuxiSCSISettings),
    # respectively.
    json_operation update_gateway_software_now, "UpdateGatewaySoftwareNow", ::AWS::StorageGateway::UpdateGatewaySoftwareNowRequest, ::AWS::StorageGateway::UpdateGatewaySoftwareNowResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a gateway's maintenance window schedule, with settings for
    # monthly or weekly cadence, specific day and time to begin maintenance,
    # and which types of updates to apply. Time configuration uses the
    # gateway's time zone. You can pass values for a complete maintenance
    # schedule, or update policy, or both. Previous values will persist for
    # whichever setting you choose not to modify. If an incomplete or
    # invalid maintenance schedule is passed, the entire request will be
    # rejected with an error and no changes will occur.
    #
    # A complete maintenance schedule must include values for *both*
    # `MinuteOfHour` and `HourOfDay`, and *either* `DayOfMonth` *or*
    # `DayOfWeek`.
    #
    # **Note:**
    #
    # We recommend keeping maintenance updates turned on, except in specific
    # use cases where the brief disruptions caused by updating the gateway
    # could critically impact your deployment.
    json_operation update_maintenance_start_time, "UpdateMaintenanceStartTime", ::AWS::StorageGateway::UpdateMaintenanceStartTimeRequest, ::AWS::StorageGateway::UpdateMaintenanceStartTimeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a Network File System (NFS) file share. This operation is only
    # supported in S3 File Gateways.
    #
    # **Note:**
    #
    # To leave a file share field unchanged, set the corresponding input
    # field to null.
    #
    # Updates the following file share settings:
    #
    # - Default storage class for your S3 bucket
    # - Metadata defaults for your S3 bucket
    # - Allowed NFS clients for your file share
    # - Squash settings
    # - Write status of your file share
    json_operation update_nfs_file_share, "UpdateNFSFileShare", ::AWS::StorageGateway::UpdateNFSFileShareRequest, ::AWS::StorageGateway::UpdateNFSFileShareResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a Server Message Block (SMB) file share. This operation is
    # only supported for S3 File Gateways.
    #
    # **Note:**
    #
    # To leave a file share field unchanged, set the corresponding input
    # field to null.
    #
    # **Important:**
    #
    # File gateways require Security Token Service (Amazon Web Services STS)
    # to be activated to enable you to create a file share. Make sure that
    # Amazon Web Services STS is activated in the Amazon Web Services Region
    # you are creating your file gateway in. If Amazon Web Services STS is
    # not activated in this Amazon Web Services Region, activate it. For
    # information about how to activate Amazon Web Services STS, see
    # [Activating and deactivating Amazon Web Services STS in an Amazon Web
    # Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *Identity and Access Management User Guide*.
    #
    # File gateways don't support creating hard or symbolic links on a file
    # share.
    json_operation update_smb_file_share, "UpdateSMBFileShare", ::AWS::StorageGateway::UpdateSMBFileShareRequest, ::AWS::StorageGateway::UpdateSMBFileShareResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Controls whether the shares on an S3 File Gateway are visible in a net
    # view or browse list. The operation is only supported for S3 File
    # Gateways.
    json_operation update_smb_file_share_visibility, "UpdateSMBFileShareVisibility", ::AWS::StorageGateway::UpdateSMBFileShareVisibilityRequest, ::AWS::StorageGateway::UpdateSMBFileShareVisibilityResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Sets the transport that an Amazon S3 file gateway uses to communicate
    # with your Active Directory domain controllers, and optionally sets the
    # certificate authority (CA) certificates that the gateway trusts for
    # LDAPS. With `LDAPS`, the gateway sends LDAP traffic to the domain
    # controller over TCP port 636 and no longer needs port 389. It checks
    # that each domain controller's certificate chains to a CA certificate
    # in the bundle and contains the domain controller's fully qualified
    # domain name (FQDN). It doesn't check whether a certificate has been
    # revoked. To stop trusting a CA, replace the bundle with one that
    # doesn't contain it. This action is only supported for Amazon S3 file
    # gateways.
    #
    # You can call this operation before or after the gateway joins the
    # domain. If your network blocks port 389, set `LDAPS` before you join
    # the gateway to the domain. A join over LDAP needs port 389. Applying a
    # change doesn't require you to join the gateway to the domain again.
    #
    # On a joined gateway, setting `LDAPS` or switching from `LDAPS` to
    # `LDAP` briefly restarts the gateway service that looks up Active
    # Directory users and groups. Existing SMB connections stay open.
    #
    # `UpdateSMBLdapsSettings` doesn't test the connection to your domain
    # controllers. If the bundle doesn't contain the CA that issued their
    # certificates, the call succeeds, but the gateway can't look up Active
    # Directory users and groups over LDAPS, and a later `JoinDomain` fails.
    #
    # The CA certificate bundle is replace-only. If you specify
    # `LdapsCaCertificateBundle`, it replaces the bundle that the gateway
    # stores. If you omit it, the gateway keeps the stored bundle. Switching
    # the transport to `LDAP` keeps the stored bundle, so you can switch
    # back to `LDAPS` later without supplying it again. The gateway reuses
    # the stored bundle as it is and doesn't check whether its certificates
    # have expired. To rotate CA certificates, first specify a bundle that
    # contains both the old and the new CA certificates. After all your
    # domain controllers use certificates from the new CA, specify a bundle
    # that contains only the new CA certificates.
    #
    # **Note:**
    #
    # Supply the certificates of the root CA and of every intermediate CA
    # that issued your domain controllers' certificates, not a domain
    # controller's own certificate. If a domain controller uses a
    # self-signed certificate, supply that certificate. If your domain
    # controller certificates were issued by AWS Private CA, use the
    # `Certificate` value and, if it is present, the `CertificateChain`
    # value that the `GetCertificateAuthorityCertificate` operation returns.
    # Don't use a domain controller certificate that `GetCertificate`
    # returns. LDAPS stops working when that certificate is renewed.
    #
    # This operation can return the following `errorCode` values in a
    # StorageGatewayError:
    #
    # - `LdapsCertificateInvalid`: The bundle isn't in PEM format, contains
    #   no certificate or more than 10 certificates, contains a certificate
    #   that can't be parsed, or contains a private key or another block
    #   that isn't a certificate. Nothing is changed.
    # - `LdapsCertificateExpired`: At least one certificate in the bundle
    #   has expired. Nothing is changed.
    # - `LdapsCertificateNotFound`: You specified `LDAPS`, but the request
    #   has no bundle and the gateway has none stored. Nothing is changed.
    # - `OutdatedGateway` or `NotSupported`: The gateway software version
    #   doesn't support LDAPS. Update the gateway software. Nothing is
    #   changed.
    #
    # If the call fails with an `InternalServerError`, the change might be
    # partly applied. Call `UpdateSMBLdapsSettings` again with the same
    # parameters.
    #
    # **Note:**
    #
    # For information about the network ports that LDAPS requires, see [Use
    # LDAPS with Active
    # Directory](https://docs.aws.amazon.com/filegateway/latest/files3/smb-ldaps.html)
    # in the *Amazon S3 File Gateway User Guide*.
    json_operation update_smb_ldaps_settings, "UpdateSMBLdapsSettings", ::AWS::StorageGateway::UpdateSMBLdapsSettingsRequest, ::AWS::StorageGateway::UpdateSMBLdapsSettingsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the list of Active Directory users and groups that have
    # special permissions for SMB file shares on the gateway.
    json_operation update_smb_local_groups, "UpdateSMBLocalGroups", ::AWS::StorageGateway::UpdateSMBLocalGroupsRequest, ::AWS::StorageGateway::UpdateSMBLocalGroupsResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the SMB security strategy level for an Amazon S3 file gateway.
    # This action is only supported for Amazon S3 file gateways.
    #
    # **Note:**
    #
    # For information about configuring this setting using the Amazon Web
    # Services console, see [Setting a security level for your
    # gateway](https://docs.aws.amazon.com/filegateway/latest/files3/security-strategy.html)
    # in the *Amazon S3 File Gateway User Guide*.
    #
    # A higher security strategy level can affect performance of the
    # gateway.
    json_operation update_smb_security_strategy, "UpdateSMBSecurityStrategy", ::AWS::StorageGateway::UpdateSMBSecurityStrategyRequest, ::AWS::StorageGateway::UpdateSMBSecurityStrategyResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates a snapshot schedule configured for a gateway volume. This
    # operation is only supported in the cached volume and stored volume
    # gateway types.
    #
    # The default snapshot schedule for volume is once every 24 hours,
    # starting at the creation time of the volume. You can use this API to
    # change the snapshot schedule configured for the volume.
    #
    # In the request you must identify the gateway volume whose snapshot
    # schedule you want to update, and the schedule information, including
    # when you want the snapshot to begin on a day and the frequency (in
    # hours) of snapshots.
    json_operation update_snapshot_schedule, "UpdateSnapshotSchedule", ::AWS::StorageGateway::UpdateSnapshotScheduleRequest, ::AWS::StorageGateway::UpdateSnapshotScheduleResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    # Updates the type of medium changer in a tape gateway. When you
    # activate a tape gateway, you select a medium changer type for the tape
    # gateway. This operation enables you to select a different type of
    # medium changer after a tape gateway is activated. This operation is
    # only supported in the tape gateway type.
    json_operation update_vtl_device_type, "UpdateVTLDeviceType", ::AWS::StorageGateway::UpdateVTLDeviceTypeRequest, ::AWS::StorageGateway::UpdateVTLDeviceTypeResponse,
      errors: [InternalServerError, InvalidGatewayRequestException]

    def describe_tape_archives_pages(input : DescribeTapeArchivesRequest) : ::Iterator(DescribeTapeArchivesResponse)
      Paginators::DescribeTapeArchives.new(self, input)
    end

    define_kwargs_overload(:describe_tape_archives_pages, DescribeTapeArchivesRequest, ::Iterator(DescribeTapeArchivesResponse))

    def describe_tape_archives_each_item(input : DescribeTapeArchivesRequest) : ::Iterator(TapeArchive)
      describe_tape_archives_pages(input).flat_map do |page|
        page.tape_archives || ::Array(TapeArchive?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tape_archives_each_item, DescribeTapeArchivesRequest, ::Iterator(TapeArchive))

    def describe_tape_recovery_points_pages(input : DescribeTapeRecoveryPointsRequest) : ::Iterator(DescribeTapeRecoveryPointsResponse)
      Paginators::DescribeTapeRecoveryPoints.new(self, input)
    end

    define_kwargs_overload(:describe_tape_recovery_points_pages, DescribeTapeRecoveryPointsRequest, ::Iterator(DescribeTapeRecoveryPointsResponse))

    def describe_tape_recovery_points_each_item(input : DescribeTapeRecoveryPointsRequest) : ::Iterator(TapeRecoveryPointInfo)
      describe_tape_recovery_points_pages(input).flat_map do |page|
        page.tape_recovery_point_infos || ::Array(TapeRecoveryPointInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tape_recovery_points_each_item, DescribeTapeRecoveryPointsRequest, ::Iterator(TapeRecoveryPointInfo))

    def describe_tapes_pages(input : DescribeTapesRequest) : ::Iterator(DescribeTapesResponse)
      Paginators::DescribeTapes.new(self, input)
    end

    define_kwargs_overload(:describe_tapes_pages, DescribeTapesRequest, ::Iterator(DescribeTapesResponse))

    def describe_tapes_each_item(input : DescribeTapesRequest) : ::Iterator(Tape)
      describe_tapes_pages(input).flat_map do |page|
        page.tapes || ::Array(Tape?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tapes_each_item, DescribeTapesRequest, ::Iterator(Tape))

    def describe_vtl_devices_pages(input : DescribeVTLDevicesRequest) : ::Iterator(DescribeVTLDevicesResponse)
      Paginators::DescribeVTLDevices.new(self, input)
    end

    define_kwargs_overload(:describe_vtl_devices_pages, DescribeVTLDevicesRequest, ::Iterator(DescribeVTLDevicesResponse))

    def describe_vtl_devices_each_item(input : DescribeVTLDevicesRequest) : ::Iterator(VTLDevice)
      describe_vtl_devices_pages(input).flat_map do |page|
        page.vtl_devices || ::Array(VTLDevice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_vtl_devices_each_item, DescribeVTLDevicesRequest, ::Iterator(VTLDevice))

    def list_cache_reports_pages(input : ListCacheReportsRequest) : ::Iterator(ListCacheReportsResponse)
      Paginators::ListCacheReports.new(self, input)
    end

    define_kwargs_overload(:list_cache_reports_pages, ListCacheReportsRequest, ::Iterator(ListCacheReportsResponse))

    def list_cache_reports_each_item(input : ListCacheReportsRequest) : ::Iterator(CacheReportInfo)
      list_cache_reports_pages(input).flat_map do |page|
        page.cache_report_list || ::Array(CacheReportInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cache_reports_each_item, ListCacheReportsRequest, ::Iterator(CacheReportInfo))

    def list_file_shares_pages(input : ListFileSharesRequest) : ::Iterator(ListFileSharesResponse)
      Paginators::ListFileShares.new(self, input)
    end

    define_kwargs_overload(:list_file_shares_pages, ListFileSharesRequest, ::Iterator(ListFileSharesResponse))

    def list_file_shares_each_item(input : ListFileSharesRequest) : ::Iterator(FileShareInfo)
      list_file_shares_pages(input).flat_map do |page|
        page.file_share_info_list || ::Array(FileShareInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_file_shares_each_item, ListFileSharesRequest, ::Iterator(FileShareInfo))

    def list_file_system_associations_pages(input : ListFileSystemAssociationsRequest) : ::Iterator(ListFileSystemAssociationsResponse)
      Paginators::ListFileSystemAssociations.new(self, input)
    end

    define_kwargs_overload(:list_file_system_associations_pages, ListFileSystemAssociationsRequest, ::Iterator(ListFileSystemAssociationsResponse))

    def list_file_system_associations_each_item(input : ListFileSystemAssociationsRequest) : ::Iterator(FileSystemAssociationSummary)
      list_file_system_associations_pages(input).flat_map do |page|
        page.file_system_association_summary_list || ::Array(FileSystemAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_file_system_associations_each_item, ListFileSystemAssociationsRequest, ::Iterator(FileSystemAssociationSummary))

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(GatewayInfo)
      list_gateways_pages(input).flat_map do |page|
        page.gateways || ::Array(GatewayInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(GatewayInfo))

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

    def list_tape_pools_pages(input : ListTapePoolsRequest) : ::Iterator(ListTapePoolsResponse)
      Paginators::ListTapePools.new(self, input)
    end

    define_kwargs_overload(:list_tape_pools_pages, ListTapePoolsRequest, ::Iterator(ListTapePoolsResponse))

    def list_tape_pools_each_item(input : ListTapePoolsRequest) : ::Iterator(PoolInfo)
      list_tape_pools_pages(input).flat_map do |page|
        page.pool_infos || ::Array(PoolInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tape_pools_each_item, ListTapePoolsRequest, ::Iterator(PoolInfo))

    def list_tapes_pages(input : ListTapesRequest) : ::Iterator(ListTapesResponse)
      Paginators::ListTapes.new(self, input)
    end

    define_kwargs_overload(:list_tapes_pages, ListTapesRequest, ::Iterator(ListTapesResponse))

    def list_tapes_each_item(input : ListTapesRequest) : ::Iterator(TapeInfo)
      list_tapes_pages(input).flat_map do |page|
        page.tape_infos || ::Array(TapeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tapes_each_item, ListTapesRequest, ::Iterator(TapeInfo))

    def list_volumes_pages(input : ListVolumesRequest) : ::Iterator(ListVolumesResponse)
      Paginators::ListVolumes.new(self, input)
    end

    define_kwargs_overload(:list_volumes_pages, ListVolumesRequest, ::Iterator(ListVolumesResponse))

    def list_volumes_each_item(input : ListVolumesRequest) : ::Iterator(VolumeInfo)
      list_volumes_pages(input).flat_map do |page|
        page.volume_infos || ::Array(VolumeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_volumes_each_item, ListVolumesRequest, ::Iterator(VolumeInfo))
    OPERATIONS = {
      {name: :activate_gateway, input: ActivateGatewayRequest, output: ActivateGatewayResponse, kind: :request},
      {name: :add_cache, input: AddCacheRequest, output: AddCacheResponse, kind: :request},
      {name: :add_tags_to_resource, input: AddTagsToResourceRequest, output: AddTagsToResourceResponse, kind: :request},
      {name: :add_upload_buffer, input: AddUploadBufferRequest, output: AddUploadBufferResponse, kind: :request},
      {name: :add_working_storage, input: AddWorkingStorageRequest, output: AddWorkingStorageResponse, kind: :request},
      {name: :assign_tape_pool, input: AssignTapePoolRequest, output: AssignTapePoolResponse, kind: :request},
      {name: :associate_file_system, input: AssociateFileSystemRequest, output: AssociateFileSystemResponse, kind: :request},
      {name: :attach_volume, input: AttachVolumeRequest, output: AttachVolumeResponse, kind: :request},
      {name: :cancel_archival, input: CancelArchivalRequest, output: CancelArchivalResponse, kind: :request},
      {name: :cancel_cache_report, input: CancelCacheReportRequest, output: CancelCacheReportResponse, kind: :request},
      {name: :cancel_retrieval, input: CancelRetrievalRequest, output: CancelRetrievalResponse, kind: :request},
      {name: :create_cachedi_scsi_volume, input: CreateCachediSCSIVolumeRequest, output: CreateCachediSCSIVolumeResponse, kind: :request},
      {name: :create_nfs_file_share, input: CreateNFSFileShareRequest, output: CreateNFSFileShareResponse, kind: :request},
      {name: :create_smb_file_share, input: CreateSMBFileShareRequest, output: CreateSMBFileShareResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :create_snapshot_from_volume_recovery_point, input: CreateSnapshotFromVolumeRecoveryPointRequest, output: CreateSnapshotFromVolumeRecoveryPointResponse, kind: :request},
      {name: :create_storedi_scsi_volume, input: CreateStorediSCSIVolumeRequest, output: CreateStorediSCSIVolumeResponse, kind: :request},
      {name: :create_tape_pool, input: CreateTapePoolRequest, output: CreateTapePoolResponse, kind: :request},
      {name: :create_tapes, input: CreateTapesRequest, output: CreateTapesResponse, kind: :request},
      {name: :create_tape_with_barcode, input: CreateTapeWithBarcodeRequest, output: CreateTapeWithBarcodeResponse, kind: :request},
      {name: :delete_automatic_tape_creation_policy, input: DeleteAutomaticTapeCreationPolicyRequest, output: DeleteAutomaticTapeCreationPolicyResponse, kind: :request},
      {name: :delete_bandwidth_rate_limit, input: DeleteBandwidthRateLimitRequest, output: DeleteBandwidthRateLimitResponse, kind: :request},
      {name: :delete_cache_report, input: DeleteCacheReportRequest, output: DeleteCacheReportResponse, kind: :request},
      {name: :delete_chap_credentials, input: DeleteChapCredentialsRequest, output: DeleteChapCredentialsResponse, kind: :request},
      {name: :delete_file_share, input: DeleteFileShareRequest, output: DeleteFileShareResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: DeleteGatewayResponse, kind: :request},
      {name: :delete_snapshot_schedule, input: DeleteSnapshotScheduleRequest, output: DeleteSnapshotScheduleResponse, kind: :request},
      {name: :delete_tape, input: DeleteTapeRequest, output: DeleteTapeResponse, kind: :request},
      {name: :delete_tape_archive, input: DeleteTapeArchiveRequest, output: DeleteTapeArchiveResponse, kind: :request},
      {name: :delete_tape_pool, input: DeleteTapePoolRequest, output: DeleteTapePoolResponse, kind: :request},
      {name: :delete_volume, input: DeleteVolumeRequest, output: DeleteVolumeResponse, kind: :request},
      {name: :describe_availability_monitor_test, input: DescribeAvailabilityMonitorTestRequest, output: DescribeAvailabilityMonitorTestResponse, kind: :request},
      {name: :describe_bandwidth_rate_limit, input: DescribeBandwidthRateLimitRequest, output: DescribeBandwidthRateLimitResponse, kind: :request},
      {name: :describe_bandwidth_rate_limit_schedule, input: DescribeBandwidthRateLimitScheduleRequest, output: DescribeBandwidthRateLimitScheduleResponse, kind: :request},
      {name: :describe_cache, input: DescribeCacheRequest, output: DescribeCacheResponse, kind: :request},
      {name: :describe_cachedi_scsi_volumes, input: DescribeCachediSCSIVolumesRequest, output: DescribeCachediSCSIVolumesResponse, kind: :request},
      {name: :describe_cache_report, input: DescribeCacheReportRequest, output: DescribeCacheReportResponse, kind: :request},
      {name: :describe_chap_credentials, input: DescribeChapCredentialsRequest, output: DescribeChapCredentialsResponse, kind: :request},
      {name: :describe_file_system_associations, input: DescribeFileSystemAssociationsRequest, output: DescribeFileSystemAssociationsResponse, kind: :request},
      {name: :describe_gateway_information, input: DescribeGatewayInformationRequest, output: DescribeGatewayInformationResponse, kind: :request},
      {name: :describe_maintenance_start_time, input: DescribeMaintenanceStartTimeRequest, output: DescribeMaintenanceStartTimeResponse, kind: :request},
      {name: :describe_nfs_file_shares, input: DescribeNFSFileSharesRequest, output: DescribeNFSFileSharesResponse, kind: :request},
      {name: :describe_smb_file_shares, input: DescribeSMBFileSharesRequest, output: DescribeSMBFileSharesResponse, kind: :request},
      {name: :describe_smb_settings, input: DescribeSMBSettingsRequest, output: DescribeSMBSettingsResponse, kind: :request},
      {name: :describe_snapshot_schedule, input: DescribeSnapshotScheduleRequest, output: DescribeSnapshotScheduleResponse, kind: :request},
      {name: :describe_storedi_scsi_volumes, input: DescribeStorediSCSIVolumesRequest, output: DescribeStorediSCSIVolumesResponse, kind: :request},
      {name: :describe_tape_archives, input: DescribeTapeArchivesRequest, output: DescribeTapeArchivesResponse, kind: :request},
      {name: :describe_tape_recovery_points, input: DescribeTapeRecoveryPointsRequest, output: DescribeTapeRecoveryPointsResponse, kind: :request},
      {name: :describe_tapes, input: DescribeTapesRequest, output: DescribeTapesResponse, kind: :request},
      {name: :describe_upload_buffer, input: DescribeUploadBufferRequest, output: DescribeUploadBufferResponse, kind: :request},
      {name: :describe_vtl_devices, input: DescribeVTLDevicesRequest, output: DescribeVTLDevicesResponse, kind: :request},
      {name: :describe_working_storage, input: DescribeWorkingStorageRequest, output: DescribeWorkingStorageResponse, kind: :request},
      {name: :detach_volume, input: DetachVolumeRequest, output: DetachVolumeResponse, kind: :request},
      {name: :disable_gateway, input: DisableGatewayRequest, output: DisableGatewayResponse, kind: :request},
      {name: :disassociate_file_system, input: DisassociateFileSystemRequest, output: DisassociateFileSystemResponse, kind: :request},
      {name: :evict_files_failing_upload, input: EvictFilesFailingUploadRequest, output: EvictFilesFailingUploadResponse, kind: :request},
      {name: :join_domain, input: JoinDomainRequest, output: JoinDomainResponse, kind: :request},
      {name: :list_automatic_tape_creation_policies, input: ListAutomaticTapeCreationPoliciesRequest, output: ListAutomaticTapeCreationPoliciesResponse, kind: :request},
      {name: :list_cache_reports, input: ListCacheReportsRequest, output: ListCacheReportsResponse, kind: :request},
      {name: :list_file_shares, input: ListFileSharesRequest, output: ListFileSharesResponse, kind: :request},
      {name: :list_file_system_associations, input: ListFileSystemAssociationsRequest, output: ListFileSystemAssociationsResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :list_local_disks, input: ListLocalDisksRequest, output: ListLocalDisksResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tape_pools, input: ListTapePoolsRequest, output: ListTapePoolsResponse, kind: :request},
      {name: :list_tapes, input: ListTapesRequest, output: ListTapesResponse, kind: :request},
      {name: :list_volume_initiators, input: ListVolumeInitiatorsRequest, output: ListVolumeInitiatorsResponse, kind: :request},
      {name: :list_volume_recovery_points, input: ListVolumeRecoveryPointsRequest, output: ListVolumeRecoveryPointsResponse, kind: :request},
      {name: :list_volumes, input: ListVolumesRequest, output: ListVolumesResponse, kind: :request},
      {name: :notify_when_uploaded, input: NotifyWhenUploadedRequest, output: NotifyWhenUploadedResponse, kind: :request},
      {name: :refresh_cache, input: RefreshCacheRequest, output: RefreshCacheResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceRequest, output: RemoveTagsFromResourceResponse, kind: :request},
      {name: :reset_cache, input: ResetCacheRequest, output: ResetCacheResponse, kind: :request},
      {name: :retrieve_tape_archive, input: RetrieveTapeArchiveRequest, output: RetrieveTapeArchiveResponse, kind: :request},
      {name: :retrieve_tape_recovery_point, input: RetrieveTapeRecoveryPointRequest, output: RetrieveTapeRecoveryPointResponse, kind: :request},
      {name: :set_local_console_password, input: SetLocalConsolePasswordRequest, output: SetLocalConsolePasswordResponse, kind: :request},
      {name: :set_smb_guest_password, input: SetSMBGuestPasswordRequest, output: SetSMBGuestPasswordResponse, kind: :request},
      {name: :shutdown_gateway, input: ShutdownGatewayRequest, output: ShutdownGatewayResponse, kind: :request},
      {name: :start_availability_monitor_test, input: StartAvailabilityMonitorTestRequest, output: StartAvailabilityMonitorTestResponse, kind: :request},
      {name: :start_cache_report, input: StartCacheReportRequest, output: StartCacheReportResponse, kind: :request},
      {name: :start_gateway, input: StartGatewayRequest, output: StartGatewayResponse, kind: :request},
      {name: :update_automatic_tape_creation_policy, input: UpdateAutomaticTapeCreationPolicyRequest, output: UpdateAutomaticTapeCreationPolicyResponse, kind: :request},
      {name: :update_bandwidth_rate_limit, input: UpdateBandwidthRateLimitRequest, output: UpdateBandwidthRateLimitResponse, kind: :request},
      {name: :update_bandwidth_rate_limit_schedule, input: UpdateBandwidthRateLimitScheduleRequest, output: UpdateBandwidthRateLimitScheduleResponse, kind: :request},
      {name: :update_chap_credentials, input: UpdateChapCredentialsRequest, output: UpdateChapCredentialsResponse, kind: :request},
      {name: :update_file_system_association, input: UpdateFileSystemAssociationRequest, output: UpdateFileSystemAssociationResponse, kind: :request},
      {name: :update_gateway_information, input: UpdateGatewayInformationRequest, output: UpdateGatewayInformationResponse, kind: :request},
      {name: :update_gateway_software_now, input: UpdateGatewaySoftwareNowRequest, output: UpdateGatewaySoftwareNowResponse, kind: :request},
      {name: :update_maintenance_start_time, input: UpdateMaintenanceStartTimeRequest, output: UpdateMaintenanceStartTimeResponse, kind: :request},
      {name: :update_nfs_file_share, input: UpdateNFSFileShareRequest, output: UpdateNFSFileShareResponse, kind: :request},
      {name: :update_smb_file_share, input: UpdateSMBFileShareRequest, output: UpdateSMBFileShareResponse, kind: :request},
      {name: :update_smb_file_share_visibility, input: UpdateSMBFileShareVisibilityRequest, output: UpdateSMBFileShareVisibilityResponse, kind: :request},
      {name: :update_smb_ldaps_settings, input: UpdateSMBLdapsSettingsRequest, output: UpdateSMBLdapsSettingsResponse, kind: :request},
      {name: :update_smb_local_groups, input: UpdateSMBLocalGroupsRequest, output: UpdateSMBLocalGroupsResponse, kind: :request},
      {name: :update_smb_security_strategy, input: UpdateSMBSecurityStrategyRequest, output: UpdateSMBSecurityStrategyResponse, kind: :request},
      {name: :update_snapshot_schedule, input: UpdateSnapshotScheduleRequest, output: UpdateSnapshotScheduleResponse, kind: :request},
      {name: :update_vtl_device_type, input: UpdateVTLDeviceTypeRequest, output: UpdateVTLDeviceTypeResponse, kind: :request},
    }
  end
end
