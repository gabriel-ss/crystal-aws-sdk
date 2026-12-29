require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::StorageGateway
  # A JSON object containing one or more of the following fields:
  #
  # - ActivateGatewayInput$ActivationKey
  # - ActivateGatewayInput$GatewayName
  # - ActivateGatewayInput$GatewayRegion
  # - ActivateGatewayInput$GatewayTimezone
  # - ActivateGatewayInput$GatewayType
  # - ActivateGatewayInput$MediumChangerType
  # - ActivateGatewayInput$TapeDriveType
  class ActivateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your gateway activation key. You can obtain the activation key by
    # sending an HTTP GET request with redirects enabled to the gateway IP
    # address (port 80). The redirect URL returned in the response provides
    # you the activation key for your gateway in the query string parameter
    # `activationKey`. It may also include other activation-related
    # parameters, however, these are merely defaults -- the arguments you
    # pass to the `ActivateGateway` API call determine the actual
    # configuration of your gateway.
    #
    # For more information, see [Getting activation
    # key](https://docs.aws.amazon.com/storagegateway/latest/userguide/get-activation-key.html)
    # in the *Storage Gateway User Guide*.
    member activation_key : ::String, "ActivationKey", required: true

    # **Required.**
    # The name you configured for your gateway.
    member gateway_name : ::String, "GatewayName", required: true

    # **Required.**
    # A value that indicates the time zone you want to set for the gateway.
    # The time zone is of the format "GMT", "GMT-hr:mm", or "GMT+hr:mm". For
    # example, GMT indicates Greenwich Mean Time without any offset.
    # GMT-4:00 indicates the time is 4 hours behind GMT. GMT+2:00 indicates
    # the time is 2 hours ahead of GMT. The time zone is used, for example,
    # for scheduling snapshots and your gateway's maintenance schedule.
    member gateway_timezone : ::String, "GatewayTimezone", required: true

    # **Required.**
    # A value that indicates the Amazon Web Services Region where you want
    # to store your data. The gateway Amazon Web Services Region specified
    # must be the same Amazon Web Services Region as the Amazon Web Services
    # Region in your `Host` header in the request. For more information
    # about available Amazon Web Services Regions and endpoints for Storage
    # Gateway, see [Storage Gateway endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/sg.html) in the
    # *Amazon Web Services General Reference*.
    #
    # Valid Values: See [Storage Gateway endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/sg.html) in the
    # *Amazon Web Services General Reference*.
    member gateway_region : ::String, "GatewayRegion", required: true

    # A value that defines the type of gateway to activate. The type
    # specified is critical to all later functions of the gateway and cannot
    # be changed after activation. The default value is `CACHED`.
    #
    # **Important:**
    #
    # Amazon FSx File Gateway is no longer available to new customers.
    # Existing customers of FSx File Gateway can continue to use the service
    # normally. For capabilities similar to FSx File Gateway, visit [this
    # blog
    # post](https://aws.amazon.com/blogs/storage/switch-your-file-share-access-from-amazon-fsx-file-gateway-to-amazon-fsx-for-windows-file-server/).
    #
    # Valid Values: `STORED` | `CACHED` | `VTL` | `FILE_S3` | `FILE_FSX_SMB`
    member gateway_type : ::String, "GatewayType"

    # The value that indicates the type of tape drive to use for tape
    # gateway. This field is optional.
    #
    # Valid Values: `IBM-ULT3580-TD5`
    member tape_drive_type : ::String, "TapeDriveType"

    # The value that indicates the type of medium changer to use for tape
    # gateway. This field is optional.
    #
    # Valid Values: `STK-L700` | `AWS-Gateway-VTL` | `IBM-03584L32-0402`
    member medium_changer_type : ::String, "MediumChangerType"

    # A list of up to 50 tags that you can assign to the gateway. Each tag
    # is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # that can be represented in UTF-8 format, and the following special
    # characters: + - = . _ : / @. The maximum length of a tag's key is 128
    # characters, and the maximum length for a tag's value is 256
    # characters.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # Storage Gateway returns the Amazon Resource Name (ARN) of the activated
  # gateway. It is a string made of information such as your account,
  # gateway name, and Amazon Web Services Region. This ARN is used to
  # reference the gateway in other API operations as well as resource-based
  # authorization.
  #
  # **Note:**
  #
  # For gateways activated prior to September 02, 2015, the gateway ARN
  # contains the gateway name rather than the gateway ID. Changing the name
  # of the gateway has no effect on the gateway ARN.
  class ActivateGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::ActiveDirectoryStatus, ActiveDirectoryStatus,
    {AccessDenied, "ACCESS_DENIED", ""},
    {Detached, "DETACHED", ""},
    {Joined, "JOINED", ""},
    {Joining, "JOINING", ""},
    {NetworkError, "NETWORK_ERROR", ""},
    {Timeout, "TIMEOUT", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
    {InsufficientPermissions, "INSUFFICIENT_PERMISSIONS", ""},
  )

  class AddCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # An array of strings that identify disks that are to be configured as
    # working storage. Each string has a minimum length of 1 and maximum
    # length of 300. You can get the disk IDs from the ListLocalDisks API.
    member disk_ids : ::Array(::String), "DiskIds", required: true

    define_shape_methods
  end

  class AddCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # AddTagsToResourceInput
  class AddTagsToResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to add tags
    # to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key-value pair that represents the tag you want to add to the
    # resource. The value can be an empty string.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags", required: true

    define_shape_methods
  end

  # AddTagsToResourceOutput
  class AddTagsToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource you want to add tags
    # to.
    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  class AddUploadBufferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # An array of strings that identify disks that are to be configured as
    # working storage. Each string has a minimum length of 1 and maximum
    # length of 300. You can get the disk IDs from the ListLocalDisks API.
    member disk_ids : ::Array(::String), "DiskIds", required: true

    define_shape_methods
  end

  class AddUploadBufferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - AddWorkingStorageInput$DiskIds
  class AddWorkingStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # An array of strings that identify disks that are to be configured as
    # working storage. Each string has a minimum length of 1 and maximum
    # length of 300. You can get the disk IDs from the ListLocalDisks API.
    member disk_ids : ::Array(::String), "DiskIds", required: true

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # for which working storage was configured.
  class AddWorkingStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class AssignTapePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the virtual tape that you
    # want to add to the tape pool.
    member tape_arn : ::String, "TapeARN", required: true

    # **Required.**
    # The ID of the pool that you want to add your tape to for archiving.
    # The tape in this pool is archived in the S3 storage class that is
    # associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Glacier Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId", required: true

    # Set permissions to bypass governance retention. If the lock type of
    # the archived tape is `Governance`, the tape's archived age is not
    # older than `RetentionLockInDays`, and the user does not already have
    # `BypassGovernanceRetention`, setting this to TRUE enables the user to
    # bypass the retention lock. This parameter is set to true by default
    # for calls from the console.
    #
    # Valid values: `TRUE` | `FALSE`
    member bypass_governance_retention : ::Bool, "BypassGovernanceRetention"

    define_shape_methods
  end

  class AssignTapePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique Amazon Resource Names (ARN) of the virtual tape that was
    # added to the tape pool.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  class AssociateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name of the user credential that has permission to access the
    # root share D$ of the Amazon FSx file system. The user account must
    # belong to the Amazon FSx delegated admin user group.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The password of the user credential.
    member password : ::String, "Password", required: true

    # **Required.**
    # A unique string value that you supply that is used by the FSx File
    # Gateway to ensure idempotent file system association creation.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon FSx file system to
    # associate with the FSx File Gateway.
    member location_arn : ::String, "LocationARN", required: true

    # A list of up to 50 tags that can be assigned to the file system
    # association. Each tag is a key-value pair.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The Amazon Resource Name (ARN) of the storage used for the audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # Specifies the network configuration information for the gateway
    # associated with the Amazon FSx file system.
    #
    # **Note:**
    #
    # If multiple file systems are associated with this gateway, this
    # parameter's `IpAddresses` field is required.
    member endpoint_network_configuration : AWS::StorageGateway::EndpointNetworkConfiguration, "EndpointNetworkConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", gateway_arn="
      @gateway_arn.inspect(io)
      io << ", location_arn="
      @location_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", audit_destination_arn="
      @audit_destination_arn.inspect(io)
      io << ", cache_attributes="
      @cache_attributes.inspect(io)
      io << ", endpoint_network_configuration="
      @endpoint_network_configuration.inspect(io)
      io << ">"
    end
  end

  class AssociateFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the newly created file system association.
    member file_system_association_arn : ::String, "FileSystemAssociationARN"

    define_shape_methods
  end

  # AttachVolumeInput
  class AttachVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway that you want to attach
    # the volume to.
    member gateway_arn : ::String, "GatewayARN", required: true

    # The name of the iSCSI target used by an initiator to connect to a
    # volume and used as a suffix for the target ARN. For example,
    # specifying `TargetName` as *myvolume* results in the target ARN of
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/target/iqn.1997-05.com.amazon:myvolume`.
    # The target name must be unique across all volumes on a gateway.
    #
    # If you don't specify a value, Storage Gateway uses the value that was
    # previously used for this volume as the new target name.
    member target_name : ::String, "TargetName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume to attach to the
    # specified gateway.
    member volume_arn : ::String, "VolumeARN", required: true

    # **Required.**
    # The network interface of the gateway on which to expose the iSCSI
    # target. Accepts IPv4 and IPv6 addresses. Use
    # DescribeGatewayInformation to get a list of the network interfaces
    # available on a gateway.
    #
    # Valid Values: A valid IP address.
    member network_interface_id : ::String, "NetworkInterfaceId", required: true

    # The unique device ID or other distinguishing data that identifies the
    # local disk used to create the volume. This value is only required when
    # you are attaching a stored volume.
    member disk_id : ::String, "DiskId"

    define_shape_methods
  end

  # AttachVolumeOutput
  class AttachVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume that was attached to the
    # gateway.
    member volume_arn : ::String, "VolumeARN"

    # The Amazon Resource Name (ARN) of the volume target, which includes
    # the iSCSI name for the initiator that was used to connect to the
    # target.
    member target_arn : ::String, "TargetARN"

    define_shape_methods
  end

  # Information about the gateway's automatic tape creation policies,
  # including the automatic tape creation rules and the gateway that is
  # using the policies.
  class AutomaticTapeCreationPolicyInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An automatic tape creation policy consists of a list of automatic tape
    # creation rules. This returns the rules that determine when and how to
    # automatically create new tapes.
    member automatic_tape_creation_rules : ::Array(AWS::StorageGateway::AutomaticTapeCreationRule), "AutomaticTapeCreationRules"

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # An automatic tape creation policy consists of automatic tape creation
  # rules where each rule defines when and how to create new tapes. For more
  # information about automatic tape creation, see [Creating Tapes
  # Automatically](https://docs.aws.amazon.com/storagegateway/latest/userguide/GettingStartedCreateTapes.html#CreateTapesAutomatically).
  class AutomaticTapeCreationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A prefix that you append to the barcode of the virtual tape that you
    # are creating. This prefix makes the barcode unique.
    #
    # **Note:**
    #
    # The prefix must be 1-4 characters in length and must be one of the
    # uppercase letters from A to Z.
    member tape_barcode_prefix : ::String, "TapeBarcodePrefix", required: true

    # **Required.**
    # The ID of the pool that you want to add your tape to for archiving.
    # The tape in this pool is archived in the Amazon S3 storage class that
    # is associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Glacier Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The size, in bytes, of the virtual tape capacity.
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes", required: true

    # **Required.**
    # The minimum number of available virtual tapes that the gateway
    # maintains at all times. If the number of tapes on the gateway goes
    # below this value, the gateway creates as many new tapes as are needed
    # to have `MinimumNumTapes` on the gateway. For more information about
    # automatic tape creation, see [Creating Tapes
    # Automatically](https://docs.aws.amazon.com/storagegateway/latest/userguide/GettingStartedCreateTapes.html#CreateTapesAutomatically).
    member minimum_num_tapes : ::Int32, "MinimumNumTapes", required: true

    # Set to `true` to indicate that tapes are to be archived as
    # write-once-read-many (WORM). Set to `false` when WORM is not enabled
    # for tapes.
    member worm : ::Bool, "Worm", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::AutomaticUpdatePolicy, AutomaticUpdatePolicy,
    {AllVersions, "ALL_VERSIONS", ""},
    {EmergencyVersionsOnly, "EMERGENCY_VERSIONS_ONLY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::AvailabilityMonitorTestStatus, AvailabilityMonitorTestStatus,
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
  )

  # Describes a bandwidth rate limit interval for a gateway. A bandwidth
  # rate limit schedule consists of one or more bandwidth rate limit
  # intervals. A bandwidth rate limit interval defines a period of time on
  # one or more days of the week, during which bandwidth rate limits are
  # specified for uploading, downloading, or both.
  #
  # **Note:**
  #
  # FSx File Gateway does not support this feature.
  class BandwidthRateLimitInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hour of the day to start the bandwidth rate limit interval.
    member start_hour_of_day : ::Int32, "StartHourOfDay", required: true

    # **Required.**
    # The minute of the hour to start the bandwidth rate limit interval. The
    # interval begins at the start of that minute. To begin an interval
    # exactly at the start of the hour, use the value `0`.
    member start_minute_of_hour : ::Int32, "StartMinuteOfHour", required: true

    # **Required.**
    # The hour of the day to end the bandwidth rate limit interval.
    member end_hour_of_day : ::Int32, "EndHourOfDay", required: true

    # **Required.**
    # The minute of the hour to end the bandwidth rate limit interval.
    #
    # **Important:**
    #
    # The bandwidth rate limit interval ends at the end of the minute. To
    # end an interval at the end of an hour, use the value `59`.
    member end_minute_of_hour : ::Int32, "EndMinuteOfHour", required: true

    # **Required.**
    # The days of the week component of the bandwidth rate limit interval,
    # represented as ordinal numbers from 0 to 6, where 0 represents Sunday
    # and 6 represents Saturday.
    member days_of_week : ::Array(::Int32), "DaysOfWeek", required: true

    # The average upload rate limit component of the bandwidth rate limit
    # interval, in bits per second. This field does not appear in the
    # response if the upload rate limit is not set.
    #
    # **Note:**
    #
    # For Tape Gateway and Volume Gateway, the minimum value is `51200`.
    #
    # This field is required for S3 File Gateway, and the minimum value is
    # `104857600`.
    member average_upload_rate_limit_in_bits_per_sec : ::Int64, "AverageUploadRateLimitInBitsPerSec"

    # The average download rate limit component of the bandwidth rate limit
    # interval, in bits per second. This field does not appear in the
    # response if the download rate limit is not set.
    #
    # **Note:**
    #
    # S3 File Gateway does not support this feature.
    member average_download_rate_limit_in_bits_per_sec : ::Int64, "AverageDownloadRateLimitInBitsPerSec"

    define_shape_methods
  end

  # The refresh cache information for the file share or FSx file systems.
  class CacheAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Refreshes a file share's cache by using Time To Live (TTL). TTL is the
    # length of time since the last refresh after which access to the
    # directory would cause the file gateway to first refresh that
    # directory's contents from the Amazon S3 bucket or Amazon FSx file
    # system. The TTL duration is in seconds.
    #
    # Valid Values:0, 300 to 2,592,000 seconds (5 minutes to 30 days)
    member cache_stale_timeout_in_seconds : ::Int32, "CacheStaleTimeoutInSeconds"

    define_shape_methods
  end

  # A list of filter parameters and associated values that determine which
  # files are included or excluded from a cache report created by a
  # `StartCacheReport` request. Multiple instances of the same filter
  # parameter are combined with an OR operation, while different parameters
  # are combined with an AND operation.
  class CacheReportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameter name for a filter that determines which files are
    # included or excluded from a cache report.
    #
    # **Valid Names:**
    #
    # UploadFailureReason | UploadState
    member name : (AWS::StorageGateway::CacheReportFilterName | ::String), "Name", converter: AWS::StorageGateway::Converters::CacheReportFilterName, required: true

    # **Required.**
    # The parameter value for a filter that determines which files are
    # included or excluded from a cache report.
    #
    # **Valid `UploadFailureReason` Values:**
    #
    # `InaccessibleStorageClass` | `InvalidObjectState` | `ObjectMissing` |
    # `S3AccessDenied`
    #
    # **Valid `UploadState` Values:**
    #
    # `FailingUpload`
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::CacheReportFilterName, CacheReportFilterName,
    {UploadState, "UploadState", ""},
    {UploadFailureReason, "UploadFailureReason", ""},
  )

  # Contains all informational fields associated with a cache report.
  # Includes name, ARN, tags, status, progress, filters, start time, and end
  # time.
  class CacheReportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cache report you want to
    # describe.
    member cache_report_arn : ::String, "CacheReportARN"

    # The status of the specified cache report.
    member cache_report_status : (AWS::StorageGateway::CacheReportStatus | ::String), "CacheReportStatus", converter: AWS::StorageGateway::Converters::CacheReportStatus

    # The percentage of the report generation process that has been
    # completed at time of inquiry.
    member report_completion_percent : ::Int32, "ReportCompletionPercent"

    # The time at which the gateway stopped generating the cache report.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    member role : ::String, "Role"

    member file_share_arn : ::String, "FileShareARN"

    # The ARN of the Amazon S3 bucket location where the cache report is
    # saved.
    member location_arn : ::String, "LocationARN"

    # The time at which the gateway started generating the cache report.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The list of filters and parameters that determine which files are
    # included in the report.
    member inclusion_filters : ::Array(AWS::StorageGateway::CacheReportFilter), "InclusionFilters"

    # The list of filters and parameters that determine which files are
    # excluded from the report.
    member exclusion_filters : ::Array(AWS::StorageGateway::CacheReportFilter), "ExclusionFilters"

    # The file name of the completed cache report object stored in Amazon
    # S3.
    member report_name : ::String, "ReportName"

    # The list of key/value tags associated with the report.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::CacheReportStatus, CacheReportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Canceled, "CANCELED", ""},
    {Failed, "FAILED", ""},
    {Error, "ERROR", ""},
  )

  # Describes an iSCSI cached volume.
  class CachediSCSIVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the storage volume.
    member volume_arn : ::String, "VolumeARN"

    # The unique identifier of the volume, e.g., vol-AE4B946D.
    member volume_id : ::String, "VolumeId"

    # One of the VolumeType enumeration values that describes the type of
    # the volume.
    member volume_type : ::String, "VolumeType"

    # One of the VolumeStatus values that indicates the state of the storage
    # volume.
    member volume_status : ::String, "VolumeStatus"

    # A value that indicates whether a storage volume is attached to or
    # detached from a gateway. For more information, see [Moving your
    # volumes to a different
    # gateway](https://docs.aws.amazon.com/storagegateway/latest/userguide/managing-volumes.html#attach-detach-volume).
    member volume_attachment_status : ::String, "VolumeAttachmentStatus"

    # The size, in bytes, of the volume capacity.
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", default: 0_i64

    # Represents the percentage complete if the volume is restoring or
    # bootstrapping that represents the percent of data transferred. This
    # field does not appear in the response if the cached volume is not
    # restoring or bootstrapping.
    member volume_progress : ::Float64, "VolumeProgress", converter: AWS::JSON::Float64Converter

    # If the cached volume was created from a snapshot, this field contains
    # the snapshot ID used, e.g., snap-78e22663. Otherwise, this field is
    # not included.
    member source_snapshot_id : ::String, "SourceSnapshotId"

    # An VolumeiSCSIAttributes object that represents a collection of iSCSI
    # attributes for one stored volume.
    member volumei_scsi_attributes : AWS::StorageGateway::VolumeiSCSIAttributes, "VolumeiSCSIAttributes"

    # The date the volume was created. Volumes created prior to March 28,
    # 2017 don’t have this timestamp.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The size of the data stored on the volume in bytes. This value is
    # calculated based on the number of blocks that are touched, instead of
    # the actual amount of data written. This value can be useful for
    # sequential write patterns but less accurate for random write patterns.
    # `VolumeUsedInBytes` is different from the compressed size of the
    # volume, which is the value that is used to calculate your bill.
    #
    # **Note:**
    #
    # This value is not available for volumes created prior to May 13, 2015,
    # until you store data on the volume.
    #
    # If you use a delete tool that overwrites the data on your volume with
    # random data, your usage will not be reduced. This is because the
    # random data is not compressible. If you want to reduce the amount of
    # billed storage on your volume, we recommend overwriting your files
    # with zeros to compress the data to a negligible amount of actual
    # storage.
    member volume_used_in_bytes : ::Int64, "VolumeUsedInBytes"

    member kms_key : ::String, "KMSKey"

    # The name of the iSCSI target used by an initiator to connect to a
    # volume and used as a suffix for the target ARN. For example,
    # specifying `TargetName` as *myvolume* results in the target ARN of
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/target/iqn.1997-05.com.amazon:myvolume`.
    # The target name must be unique across all volumes on a gateway.
    #
    # If you don't specify a value, Storage Gateway uses the value that was
    # previously used for this volume as the new target name.
    member target_name : ::String, "TargetName"

    define_shape_methods
  end

  # CancelArchivalInput
  class CancelArchivalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape you want to cancel
    # archiving for.
    member tape_arn : ::String, "TapeARN", required: true

    define_shape_methods
  end

  # CancelArchivalOutput
  class CancelArchivalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape for which archiving
    # was canceled.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  class CancelCacheReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the cache report you want to cancel.
    member cache_report_arn : ::String, "CacheReportARN", required: true

    define_shape_methods
  end

  class CancelCacheReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cache report you want to cancel.
    member cache_report_arn : ::String, "CacheReportARN"

    define_shape_methods
  end

  # CancelRetrievalInput
  class CancelRetrievalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape you want to cancel
    # retrieval for.
    member tape_arn : ::String, "TapeARN", required: true

    define_shape_methods
  end

  # CancelRetrievalOutput
  class CancelRetrievalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape for which retrieval
    # was canceled.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::CaseSensitivity, CaseSensitivity,
    {ClientSpecified, "ClientSpecified", ""},
    {CaseSensitive, "CaseSensitive", ""},
  )

  # Describes Challenge-Handshake Authentication Protocol (CHAP) information
  # that supports authentication between your gateway and iSCSI initiators.
  class ChapInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume.
    #
    # Valid Values: 50 to 500 lowercase letters, numbers, periods (.), and
    # hyphens (-).
    member target_arn : ::String, "TargetARN"

    # The secret key that the initiator (for example, the Windows client)
    # must provide to participate in mutual CHAP with the target.
    member secret_to_authenticate_initiator : ::String, "SecretToAuthenticateInitiator"

    # The iSCSI initiator that connects to the target.
    member initiator_name : ::String, "InitiatorName"

    # The secret key that the target must provide to participate in mutual
    # CHAP with the initiator (e.g., Windows client).
    member secret_to_authenticate_target : ::String, "SecretToAuthenticateTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_arn="
      @target_arn.inspect(io)
      io << ", secret_to_authenticate_initiator="
      io << "[REDACTED]"
      io << ", initiator_name="
      @initiator_name.inspect(io)
      io << ", secret_to_authenticate_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCachediSCSIVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The size of the volume in bytes.
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", required: true

    # The snapshot ID (e.g. "snap-1122aabb") of the snapshot to restore as
    # the new cached volume. Specify this field if you want to create the
    # iSCSI storage volume from a snapshot; otherwise, do not include this
    # field. To list snapshots for your account use
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/ApiReference-query-DescribeSnapshots.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    member snapshot_id : ::String, "SnapshotId"

    # **Required.**
    # The name of the iSCSI target used by an initiator to connect to a
    # volume and used as a suffix for the target ARN. For example,
    # specifying `TargetName` as *myvolume* results in the target ARN of
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/target/iqn.1997-05.com.amazon:myvolume`.
    # The target name must be unique across all volumes on a gateway.
    #
    # If you don't specify a value, Storage Gateway uses the value that was
    # previously used for this volume as the new target name.
    member target_name : ::String, "TargetName", required: true

    # The ARN for an existing volume. Specifying this ARN makes the new
    # volume into an exact copy of the specified existing volume's latest
    # recovery point. The `VolumeSizeInBytes` value for this new volume must
    # be equal to or larger than the size of the existing volume, in bytes.
    member source_volume_arn : ::String, "SourceVolumeARN"

    # **Required.**
    # The network interface of the gateway on which to expose the iSCSI
    # target. Accepts IPv4 and IPv6 addresses. Use
    # DescribeGatewayInformation to get a list of the network interfaces
    # available on a gateway.
    #
    # Valid Values: A valid IP address.
    member network_interface_id : ::String, "NetworkInterfaceId", required: true

    # **Required.**
    # A unique identifier that you use to retry a request. If you retry a
    # request, use the same `ClientToken` you specified in the initial
    # request.
    member client_token : ::String, "ClientToken", required: true

    # Set to `true` to use Amazon S3 server-side encryption with your own
    # KMS key, or `false` to use a key managed by Amazon S3. Optional.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # The Amazon Resource Name (ARN) of a symmetric KMS key used for Amazon
    # S3 server-side encryption. Storage Gateway does not support asymmetric
    # KMS keys. This value can only be set when `KMSEncrypted` is `true`.
    # Optional.
    member kms_key : ::String, "KMSKey"

    # A list of up to 50 tags that you can assign to a cached volume. Each
    # tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # that you can represent in UTF-8 format, and the following special
    # characters: + - = . _ : / @. The maximum length of a tag's key is 128
    # characters, and the maximum length for a tag's value is 256
    # characters.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  class CreateCachediSCSIVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configured volume.
    member volume_arn : ::String, "VolumeARN"

    # The Amazon Resource Name (ARN) of the volume target, which includes
    # the iSCSI name that initiators can use to connect to the target.
    member target_arn : ::String, "TargetARN"

    define_shape_methods
  end

  # CreateNFSFileShareInput
  class CreateNFSFileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string value that you supply that is used by S3 File Gateway
    # to ensure idempotent file share creation.
    member client_token : ::String, "ClientToken", required: true

    # File share default values. Optional.
    member nfs_file_share_defaults : AWS::StorageGateway::NFSFileShareDefaults, "NFSFileShareDefaults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 File Gateway on which you
    # want to create a file share.
    member gateway_arn : ::String, "GatewayARN", required: true

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # Optional. The Amazon Resource Name (ARN) of a symmetric KMS key used
    # for Amazon S3 server-side encryption. Storage Gateway does not support
    # asymmetric KMS keys. This value must be set if `KMSEncrypted` is
    # `true`, or if `EncryptionType` is `SseKms` or `DsseKms`.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The ARN of the Identity and Access Management (IAM) role that an S3
    # File Gateway assumes when it accesses the underlying storage.
    member role : ::String, "Role", required: true

    # **Required.**
    # A custom ARN for the backend storage used for storing data for file
    # shares. It includes a resource ARN with an optional prefix
    # concatenation. The prefix must end with a forward slash (/).
    #
    # **Note:**
    #
    # You can specify LocationARN as a bucket ARN, access point ARN or
    # access point alias, as shown in the following examples.
    #
    # Bucket ARN:
    #
    # `arn:aws:s3:::amzn-s3-demo-bucket/prefix/`
    #
    # Access point ARN:
    #
    # `arn:aws:s3:region:account-id:accesspoint/access-point-name/prefix/`
    #
    # If you specify an access point, the bucket policy must be configured
    # to delegate access control to the access point. For information, see
    # [Delegating access control to access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-policies.html#access-points-delegating-control)
    # in the *Amazon S3 User Guide*.
    #
    # Access point alias:
    #
    # `test-ap-ab123cdef4gehijklmn5opqrstuvuse1a-s3alias`
    member location_arn : ::String, "LocationARN", required: true

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    # A value that sets the access control list (ACL) permission for objects
    # in the S3 bucket that a S3 File Gateway puts objects into. The default
    # value is `private`.
    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    # The list of clients that are allowed to access the S3 File Gateway.
    # The list must contain either valid IPv4/IPv6 addresses or valid CIDR
    # blocks.
    member client_list : ::Array(::String), "ClientList"

    # A value that maps a user to anonymous user.
    #
    # Valid values are the following:
    #
    # - `RootSquash`: Only root is mapped to anonymous user.
    # - `NoSquash`: No one is mapped to anonymous user.
    # - `AllSquash`: Everyone is mapped to anonymous user.
    member squash : ::String, "Squash"

    # A value that sets the write status of a file share. Set this value to
    # `true` to set the write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # A list of up to 50 tags that can be assigned to the NFS file share.
    # Each tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    #
    # A valid NFS file share name can only contain the following characters:
    # `a`-`z`, `A`-`Z`, `0`-`9`, `-`, `.`, and `_`.
    member file_share_name : ::String, "FileShareName"

    # Specifies refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # Specifies the DNS name for the VPC endpoint that the NFS file share
    # uses to connect to Amazon S3.
    #
    # **Note:**
    #
    # This parameter is required for NFS file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member vpc_endpoint_dns_name : ::String, "VPCEndpointDNSName"

    # Specifies the Region of the S3 bucket where the NFS file share stores
    # files.
    #
    # **Note:**
    #
    # This parameter is required for NFS file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member bucket_region : ::String, "BucketRegion"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    define_shape_methods
  end

  # CreateNFSFileShareOutput
  class CreateNFSFileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the newly created file share.
    member file_share_arn : ::String, "FileShareARN"

    define_shape_methods
  end

  # CreateSMBFileShareInput
  class CreateSMBFileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string value that you supply that is used by S3 File Gateway
    # to ensure idempotent file share creation.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The ARN of the S3 File Gateway on which you want to create a file
    # share.
    member gateway_arn : ::String, "GatewayARN", required: true

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # Optional. The Amazon Resource Name (ARN) of a symmetric KMS key used
    # for Amazon S3 server-side encryption. Storage Gateway does not support
    # asymmetric KMS keys. This value must be set if `KMSEncrypted` is
    # `true`, or if `EncryptionType` is `SseKms` or `DsseKms`.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The ARN of the Identity and Access Management (IAM) role that an S3
    # File Gateway assumes when it accesses the underlying storage.
    member role : ::String, "Role", required: true

    # **Required.**
    # A custom ARN for the backend storage used for storing data for file
    # shares. It includes a resource ARN with an optional prefix
    # concatenation. The prefix must end with a forward slash (/).
    #
    # **Note:**
    #
    # You can specify LocationARN as a bucket ARN, access point ARN or
    # access point alias, as shown in the following examples.
    #
    # Bucket ARN:
    #
    # `arn:aws:s3:::amzn-s3-demo-bucket/prefix/`
    #
    # Access point ARN:
    #
    # `arn:aws:s3:region:account-id:accesspoint/access-point-name/prefix/`
    #
    # If you specify an access point, the bucket policy must be configured
    # to delegate access control to the access point. For information, see
    # [Delegating access control to access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-policies.html#access-points-delegating-control)
    # in the *Amazon S3 User Guide*.
    #
    # Access point alias:
    #
    # `test-ap-ab123cdef4gehijklmn5opqrstuvuse1a-s3alias`
    member location_arn : ::String, "LocationARN", required: true

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    # A value that sets the access control list (ACL) permission for objects
    # in the S3 bucket that a S3 File Gateway puts objects into. The default
    # value is `private`.
    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    # A value that sets the write status of a file share. Set this value to
    # `true` to set the write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # Set this value to `true` to enable access control list (ACL) on the
    # SMB file share. Set it to `false` to map file and directory
    # permissions to the POSIX permissions.
    #
    # For more information, see [Using Windows ACLs to limit SMB file share
    # access](https://docs.aws.amazon.com/filegateway/latest/files3/smb-acl.html)
    # in the *Amazon S3 File Gateway User Guide*.
    #
    # Valid Values: `true` | `false`
    member smbacl_enabled : ::Bool, "SMBACLEnabled"

    # The files and folders on this share will only be visible to users with
    # read access.
    member access_based_enumeration : ::Bool, "AccessBasedEnumeration"

    # A list of users or groups in the Active Directory that will be granted
    # administrator privileges on the file share. These users can do all
    # file operations as the super-user. Acceptable formats include:
    # `DOMAIN\User1`, `user1`, `@group1`, and `@DOMAIN\group1`.
    #
    # **Important:**
    #
    # Use this option very carefully, because any user in this list can do
    # anything they like on the file share, regardless of file permissions.
    member admin_user_list : ::Array(::String), "AdminUserList"

    # A list of users or groups in the Active Directory that are allowed to
    # access the file share. A group must be prefixed with the @ character.
    # Acceptable formats include: `DOMAIN\User1`, `user1`, `@group1`, and
    # `@DOMAIN\group1`. Can only be set if Authentication is set to
    # `ActiveDirectory`.
    member valid_user_list : ::Array(::String), "ValidUserList"

    # A list of users or groups in the Active Directory that are not allowed
    # to access the file share. A group must be prefixed with the @
    # character. Acceptable formats include: `DOMAIN\User1`, `user1`,
    # `@group1`, and `@DOMAIN\group1`. Can only be set if Authentication is
    # set to `ActiveDirectory`.
    member invalid_user_list : ::Array(::String), "InvalidUserList"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    # The authentication method that users use to access the file share. The
    # default is `ActiveDirectory`.
    #
    # Valid Values: `ActiveDirectory` | `GuestAccess`
    member authentication : ::String, "Authentication"

    # The case of an object name in an Amazon S3 bucket. For
    # `ClientSpecified`, the client determines the case sensitivity. For
    # `CaseSensitive`, the gateway determines the case sensitivity. The
    # default value is `ClientSpecified`.
    member case_sensitivity : (AWS::StorageGateway::CaseSensitivity | ::String), "CaseSensitivity", converter: AWS::StorageGateway::Converters::CaseSensitivity

    # A list of up to 50 tags that can be assigned to the NFS file share.
    # Each tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    #
    # A valid SMB file share name cannot contain the following characters:
    # `[`,`]`,`#`,`;`,``,`:`,`"`,`\`,`/`,`|`,`?`,`*`,`+`, or ASCII control
    # characters `1-31`.
    member file_share_name : ::String, "FileShareName"

    # Specifies refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # Specifies the DNS name for the VPC endpoint that the SMB file share
    # uses to connect to Amazon S3.
    #
    # **Note:**
    #
    # This parameter is required for SMB file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member vpc_endpoint_dns_name : ::String, "VPCEndpointDNSName"

    # Specifies the Region of the S3 bucket where the SMB file share stores
    # files.
    #
    # **Note:**
    #
    # This parameter is required for SMB file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member bucket_region : ::String, "BucketRegion"

    # Specifies whether opportunistic locking is enabled for the SMB file
    # share.
    #
    # **Note:**
    #
    # Enabling opportunistic locking on case-sensitive shares is not
    # recommended for workloads that involve access to files with the same
    # name in different case.
    #
    # Valid Values: `true` | `false`
    member oplocks_enabled : ::Bool, "OplocksEnabled"

    define_shape_methods
  end

  # CreateSMBFileShareOutput
  class CreateSMBFileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the newly created file share.
    member file_share_arn : ::String, "FileShareARN"

    define_shape_methods
  end

  class CreateSnapshotFromVolumeRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the iSCSI volume target. Use the
    # DescribeStorediSCSIVolumes operation to return to retrieve the
    # TargetARN for specified VolumeARN.
    member volume_arn : ::String, "VolumeARN", required: true

    # **Required.**
    # Textual description of the snapshot that appears in the Amazon EC2
    # console, Elastic Block Store snapshots panel in the **Description**
    # field, and in the Storage Gateway snapshot **Details** pane,
    # **Description** field.
    member snapshot_description : ::String, "SnapshotDescription", required: true

    # A list of up to 50 tags that can be assigned to a snapshot. Each tag
    # is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  class CreateSnapshotFromVolumeRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the snapshot.
    member snapshot_id : ::String, "SnapshotId"

    # The Amazon Resource Name (ARN) of the iSCSI volume target. Use the
    # DescribeStorediSCSIVolumes operation to return to retrieve the
    # TargetARN for specified VolumeARN.
    member volume_arn : ::String, "VolumeARN"

    # The time the volume was created from the recovery point.
    member volume_recovery_point_time : ::String, "VolumeRecoveryPointTime"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - CreateSnapshotInput$SnapshotDescription
  # - CreateSnapshotInput$VolumeARN
  class CreateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes.
    member volume_arn : ::String, "VolumeARN", required: true

    # **Required.**
    # Textual description of the snapshot that appears in the Amazon EC2
    # console, Elastic Block Store snapshots panel in the **Description**
    # field, and in the Storage Gateway snapshot **Details** pane,
    # **Description** field.
    member snapshot_description : ::String, "SnapshotDescription", required: true

    # A list of up to 50 tags that can be assigned to a snapshot. Each tag
    # is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class CreateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume of which the snapshot was
    # taken.
    member volume_arn : ::String, "VolumeARN"

    # The snapshot ID that is used to refer to the snapshot in future
    # operations such as describing snapshots (Amazon Elastic Compute Cloud
    # API `DescribeSnapshots`) or creating a volume from a snapshot
    # (CreateStorediSCSIVolume).
    member snapshot_id : ::String, "SnapshotId"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - CreateStorediSCSIVolumeInput$DiskId
  # - CreateStorediSCSIVolumeInput$NetworkInterfaceId
  # - CreateStorediSCSIVolumeInput$PreserveExistingData
  # - CreateStorediSCSIVolumeInput$SnapshotId
  # - CreateStorediSCSIVolumeInput$TargetName
  class CreateStorediSCSIVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The unique identifier for the gateway local disk that is configured as
    # a stored volume. Use
    # [ListLocalDisks](https://docs.aws.amazon.com/storagegateway/latest/userguide/API_ListLocalDisks.html)
    # to list disk IDs for a gateway.
    member disk_id : ::String, "DiskId", required: true

    # The snapshot ID (e.g., "snap-1122aabb") of the snapshot to restore as
    # the new stored volume. Specify this field if you want to create the
    # iSCSI storage volume from a snapshot; otherwise, do not include this
    # field. To list snapshots for your account use
    # [DescribeSnapshots](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/ApiReference-query-DescribeSnapshots.html)
    # in the *Amazon Elastic Compute Cloud API Reference*.
    member snapshot_id : ::String, "SnapshotId"

    # **Required.**
    # Set to `true` if you want to preserve the data on the local disk.
    # Otherwise, set to `false` to create an empty volume.
    #
    # Valid Values: `true` | `false`
    member preserve_existing_data : ::Bool, "PreserveExistingData", required: true

    # **Required.**
    # The name of the iSCSI target used by an initiator to connect to a
    # volume and used as a suffix for the target ARN. For example,
    # specifying `TargetName` as *myvolume* results in the target ARN of
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/target/iqn.1997-05.com.amazon:myvolume`.
    # The target name must be unique across all volumes on a gateway.
    #
    # If you don't specify a value, Storage Gateway uses the value that was
    # previously used for this volume as the new target name.
    member target_name : ::String, "TargetName", required: true

    # **Required.**
    # The network interface of the gateway on which to expose the iSCSI
    # target. Accepts IPv4 and IPv6 addresses. Use
    # DescribeGatewayInformation to get a list of the network interfaces
    # available on a gateway.
    #
    # Valid Values: A valid IP address.
    member network_interface_id : ::String, "NetworkInterfaceId", required: true

    # Set to `true` to use Amazon S3 server-side encryption with your own
    # KMS key, or `false` to use a key managed by Amazon S3. Optional.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # The Amazon Resource Name (ARN) of a symmetric KMS key used for Amazon
    # S3 server-side encryption. Storage Gateway does not support asymmetric
    # KMS keys. This value can only be set when `KMSEncrypted` is `true`.
    # Optional.
    member kms_key : ::String, "KMSKey"

    # A list of up to 50 tags that can be assigned to a stored volume. Each
    # tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class CreateStorediSCSIVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configured volume.
    member volume_arn : ::String, "VolumeARN"

    # The size of the volume in bytes.
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", default: 0_i64

    # The Amazon Resource Name (ARN) of the volume target, which includes
    # the iSCSI name that initiators can use to connect to the target.
    member target_arn : ::String, "TargetARN"

    define_shape_methods
  end

  class CreateTapePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new custom tape pool.
    member pool_name : ::String, "PoolName", required: true

    # **Required.**
    # The storage class that is associated with the new custom pool. When
    # you use your backup application to eject the tape, the tape is
    # archived directly into the storage class (S3 Glacier or S3 Glacier
    # Deep Archive) that corresponds to the pool.
    member storage_class : (AWS::StorageGateway::TapeStorageClass | ::String), "StorageClass", converter: AWS::StorageGateway::Converters::TapeStorageClass, required: true

    # Tape retention lock can be configured in two modes. When configured in
    # governance mode, Amazon Web Services accounts with specific IAM
    # permissions are authorized to remove the tape retention lock from
    # archived virtual tapes. When configured in compliance mode, the tape
    # retention lock cannot be removed by any user, including the root
    # Amazon Web Services account.
    member retention_lock_type : (AWS::StorageGateway::RetentionLockType | ::String), "RetentionLockType", converter: AWS::StorageGateway::Converters::RetentionLockType

    # Tape retention lock time is set in days. Tape retention lock can be
    # enabled for up to 100 years (36,500 days).
    member retention_lock_time_in_days : ::Int32, "RetentionLockTimeInDays"

    # A list of up to 50 tags that can be assigned to tape pool. Each tag is
    # a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  class CreateTapePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique Amazon Resource Name (ARN) that represents the custom tape
    # pool. Use the ListTapePools operation to return a list of tape pools
    # for your account and Amazon Web Services Region.
    member pool_arn : ::String, "PoolARN"

    define_shape_methods
  end

  # CreateTapeWithBarcodeInput
  class CreateTapeWithBarcodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) that represents the gateway to
    # associate the virtual tape with. Use the ListGateways operation to
    # return a list of gateways for your account and Amazon Web Services
    # Region.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The size, in bytes, of the virtual tape that you want to create.
    #
    # **Note:**
    #
    # The size must be aligned by gigabyte (1024*1024*1024 bytes).
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes", required: true

    # **Required.**
    # The barcode that you want to assign to the tape.
    #
    # **Note:**
    #
    # Barcodes cannot be reused. This includes barcodes used for tapes that
    # have been deleted.
    member tape_barcode : ::String, "TapeBarcode", required: true

    # Set to `true` to use Amazon S3 server-side encryption with your own
    # KMS key, or `false` to use a key managed by Amazon S3. Optional.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # The Amazon Resource Name (ARN) of a symmetric KMS key used for Amazon
    # S3 server-side encryption. Storage Gateway does not support asymmetric
    # KMS keys. This value can only be set when `KMSEncrypted` is `true`.
    # Optional.
    member kms_key : ::String, "KMSKey"

    # The ID of the pool that you want to add your tape to for archiving.
    # The tape in this pool is archived in the S3 storage class that is
    # associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId"

    # Set to `TRUE` if the tape you are creating is to be configured as a
    # write-once-read-many (WORM) tape.
    member worm : ::Bool, "Worm"

    # A list of up to 50 tags that can be assigned to a virtual tape that
    # has a barcode. Each tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # CreateTapeOutput
  class CreateTapeWithBarcodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique Amazon Resource Name (ARN) that represents the virtual tape
    # that was created.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  # CreateTapesInput
  class CreateTapesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) that represents the gateway to
    # associate the virtual tapes with. Use the ListGateways operation to
    # return a list of gateways for your account and Amazon Web Services
    # Region.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The size, in bytes, of the virtual tapes that you want to create.
    #
    # **Note:**
    #
    # The size must be aligned by gigabyte (1024*1024*1024 bytes).
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes", required: true

    # **Required.**
    # A unique identifier that you use to retry a request. If you retry a
    # request, use the same `ClientToken` you specified in the initial
    # request.
    #
    # **Note:**
    #
    # Using the same `ClientToken` prevents creating the tape multiple
    # times.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The number of virtual tapes that you want to create.
    member num_tapes_to_create : ::Int32, "NumTapesToCreate", required: true

    # **Required.**
    # A prefix that you append to the barcode of the virtual tape you are
    # creating. This prefix makes the barcode unique.
    #
    # **Note:**
    #
    # The prefix must be 1-4 characters in length and must be one of the
    # uppercase letters from A to Z.
    member tape_barcode_prefix : ::String, "TapeBarcodePrefix", required: true

    # Set to `true` to use Amazon S3 server-side encryption with your own
    # KMS key, or `false` to use a key managed by Amazon S3. Optional.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # The Amazon Resource Name (ARN) of a symmetric KMS key used for Amazon
    # S3 server-side encryption. Storage Gateway does not support asymmetric
    # KMS keys. This value can only be set when `KMSEncrypted` is `true`.
    # Optional.
    member kms_key : ::String, "KMSKey"

    # The ID of the pool that you want to add your tape to for archiving.
    # The tape in this pool is archived in the S3 storage class that is
    # associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Glacier Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId"

    # Set to `TRUE` if the tape you are creating is to be configured as a
    # write-once-read-many (WORM) tape.
    member worm : ::Bool, "Worm"

    # A list of up to 50 tags that can be assigned to a virtual tape. Each
    # tag is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # CreateTapeOutput
  class CreateTapesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique Amazon Resource Names (ARNs) that represents the
    # virtual tapes that were created.
    member tape_ar_ns : ::Array(::String), "TapeARNs"

    define_shape_methods
  end

  class DeleteAutomaticTapeCreationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DeleteAutomaticTapeCreationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  #
  # - DeleteBandwidthRateLimitInput$BandwidthType
  class DeleteBandwidthRateLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # One of the BandwidthType values that indicates the gateway bandwidth
    # rate limit to delete.
    #
    # Valid Values: `UPLOAD` | `DOWNLOAD` | `ALL`
    member bandwidth_type : ::String, "BandwidthType", required: true

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # whose bandwidth rate information was deleted.
  class DeleteBandwidthRateLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class DeleteCacheReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the cache report you want to delete.
    member cache_report_arn : ::String, "CacheReportARN", required: true

    define_shape_methods
  end

  class DeleteCacheReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cache report you want to delete.
    member cache_report_arn : ::String, "CacheReportARN"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - DeleteChapCredentialsInput$InitiatorName
  # - DeleteChapCredentialsInput$TargetARN
  class DeleteChapCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the iSCSI volume target. Use the
    # DescribeStorediSCSIVolumes operation to return to retrieve the
    # TargetARN for specified VolumeARN.
    member target_arn : ::String, "TargetARN", required: true

    # **Required.**
    # The iSCSI initiator that connects to the target.
    member initiator_name : ::String, "InitiatorName", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DeleteChapCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the target.
    member target_arn : ::String, "TargetARN"

    # The iSCSI initiator that connects to the target.
    member initiator_name : ::String, "InitiatorName"

    define_shape_methods
  end

  # DeleteFileShareInput
  class DeleteFileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file share to be deleted.
    member file_share_arn : ::String, "FileShareARN", required: true

    # If this value is set to `true`, the operation deletes a file share
    # immediately and aborts all data uploads to Amazon Web Services.
    # Otherwise, the file share is not deleted until all data is uploaded to
    # Amazon Web Services. This process aborts the data upload process, and
    # the file share enters the `FORCE_DELETING` status.
    #
    # Valid Values: `true` | `false`
    member force_delete : ::Bool, "ForceDelete"

    define_shape_methods
  end

  # DeleteFileShareOutput
  class DeleteFileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted file share.
    member file_share_arn : ::String, "FileShareARN"

    define_shape_methods
  end

  # A JSON object containing the ID of the gateway to delete.
  class DeleteGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the ID of the deleted gateway.
  class DeleteGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class DeleteSnapshotScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The volume which snapshot schedule to delete.
    member volume_arn : ::String, "VolumeARN", required: true

    define_shape_methods
  end

  class DeleteSnapshotScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The volume which snapshot schedule was deleted.
    member volume_arn : ::String, "VolumeARN"

    define_shape_methods
  end

  # DeleteTapeArchiveInput
  class DeleteTapeArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape to delete from the
    # virtual tape shelf (VTS).
    member tape_arn : ::String, "TapeARN", required: true

    # Set to `TRUE` to delete an archived tape that belongs to a custom pool
    # with tape retention lock. Only archived tapes with tape retention lock
    # set to `governance` can be deleted. Archived tapes with tape retention
    # lock set to `compliance` can't be deleted.
    member bypass_governance_retention : ::Bool, "BypassGovernanceRetention"

    define_shape_methods
  end

  # DeleteTapeArchiveOutput
  class DeleteTapeArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape that was deleted
    # from the virtual tape shelf (VTS).
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  # DeleteTapeInput
  class DeleteTapeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the gateway that the virtual
    # tape to delete is associated with. Use the ListGateways operation to
    # return a list of gateways for your account and Amazon Web Services
    # Region.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape to delete.
    member tape_arn : ::String, "TapeARN", required: true

    # Set to `TRUE` to delete an archived tape that belongs to a custom pool
    # with tape retention lock. Only archived tapes with tape retention lock
    # set to `governance` can be deleted. Archived tapes with tape retention
    # lock set to `compliance` can't be deleted.
    member bypass_governance_retention : ::Bool, "BypassGovernanceRetention"

    define_shape_methods
  end

  # DeleteTapeOutput
  class DeleteTapeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted virtual tape.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  class DeleteTapePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom tape pool to delete.
    member pool_arn : ::String, "PoolARN", required: true

    define_shape_methods
  end

  class DeleteTapePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom tape pool being deleted.
    member pool_arn : ::String, "PoolARN"

    define_shape_methods
  end

  # A JSON object containing the DeleteVolumeInput$VolumeARN to delete.
  class DeleteVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes.
    member volume_arn : ::String, "VolumeARN", required: true

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the storage
  # volume that was deleted.
  class DeleteVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the storage volume that was deleted.
    # It is the same ARN you provided in the request.
    member volume_arn : ::String, "VolumeARN"

    define_shape_methods
  end

  class DescribeAvailabilityMonitorTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DescribeAvailabilityMonitorTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The status of the high availability monitoring test. If a test hasn't
    # been performed, the value of this field is null.
    member status : (AWS::StorageGateway::AvailabilityMonitorTestStatus | ::String), "Status", converter: AWS::StorageGateway::Converters::AvailabilityMonitorTestStatus

    # The time the high availability monitoring test was started. If a test
    # hasn't been performed, the value of this field is null.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway.
  class DescribeBandwidthRateLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DescribeBandwidthRateLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The average upload bandwidth rate limit in bits per second. This field
    # does not appear in the response if the upload rate limit is not set.
    member average_upload_rate_limit_in_bits_per_sec : ::Int64, "AverageUploadRateLimitInBitsPerSec"

    # The average download bandwidth rate limit in bits per second. This
    # field does not appear in the response if the download rate limit is
    # not set.
    member average_download_rate_limit_in_bits_per_sec : ::Int64, "AverageDownloadRateLimitInBitsPerSec"

    define_shape_methods
  end

  class DescribeBandwidthRateLimitScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DescribeBandwidthRateLimitScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array that contains the bandwidth rate limit intervals for a tape
    # or volume gateway.
    member bandwidth_rate_limit_intervals : ::Array(AWS::StorageGateway::BandwidthRateLimitInterval), "BandwidthRateLimitIntervals"

    define_shape_methods
  end

  class DescribeCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DescribeCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of strings that identify disks that are to be configured as
    # working storage. Each string has a minimum length of 1 and maximum
    # length of 300. You can get the disk IDs from the ListLocalDisks API.
    member disk_ids : ::Array(::String), "DiskIds"

    # The amount of cache in bytes allocated to a gateway.
    member cache_allocated_in_bytes : ::Int64, "CacheAllocatedInBytes", default: 0_i64

    # Percent use of the gateway's cache storage. This metric applies only
    # to the gateway-cached volume setup. The sample is taken at the end of
    # the reporting period.
    member cache_used_percentage : ::Float64, "CacheUsedPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The file share's contribution to the overall percentage of the
    # gateway's cache that has not been persisted to Amazon Web Services.
    # The sample is taken at the end of the reporting period.
    member cache_dirty_percentage : ::Float64, "CacheDirtyPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # Percent of application read operations from the file shares that are
    # served from cache. The sample is taken at the end of the reporting
    # period.
    member cache_hit_percentage : ::Float64, "CacheHitPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # Percent of application read operations from the file shares that are
    # not served from cache. The sample is taken at the end of the reporting
    # period.
    member cache_miss_percentage : ::Float64, "CacheMissPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class DescribeCacheReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the cache report you want to
    # describe.
    member cache_report_arn : ::String, "CacheReportARN", required: true

    define_shape_methods
  end

  class DescribeCacheReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains all informational fields associated with a cache report.
    # Includes name, ARN, tags, status, progress, filters, start time, and
    # end time.
    member cache_report_info : AWS::StorageGateway::CacheReportInfo, "CacheReportInfo"

    define_shape_methods
  end

  class DescribeCachediSCSIVolumesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of strings where each string represents the Amazon Resource
    # Name (ARN) of a cached volume. All of the specified cached volumes
    # must be from the same gateway. Use ListVolumes to get volume ARNs for
    # a gateway.
    member volume_ar_ns : ::Array(::String), "VolumeARNs", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DescribeCachediSCSIVolumesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects where each object contains metadata about one
    # cached volume.
    member cachedi_scsi_volumes : ::Array(AWS::StorageGateway::CachediSCSIVolume), "CachediSCSIVolumes"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the iSCSI
  # volume target.
  class DescribeChapCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the iSCSI volume target. Use the
    # DescribeStorediSCSIVolumes operation to return to retrieve the
    # TargetARN for specified VolumeARN.
    member target_arn : ::String, "TargetARN", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DescribeChapCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ChapInfo objects that represent CHAP credentials. Each
    # object in the array contains CHAP credential information for one
    # target-initiator pair. If no CHAP credentials are set, an empty array
    # is returned. CHAP credential information is provided in a JSON object
    # with the following fields:
    #
    # - **InitiatorName**: The iSCSI initiator that connects to the target.
    # - **SecretToAuthenticateInitiator**: The secret key that the initiator
    #   (for example, the Windows client) must provide to participate in
    #   mutual CHAP with the target.
    # - **SecretToAuthenticateTarget**: The secret key that the target must
    #   provide to participate in mutual CHAP with the initiator (e.g.
    #   Windows client).
    # - **TargetARN**: The Amazon Resource Name (ARN) of the storage volume.
    member chap_credentials : ::Array(AWS::StorageGateway::ChapInfo), "ChapCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chap_credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeFileSystemAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the Amazon Resource Name (ARN) of each file system
    # association to be described.
    member file_system_association_arn_list : ::Array(::String), "FileSystemAssociationARNList", required: true

    define_shape_methods
  end

  class DescribeFileSystemAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing the `FileSystemAssociationInfo` data type of each
    # file system association to be described.
    member file_system_association_info_list : ::Array(AWS::StorageGateway::FileSystemAssociationInfo), "FileSystemAssociationInfoList"

    define_shape_methods
  end

  # A JSON object containing the ID of the gateway.
  class DescribeGatewayInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DescribeGatewayInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The unique identifier assigned to your gateway during activation. This
    # ID becomes part of the gateway Amazon Resource Name (ARN), which you
    # use as input for other operations.
    member gateway_id : ::String, "GatewayId"

    # The name you configured for your gateway.
    member gateway_name : ::String, "GatewayName"

    # A value that indicates the time zone configured for the gateway.
    member gateway_timezone : ::String, "GatewayTimezone"

    # A value that indicates the operating state of the gateway.
    member gateway_state : ::String, "GatewayState"

    # A NetworkInterface array that contains descriptions of the gateway
    # network interfaces.
    member gateway_network_interfaces : ::Array(AWS::StorageGateway::NetworkInterface), "GatewayNetworkInterfaces"

    # The type of the gateway.
    #
    # **Important:**
    #
    # Amazon FSx File Gateway is no longer available to new customers.
    # Existing customers of FSx File Gateway can continue to use the service
    # normally. For capabilities similar to FSx File Gateway, visit [this
    # blog
    # post](https://aws.amazon.com/blogs/storage/switch-your-file-share-access-from-amazon-fsx-file-gateway-to-amazon-fsx-for-windows-file-server/).
    member gateway_type : ::String, "GatewayType"

    # The date on which an update to the gateway is available. This date is
    # in the time zone of the gateway. If the gateway is not available for
    # an update this field is not returned in the response.
    member next_update_availability_date : ::String, "NextUpdateAvailabilityDate"

    # The date on which the last software update was applied to the gateway.
    # If the gateway has never been updated, this field does not return a
    # value in the response. This only only exist and returns once it have
    # been chosen and set by the SGW service, based on the OS version of the
    # gateway VM
    member last_software_update : ::String, "LastSoftwareUpdate"

    # The ID of the Amazon EC2 instance that was used to launch the gateway.
    member ec2_instance_id : ::String, "Ec2InstanceId"

    # The Amazon Web Services Region where the Amazon EC2 instance is
    # located.
    member ec2_instance_region : ::String, "Ec2InstanceRegion"

    # A list of up to 50 tags assigned to the gateway, sorted alphabetically
    # by key name. Each tag is a key-value pair. For a gateway with more
    # than 10 tags assigned, you can view all tags using the
    # `ListTagsForResource` API operation.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The configuration settings for the virtual private cloud (VPC)
    # endpoint for your gateway.
    member vpc_endpoint : ::String, "VPCEndpoint"

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch log group that
    # is used to monitor events in the gateway. This field only only exist
    # and returns once it have been chosen and set by the SGW service, based
    # on the OS version of the gateway VM
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupARN"

    # The type of hardware or software platform on which the gateway is
    # running.
    #
    # **Note:**
    #
    # Tape Gateway is no longer available on Snow Family devices.
    member host_environment : (AWS::StorageGateway::HostEnvironment | ::String), "HostEnvironment", converter: AWS::StorageGateway::Converters::HostEnvironment

    # The type of endpoint for your gateway.
    #
    # Valid Values: `STANDARD` | `FIPS`
    member endpoint_type : ::String, "EndpointType"

    # Date after which this gateway will not receive software updates for
    # new features.
    member software_updates_end_date : ::String, "SoftwareUpdatesEndDate"

    # Date after which this gateway will not receive software updates for
    # new features and bug fixes.
    member deprecation_date : ::String, "DeprecationDate"

    # Specifies the size of the gateway's metadata cache.
    member gateway_capacity : (AWS::StorageGateway::GatewayCapacity | ::String), "GatewayCapacity", converter: AWS::StorageGateway::Converters::GatewayCapacity

    # A list of the metadata cache sizes that the gateway can support based
    # on its current hardware specifications.
    member supported_gateway_capacities : ::Array((AWS::StorageGateway::GatewayCapacity | ::String)), "SupportedGatewayCapacities", converter: ::JSON::ArrayConverter(AWS::StorageGateway::Converters::GatewayCapacity)

    # A unique identifier for the specific instance of the host platform
    # running the gateway. This value is only available for certain host
    # environments, and its format depends on the host environment type.
    member host_environment_id : ::String, "HostEnvironmentId"

    # The version number of the software running on the gateway appliance.
    member software_version : ::String, "SoftwareVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", gateway_id="
      @gateway_id.inspect(io)
      io << ", gateway_name="
      @gateway_name.inspect(io)
      io << ", gateway_timezone="
      @gateway_timezone.inspect(io)
      io << ", gateway_state="
      @gateway_state.inspect(io)
      io << ", gateway_network_interfaces="
      io << "[REDACTED]"
      io << ", gateway_type="
      @gateway_type.inspect(io)
      io << ", next_update_availability_date="
      @next_update_availability_date.inspect(io)
      io << ", last_software_update="
      @last_software_update.inspect(io)
      io << ", ec2_instance_id="
      @ec2_instance_id.inspect(io)
      io << ", ec2_instance_region="
      @ec2_instance_region.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", vpc_endpoint="
      @vpc_endpoint.inspect(io)
      io << ", cloud_watch_log_group_arn="
      @cloud_watch_log_group_arn.inspect(io)
      io << ", host_environment="
      @host_environment.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", software_updates_end_date="
      @software_updates_end_date.inspect(io)
      io << ", deprecation_date="
      @deprecation_date.inspect(io)
      io << ", gateway_capacity="
      @gateway_capacity.inspect(io)
      io << ", supported_gateway_capacities="
      @supported_gateway_capacities.inspect(io)
      io << ", host_environment_id="
      @host_environment_id.inspect(io)
      io << ", software_version="
      @software_version.inspect(io)
      io << ">"
    end
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway.
  class DescribeMaintenanceStartTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  #
  # - DescribeMaintenanceStartTimeOutput$SoftwareUpdatePreferences
  # - DescribeMaintenanceStartTimeOutput$DayOfMonth
  # - DescribeMaintenanceStartTimeOutput$DayOfWeek
  # - DescribeMaintenanceStartTimeOutput$HourOfDay
  # - DescribeMaintenanceStartTimeOutput$MinuteOfHour
  # - DescribeMaintenanceStartTimeOutput$Timezone
  class DescribeMaintenanceStartTimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The hour component of the maintenance start time represented as *hh*,
    # where *hh* is the hour (0 to 23). The hour of the day is in the time
    # zone of the gateway.
    member hour_of_day : ::Int32, "HourOfDay"

    # The minute component of the maintenance start time represented as
    # *mm*, where *mm* is the minute (0 to 59). The minute of the hour is in
    # the time zone of the gateway.
    member minute_of_hour : ::Int32, "MinuteOfHour"

    # An ordinal number between 0 and 6 that represents the day of the week,
    # where 0 represents Sunday and 6 represents Saturday. The day of week
    # is in the time zone of the gateway.
    member day_of_week : ::Int32, "DayOfWeek"

    # The day of the month component of the maintenance start time
    # represented as an ordinal number from 1 to 28, where 1 represents the
    # first day of the month. It is not possible to set the maintenance
    # schedule to start on days 29 through 31.
    member day_of_month : ::Int32, "DayOfMonth"

    # A value that indicates the time zone that is set for the gateway. The
    # start time and day of week specified should be in the time zone of the
    # gateway.
    member timezone : ::String, "Timezone"

    # A set of variables indicating the software update preferences for the
    # gateway.
    #
    # Includes `AutomaticUpdatePolicy` parameter with the following inputs:
    #
    # `ALL_VERSIONS` - Enables regular gateway maintenance updates.
    #
    # `EMERGENCY_VERSIONS_ONLY` - Disables regular gateway maintenance
    # updates. The gateway will still receive emergency version updates on
    # rare occasions if necessary to remedy highly critical security or
    # durability issues. You will be notified before an emergency version
    # update is applied. These updates are applied during your gateway's
    # scheduled maintenance window.
    member software_update_preferences : AWS::StorageGateway::SoftwareUpdatePreferences, "SoftwareUpdatePreferences"

    define_shape_methods
  end

  # DescribeNFSFileSharesInput
  class DescribeNFSFileSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the Amazon Resource Name (ARN) of each file share
    # to be described.
    member file_share_arn_list : ::Array(::String), "FileShareARNList", required: true

    define_shape_methods
  end

  # DescribeNFSFileSharesOutput
  class DescribeNFSFileSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing a description for each requested file share.
    member nfs_file_share_info_list : ::Array(AWS::StorageGateway::NFSFileShareInfo), "NFSFileShareInfoList"

    define_shape_methods
  end

  # DescribeSMBFileSharesInput
  class DescribeSMBFileSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the Amazon Resource Name (ARN) of each file share
    # to be described.
    member file_share_arn_list : ::Array(::String), "FileShareARNList", required: true

    define_shape_methods
  end

  # DescribeSMBFileSharesOutput
  class DescribeSMBFileSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing a description for each requested file share.
    member smb_file_share_info_list : ::Array(AWS::StorageGateway::SMBFileShareInfo), "SMBFileShareInfoList"

    define_shape_methods
  end

  class DescribeSMBSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DescribeSMBSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The name of the domain that the gateway is joined to.
    member domain_name : ::String, "DomainName"

    # Indicates the status of a gateway that is a member of the Active
    # Directory domain.
    #
    # **Note:**
    #
    # This field is only used as part of a `JoinDomain` request. It is not
    # affected by Active Directory connectivity changes that occur after the
    # `JoinDomain` request succeeds.
    #
    # - `ACCESS_DENIED`: Indicates that the `JoinDomain` operation failed
    #   due to an authentication error.
    # - `DETACHED`: Indicates that gateway is not joined to a domain.
    # - `JOINED`: Indicates that the gateway has successfully joined a
    #   domain.
    # - `JOINING`: Indicates that a `JoinDomain` operation is in progress.
    # - `NETWORK_ERROR`: Indicates that `JoinDomain` operation failed due to
    #   a network or connectivity error.
    # - `TIMEOUT`: Indicates that the `JoinDomain` operation failed because
    #   the operation didn't complete within the allotted time.
    # - `UNKNOWN_ERROR`: Indicates that the `JoinDomain` operation failed
    #   due to another type of error.
    member active_directory_status : (AWS::StorageGateway::ActiveDirectoryStatus | ::String), "ActiveDirectoryStatus", converter: AWS::StorageGateway::Converters::ActiveDirectoryStatus

    # This value is `true` if a password for the guest user `smbguest` is
    # set, otherwise `false`. Only supported for S3 File Gateways.
    #
    # Valid Values: `true` | `false`
    member smb_guest_password_set : ::Bool, "SMBGuestPasswordSet"

    # The type of security strategy that was specified for file gateway.
    #
    # - `ClientSpecified`: If you choose this option, requests are
    #   established based on what is negotiated by the client. This option
    #   is recommended when you want to maximize compatibility across
    #   different clients in your environment. Supported only for S3 File
    #   Gateway.
    # - `MandatorySigning`: If you choose this option, File Gateway only
    #   allows connections from SMBv2 or SMBv3 clients that have signing
    #   turned on. This option works with SMB clients on Microsoft Windows
    #   Vista, Windows Server 2008, or later.
    # - `MandatoryEncryption`: If you choose this option, File Gateway only
    #   allows connections from SMBv3 clients that have encryption turned
    #   on. Both 256-bit and 128-bit algorithms are allowed. This option is
    #   recommended for environments that handle sensitive data. It works
    #   with SMB clients on Microsoft Windows 8, Windows Server 2012, or
    #   later.
    # - `MandatoryEncryptionNoAes128`: If you choose this option, File
    #   Gateway only allows connections from SMBv3 clients that use 256-bit
    #   AES encryption algorithms. 128-bit algorithms are not allowed. This
    #   option is recommended for environments that handle sensitive data.
    #   It works with SMB clients on Microsoft Windows 8, Windows Server
    #   2012, or later.
    member smb_security_strategy : (AWS::StorageGateway::SMBSecurityStrategy | ::String), "SMBSecurityStrategy", converter: AWS::StorageGateway::Converters::SMBSecurityStrategy

    # The shares on this gateway appear when listing shares. Only supported
    # for S3 File Gateways.
    member file_shares_visible : ::Bool, "FileSharesVisible"

    # A list of Active Directory users and groups that have special
    # permissions for SMB file shares on the gateway.
    member smb_local_groups : AWS::StorageGateway::SMBLocalGroups, "SMBLocalGroups"

    # The transport that is set for the gateway's communication with your
    # Active Directory domain controllers, and details of the certificates
    # in the certificate authority (CA) certificate bundle that the gateway
    # stores for LDAPS. Only supported for Amazon S3 File Gateways.
    member smb_ldaps_settings : AWS::StorageGateway::SMBLdapsSettings, "SMBLdapsSettings"

    define_shape_methods
  end

  # A JSON object containing the DescribeSnapshotScheduleInput$VolumeARN of
  # the volume.
  class DescribeSnapshotScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes.
    member volume_arn : ::String, "VolumeARN", required: true

    define_shape_methods
  end

  class DescribeSnapshotScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume that was specified in the
    # request.
    member volume_arn : ::String, "VolumeARN"

    # The hour of the day at which the snapshot schedule begins represented
    # as *hh*, where *hh* is the hour (0 to 23). The hour of the day is in
    # the time zone of the gateway.
    member start_at : ::Int32, "StartAt"

    # The number of hours between snapshots.
    member recurrence_in_hours : ::Int32, "RecurrenceInHours"

    # The snapshot description.
    member description : ::String, "Description"

    # A value that indicates the time zone of the gateway.
    member timezone : ::String, "Timezone"

    # A list of up to 50 tags assigned to the snapshot schedule, sorted
    # alphabetically by key name. Each tag is a key-value pair. For a
    # gateway with more than 10 tags assigned, you can view all tags using
    # the `ListTagsForResource` API operation.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # A JSON object containing a list of
  # DescribeStorediSCSIVolumesInput$VolumeARNs.
  class DescribeStorediSCSIVolumesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of strings where each string represents the Amazon Resource
    # Name (ARN) of a stored volume. All of the specified stored volumes
    # must be from the same gateway. Use ListVolumes to get volume ARNs for
    # a gateway.
    member volume_ar_ns : ::Array(::String), "VolumeARNs", required: true

    define_shape_methods
  end

  class DescribeStorediSCSIVolumesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes a single unit of output from DescribeStorediSCSIVolumes. The
    # following fields are returned:
    #
    # - `ChapEnabled`: Indicates whether mutual CHAP is enabled for the
    #   iSCSI target.
    # - `LunNumber`: The logical disk number.
    # - `NetworkInterfaceId`: The network interface ID of the stored volume
    #   that initiator use to map the stored volume as an iSCSI target.
    # - `NetworkInterfacePort`: The port used to communicate with iSCSI
    #   targets.
    # - `PreservedExistingData`: Indicates when the stored volume was
    #   created, existing data on the underlying local disk was preserved.
    # - `SourceSnapshotId`: If the stored volume was created from a
    #   snapshot, this field contains the snapshot ID used, e.g.
    #   `snap-1122aabb`. Otherwise, this field is not included.
    # - `StorediSCSIVolumes`: An array of StorediSCSIVolume objects where
    #   each object contains metadata about one stored volume.
    # - `TargetARN`: The Amazon Resource Name (ARN) of the volume target.
    # - `VolumeARN`: The Amazon Resource Name (ARN) of the stored volume.
    # - `VolumeDiskId`: The disk ID of the local disk that was specified in
    #   the CreateStorediSCSIVolume operation.
    # - `VolumeId`: The unique identifier of the storage volume, e.g.
    #   `vol-1122AABB`.
    # - `VolumeiSCSIAttributes`: An VolumeiSCSIAttributes object that
    #   represents a collection of iSCSI attributes for one stored volume.
    # - `VolumeProgress`: Represents the percentage complete if the volume
    #   is restoring or bootstrapping that represents the percent of data
    #   transferred. This field does not appear in the response if the
    #   stored volume is not restoring or bootstrapping.
    # - `VolumeSizeInBytes`: The size of the volume in bytes.
    # - `VolumeStatus`: One of the `VolumeStatus` values that indicates the
    #   state of the volume.
    # - `VolumeType`: One of the enumeration values describing the type of
    #   the volume. Currently, only `STORED` volumes are supported.
    member storedi_scsi_volumes : ::Array(AWS::StorageGateway::StorediSCSIVolume), "StorediSCSIVolumes"

    define_shape_methods
  end

  # DescribeTapeArchivesInput
  class DescribeTapeArchivesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies one or more unique Amazon Resource Names (ARNs) that
    # represent the virtual tapes you want to describe.
    member tape_ar_ns : ::Array(::String), "TapeARNs"

    # An opaque string that indicates the position at which to begin
    # describing virtual tapes.
    member marker : ::String, "Marker"

    # Specifies that the number of virtual tapes described be limited to the
    # specified number.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # DescribeTapeArchivesOutput
  class DescribeTapeArchivesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of virtual tape objects in the virtual tape shelf (VTS). The
    # description includes of the Amazon Resource Name (ARN) of the virtual
    # tapes. The information returned includes the Amazon Resource Names
    # (ARNs) of the tapes, size of the tapes, status of the tapes, progress
    # of the description, and tape barcode.
    member tape_archives : ::Array(AWS::StorageGateway::TapeArchive), "TapeArchives"

    # An opaque string that indicates the position at which the virtual
    # tapes that were fetched for description ended. Use this marker in your
    # next request to fetch the next set of virtual tapes in the virtual
    # tape shelf (VTS). If there are no more virtual tapes to describe, this
    # field does not appear in the response.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # DescribeTapeRecoveryPointsInput
  class DescribeTapeRecoveryPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # An opaque string that indicates the position at which to begin
    # describing the virtual tape recovery points.
    member marker : ::String, "Marker"

    # Specifies that the number of virtual tape recovery points that are
    # described be limited to the specified number.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # DescribeTapeRecoveryPointsOutput
  class DescribeTapeRecoveryPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of TapeRecoveryPointInfos that are available for the
    # specified gateway.
    member tape_recovery_point_infos : ::Array(AWS::StorageGateway::TapeRecoveryPointInfo), "TapeRecoveryPointInfos"

    # An opaque string that indicates the position at which the virtual tape
    # recovery points that were listed for description ended.
    #
    # Use this marker in your next request to list the next set of virtual
    # tape recovery points in the list. If there are no more recovery points
    # to describe, this field does not appear in the response.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # DescribeTapesInput
  class DescribeTapesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # Specifies one or more unique Amazon Resource Names (ARNs) that
    # represent the virtual tapes you want to describe. If this parameter is
    # not specified, Tape gateway returns a description of all virtual tapes
    # associated with the specified gateway.
    member tape_ar_ns : ::Array(::String), "TapeARNs"

    # A marker value, obtained in a previous call to `DescribeTapes`. This
    # marker indicates which page of results to retrieve.
    #
    # If not specified, the first page of results is retrieved.
    member marker : ::String, "Marker"

    # Specifies that the number of virtual tapes described be limited to the
    # specified number.
    #
    # **Note:**
    #
    # Amazon Web Services may impose its own limit, if this field is not
    # set.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # DescribeTapesOutput
  class DescribeTapesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of virtual tape descriptions.
    member tapes : ::Array(AWS::StorageGateway::Tape), "Tapes"

    # An opaque string that can be used as part of a subsequent
    # `DescribeTapes` call to retrieve the next page of results.
    #
    # If a response does not contain a marker, then there are no more
    # results to be retrieved.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeUploadBufferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class DescribeUploadBufferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of the gateway's local disk IDs that are configured as
    # working storage. Each local disk ID is specified as a string (minimum
    # length of 1 and maximum length of 300). If no local disks are
    # configured as working storage, then the DiskIds array is empty.
    member disk_ids : ::Array(::String), "DiskIds"

    # The total number of bytes being used in the gateway's upload buffer.
    member upload_buffer_used_in_bytes : ::Int64, "UploadBufferUsedInBytes", default: 0_i64

    # The total number of bytes allocated in the gateway's as upload buffer.
    member upload_buffer_allocated_in_bytes : ::Int64, "UploadBufferAllocatedInBytes", default: 0_i64

    define_shape_methods
  end

  # DescribeVTLDevicesInput
  class DescribeVTLDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # An array of strings, where each string represents the Amazon Resource
    # Name (ARN) of a VTL device.
    #
    # **Note:**
    #
    # All of the specified VTL devices must be from the same gateway. If no
    # VTL devices are specified, the result will contain all devices on the
    # specified gateway.
    member vtl_device_ar_ns : ::Array(::String), "VTLDeviceARNs"

    # An opaque string that indicates the position at which to begin
    # describing the VTL devices.
    member marker : ::String, "Marker"

    # Specifies that the number of VTL devices described be limited to the
    # specified number.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # DescribeVTLDevicesOutput
  class DescribeVTLDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of VTL device objects composed of the Amazon Resource Name
    # (ARN) of the VTL devices.
    member vtl_devices : ::Array(AWS::StorageGateway::VTLDevice), "VTLDevices"

    # An opaque string that indicates the position at which the VTL devices
    # that were fetched for description ended. Use the marker in your next
    # request to fetch the next set of VTL devices in the list. If there are
    # no more VTL devices to describe, this field does not appear in the
    # response.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway.
  class DescribeWorkingStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the following fields:
  class DescribeWorkingStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of the gateway's local disk IDs that are configured as
    # working storage. Each local disk ID is specified as a string (minimum
    # length of 1 and maximum length of 300). If no local disks are
    # configured as working storage, then the DiskIds array is empty.
    member disk_ids : ::Array(::String), "DiskIds"

    # The total working storage in bytes in use by the gateway. If no
    # working storage is configured for the gateway, this field returns 0.
    member working_storage_used_in_bytes : ::Int64, "WorkingStorageUsedInBytes", default: 0_i64

    # The total working storage in bytes allocated for the gateway. If no
    # working storage is configured for the gateway, this field returns 0.
    member working_storage_allocated_in_bytes : ::Int64, "WorkingStorageAllocatedInBytes", default: 0_i64

    define_shape_methods
  end

  # AttachVolumeInput
  class DetachVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume to detach from the
    # gateway.
    member volume_arn : ::String, "VolumeARN", required: true

    # Set to `true` to forcibly remove the iSCSI connection of the target
    # volume and detach the volume. The default is `false`. If this value is
    # set to `false`, you must manually disconnect the iSCSI connection from
    # the target volume.
    #
    # Valid Values: `true` | `false`
    member force_detach : ::Bool, "ForceDetach"

    define_shape_methods
  end

  # AttachVolumeOutput
  class DetachVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume that was detached.
    member volume_arn : ::String, "VolumeARN"

    define_shape_methods
  end

  # Lists iSCSI information about a VTL device.
  class DeviceiSCSIAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique Amazon Resource Name (ARN) that encodes the iSCSI
    # qualified name(iqn) of a tape drive or media changer target.
    member target_arn : ::String, "TargetARN"

    # The network interface identifier of the VTL device.
    member network_interface_id : ::String, "NetworkInterfaceId"

    # The port used to communicate with iSCSI VTL device targets.
    member network_interface_port : ::Int32, "NetworkInterfacePort", default: 0

    # Indicates whether mutual CHAP is enabled for the iSCSI target.
    member chap_enabled : ::Bool, "ChapEnabled", default: false

    define_shape_methods
  end

  # DisableGatewayInput
  class DisableGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # DisableGatewayOutput
  class DisableGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique Amazon Resource Name (ARN) of the disabled gateway.
    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class DisassociateFileSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file system association to be
    # deleted.
    member file_system_association_arn : ::String, "FileSystemAssociationARN", required: true

    # If this value is set to true, the operation disassociates an Amazon
    # FSx file system immediately. It ends all data uploads to the file
    # system, and the file system association enters the `FORCE_DELETING`
    # status. If this value is set to false, the Amazon FSx file system does
    # not disassociate until all data is uploaded.
    member force_delete : ::Bool, "ForceDelete"

    define_shape_methods
  end

  class DisassociateFileSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted file system association.
    member file_system_association_arn : ::String, "FileSystemAssociationARN"

    define_shape_methods
  end

  # Represents a gateway's local disk.
  class Disk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique device ID or other distinguishing data that identifies a
    # local disk.
    member disk_id : ::String, "DiskId"

    # The path of a local disk in the gateway virtual machine (VM).
    member disk_path : ::String, "DiskPath"

    # The device node of a local disk as assigned by the virtualization
    # environment.
    member disk_node : ::String, "DiskNode"

    # A value that represents the status of a local disk.
    member disk_status : ::String, "DiskStatus"

    # The local disk size in bytes.
    member disk_size_in_bytes : ::Int64, "DiskSizeInBytes", default: 0_i64

    member disk_allocation_type : ::String, "DiskAllocationType"

    # The iSCSI qualified name (IQN) that is defined for a disk. This field
    # is not included in the response if the local disk is not defined as an
    # iSCSI target. The format of this field is
    # *targetIqn::LUNNumber::region-volumeId*.
    member disk_allocation_resource : ::String, "DiskAllocationResource"

    member disk_attribute_list : ::Array(::String), "DiskAttributeList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::EncryptionType, EncryptionType,
    {Sses3, "SseS3", ""},
    {SseKms, "SseKms", ""},
    {DsseKms, "DsseKms", ""},
  )

  # Specifies network configuration information for the gateway associated
  # with the Amazon FSx file system.
  class EndpointNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of gateway IP addresses on which the associated Amazon FSx file
    # system is available.
    #
    # **Note:**
    #
    # If multiple file systems are associated with this gateway, this field
    # is required.
    member ip_addresses : ::Array(::String), "IpAddresses"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::ErrorCode, ErrorCode,
    {ActivationKeyExpired, "ActivationKeyExpired", ""},
    {ActivationKeyInvalid, "ActivationKeyInvalid", ""},
    {ActivationKeyNotFound, "ActivationKeyNotFound", ""},
    {GatewayInternalError, "GatewayInternalError", ""},
    {GatewayNotConnected, "GatewayNotConnected", ""},
    {GatewayNotFound, "GatewayNotFound", ""},
    {GatewayProxyNetworkConnectionBusy, "GatewayProxyNetworkConnectionBusy", ""},
    {AuthenticationFailure, "AuthenticationFailure", ""},
    {BandwidthThrottleScheduleNotFound, "BandwidthThrottleScheduleNotFound", ""},
    {Blocked, "Blocked", ""},
    {CannotExportSnapshot, "CannotExportSnapshot", ""},
    {ChapCredentialNotFound, "ChapCredentialNotFound", ""},
    {DiskAlreadyAllocated, "DiskAlreadyAllocated", ""},
    {DiskDoesNotExist, "DiskDoesNotExist", ""},
    {DiskSizeGreaterThanVolumeMaxSize, "DiskSizeGreaterThanVolumeMaxSize", ""},
    {DiskSizeLessThanVolumeSize, "DiskSizeLessThanVolumeSize", ""},
    {DiskSizeNotGigAligned, "DiskSizeNotGigAligned", ""},
    {DuplicateCertificateInfo, "DuplicateCertificateInfo", ""},
    {DuplicateSchedule, "DuplicateSchedule", ""},
    {EndpointNotFound, "EndpointNotFound", ""},
    {IamNotSupported, "IAMNotSupported", ""},
    {InitiatorInvalid, "InitiatorInvalid", ""},
    {InitiatorNotFound, "InitiatorNotFound", ""},
    {InternalError, "InternalError", ""},
    {InvalidGateway, "InvalidGateway", ""},
    {InvalidEndpoint, "InvalidEndpoint", ""},
    {InvalidParameters, "InvalidParameters", ""},
    {InvalidSchedule, "InvalidSchedule", ""},
    {LocalStorageLimitExceeded, "LocalStorageLimitExceeded", ""},
    {LunAlreadyAllocated, "LunAlreadyAllocated ", ""},
    {LunInvalid, "LunInvalid", ""},
    {JoinDomainInProgress, "JoinDomainInProgress", ""},
    {LdapsCertificateExpired, "LdapsCertificateExpired", ""},
    {LdapsCertificateInvalid, "LdapsCertificateInvalid", ""},
    {LdapsCertificateNotFound, "LdapsCertificateNotFound", ""},
    {MaximumContentLengthExceeded, "MaximumContentLengthExceeded", ""},
    {MaximumTapeCartridgeCountExceeded, "MaximumTapeCartridgeCountExceeded", ""},
    {MaximumVolumeCountExceeded, "MaximumVolumeCountExceeded", ""},
    {NetworkConfigurationChanged, "NetworkConfigurationChanged", ""},
    {NoDisksAvailable, "NoDisksAvailable", ""},
    {NotImplemented, "NotImplemented", ""},
    {NotSupported, "NotSupported", ""},
    {OperationAborted, "OperationAborted", ""},
    {OutdatedGateway, "OutdatedGateway", ""},
    {ParametersNotImplemented, "ParametersNotImplemented", ""},
    {RegionInvalid, "RegionInvalid", ""},
    {RequestTimeout, "RequestTimeout", ""},
    {ServiceUnavailable, "ServiceUnavailable", ""},
    {SnapshotDeleted, "SnapshotDeleted", ""},
    {SnapshotIdInvalid, "SnapshotIdInvalid", ""},
    {SnapshotInProgress, "SnapshotInProgress", ""},
    {SnapshotNotFound, "SnapshotNotFound", ""},
    {SnapshotScheduleNotFound, "SnapshotScheduleNotFound", ""},
    {StagingAreaFull, "StagingAreaFull", ""},
    {StorageFailure, "StorageFailure", ""},
    {TapeCartridgeNotFound, "TapeCartridgeNotFound", ""},
    {TargetAlreadyExists, "TargetAlreadyExists", ""},
    {TargetInvalid, "TargetInvalid", ""},
    {TargetNotFound, "TargetNotFound", ""},
    {UnauthorizedOperation, "UnauthorizedOperation", ""},
    {VolumeAlreadyExists, "VolumeAlreadyExists", ""},
    {VolumeIdInvalid, "VolumeIdInvalid", ""},
    {VolumeInUse, "VolumeInUse", ""},
    {VolumeNotFound, "VolumeNotFound", ""},
    {VolumeNotReady, "VolumeNotReady", ""},
  )

  class EvictFilesFailingUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file share for which you want to
    # start the cache clean operation.
    member file_share_arn : ::String, "FileShareARN", required: true

    # Specifies whether cache entries with full or partial file data
    # currently stored on the gateway will be forcibly removed by the cache
    # clean operation.
    #
    # Valid arguments:
    #
    # - `False` - The cache clean operation skips cache entries failing
    #   upload if they are associated with data currently stored on the
    #   gateway. This preserves the cached data.
    # - `True` - The cache clean operation removes cache entries failing
    #   upload even if they are associated with data currently stored on the
    #   gateway. This deletes the cached data. If `ForceRemove` is set to
    #   `True`, the cache clean operation will delete file data from the
    #   gateway which might otherwise be recoverable.
    member force_remove : ::Bool, "ForceRemove"

    define_shape_methods
  end

  class EvictFilesFailingUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The randomly generated ID of the CloudWatch notification associated
    # with the cache clean operation. This ID is in UUID format.
    member notification_id : ::String, "NotificationId"

    define_shape_methods
  end

  # Describes a file share. Only supported S3 File Gateway.
  class FileShareInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_share_type : (AWS::StorageGateway::FileShareType | ::String), "FileShareType", converter: AWS::StorageGateway::Converters::FileShareType

    member file_share_arn : ::String, "FileShareARN"

    member file_share_id : ::String, "FileShareId"

    member file_share_status : ::String, "FileShareStatus"

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # The type of the file share.
  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::FileShareType, FileShareType,
    {Nfs, "NFS", ""},
    {Smb, "SMB", ""},
  )

  # Describes the object returned by `DescribeFileSystemAssociations` that
  # describes a created file system association.
  class FileSystemAssociationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the file system association.
    member file_system_association_arn : ::String, "FileSystemAssociationARN"

    # The ARN of the backend Amazon FSx file system used for storing file
    # data. For information, see
    # [FileSystem](https://docs.aws.amazon.com/fsx/latest/APIReference/API_FileSystem.html)
    # in the *Amazon FSx API Reference*.
    member location_arn : ::String, "LocationARN"

    # The status of the file system association. Valid Values: `AVAILABLE` |
    # `CREATING` | `DELETING` | `FORCE_DELETING` | `UPDATING` | `ERROR`
    member file_system_association_status : ::String, "FileSystemAssociationStatus"

    # The Amazon Resource Name (ARN) of the storage used for the audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    member gateway_arn : ::String, "GatewayARN"

    # A list of up to 50 tags assigned to the SMB file share, sorted
    # alphabetically by key name. Each tag is a key-value pair.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # Specifies network configuration information for the gateway associated
    # with the Amazon FSx file system.
    #
    # **Note:**
    #
    # If multiple file systems are associated with this gateway, this
    # parameter's `IpAddresses` field is required.
    member endpoint_network_configuration : AWS::StorageGateway::EndpointNetworkConfiguration, "EndpointNetworkConfiguration"

    # An array containing the FileSystemAssociationStatusDetail data type,
    # which provides detailed information on file system association status.
    member file_system_association_status_details : ::Array(AWS::StorageGateway::FileSystemAssociationStatusDetail), "FileSystemAssociationStatusDetails"

    define_shape_methods
  end

  # Detailed information on file system association status.
  class FileSystemAssociationStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for a given file system association status.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # Gets the summary returned by `ListFileSystemAssociation`, which is a
  # summary of a created file system association.
  class FileSystemAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the file system association.
    member file_system_association_id : ::String, "FileSystemAssociationId"

    # The Amazon Resource Name (ARN) of the file system association.
    member file_system_association_arn : ::String, "FileSystemAssociationARN"

    # The status of the file share. Valid Values: `AVAILABLE` | `CREATING` |
    # `DELETING` | `FORCE_DELETING` | `UPDATING` | `ERROR`
    member file_system_association_status : ::String, "FileSystemAssociationStatus"

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::GatewayCapacity, GatewayCapacity,
    {Small, "Small", ""},
    {Medium, "Medium", ""},
    {Large, "Large", ""},
  )

  # Describes a gateway object.
  class GatewayInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to your gateway during activation. This
    # ID becomes part of the gateway Amazon Resource Name (ARN), which you
    # use as input for other operations.
    member gateway_id : ::String, "GatewayId"

    # The Amazon Resource Name (ARN) of the gateway. Use the ListGateways
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayARN"

    # The type of the gateway.
    #
    # **Important:**
    #
    # Amazon FSx File Gateway is no longer available to new customers.
    # Existing customers of FSx File Gateway can continue to use the service
    # normally. For capabilities similar to FSx File Gateway, visit [this
    # blog
    # post](https://aws.amazon.com/blogs/storage/switch-your-file-share-access-from-amazon-fsx-file-gateway-to-amazon-fsx-for-windows-file-server/).
    member gateway_type : ::String, "GatewayType"

    # The state of the gateway.
    #
    # Valid Values: `DISABLED` | `ACTIVE`
    member gateway_operational_state : ::String, "GatewayOperationalState"

    # The name of the gateway.
    member gateway_name : ::String, "GatewayName"

    # The ID of the Amazon EC2 instance that was used to launch the gateway.
    member ec2_instance_id : ::String, "Ec2InstanceId"

    # The Amazon Web Services Region where the Amazon EC2 instance is
    # located.
    member ec2_instance_region : ::String, "Ec2InstanceRegion"

    # The type of hardware or software platform on which the gateway is
    # running.
    #
    # **Note:**
    #
    # Tape Gateway is no longer available on Snow Family devices.
    member host_environment : (AWS::StorageGateway::HostEnvironment | ::String), "HostEnvironment", converter: AWS::StorageGateway::Converters::HostEnvironment

    # A unique identifier for the specific instance of the host platform
    # running the gateway. This value is only available for certain host
    # environments, and its format depends on the host environment type.
    member host_environment_id : ::String, "HostEnvironmentId"

    # Date after which this gateway will not receive software updates for
    # new features and bug fixes.
    member deprecation_date : ::String, "DeprecationDate"

    # The version number of the software running on the gateway appliance.
    member software_version : ::String, "SoftwareVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::HostEnvironment, HostEnvironment,
    {Vmware, "VMWARE", ""},
    {HyperV, "HYPER-V", ""},
    {Ec2, "EC2", ""},
    {Kvm, "KVM", ""},
    {Other, "OTHER", ""},
    {Snowball, "SNOWBALL", ""},
  )

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A human-readable message describing the error that occurred.
    member message : ::String, "message"

    # A StorageGatewayError that provides more information about the cause
    # of the error.
    member error : AWS::StorageGateway::StorageGatewayError, "error"

    define_shape_methods
  end

  # An internal server error has occurred during the request. For more
  # information, see the error and message fields.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "message"
  end

  struct InvalidGatewayRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A human-readable message describing the error that occurred.
    member message : ::String, "message"

    # A StorageGatewayError that provides more detail about the cause of the
    # error.
    member error : AWS::StorageGateway::StorageGatewayError, "error"

    define_shape_methods
  end

  # An exception occurred because an invalid gateway request was issued to
  # the service. For more information, see the error and message fields.
  class InvalidGatewayRequestException < ServiceError
    json_error InvalidGatewayRequestExceptionPayload, message: message, message_key: "message"
  end

  # JoinDomainInput
  class JoinDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway. Use the `ListGateways`
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The name of the domain that you want the gateway to join.
    member domain_name : ::String, "DomainName", required: true

    # The organizational unit (OU) is a container in an Active Directory
    # that can hold users, groups, computers, and other OUs and this
    # parameter specifies the OU that the gateway will join within the AD
    # domain.
    member organizational_unit : ::String, "OrganizationalUnit"

    # List of IP addresses, NetBIOS names, or host names of your domain
    # server. If you need to specify the port number include it after the
    # colon (“:”). For example, `mydc.mydomain.com:389`.
    #
    # **Note:**
    #
    # S3 File Gateway supports IPv6 addresses in addition to IPv4 and other
    # existing formats.
    #
    # FSx File Gateway does not support IPv6.
    member domain_controllers : ::Array(::String), "DomainControllers"

    # Specifies the time in seconds, in which the `JoinDomain` operation
    # must complete. The default is 20 seconds.
    member timeout_in_seconds : ::Int32, "TimeoutInSeconds"

    # **Required.**
    # Sets the user name of user who has permission to add the gateway to
    # the Active Directory domain. The domain user account should be enabled
    # to join computers to the domain. For example, you can use the domain
    # administrator account or an account with delegated permissions to join
    # computers to the domain.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # Sets the password of the user who has permission to add the gateway to
    # the Active Directory domain.
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", organizational_unit="
      @organizational_unit.inspect(io)
      io << ", domain_controllers="
      @domain_controllers.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # JoinDomainOutput
  class JoinDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique Amazon Resource Name (ARN) of the gateway that joined the
    # domain.
    member gateway_arn : ::String, "GatewayARN"

    # Indicates the status of the gateway as a member of the Active
    # Directory domain.
    #
    # **Note:**
    #
    # This field is only used as part of a `JoinDomain` request. It is not
    # affected by Active Directory connectivity changes that occur after the
    # `JoinDomain` request succeeds.
    #
    # - `ACCESS_DENIED`: Indicates that the `JoinDomain` operation failed
    #   due to an authentication error.
    # - `DETACHED`: Indicates that gateway is not joined to a domain.
    # - `JOINED`: Indicates that the gateway has successfully joined a
    #   domain.
    # - `JOINING`: Indicates that a `JoinDomain` operation is in progress.
    # - `INSUFFICIENT_PERMISSIONS`: Indicates that the `JoinDomain`
    #   operation failed because the specified user lacks the necessary
    #   permissions to join the domain.
    # - `NETWORK_ERROR`: Indicates that `JoinDomain` operation failed due to
    #   a network or connectivity error.
    # - `TIMEOUT`: Indicates that the `JoinDomain` operation failed because
    #   the operation didn't complete within the allotted time.
    # - `UNKNOWN_ERROR`: Indicates that the `JoinDomain` operation failed
    #   due to another type of error.
    member active_directory_status : (AWS::StorageGateway::ActiveDirectoryStatus | ::String), "ActiveDirectoryStatus", converter: AWS::StorageGateway::Converters::ActiveDirectoryStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::LdapTransport, LdapTransport,
    {Ldap, "LDAP", ""},
    {Ldaps, "LDAPS", ""},
  )

  class ListAutomaticTapeCreationPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class ListAutomaticTapeCreationPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Gets a listing of information about the gateway's automatic tape
    # creation policies, including the automatic tape creation rules and the
    # gateway that is using the policies.
    member automatic_tape_creation_policy_infos : ::Array(AWS::StorageGateway::AutomaticTapeCreationPolicyInfo), "AutomaticTapeCreationPolicyInfos"

    define_shape_methods
  end

  class ListCacheReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Opaque pagination token returned from a previous `ListCacheReports`
    # operation. If present, `Marker` specifies where to continue the list
    # from after a previous call to `ListCacheReports`. Optional.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListCacheReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of existing cache reports for all file shares associated with
    # your Amazon Web Services account. This list includes all information
    # provided by the `DescribeCacheReport` action, such as report status,
    # completion progress, start time, end time, filters, and tags.
    member cache_report_list : ::Array(AWS::StorageGateway::CacheReportInfo), "CacheReportList"

    # If the request includes `Marker`, the response returns that value in
    # this field.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # ListFileShareInput
  class ListFileSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway whose file shares you
    # want to list. If this field is not present, all file shares under your
    # account are listed.
    member gateway_arn : ::String, "GatewayARN"

    # The maximum number of file shares to return in the response. The value
    # must be an integer with a value greater than zero. Optional.
    member limit : ::Int32, "Limit"

    # Opaque pagination token returned from a previous ListFileShares
    # operation. If present, `Marker` specifies where to continue the list
    # from after a previous call to ListFileShares. Optional.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # ListFileShareOutput
  class ListFileSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request includes `Marker`, the response returns that value in
    # this field.
    member marker : ::String, "Marker"

    # If a value is present, there are more file shares to return. In a
    # subsequent request, use `NextMarker` as the value for `Marker` to
    # retrieve the next set of file shares.
    member next_marker : ::String, "NextMarker"

    # An array of information about the S3 File Gateway's file shares.
    member file_share_info_list : ::Array(AWS::StorageGateway::FileShareInfo), "FileShareInfoList"

    define_shape_methods
  end

  class ListFileSystemAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The maximum number of file system associations to return in the
    # response. If present, `Limit` must be an integer with a value greater
    # than zero. Optional.
    member limit : ::Int32, "Limit"

    # Opaque pagination token returned from a previous
    # `ListFileSystemAssociations` operation. If present, `Marker` specifies
    # where to continue the list from after a previous call to
    # `ListFileSystemAssociations`. Optional.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListFileSystemAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request includes `Marker`, the response returns that value in
    # this field.
    member marker : ::String, "Marker"

    # If a value is present, there are more file system associations to
    # return. In a subsequent request, use `NextMarker` as the value for
    # `Marker` to retrieve the next set of file system associations.
    member next_marker : ::String, "NextMarker"

    # An array of information about the Amazon FSx gateway's file system
    # associations.
    member file_system_association_summary_list : ::Array(AWS::StorageGateway::FileSystemAssociationSummary), "FileSystemAssociationSummaryList"

    define_shape_methods
  end

  # A JSON object containing zero or more of the following fields:
  #
  # - ListGatewaysInput$Limit
  # - ListGatewaysInput$Marker
  class ListGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque string that indicates the position at which to begin the
    # returned list of gateways.
    member marker : ::String, "Marker"

    # Specifies that the list of gateways returned be limited to the
    # specified number of items.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of GatewayInfo objects.
    member gateways : ::Array(AWS::StorageGateway::GatewayInfo), "Gateways"

    # Use the marker in your next request to fetch the next set of gateways
    # in the list. If there are no more gateways to list, this field does
    # not appear in the response.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway.
  class ListLocalDisksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class ListLocalDisksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # A JSON object containing the following fields:
    #
    # - ListLocalDisksOutput$Disks
    member disks : ::Array(AWS::StorageGateway::Disk), "Disks"

    define_shape_methods
  end

  # ListTagsForResourceInput
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # list tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # An opaque string that indicates the position at which to begin
    # returning the list of tags.
    member marker : ::String, "Marker"

    # Specifies that the list of tags returned be limited to the specified
    # number of items.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # ListTagsForResourceOutput
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource for which you want to
    # list tags.
    member resource_arn : ::String, "ResourceARN"

    # An opaque string that indicates the position at which to stop
    # returning the list of tags.
    member marker : ::String, "Marker"

    # An array that contains the tags for the specified resource.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  class ListTapePoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of each of the custom tape pools you
    # want to list. If you don't specify a custom tape pool ARN, the
    # response lists all custom tape pools.
    member pool_ar_ns : ::Array(::String), "PoolARNs"

    # A string that indicates the position at which to begin the returned
    # list of tape pools.
    member marker : ::String, "Marker"

    # An optional number limit for the tape pools in the list returned by
    # this call.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListTapePoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `PoolInfo` objects, where each object describes a single
    # custom tape pool. If there are no custom tape pools, the `PoolInfos`
    # is an empty array.
    member pool_infos : ::Array(AWS::StorageGateway::PoolInfo), "PoolInfos"

    # A string that indicates the position at which to begin the returned
    # list of tape pools. Use the marker in your next request to continue
    # pagination of tape pools. If there are no more tape pools to list,
    # this element does not appear in the response body.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # A JSON object that contains one or more of the following fields:
  #
  # - ListTapesInput$Limit
  # - ListTapesInput$Marker
  # - ListTapesInput$TapeARNs
  class ListTapesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tape_ar_ns : ::Array(::String), "TapeARNs"

    # A string that indicates the position at which to begin the returned
    # list of tapes.
    member marker : ::String, "Marker"

    # An optional number limit for the tapes in the list returned by this
    # call.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  #
  # - ListTapesOutput$Marker
  # - ListTapesOutput$VolumeInfos
  class ListTapesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tape_infos : ::Array(AWS::StorageGateway::TapeInfo), "TapeInfos"

    # A string that indicates the position at which to begin returning the
    # next list of tapes. Use the marker in your next request to continue
    # pagination of tapes. If there are no more tapes to list, this element
    # does not appear in the response body.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # ListVolumeInitiatorsInput
  class ListVolumeInitiatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes for the gateway.
    member volume_arn : ::String, "VolumeARN", required: true

    define_shape_methods
  end

  # ListVolumeInitiatorsOutput
  class ListVolumeInitiatorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The host names and port numbers of all iSCSI initiators that are
    # connected to the gateway.
    member initiators : ::Array(::String), "Initiators"

    define_shape_methods
  end

  class ListVolumeRecoveryPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class ListVolumeRecoveryPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # An array of VolumeRecoveryPointInfo objects.
    member volume_recovery_point_infos : ::Array(AWS::StorageGateway::VolumeRecoveryPointInfo), "VolumeRecoveryPointInfos"

    define_shape_methods
  end

  # A JSON object that contains one or more of the following fields:
  #
  # - ListVolumesInput$Limit
  # - ListVolumesInput$Marker
  class ListVolumesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # A string that indicates the position at which to begin the returned
    # list of volumes. Obtain the marker from the response of a previous
    # List iSCSI Volumes request.
    member marker : ::String, "Marker"

    # Specifies that the list of volumes returned be limited to the
    # specified number of items.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  #
  # - ListVolumesOutput$Marker
  # - ListVolumesOutput$VolumeInfos
  class ListVolumesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # Use the marker in your next request to continue pagination of iSCSI
    # volumes. If there are no more volumes to list, this field does not
    # appear in the response body.
    member marker : ::String, "Marker"

    # An array of VolumeInfo objects, where each object describes an iSCSI
    # volume. If no volumes are defined for the gateway, then `VolumeInfos`
    # is an empty array "[]".
    member volume_infos : ::Array(AWS::StorageGateway::VolumeInfo), "VolumeInfos"

    define_shape_methods
  end

  # Describes Network File System (NFS) file share default values. Files and
  # folders stored as Amazon S3 objects in S3 buckets don't, by default,
  # have Unix file permissions assigned to them. Upon discovery in an S3
  # bucket by Storage Gateway, the S3 objects that represent files and
  # folders are assigned these default Unix permissions. This operation is
  # only supported for S3 File Gateways.
  class NFSFileShareDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix file mode in the form "nnnn". For example, `0666` represents
    # the default file mode inside the file share. The default value is
    # `0666`.
    member file_mode : ::String, "FileMode"

    # The Unix directory mode in the form "nnnn". For example, `0666`
    # represents the default access mode for all directories inside the file
    # share. The default value is `0777`.
    member directory_mode : ::String, "DirectoryMode"

    # The default group ID for the file share (unless the files have another
    # group ID specified). The default value is `nfsnobody`.
    member group_id : ::Int64, "GroupId"

    # The default owner ID for files in the file share (unless the files
    # have another owner ID specified). The default value is `nfsnobody`.
    member owner_id : ::Int64, "OwnerId"

    define_shape_methods
  end

  # The Unix file permissions and ownership information assigned, by
  # default, to native S3 objects when an S3 File Gateway discovers them in
  # S3 buckets. This operation is only supported in S3 File Gateways.
  class NFSFileShareInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member nfs_file_share_defaults : AWS::StorageGateway::NFSFileShareDefaults, "NFSFileShareDefaults"

    member file_share_arn : ::String, "FileShareARN"

    member file_share_id : ::String, "FileShareId"

    member file_share_status : ::String, "FileShareStatus"

    member gateway_arn : ::String, "GatewayARN"

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted", default: false

    member kms_key : ::String, "KMSKey"

    member path : ::String, "Path"

    member role : ::String, "Role"

    member location_arn : ::String, "LocationARN"

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    member client_list : ::Array(::String), "ClientList"

    member squash : ::String, "Squash"

    # A value that sets the write status of a file share. Set this value to
    # `true` to set the write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # A list of up to 50 tags assigned to the NFS file share, sorted
    # alphabetically by key name. Each tag is a key-value pair. For a
    # gateway with more than 10 tags assigned, you can view all tags using
    # the `ListTagsForResource` API operation.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    member file_share_name : ::String, "FileShareName"

    # Refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # Specifies the DNS name for the VPC endpoint that the NFS file share
    # uses to connect to Amazon S3.
    #
    # **Note:**
    #
    # This parameter is required for NFS file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member vpc_endpoint_dns_name : ::String, "VPCEndpointDNSName"

    # Specifies the Region of the S3 bucket where the NFS file share stores
    # files.
    #
    # **Note:**
    #
    # This parameter is required for NFS file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member bucket_region : ::String, "BucketRegion"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    define_shape_methods
  end

  # Describes a gateway's network interface.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Internet Protocol version 4 (IPv4) address of the interface.
    member ipv4_address : ::String, "Ipv4Address"

    # The Media Access Control (MAC) address of the interface.
    #
    # **Note:**
    #
    # This is currently unsupported and will not be returned in output.
    member mac_address : ::String, "MacAddress"

    # The Internet Protocol version 6 (IPv6) address of the interface.
    #
    # **Note:**
    #
    # This element returns IPv6 addresses for all gateway types except FSx
    # File Gateway.
    member ipv6_address : ::String, "Ipv6Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ipv4_address="
      io << "[REDACTED]"
      io << ", mac_address="
      io << "[REDACTED]"
      io << ", ipv6_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class NotifyWhenUploadedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member file_share_arn : ::String, "FileShareARN", required: true

    define_shape_methods
  end

  class NotifyWhenUploadedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_share_arn : ::String, "FileShareARN"

    member notification_id : ::String, "NotificationId"

    define_shape_methods
  end

  # A value that sets the access control list (ACL) permission for objects
  # in the S3 bucket that an S3 File Gateway puts objects into. The default
  # value is `private`.
  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::ObjectACL, ObjectACL,
    {Private, "private", ""},
    {PublicRead, "public-read", ""},
    {PublicReadWrite, "public-read-write", ""},
    {AuthenticatedRead, "authenticated-read", ""},
    {BucketOwnerRead, "bucket-owner-read", ""},
    {BucketOwnerFullControl, "bucket-owner-full-control", ""},
    {AwsExecRead, "aws-exec-read", ""},
  )

  # Describes a custom tape pool.
  class PoolInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom tape pool. Use the
    # ListTapePools operation to return a list of custom tape pools for your
    # account and Amazon Web Services Region.
    member pool_arn : ::String, "PoolARN"

    # The name of the custom tape pool. `PoolName` can use all ASCII
    # characters, except '/' and '\'.
    member pool_name : ::String, "PoolName"

    # The storage class that is associated with the custom pool. When you
    # use your backup application to eject the tape, the tape is archived
    # directly into the storage class (S3 Glacier or S3 Glacier Deep
    # Archive) that corresponds to the pool.
    member storage_class : (AWS::StorageGateway::TapeStorageClass | ::String), "StorageClass", converter: AWS::StorageGateway::Converters::TapeStorageClass

    # Tape retention lock type, which can be configured in two modes. When
    # configured in governance mode, Amazon Web Services accounts with
    # specific IAM permissions are authorized to remove the tape retention
    # lock from archived virtual tapes. When configured in compliance mode,
    # the tape retention lock cannot be removed by any user, including the
    # root Amazon Web Services account.
    member retention_lock_type : (AWS::StorageGateway::RetentionLockType | ::String), "RetentionLockType", converter: AWS::StorageGateway::Converters::RetentionLockType

    # Tape retention lock time is set in days. Tape retention lock can be
    # enabled for up to 100 years (36,500 days).
    member retention_lock_time_in_days : ::Int32, "RetentionLockTimeInDays"

    # Status of the custom tape pool. Pool can be `ACTIVE` or `DELETED`.
    member pool_status : (AWS::StorageGateway::PoolStatus | ::String), "PoolStatus", converter: AWS::StorageGateway::Converters::PoolStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::PoolStatus, PoolStatus,
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # RefreshCacheInput
  class RefreshCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file share you want to refresh.
    member file_share_arn : ::String, "FileShareARN", required: true

    # A comma-separated list of the paths of folders to refresh in the
    # cache. The default is [`"/"`]. The default refreshes objects and
    # folders at the root of the Amazon S3 bucket. If `Recursive` is set to
    # `true`, the entire S3 bucket that the file share has access to is
    # refreshed.
    #
    # Do not include `/` when specifying folder names. For example, you
    # would specify `samplefolder` rather than `samplefolder/`.
    member folder_list : ::Array(::String), "FolderList"

    # A value that specifies whether to recursively refresh folders in the
    # cache. The refresh includes folders that were in the cache the last
    # time the gateway listed the folder's contents. If this value set to
    # `true`, each folder that is listed in `FolderList` is recursively
    # updated. Otherwise, subfolders listed in `FolderList` are not
    # refreshed. Only objects that are in folders listed directly under
    # `FolderList` are found and used for the update. The default is `true`.
    #
    # Valid Values: `true` | `false`
    member recursive : ::Bool, "Recursive"

    define_shape_methods
  end

  # RefreshCacheOutput
  class RefreshCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_share_arn : ::String, "FileShareARN"

    member notification_id : ::String, "NotificationId"

    define_shape_methods
  end

  # RemoveTagsFromResourceInput
  class RemoveTagsFromResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to remove the
    # tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The keys of the tags you want to remove from the specified resource. A
    # tag is composed of a key-value pair.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # RemoveTagsFromResourceOutput
  class RemoveTagsFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource that the tags were
    # removed from.
    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  class ResetCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class ResetCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::RetentionLockType, RetentionLockType,
    {Compliance, "COMPLIANCE", ""},
    {Governance, "GOVERNANCE", ""},
    {None, "NONE", ""},
  )

  # RetrieveTapeArchiveInput
  class RetrieveTapeArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape you want to
    # retrieve from the virtual tape shelf (VTS).
    member tape_arn : ::String, "TapeARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway you want to retrieve the
    # virtual tape to. Use the ListGateways operation to return a list of
    # gateways for your account and Amazon Web Services Region.
    #
    # You retrieve archived virtual tapes to only one gateway and the
    # gateway must be a tape gateway.
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # RetrieveTapeArchiveOutput
  class RetrieveTapeArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the retrieved virtual tape.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  # RetrieveTapeRecoveryPointInput
  class RetrieveTapeRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual tape for which you want
    # to retrieve the recovery point.
    member tape_arn : ::String, "TapeARN", required: true

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # RetrieveTapeRecoveryPointOutput
  class RetrieveTapeRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape for which the
    # recovery point was retrieved.
    member tape_arn : ::String, "TapeARN"

    define_shape_methods
  end

  # The Windows file permissions and ownership information assigned, by
  # default, to native S3 objects when S3 File Gateway discovers them in S3
  # buckets. This operation is only supported for S3 File Gateways.
  class SMBFileShareInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member file_share_arn : ::String, "FileShareARN"

    member file_share_id : ::String, "FileShareId"

    member file_share_status : ::String, "FileShareStatus"

    member gateway_arn : ::String, "GatewayARN"

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted", default: false

    member kms_key : ::String, "KMSKey"

    # The file share path used by the SMB client to identify the mount
    # point.
    member path : ::String, "Path"

    member role : ::String, "Role"

    member location_arn : ::String, "LocationARN"

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    # A value that sets the write status of a file share. Set this value to
    # `true` to set the write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # If this value is set to `true`, it indicates that access control list
    # (ACL) is enabled on the SMB file share. If it is set to `false`, it
    # indicates that file and directory permissions are mapped to the POSIX
    # permission.
    #
    # For more information, see [Using Windows ACLs to limit SMB file share
    # access](https://docs.aws.amazon.com/filegateway/latest/files3/smb-acl.html)
    # in the *Amazon S3 File Gateway User Guide*.
    member smbacl_enabled : ::Bool, "SMBACLEnabled"

    # Indicates whether `AccessBasedEnumeration` is enabled.
    member access_based_enumeration : ::Bool, "AccessBasedEnumeration"

    # A list of users or groups in the Active Directory that have
    # administrator rights to the file share. A group must be prefixed with
    # the @ character. Acceptable formats include: `DOMAIN\User1`, `user1`,
    # `@group1`, and `@DOMAIN\group1`. Can only be set if Authentication is
    # set to `ActiveDirectory`.
    member admin_user_list : ::Array(::String), "AdminUserList"

    # A list of users or groups in the Active Directory that are allowed to
    # access the file share. A group must be prefixed with the @ character.
    # Acceptable formats include: `DOMAIN\User1`, `user1`, `@group1`, and
    # `@DOMAIN\group1`. Can only be set if Authentication is set to
    # `ActiveDirectory`.
    member valid_user_list : ::Array(::String), "ValidUserList"

    # A list of users or groups in the Active Directory that are not allowed
    # to access the file share. A group must be prefixed with the @
    # character. Acceptable formats include: `DOMAIN\User1`, `user1`,
    # `@group1`, and `@DOMAIN\group1`. Can only be set if Authentication is
    # set to `ActiveDirectory`.
    member invalid_user_list : ::Array(::String), "InvalidUserList"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    member authentication : ::String, "Authentication"

    # The case of an object name in an Amazon S3 bucket. For
    # `ClientSpecified`, the client determines the case sensitivity. For
    # `CaseSensitive`, the gateway determines the case sensitivity. The
    # default value is `ClientSpecified`.
    member case_sensitivity : (AWS::StorageGateway::CaseSensitivity | ::String), "CaseSensitivity", converter: AWS::StorageGateway::Converters::CaseSensitivity

    # A list of up to 50 tags assigned to the SMB file share, sorted
    # alphabetically by key name. Each tag is a key-value pair. For a
    # gateway with more than 10 tags assigned, you can view all tags using
    # the `ListTagsForResource` API operation.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    member file_share_name : ::String, "FileShareName"

    # Refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # Specifies the DNS name for the VPC endpoint that the SMB file share
    # uses to connect to Amazon S3.
    #
    # **Note:**
    #
    # This parameter is required for SMB file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member vpc_endpoint_dns_name : ::String, "VPCEndpointDNSName"

    # Specifies the Region of the S3 bucket where the SMB file share stores
    # files.
    #
    # **Note:**
    #
    # This parameter is required for SMB file shares that connect to Amazon
    # S3 through a VPC endpoint, a VPC access point, or an access point
    # alias that points to a VPC access point.
    member bucket_region : ::String, "BucketRegion"

    # Specifies whether opportunistic locking is enabled for the SMB file
    # share.
    #
    # **Note:**
    #
    # Enabling opportunistic locking on case-sensitive shares is not
    # recommended for workloads that involve access to files with the same
    # name in different case.
    #
    # Valid Values: `true` | `false`
    member oplocks_enabled : ::Bool, "OplocksEnabled"

    define_shape_methods
  end

  # Contains the common name, issuer, and expiry of one certificate in the
  # bundle that the gateway stores for LDAPS, and when the gateway accepted
  # that bundle.
  class SMBLdapsCertificateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The common name (CN) of the certificate subject, or the full subject
    # distinguished name if the subject has no CN.
    member common_name : ::String, "CommonName"

    # The common name (CN) of the certificate issuer, or the full issuer
    # distinguished name if the issuer has no CN.
    member issuer : ::String, "Issuer"

    # The date and time when the certificate expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the gateway accepted the bundle that contains
    # this certificate. All certificates in one bundle have the same value.
    member imported_at : ::Time, "ImportedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes how an Amazon S3 file gateway communicates with your Active
  # Directory domain controllers, as configured by `UpdateSMBLdapsSettings`.
  class SMBLdapsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transport set by your last successful `UpdateSMBLdapsSettings`
    # call: `LDAP` or `LDAPS`. It's `LDAP` if you have never set the
    # transport.
    member transport : (AWS::StorageGateway::LdapTransport | ::String), "Transport", converter: AWS::StorageGateway::Converters::LdapTransport

    # One entry for each certificate in the bundle that the gateway stores.
    # This field is absent if the gateway has no stored bundle, or if
    # `DescribeSMBSettings` can't reach the gateway. The certificate
    # contents are never returned.
    member certificates : ::Array(AWS::StorageGateway::SMBLdapsCertificateInfo), "Certificates"

    define_shape_methods
  end

  # A list of Active Directory users and groups that have special
  # permissions for SMB file shares on the gateway.
  class SMBLocalGroups
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Active Directory users and groups that have local Gateway
    # Admin permissions. Acceptable formats include: `DOMAIN\User1`,
    # `user1`, `DOMAIN\group1`, and `group1`.
    #
    # Gateway Admins can use the Shared Folders Microsoft Management Console
    # snap-in to force-close files that are open and locked.
    member gateway_admins : ::Array(::String), "GatewayAdmins"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::SMBSecurityStrategy, SMBSecurityStrategy,
    {ClientSpecified, "ClientSpecified", ""},
    {MandatorySigning, "MandatorySigning", ""},
    {MandatoryEncryption, "MandatoryEncryption", ""},
    {MandatoryEncryptionNoAes128, "MandatoryEncryptionNoAes128", ""},
  )

  struct ServiceUnavailableErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A human-readable message describing the error that occurred.
    member message : ::String, "message"

    # A StorageGatewayError that provides more information about the cause
    # of the error.
    member error : AWS::StorageGateway::StorageGatewayError, "error"

    define_shape_methods
  end

  # An internal server error has occurred because the service is
  # unavailable. For more information, see the error and message fields.
  class ServiceUnavailableError < ServiceError
    json_error ServiceUnavailableErrorPayload, message: message, message_key: "message"
  end

  # SetLocalConsolePasswordInput
  class SetLocalConsolePasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The password you want to set for your VM local console.
    member local_console_password : ::String, "LocalConsolePassword", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", local_console_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SetLocalConsolePasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # SetSMBGuestPasswordInput
  class SetSMBGuestPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 File Gateway the SMB file
    # share is associated with.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The password that you want to set for your SMB server.
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SetSMBGuestPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # to shut down.
  class ShutdownGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # that was shut down.
  class ShutdownGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A set of variables indicating the software update preferences for the
  # gateway.
  class SoftwareUpdatePreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the automatic update policy for a gateway.
    #
    # `ALL_VERSIONS` - Enables regular gateway maintenance updates.
    #
    # `EMERGENCY_VERSIONS_ONLY` - Disables regular gateway maintenance
    # updates. The gateway will still receive emergency version updates on
    # rare occasions if necessary to remedy highly critical security or
    # durability issues. You will be notified before an emergency version
    # update is applied. These updates are applied during your gateway's
    # scheduled maintenance window.
    member automatic_update_policy : (AWS::StorageGateway::AutomaticUpdatePolicy | ::String), "AutomaticUpdatePolicy", converter: AWS::StorageGateway::Converters::AutomaticUpdatePolicy

    define_shape_methods
  end

  class StartAvailabilityMonitorTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class StartAvailabilityMonitorTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class StartCacheReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member file_share_arn : ::String, "FileShareARN", required: true

    # **Required.**
    # The ARN of the IAM role used when saving the cache report to Amazon
    # S3.
    #
    # **Note:**
    #
    # The IAM role you specify must have the following permissions to write
    # objects and stop multipart uploads to the report bucket:
    #
    # - `s3:PutObject`
    # - `s3:AbortMultipartUpload`
    #
    # The role must also allow the `storagegateway.amazonaws.com` service to
    # assume the role using the `sts:AssumeRole` action.
    member role : ::String, "Role", required: true

    # **Required.**
    # The ARN of the Amazon S3 bucket where you want to save the cache
    # report.
    #
    # **Note:**
    #
    # We do not recommend saving the cache report to the same Amazon S3
    # bucket for which you are generating the report.
    #
    # This field does not accept access point ARNs.
    member location_arn : ::String, "LocationARN", required: true

    # **Required.**
    # The Amazon Web Services Region of the Amazon S3 bucket where you want
    # to save the cache report.
    member bucket_region : ::String, "BucketRegion", required: true

    # The DNS name of the VPC endpoint associated with the Amazon S3 bucket
    # where you want to save the cache report. Optional.
    #
    # **Note:**
    #
    # If your file share uses a VPC endpoint to connect to Amazon S3 for
    # normal operations, we recommend using the same VPC in your
    # `StartCacheReport` request. Cache report creation will fail if the
    # gateway can't connect to the Amazon S3 bucket for any reason,
    # including invalid VPC configuration.
    member vpc_endpoint_dns_name : ::String, "VPCEndpointDNSName"

    # The list of filters and parameters that determine which files are
    # included in the report. You must specify at least one value for
    # `InclusionFilters` or `ExclusionFilters` in a `StartCacheReport`
    # request.
    member inclusion_filters : ::Array(AWS::StorageGateway::CacheReportFilter), "InclusionFilters"

    # The list of filters and parameters that determine which files are
    # excluded from the report. You must specify at least one value for
    # `InclusionFilters` or `ExclusionFilters` in a `StartCacheReport`
    # request.
    member exclusion_filters : ::Array(AWS::StorageGateway::CacheReportFilter), "ExclusionFilters"

    # **Required.**
    # A unique identifier that you use to ensure idempotent report
    # generation if you need to retry an unsuccessful `StartCacheReport`
    # request. If you retry a request, use the same `ClientToken` you
    # specified in the initial request.
    member client_token : ::String, "ClientToken", required: true

    # A list of up to 50 key/value tags that you can assign to the cache
    # report. Using tags can help you categorize your reports and more
    # easily locate them in search results.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  class StartCacheReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cache report generated by the
    # `StartCacheReport` request.
    member cache_report_arn : ::String, "CacheReportARN"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # to start.
  class StartGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # that was restarted.
  class StartGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # Provides additional information about an error that was returned by the
  # service. See the `errorCode` and `errorDetails` members for more
  # information about the error.
  class StorageGatewayError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the error.
    member error_code : (AWS::StorageGateway::ErrorCode | ::String), "errorCode", converter: AWS::StorageGateway::Converters::ErrorCode

    # Human-readable text that provides detail about the error that
    # occurred.
    member error_details : ::Hash(::String, ::String), "errorDetails"

    define_shape_methods
  end

  # Describes an iSCSI stored volume.
  class StorediSCSIVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the storage volume.
    member volume_arn : ::String, "VolumeARN"

    # The unique identifier of the volume, e.g., vol-AE4B946D.
    member volume_id : ::String, "VolumeId"

    # One of the VolumeType enumeration values describing the type of the
    # volume.
    member volume_type : ::String, "VolumeType"

    # One of the VolumeStatus values that indicates the state of the storage
    # volume.
    member volume_status : ::String, "VolumeStatus"

    # A value that indicates whether a storage volume is attached to,
    # detached from, or is in the process of detaching from a gateway. For
    # more information, see [Moving your volumes to a different
    # gateway](https://docs.aws.amazon.com/storagegateway/latest/userguide/managing-volumes.html#attach-detach-volume).
    member volume_attachment_status : ::String, "VolumeAttachmentStatus"

    # The size of the volume in bytes.
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", default: 0_i64

    # Represents the percentage complete if the volume is restoring or
    # bootstrapping that represents the percent of data transferred. This
    # field does not appear in the response if the stored volume is not
    # restoring or bootstrapping.
    member volume_progress : ::Float64, "VolumeProgress", converter: AWS::JSON::Float64Converter

    # The ID of the local disk that was specified in the
    # CreateStorediSCSIVolume operation.
    member volume_disk_id : ::String, "VolumeDiskId"

    # If the stored volume was created from a snapshot, this field contains
    # the snapshot ID used, e.g. snap-78e22663. Otherwise, this field is not
    # included.
    member source_snapshot_id : ::String, "SourceSnapshotId"

    # Indicates if when the stored volume was created, existing data on the
    # underlying local disk was preserved.
    #
    # Valid Values: `true` | `false`
    member preserved_existing_data : ::Bool, "PreservedExistingData", default: false

    # An VolumeiSCSIAttributes object that represents a collection of iSCSI
    # attributes for one stored volume.
    member volumei_scsi_attributes : AWS::StorageGateway::VolumeiSCSIAttributes, "VolumeiSCSIAttributes"

    # The date the volume was created. Volumes created prior to March 28,
    # 2017 don’t have this timestamp.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The size of the data stored on the volume in bytes. This value is
    # calculated based on the number of blocks that are touched, instead of
    # the actual amount of data written. This value can be useful for
    # sequential write patterns but less accurate for random write patterns.
    # `VolumeUsedInBytes` is different from the compressed size of the
    # volume, which is the value that is used to calculate your bill.
    #
    # **Note:**
    #
    # This value is not available for volumes created prior to May 13, 2015,
    # until you store data on the volume.
    member volume_used_in_bytes : ::Int64, "VolumeUsedInBytes"

    member kms_key : ::String, "KMSKey"

    # The name of the iSCSI target used by an initiator to connect to a
    # volume and used as a suffix for the target ARN. For example,
    # specifying `TargetName` as *myvolume* results in the target ARN of
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/target/iqn.1997-05.com.amazon:myvolume`.
    # The target name must be unique across all volumes on a gateway.
    #
    # If you don't specify a value, Storage Gateway uses the value that was
    # previously used for this volume as the new target name.
    member target_name : ::String, "TargetName"

    define_shape_methods
  end

  # A key-value pair that helps you manage, filter, and search for your
  # resource. Allowed characters: letters, white space, and numbers,
  # representable in UTF-8, and the following characters: + - = . _ : /.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tag key. The key can't start with aws:.
    member key : ::String, "Key", required: true

    # **Required.**
    # Value of the tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Describes a virtual tape object.
  class Tape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape.
    member tape_arn : ::String, "TapeARN"

    # The barcode that identifies a specific virtual tape.
    member tape_barcode : ::String, "TapeBarcode"

    # The date the virtual tape was created.
    member tape_created_date : ::Time, "TapeCreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The size, in bytes, of the virtual tape capacity.
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes"

    # The current state of the virtual tape.
    member tape_status : ::String, "TapeStatus"

    # The virtual tape library (VTL) device that the virtual tape is
    # associated with.
    member vtl_device : ::String, "VTLDevice"

    # For archiving virtual tapes, indicates how much data remains to be
    # uploaded before archiving is complete.
    #
    # Range: 0 (not started) to 100 (complete).
    member progress : ::Float64, "Progress", converter: AWS::JSON::Float64Converter

    # The size, in bytes, of data stored on the virtual tape.
    #
    # **Note:**
    #
    # This value is not available for tapes created prior to May 13, 2015.
    member tape_used_in_bytes : ::Int64, "TapeUsedInBytes"

    member kms_key : ::String, "KMSKey"

    # The ID of the pool that contains tapes that will be archived. The
    # tapes in this pool are archived in the S3 storage class that is
    # associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Glacier Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId"

    # If the tape is archived as write-once-read-many (WORM), this value is
    # `true`.
    member worm : ::Bool, "Worm", default: false

    # The date that the tape is first archived with tape retention lock
    # enabled.
    member retention_start_date : ::Time, "RetentionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the tape enters a custom tape pool.
    member pool_entry_date : ::Time, "PoolEntryDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a virtual tape that is archived in the virtual tape shelf
  # (VTS).
  class TapeArchive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an archived virtual tape.
    member tape_arn : ::String, "TapeARN"

    # The barcode that identifies the archived virtual tape.
    member tape_barcode : ::String, "TapeBarcode"

    # The date the virtual tape was created.
    member tape_created_date : ::Time, "TapeCreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The size, in bytes, of the archived virtual tape.
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes"

    # The time that the archiving of the virtual tape was completed.
    #
    # The default timestamp format is in the ISO8601 extended
    # YYYY-MM-DD'T'HH:MM:SS'Z' format.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the tape gateway that the virtual
    # tape is being retrieved to.
    #
    # The virtual tape is retrieved from the virtual tape shelf (VTS).
    member retrieved_to : ::String, "RetrievedTo"

    # The current state of the archived virtual tape.
    member tape_status : ::String, "TapeStatus"

    # The size, in bytes, of data stored on the virtual tape.
    #
    # **Note:**
    #
    # This value is not available for tapes created prior to May 13, 2015.
    member tape_used_in_bytes : ::Int64, "TapeUsedInBytes"

    member kms_key : ::String, "KMSKey"

    # The ID of the pool that was used to archive the tape. The tapes in
    # this pool are archived in the S3 storage class that is associated with
    # the pool.
    member pool_id : ::String, "PoolId"

    # Set to `true` if the archived tape is stored as write-once-read-many
    # (WORM).
    member worm : ::Bool, "Worm", default: false

    # If the archived tape is subject to tape retention lock, the date that
    # the archived tape started being retained.
    member retention_start_date : ::Time, "RetentionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The time that the tape entered the custom tape pool.
    #
    # The default timestamp format is in the ISO8601 extended
    # YYYY-MM-DD'T'HH:MM:SS'Z' format.
    member pool_entry_date : ::Time, "PoolEntryDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a virtual tape.
  class TapeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a virtual tape.
    member tape_arn : ::String, "TapeARN"

    # The barcode that identifies a specific virtual tape.
    member tape_barcode : ::String, "TapeBarcode"

    # The size, in bytes, of a virtual tape.
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes"

    # The status of the tape.
    member tape_status : ::String, "TapeStatus"

    # The Amazon Resource Name (ARN) of the gateway. Use the ListGateways
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayARN"

    # The ID of the pool that you want to add your tape to for archiving.
    # The tape in this pool is archived in the S3 storage class that is
    # associated with the pool. When you use your backup application to
    # eject the tape, the tape is archived directly into the storage class
    # (S3 Glacier or S3 Glacier Deep Archive) that corresponds to the pool.
    member pool_id : ::String, "PoolId"

    # The date that the tape became subject to tape retention lock.
    member retention_start_date : ::Time, "RetentionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the tape entered the custom tape pool with tape
    # retention lock enabled.
    member pool_entry_date : ::Time, "PoolEntryDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a recovery point.
  class TapeRecoveryPointInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the virtual tape.
    member tape_arn : ::String, "TapeARN"

    # The time when the point-in-time view of the virtual tape was
    # replicated for later recovery.
    #
    # The default timestamp format of the tape recovery point time is in the
    # ISO8601 extended YYYY-MM-DD'T'HH:MM:SS'Z' format.
    member tape_recovery_point_time : ::Time, "TapeRecoveryPointTime", converter: AWS::JSON::EpochSecondsConverter

    # The size, in bytes, of the virtual tapes to recover.
    member tape_size_in_bytes : ::Int64, "TapeSizeInBytes"

    # The status of the virtual tapes.
    member tape_status : ::String, "TapeStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::StorageGateway::TapeStorageClass, TapeStorageClass,
    {DeepArchive, "DEEP_ARCHIVE", ""},
    {Glacier, "GLACIER", ""},
  )

  class UpdateAutomaticTapeCreationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An automatic tape creation policy consists of a list of automatic tape
    # creation rules. The rules determine when and how to automatically
    # create new tapes.
    member automatic_tape_creation_rules : ::Array(AWS::StorageGateway::AutomaticTapeCreationRule), "AutomaticTapeCreationRules", required: true

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    define_shape_methods
  end

  class UpdateAutomaticTapeCreationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - UpdateBandwidthRateLimitInput$AverageDownloadRateLimitInBitsPerSec
  # - UpdateBandwidthRateLimitInput$AverageUploadRateLimitInBitsPerSec
  class UpdateBandwidthRateLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # The average upload bandwidth rate limit in bits per second.
    member average_upload_rate_limit_in_bits_per_sec : ::Int64, "AverageUploadRateLimitInBitsPerSec"

    # The average download bandwidth rate limit in bits per second.
    member average_download_rate_limit_in_bits_per_sec : ::Int64, "AverageDownloadRateLimitInBitsPerSec"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # whose throttle information was updated.
  class UpdateBandwidthRateLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class UpdateBandwidthRateLimitScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # An array containing bandwidth rate limit schedule intervals for a
    # gateway. When no bandwidth rate limit intervals have been scheduled,
    # the array is empty.
    member bandwidth_rate_limit_intervals : ::Array(AWS::StorageGateway::BandwidthRateLimitInterval), "BandwidthRateLimitIntervals", required: true

    define_shape_methods
  end

  class UpdateBandwidthRateLimitScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - UpdateChapCredentialsInput$InitiatorName
  # - UpdateChapCredentialsInput$SecretToAuthenticateInitiator
  # - UpdateChapCredentialsInput$SecretToAuthenticateTarget
  # - UpdateChapCredentialsInput$TargetARN
  class UpdateChapCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the iSCSI volume target. Use the
    # DescribeStorediSCSIVolumes operation to return the TargetARN for
    # specified VolumeARN.
    member target_arn : ::String, "TargetARN", required: true

    # **Required.**
    # The secret key that the initiator (for example, the Windows client)
    # must provide to participate in mutual CHAP with the target.
    #
    # **Note:**
    #
    # The secret key must be between 12 and 16 bytes when encoded in UTF-8.
    member secret_to_authenticate_initiator : ::String, "SecretToAuthenticateInitiator", required: true

    # **Required.**
    # The iSCSI initiator that connects to the target.
    member initiator_name : ::String, "InitiatorName", required: true

    # The secret key that the target must provide to participate in mutual
    # CHAP with the initiator (e.g. Windows client).
    #
    # Byte constraints: Minimum bytes of 12. Maximum bytes of 16.
    #
    # **Note:**
    #
    # The secret key must be between 12 and 16 bytes when encoded in UTF-8.
    member secret_to_authenticate_target : ::String, "SecretToAuthenticateTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_arn="
      @target_arn.inspect(io)
      io << ", secret_to_authenticate_initiator="
      io << "[REDACTED]"
      io << ", initiator_name="
      @initiator_name.inspect(io)
      io << ", secret_to_authenticate_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A JSON object containing the following fields:
  class UpdateChapCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the target. This is the same target
    # specified in the request.
    member target_arn : ::String, "TargetARN"

    # The iSCSI initiator that connects to the target. This is the same
    # initiator name specified in the request.
    member initiator_name : ::String, "InitiatorName"

    define_shape_methods
  end

  class UpdateFileSystemAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file system association that you
    # want to update.
    member file_system_association_arn : ::String, "FileSystemAssociationARN", required: true

    # The user name of the user credential that has permission to access the
    # root share D$ of the Amazon FSx file system. The user account must
    # belong to the Amazon FSx delegated admin user group.
    member user_name : ::String, "UserName"

    # The password of the user credential.
    member password : ::String, "Password"

    # The Amazon Resource Name (ARN) of the storage used for the audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_system_association_arn="
      @file_system_association_arn.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", audit_destination_arn="
      @audit_destination_arn.inspect(io)
      io << ", cache_attributes="
      @cache_attributes.inspect(io)
      io << ">"
    end
  end

  class UpdateFileSystemAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the updated file system association.
    member file_system_association_arn : ::String, "FileSystemAssociationARN"

    define_shape_methods
  end

  class UpdateGatewayInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    member gateway_name : ::String, "GatewayName"

    # A value that indicates the time zone of the gateway.
    member gateway_timezone : ::String, "GatewayTimezone"

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch log group that
    # you want to use to monitor and log events in the gateway.
    #
    # For more information, see [What is Amazon CloudWatch
    # Logs?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupARN"

    # Specifies the size of the gateway's metadata cache. This setting
    # impacts gateway performance and hardware recommendations. For more
    # information, see [Performance guidance for gateways with multiple file
    # shares](https://docs.aws.amazon.com/filegateway/latest/files3/performance-multiple-file-shares.html)
    # in the *Amazon S3 File Gateway User Guide*.
    member gateway_capacity : (AWS::StorageGateway::GatewayCapacity | ::String), "GatewayCapacity", converter: AWS::StorageGateway::Converters::GatewayCapacity

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # that was updated.
  class UpdateGatewayInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The name you configured for your gateway.
    member gateway_name : ::String, "GatewayName"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # to update.
  class UpdateGatewaySoftwareNowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # The available software version that you want to update the gateway to.
    member target_software_version : ::String, "TargetSoftwareVersion"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # that was updated.
  class UpdateGatewaySoftwareNowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    # The available software version that you want to update the gateway to.
    member target_software_version : ::String, "TargetSoftwareVersion"

    define_shape_methods
  end

  # A JSON object containing the following fields:
  #
  # - UpdateMaintenanceStartTimeInput$SoftwareUpdatePreferences
  # - UpdateMaintenanceStartTimeInput$DayOfMonth
  # - UpdateMaintenanceStartTimeInput$DayOfWeek
  # - UpdateMaintenanceStartTimeInput$HourOfDay
  # - UpdateMaintenanceStartTimeInput$MinuteOfHour
  class UpdateMaintenanceStartTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # The hour component of the maintenance start time represented as *hh*,
    # where *hh* is the hour (00 to 23). The hour of the day is in the time
    # zone of the gateway.
    member hour_of_day : ::Int32, "HourOfDay"

    # The minute component of the maintenance start time represented as
    # *mm*, where *mm* is the minute (00 to 59). The minute of the hour is
    # in the time zone of the gateway.
    member minute_of_hour : ::Int32, "MinuteOfHour"

    # The day of the week component of the maintenance start time week
    # represented as an ordinal number from 0 to 6, where 0 represents
    # Sunday and 6 represents Saturday.
    member day_of_week : ::Int32, "DayOfWeek"

    # The day of the month component of the maintenance start time
    # represented as an ordinal number from 1 to 28, where 1 represents the
    # first day of the month. It is not possible to set the maintenance
    # schedule to start on days 29 through 31.
    member day_of_month : ::Int32, "DayOfMonth"

    # A set of variables indicating the software update preferences for the
    # gateway.
    #
    # Includes `AutomaticUpdatePolicy` field with the following inputs:
    #
    # `ALL_VERSIONS` - Enables regular gateway maintenance updates.
    #
    # `EMERGENCY_VERSIONS_ONLY` - Disables regular gateway maintenance
    # updates. The gateway will still receive emergency version updates on
    # rare occasions if necessary to remedy highly critical security or
    # durability issues. You will be notified before an emergency version
    # update is applied. These updates are applied during your gateway's
    # scheduled maintenance window.
    member software_update_preferences : AWS::StorageGateway::SoftwareUpdatePreferences, "SoftwareUpdatePreferences"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the gateway
  # whose maintenance start time is updated.
  class UpdateMaintenanceStartTimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # UpdateNFSFileShareInput
  class UpdateNFSFileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the file share to be updated.
    member file_share_arn : ::String, "FileShareARN", required: true

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # Optional. The Amazon Resource Name (ARN) of a symmetric KMS key used
    # for Amazon S3 server-side encryption. Storage Gateway does not support
    # asymmetric KMS keys. This value must be set if `KMSEncrypted` is
    # `true`, or if `EncryptionType` is `SseKms` or `DsseKms`.
    member kms_key : ::String, "KMSKey"

    # The default values for the file share. Optional.
    member nfs_file_share_defaults : AWS::StorageGateway::NFSFileShareDefaults, "NFSFileShareDefaults"

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    # A value that sets the access control list (ACL) permission for objects
    # in the S3 bucket that a S3 File Gateway puts objects into. The default
    # value is `private`.
    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    # The list of clients that are allowed to access the S3 File Gateway.
    # The list must contain either valid IPv4/IPv6 addresses or valid CIDR
    # blocks.
    member client_list : ::Array(::String), "ClientList"

    # The user mapped to anonymous user.
    #
    # Valid values are the following:
    #
    # - `RootSquash`: Only root is mapped to anonymous user.
    # - `NoSquash`: No one is mapped to anonymous user.
    # - `AllSquash`: Everyone is mapped to anonymous user.
    member squash : ::String, "Squash"

    # A value that sets the write status of a file share. Set this value to
    # `true` to set the write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    #
    # A valid NFS file share name can only contain the following characters:
    # `a`-`z`, `A`-`Z`, `0`-`9`, `-`, `.`, and `_`.
    member file_share_name : ::String, "FileShareName"

    # Specifies refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    define_shape_methods
  end

  # UpdateNFSFileShareOutput
  class UpdateNFSFileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated file share.
    member file_share_arn : ::String, "FileShareARN"

    define_shape_methods
  end

  # UpdateSMBFileShareInput
  class UpdateSMBFileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the SMB file share that you want to
    # update.
    member file_share_arn : ::String, "FileShareARN", required: true

    # A value that specifies the type of server-side encryption that the
    # file share will use for the data that it stores in Amazon S3.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    member encryption_type : (AWS::StorageGateway::EncryptionType | ::String), "EncryptionType", converter: AWS::StorageGateway::Converters::EncryptionType

    # **Deprecated.** KMSEncrypted is deprecated, use EncryptionType
    # instead.
    #
    # Optional. Set to `true` to use Amazon S3 server-side encryption with
    # your own KMS key (SSE-KMS), or `false` to use a key managed by Amazon
    # S3 (SSE-S3). To use dual-layer encryption (DSSE-KMS), set the
    # `EncryptionType` parameter instead.
    #
    # **Note:**
    #
    # We recommend using `EncryptionType` instead of `KMSEncrypted` to set
    # the file share encryption method. You do not need to provide values
    # for both parameters.
    #
    # If values for both parameters exist in the same request, then the
    # specified encryption methods must not conflict. For example, if
    # `EncryptionType` is `SseS3`, then `KMSEncrypted` must be `false`. If
    # `EncryptionType` is `SseKms` or `DsseKms`, then `KMSEncrypted` must be
    # `true`.
    #
    # Valid Values: `true` | `false`
    member kms_encrypted : ::Bool, "KMSEncrypted"

    # Optional. The Amazon Resource Name (ARN) of a symmetric KMS key used
    # for Amazon S3 server-side encryption. Storage Gateway does not support
    # asymmetric KMS keys. This value must be set if `KMSEncrypted` is
    # `true`, or if `EncryptionType` is `SseKms` or `DsseKms`.
    member kms_key : ::String, "KMSKey"

    # The default storage class for objects put into an Amazon S3 bucket by
    # the S3 File Gateway. The default value is `S3_STANDARD`. Optional.
    #
    # Valid Values: `S3_STANDARD` | `S3_INTELLIGENT_TIERING` |
    # `S3_STANDARD_IA` | `S3_ONEZONE_IA`
    member default_storage_class : ::String, "DefaultStorageClass"

    # A value that sets the access control list (ACL) permission for objects
    # in the S3 bucket that a S3 File Gateway puts objects into. The default
    # value is `private`.
    member object_acl : (AWS::StorageGateway::ObjectACL | ::String), "ObjectACL", converter: AWS::StorageGateway::Converters::ObjectACL

    # A value that sets the write status of a file share. Set this value to
    # `true` to set write status to read-only, otherwise set to `false`.
    #
    # Valid Values: `true` | `false`
    member read_only : ::Bool, "ReadOnly"

    # A value that enables guessing of the MIME type for uploaded objects
    # based on file extensions. Set this value to `true` to enable MIME type
    # guessing, otherwise set to `false`. The default value is `true`.
    #
    # Valid Values: `true` | `false`
    member guess_mime_type_enabled : ::Bool, "GuessMIMETypeEnabled"

    # A value that sets who pays the cost of the request and the cost
    # associated with data download from the S3 bucket. If this value is set
    # to `true`, the requester pays the costs; otherwise, the S3 bucket
    # owner pays. However, the S3 bucket owner always pays the cost of
    # storing data.
    #
    # **Note:**
    #
    # `RequesterPays` is a configuration for the S3 bucket that backs the
    # file share, so make sure that the configuration on the file share is
    # the same as the S3 bucket configuration.
    #
    # Valid Values: `true` | `false`
    member requester_pays : ::Bool, "RequesterPays"

    # Set this value to `true` to enable access control list (ACL) on the
    # SMB file share. Set it to `false` to map file and directory
    # permissions to the POSIX permissions.
    #
    # For more information, see [Using Windows ACLs to limit SMB file share
    # access](https://docs.aws.amazon.com/filegateway/latest/files3/smb-acl.html)
    # in the *Amazon S3 File Gateway User Guide*.
    #
    # Valid Values: `true` | `false`
    member smbacl_enabled : ::Bool, "SMBACLEnabled"

    # The files and folders on this share will only be visible to users with
    # read access.
    member access_based_enumeration : ::Bool, "AccessBasedEnumeration"

    # A list of users or groups in the Active Directory that have
    # administrator rights to the file share. A group must be prefixed with
    # the @ character. Acceptable formats include: `DOMAIN\User1`, `user1`,
    # `@group1`, and `@DOMAIN\group1`. Can only be set if Authentication is
    # set to `ActiveDirectory`.
    member admin_user_list : ::Array(::String), "AdminUserList"

    # A list of users or groups in the Active Directory that are allowed to
    # access the file share. A group must be prefixed with the @ character.
    # Acceptable formats include: `DOMAIN\User1`, `user1`, `@group1`, and
    # `@DOMAIN\group1`. Can only be set if Authentication is set to
    # `ActiveDirectory`.
    member valid_user_list : ::Array(::String), "ValidUserList"

    # A list of users or groups in the Active Directory that are not allowed
    # to access the file share. A group must be prefixed with the @
    # character. Acceptable formats include: `DOMAIN\User1`, `user1`,
    # `@group1`, and `@DOMAIN\group1`. Can only be set if Authentication is
    # set to `ActiveDirectory`.
    member invalid_user_list : ::Array(::String), "InvalidUserList"

    # The Amazon Resource Name (ARN) of the storage used for audit logs.
    member audit_destination_arn : ::String, "AuditDestinationARN"

    # The case of an object name in an Amazon S3 bucket. For
    # `ClientSpecified`, the client determines the case sensitivity. For
    # `CaseSensitive`, the gateway determines the case sensitivity. The
    # default value is `ClientSpecified`.
    member case_sensitivity : (AWS::StorageGateway::CaseSensitivity | ::String), "CaseSensitivity", converter: AWS::StorageGateway::Converters::CaseSensitivity

    # The name of the file share. Optional.
    #
    # **Note:**
    #
    # `FileShareName` must be set if an S3 prefix name is set in
    # `LocationARN`, or if an access point or access point alias is used.
    #
    # A valid SMB file share name cannot contain the following characters:
    # `[`,`]`,`#`,`;`,``,`:`,`"`,`\`,`/`,`|`,`?`,`*`,`+`, or ASCII control
    # characters `1-31`.
    member file_share_name : ::String, "FileShareName"

    # Specifies refresh cache information for the file share.
    member cache_attributes : AWS::StorageGateway::CacheAttributes, "CacheAttributes"

    # The notification policy of the file share. `SettlingTimeInSeconds`
    # controls the number of seconds to wait after the last point in time a
    # client wrote to a file before generating an `ObjectUploaded`
    # notification. Because clients can make many small writes to files,
    # it's best to set this parameter for as long as possible to avoid
    # generating multiple notifications for the same file in a small time
    # period.
    #
    # **Note:**
    #
    # `SettlingTimeInSeconds` has no effect on the timing of the object
    # uploading to Amazon S3, only the timing of the notification.
    #
    # This setting is not meant to specify an exact time at which the
    # notification will be sent. In some cases, the gateway might require
    # more than the specified delay time to generate and send notifications.
    #
    # The following example sets `NotificationPolicy` on with
    # `SettlingTimeInSeconds` set to 60.
    #
    # `{\"Upload\": {\"SettlingTimeInSeconds\": 60}}`
    #
    # The following example sets `NotificationPolicy` off.
    #
    # `{}`
    member notification_policy : ::String, "NotificationPolicy"

    # Specifies whether opportunistic locking is enabled for the SMB file
    # share.
    #
    # **Note:**
    #
    # Enabling opportunistic locking on case-sensitive shares is not
    # recommended for workloads that involve access to files with the same
    # name in different case.
    #
    # Valid Values: `true` | `false`
    member oplocks_enabled : ::Bool, "OplocksEnabled"

    define_shape_methods
  end

  # UpdateSMBFileShareOutput
  class UpdateSMBFileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated SMB file share.
    member file_share_arn : ::String, "FileShareARN"

    define_shape_methods
  end

  class UpdateSMBFileShareVisibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The shares on this gateway appear when listing shares.
    member file_shares_visible : ::Bool, "FileSharesVisible", required: true

    define_shape_methods
  end

  class UpdateSMBFileShareVisibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class UpdateSMBLdapsSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway. Use the ListGateways
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # The transport that the gateway uses to communicate with your Active
    # Directory domain controllers. This parameter has no default, so
    # specify it in every call, including a call that only replaces the
    # bundle.
    #
    # Valid values:
    #
    # - `LDAP`: The gateway uses LDAP on TCP and UDP port 389.
    # - `LDAPS`: The gateway uses LDAP over TLS on TCP port 636 and
    #   validates the domain controller certificate against the CA
    #   certificates in the stored bundle and the domain controller's FQDN.
    #   A bundle must be included in the request or already stored on the
    #   gateway.
    member transport : (AWS::StorageGateway::LdapTransport | ::String), "Transport", converter: AWS::StorageGateway::Converters::LdapTransport, required: true

    # The CA certificates that the gateway trusts when it connects to your
    # domain controllers over LDAPS. If you omit this parameter, the gateway
    # keeps the bundle that it stores. Specify 1 to 10 X.509 certificates in
    # one string of up to 32,768 characters, each as its own PEM certificate
    # block starting on a new line. If the certificate bundle has more than
    # 10 certificates, the request fails with `LdapsCertificateInvalid`.
    #
    # If you specify this parameter, it replaces the stored bundle. If you
    # specify it with `LDAP`, the gateway validates and stores it for a
    # later switch to `LDAPS`. You can't delete a stored bundle. The gateway
    # ignores it while the transport is `LDAP`.
    #
    # Specify CA certificates, not a domain controller's own certificate,
    # unless the domain controller uses a self-signed certificate. Don't
    # include a private key.
    member ldaps_ca_certificate_bundle : ::String, "LdapsCaCertificateBundle"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", transport="
      @transport.inspect(io)
      io << ", ldaps_ca_certificate_bundle="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSMBLdapsSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the gateway that you updated.
    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class UpdateSMBLocalGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # A list of Active Directory users and groups that you want to grant
    # special permissions for SMB file shares on the gateway.
    member smb_local_groups : AWS::StorageGateway::SMBLocalGroups, "SMBLocalGroups", required: true

    define_shape_methods
  end

  class UpdateSMBLocalGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  class UpdateSMBSecurityStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member gateway_arn : ::String, "GatewayARN", required: true

    # **Required.**
    # Specifies the type of security strategy.
    #
    # `ClientSpecified`: If you choose this option, requests are established
    # based on what is negotiated by the client. This option is recommended
    # when you want to maximize compatibility across different clients in
    # your environment. Supported only for S3 File Gateway.
    #
    # `MandatorySigning`: If you choose this option, File Gateway only
    # allows connections from SMBv2 or SMBv3 clients that have signing
    # enabled. This option works with SMB clients on Microsoft Windows
    # Vista, Windows Server 2008 or newer.
    #
    # `MandatoryEncryption`: If you choose this option, File Gateway only
    # allows connections from SMBv3 clients that have encryption enabled.
    # This option is recommended for environments that handle sensitive
    # data. This option works with SMB clients on Microsoft Windows 8,
    # Windows Server 2012 or newer.
    #
    # `MandatoryEncryptionNoAes128`: If you choose this option, File Gateway
    # only allows connections from SMBv3 clients that use 256-bit AES
    # encryption algorithms. 128-bit algorithms are not allowed. This option
    # is recommended for environments that handle sensitive data. It works
    # with SMB clients on Microsoft Windows 8, Windows Server 2012, or
    # later.
    member smb_security_strategy : (AWS::StorageGateway::SMBSecurityStrategy | ::String), "SMBSecurityStrategy", converter: AWS::StorageGateway::Converters::SMBSecurityStrategy, required: true

    define_shape_methods
  end

  class UpdateSMBSecurityStrategyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member gateway_arn : ::String, "GatewayARN"

    define_shape_methods
  end

  # A JSON object containing one or more of the following fields:
  #
  # - UpdateSnapshotScheduleInput$Description
  # - UpdateSnapshotScheduleInput$RecurrenceInHours
  # - UpdateSnapshotScheduleInput$StartAt
  # - UpdateSnapshotScheduleInput$VolumeARN
  class UpdateSnapshotScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes.
    member volume_arn : ::String, "VolumeARN", required: true

    # **Required.**
    # The hour of the day at which the snapshot schedule begins represented
    # as *hh*, where *hh* is the hour (0 to 23). The hour of the day is in
    # the time zone of the gateway.
    member start_at : ::Int32, "StartAt", required: true

    # **Required.**
    # Frequency of snapshots. Specify the number of hours between snapshots.
    member recurrence_in_hours : ::Int32, "RecurrenceInHours", required: true

    # Optional description of the snapshot that overwrites the existing
    # description.
    member description : ::String, "Description"

    # A list of up to 50 tags that can be assigned to a snapshot. Each tag
    # is a key-value pair.
    #
    # **Note:**
    #
    # Valid characters for key and value are letters, spaces, and numbers
    # representable in UTF-8 format, and the following special characters: +
    # - = . _ : / @. The maximum length of a tag's key is 128 characters,
    # and the maximum length for a tag's value is 256.
    member tags : ::Array(AWS::StorageGateway::Tag), "Tags"

    define_shape_methods
  end

  # A JSON object containing the Amazon Resource Name (ARN) of the updated
  # storage volume.
  class UpdateSnapshotScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume. Use the ListVolumes
    # operation to return a list of gateway volumes.
    member volume_arn : ::String, "VolumeARN"

    define_shape_methods
  end

  class UpdateVTLDeviceTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the medium changer you want to
    # select.
    member vtl_device_arn : ::String, "VTLDeviceARN", required: true

    # **Required.**
    # The type of medium changer you want to select.
    #
    # Valid Values: `STK-L700` | `AWS-Gateway-VTL` | `IBM-03584L32-0402`
    member device_type : ::String, "DeviceType", required: true

    define_shape_methods
  end

  # UpdateVTLDeviceTypeOutput
  class UpdateVTLDeviceTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the medium changer you have
    # selected.
    member vtl_device_arn : ::String, "VTLDeviceARN"

    define_shape_methods
  end

  # Represents a device object associated with a tape gateway.
  class VTLDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique Amazon Resource Name (ARN) of the device (tape
    # drive or media changer).
    member vtl_device_arn : ::String, "VTLDeviceARN"

    # Specifies the type of device that the VTL device emulates.
    member vtl_device_type : ::String, "VTLDeviceType"

    # Specifies the vendor of the device that the VTL device object
    # emulates.
    member vtl_device_vendor : ::String, "VTLDeviceVendor"

    # Specifies the model number of device that the VTL device emulates.
    member vtl_device_product_identifier : ::String, "VTLDeviceProductIdentifier"

    # A list of iSCSI information about a VTL device.
    member devicei_scsi_attributes : AWS::StorageGateway::DeviceiSCSIAttributes, "DeviceiSCSIAttributes"

    define_shape_methods
  end

  # Describes a storage volume object.
  class VolumeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the storage volume. For example,
    # the following is a valid ARN:
    #
    # `arn:aws:storagegateway:us-east-2:111122223333:gateway/sgw-12A3456B/volume/vol-1122AABB`
    #
    # Valid Values: 50 to 500 lowercase letters, numbers, periods (.), and
    # hyphens (-).
    member volume_arn : ::String, "VolumeARN"

    # The unique identifier assigned to the volume. This ID becomes part of
    # the volume Amazon Resource Name (ARN), which you use as input for
    # other operations.
    #
    # Valid Values: 50 to 500 lowercase letters, numbers, periods (.), and
    # hyphens (-).
    member volume_id : ::String, "VolumeId"

    member gateway_arn : ::String, "GatewayARN"

    # The unique identifier assigned to your gateway during activation. This
    # ID becomes part of the gateway Amazon Resource Name (ARN), which you
    # use as input for other operations.
    #
    # Valid Values: 50 to 500 lowercase letters, numbers, periods (.), and
    # hyphens (-).
    member gateway_id : ::String, "GatewayId"

    # One of the VolumeType enumeration values describing the type of the
    # volume.
    member volume_type : ::String, "VolumeType"

    # The size of the volume in bytes.
    #
    # Valid Values: 50 to 500 lowercase letters, numbers, periods (.), and
    # hyphens (-).
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", default: 0_i64

    # One of the VolumeStatus values that indicates the state of the storage
    # volume.
    member volume_attachment_status : ::String, "VolumeAttachmentStatus"

    define_shape_methods
  end

  # Describes a storage volume recovery point object.
  class VolumeRecoveryPointInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume target.
    member volume_arn : ::String, "VolumeARN"

    # The size of the volume in bytes.
    member volume_size_in_bytes : ::Int64, "VolumeSizeInBytes", default: 0_i64

    # The size of the data stored on the volume in bytes.
    #
    # **Note:**
    #
    # This value is not available for volumes created prior to May 13, 2015,
    # until you store data on the volume.
    member volume_usage_in_bytes : ::Int64, "VolumeUsageInBytes", default: 0_i64

    # The time the recovery point was taken.
    member volume_recovery_point_time : ::String, "VolumeRecoveryPointTime"

    define_shape_methods
  end

  # Lists iSCSI information about a volume.
  class VolumeiSCSIAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the volume target.
    member target_arn : ::String, "TargetARN"

    # The network interface identifier.
    member network_interface_id : ::String, "NetworkInterfaceId"

    # The port used to communicate with iSCSI targets.
    member network_interface_port : ::Int32, "NetworkInterfacePort", default: 0

    # The logical disk number.
    member lun_number : ::Int32, "LunNumber"

    # Indicates whether mutual CHAP is enabled for the iSCSI target.
    member chap_enabled : ::Bool, "ChapEnabled", default: false

    define_shape_methods
  end
end
