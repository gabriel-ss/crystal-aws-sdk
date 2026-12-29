require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BackupGateway
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of why you have insufficient permissions.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation cannot proceed because you have insufficient permissions.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  class AssociateGatewayToServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway. Use the `ListGateways`
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the server that hosts your virtual
    # machines.
    member server_arn : ::String, "ServerArn", required: true

    define_shape_methods
  end

  class AssociateGatewayToServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of a gateway.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  # Describes a bandwidth rate limit interval for a gateway. A bandwidth
  # rate limit schedule consists of one or more bandwidth rate limit
  # intervals. A bandwidth rate limit interval defines a period of time on
  # one or more days of the week, during which bandwidth rate limits are
  # specified for uploading, downloading, or both.
  class BandwidthRateLimitInterval
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The hour of the day to start the bandwidth rate limit interval.
    member start_hour_of_day : ::Int32, "StartHourOfDay", required: true

    # **Required.**
    # The hour of the day to end the bandwidth rate limit interval.
    member end_hour_of_day : ::Int32, "EndHourOfDay", required: true

    # **Required.**
    # The minute of the hour to start the bandwidth rate limit interval. The
    # interval begins at the start of that minute. To begin an interval
    # exactly at the start of the hour, use the value `0`.
    member start_minute_of_hour : ::Int32, "StartMinuteOfHour", required: true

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
    member average_upload_rate_limit_in_bits_per_sec : ::Int64, "AverageUploadRateLimitInBitsPerSec"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of why the operation is not supported.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation cannot proceed because it is not supported.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The activation key of the created gateway.
    member activation_key : ::String, "ActivationKey", required: true

    # **Required.**
    # The display name of the created gateway.
    member gateway_display_name : ::String, "GatewayDisplayName", required: true

    # **Required.**
    # The type of created gateway.
    member gateway_type : (AWS::BackupGateway::GatewayType | ::String), "GatewayType", converter: AWS::BackupGateway::Converters::GatewayType, required: true

    # A list of up to 50 tags to assign to the gateway. Each tag is a
    # key-value pair.
    member tags : ::Array(AWS::BackupGateway::Tag), "Tags"

    define_shape_methods
  end

  class CreateGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway you create.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  class DeleteGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to delete.
    member gateway_arn : ::String, "GatewayArn", required: true

    define_shape_methods
  end

  class DeleteGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway you deleted.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  class DeleteHypervisorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor to delete.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    define_shape_methods
  end

  class DeleteHypervisorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor you deleted.
    member hypervisor_arn : ::String, "HypervisorArn"

    define_shape_methods
  end

  class DisassociateGatewayFromServerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to disassociate.
    member gateway_arn : ::String, "GatewayArn", required: true

    define_shape_methods
  end

  class DisassociateGatewayFromServerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway you disassociated.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  # A gateway is an Backup Gateway appliance that runs on the customer's
  # network to provide seamless connectivity to backup storage in the Amazon
  # Web Services Cloud.
  class Gateway
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway. Use the `ListGateways`
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn"

    # The display name of the gateway.
    member gateway_display_name : ::String, "GatewayDisplayName"

    # The type of the gateway.
    member gateway_type : (AWS::BackupGateway::GatewayType | ::String), "GatewayType", converter: AWS::BackupGateway::Converters::GatewayType

    # The hypervisor ID of the gateway.
    member hypervisor_id : ::String, "HypervisorId"

    # The last time Backup gateway communicated with the gateway, in Unix
    # format and UTC time.
    member last_seen_time : ::Time, "LastSeenTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of gateway.
  class GatewayDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway. Use the `ListGateways`
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn"

    # The display name of the gateway.
    member gateway_display_name : ::String, "GatewayDisplayName"

    # The type of the gateway type.
    member gateway_type : (AWS::BackupGateway::GatewayType | ::String), "GatewayType", converter: AWS::BackupGateway::Converters::GatewayType

    # The hypervisor ID of the gateway.
    member hypervisor_id : ::String, "HypervisorId"

    # Details showing the last time Backup gateway communicated with the
    # cloud, in Unix format and UTC time.
    member last_seen_time : ::Time, "LastSeenTime", converter: AWS::JSON::EpochSecondsConverter

    # Returns your gateway's weekly maintenance start time including the day
    # and time of the week. Note that values are in terms of the gateway's
    # time zone. Can be weekly or monthly.
    member maintenance_start_time : AWS::BackupGateway::MaintenanceStartTime, "MaintenanceStartTime"

    # Details showing the next update availability time of the gateway.
    member next_update_availability_time : ::Time, "NextUpdateAvailabilityTime", converter: AWS::JSON::EpochSecondsConverter

    # The DNS name for the virtual private cloud (VPC) endpoint the gateway
    # uses to connect to the cloud for backup gateway.
    member vpc_endpoint : ::String, "VpcEndpoint"

    # Date after which this gateway will not receive software updates for
    # new features and bug fixes.
    member deprecation_date : ::Time, "DeprecationDate", converter: AWS::JSON::EpochSecondsConverter

    # The version number of the software running on the gateway appliance.
    member software_version : ::String, "SoftwareVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupGateway::GatewayType, GatewayType,
    {BackupVm, "BACKUP_VM", ""},
  )

  class GetBandwidthRateLimitScheduleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway. Use the
    # [`ListGateways`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BGW_ListGateways.html)
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn", required: true

    define_shape_methods
  end

  class GetBandwidthRateLimitScheduleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway. Use the
    # [`ListGateways`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BGW_ListGateways.html)
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn"

    # An array containing bandwidth rate limit schedule intervals for a
    # gateway. When no bandwidth rate limit intervals have been scheduled,
    # the array is empty.
    member bandwidth_rate_limit_intervals : ::Array(AWS::BackupGateway::BandwidthRateLimitInterval), "BandwidthRateLimitIntervals"

    define_shape_methods
  end

  class GetGatewayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway.
    member gateway_arn : ::String, "GatewayArn", required: true

    define_shape_methods
  end

  class GetGatewayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # By providing the ARN (Amazon Resource Name), this API returns the
    # gateway.
    member gateway : AWS::BackupGateway::GatewayDetails, "Gateway"

    define_shape_methods
  end

  class GetHypervisorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    define_shape_methods
  end

  class GetHypervisorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details about the requested hypervisor.
    member hypervisor : AWS::BackupGateway::HypervisorDetails, "Hypervisor"

    define_shape_methods
  end

  class GetHypervisorPropertyMappingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    define_shape_methods
  end

  class GetHypervisorPropertyMappingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn"

    # This is a display of the mappings of VMware tags to the Amazon Web
    # Services tags.
    member vmware_to_aws_tag_mappings : ::Array(AWS::BackupGateway::VmwareToAwsTagMapping), "VmwareToAwsTagMappings"

    # The Amazon Resource Name (ARN) of the IAM role.
    member iam_role_arn : ::String, "IamRoleArn"

    define_shape_methods
  end

  class GetVirtualMachineRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the virtual machine.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetVirtualMachineResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # This object contains the basic attributes of `VirtualMachine`
    # contained by the output of `GetVirtualMachine`
    member virtual_machine : AWS::BackupGateway::VirtualMachineDetails, "VirtualMachine"

    define_shape_methods
  end

  # Represents the hypervisor's permissions to which the gateway will
  # connect.
  #
  # A hypervisor is hardware, software, or firmware that creates and manages
  # virtual machines, and allocates resources to them.
  class Hypervisor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The server host of the hypervisor. This can be either an IP address or
    # a fully-qualified domain name (FQDN).
    member host : ::String, "Host"

    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn"

    # The Amazon Resource Name (ARN) of the Key Management Service used to
    # encrypt the hypervisor.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The name of the hypervisor.
    member name : ::String, "Name"

    # The state of the hypervisor.
    member state : (AWS::BackupGateway::HypervisorState | ::String), "State", converter: AWS::BackupGateway::Converters::HypervisorState

    define_shape_methods
  end

  # These are the details of the specified hypervisor. A hypervisor is
  # hardware, software, or firmware that creates and manages virtual
  # machines, and allocates resources to them.
  class HypervisorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The server host of the hypervisor. This can be either an IP address or
    # a fully-qualified domain name (FQDN).
    member host : ::String, "Host"

    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn"

    # The Amazon Resource Name (ARN) of the KMS used to encrypt the
    # hypervisor.
    member kms_key_arn : ::String, "KmsKeyArn"

    # This is the name of the specified hypervisor.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the group of gateways within the
    # requested log.
    member log_group_arn : ::String, "LogGroupArn"

    # This is the current state of the specified hypervisor.
    #
    # The possible states are `PENDING`, `ONLINE`, `OFFLINE`, or `ERROR`.
    member state : (AWS::BackupGateway::HypervisorState | ::String), "State", converter: AWS::BackupGateway::Converters::HypervisorState

    # This is the time when the most recent successful sync of metadata
    # occurred.
    member last_successful_metadata_sync_time : ::Time, "LastSuccessfulMetadataSyncTime", converter: AWS::JSON::EpochSecondsConverter

    # This is the most recent status for the indicated metadata sync.
    member latest_metadata_sync_status_message : ::String, "LatestMetadataSyncStatusMessage"

    # This is the most recent status for the indicated metadata sync.
    member latest_metadata_sync_status : (AWS::BackupGateway::SyncMetadataStatus | ::String), "LatestMetadataSyncStatus", converter: AWS::BackupGateway::Converters::SyncMetadataStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupGateway::HypervisorState, HypervisorState,
    {Pending, "PENDING", ""},
    {Online, "ONLINE", ""},
    {Offline, "OFFLINE", ""},
    {Error, "ERROR", ""},
  )

  class ImportHypervisorConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the hypervisor.
    member name : ::String, "Name", required: true

    # **Required.**
    # The server host of the hypervisor. This can be either an IP address or
    # a fully-qualified domain name (FQDN).
    member host : ::String, "Host", required: true

    # The username for the hypervisor.
    member username : ::String, "Username"

    # The password for the hypervisor.
    member password : ::String, "Password"

    # The Key Management Service for the hypervisor.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The tags of the hypervisor configuration to import.
    member tags : ::Array(AWS::BackupGateway::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", host="
      @host.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class ImportHypervisorConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor you disassociated.
    member hypervisor_arn : ::String, "HypervisorArn"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description of which internal error occured.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation did not succeed because an internal error occurred. Try
  # again later.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListGatewaysRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of gateways to list.
    member max_results : ::Int32, "MaxResults"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGatewaysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of your gateways.
    member gateways : ::Array(AWS::BackupGateway::Gateway), "Gateways"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `maxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHypervisorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of hypervisors to list.
    member max_results : ::Int32, "MaxResults"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `maxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHypervisorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of your `Hypervisor` objects, ordered by their Amazon Resource
    # Names (ARNs).
    member hypervisors : ::Array(AWS::BackupGateway::Hypervisor), "Hypervisors"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `maxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource's tags to list.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the resource's tags that you listed.
    member resource_arn : ::String, "ResourceArn"

    # A list of the resource's tags.
    member tags : ::Array(AWS::BackupGateway::Tag), "Tags"

    define_shape_methods
  end

  class ListVirtualMachinesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor connected to your
    # virtual machine.
    member hypervisor_arn : ::String, "HypervisorArn"

    # The maximum number of virtual machines to list.
    member max_results : ::Int32, "MaxResults"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `maxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVirtualMachinesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of your `VirtualMachine` objects, ordered by their Amazon
    # Resource Names (ARNs).
    member virtual_machines : ::Array(AWS::BackupGateway::VirtualMachine), "VirtualMachines"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `maxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # This is your gateway's weekly maintenance start time including the day
  # and time of the week. Note that values are in terms of the gateway's
  # time zone. Can be weekly or monthly.
  class MaintenanceStartTime
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The hour component of the maintenance start time represented as *hh*,
    # where *hh* is the hour (0 to 23). The hour of the day is in the time
    # zone of the gateway.
    member hour_of_day : ::Int32, "HourOfDay", required: true

    # **Required.**
    # The minute component of the maintenance start time represented as
    # *mm*, where *mm* is the minute (0 to 59). The minute of the hour is in
    # the time zone of the gateway.
    member minute_of_hour : ::Int32, "MinuteOfHour", required: true

    # The day of the month component of the maintenance start time
    # represented as an ordinal number from 1 to 28, where 1 represents the
    # first day of the month and 28 represents the last day of the month.
    member day_of_month : ::Int32, "DayOfMonth"

    # An ordinal number between 0 and 6 that represents the day of the week,
    # where 0 represents Sunday and 6 represents Saturday. The day of week
    # is in the time zone of the gateway.
    member day_of_week : ::Int32, "DayOfWeek"

    define_shape_methods
  end

  class PutBandwidthRateLimitScheduleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway. Use the
    # [`ListGateways`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BGW_ListGateways.html)
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn", required: true

    # **Required.**
    # An array containing bandwidth rate limit schedule intervals for a
    # gateway. When no bandwidth rate limit intervals have been scheduled,
    # the array is empty.
    member bandwidth_rate_limit_intervals : ::Array(AWS::BackupGateway::BandwidthRateLimitInterval), "BandwidthRateLimitIntervals", required: true

    define_shape_methods
  end

  class PutBandwidthRateLimitScheduleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway. Use the
    # [`ListGateways`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BGW_ListGateways.html)
    # operation to return a list of gateways for your account and Amazon Web
    # Services Region.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  class PutHypervisorPropertyMappingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    # **Required.**
    # This action requests the mappings of VMware tags to the Amazon Web
    # Services tags.
    member vmware_to_aws_tag_mappings : ::Array(AWS::BackupGateway::VmwareToAwsTagMapping), "VmwareToAwsTagMappings", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    define_shape_methods
  end

  class PutHypervisorPropertyMappingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn"

    define_shape_methods
  end

  class PutMaintenanceStartTimeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) for the gateway, used to specify its
    # maintenance start time.
    member gateway_arn : ::String, "GatewayArn", required: true

    # **Required.**
    # The hour of the day to start maintenance on a gateway.
    member hour_of_day : ::Int32, "HourOfDay", required: true

    # **Required.**
    # The minute of the hour to start maintenance on a gateway.
    member minute_of_hour : ::Int32, "MinuteOfHour", required: true

    # The day of the week to start maintenance on a gateway.
    member day_of_week : ::Int32, "DayOfWeek"

    # The day of the month start maintenance on a gateway.
    #
    # Valid values range from `Sunday` to `Saturday`.
    member day_of_month : ::Int32, "DayOfMonth"

    define_shape_methods
  end

  class PutMaintenanceStartTimeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of a gateway for which you set the
    # maintenance start time.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description of which resource wasn't found.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource that is required for the action wasn't found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  class StartVirtualMachinesMetadataSyncRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    define_shape_methods
  end

  class StartVirtualMachinesMetadataSyncResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor.
    member hypervisor_arn : ::String, "HypervisorArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupGateway::SyncMetadataStatus, SyncMetadataStatus,
    {Created, "CREATED", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {PartiallyFailed, "PARTIALLY_FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # A key-value pair you can use to manage, filter, and search for your
  # resources. Allowed characters include UTF-8 letters, numbers, and the
  # following characters: + - = . _ : /. Spaces are not allowed in tag
  # values.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key part of a tag's key-value pair. The key can't start with
    # `aws:`.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value part of a tag's key-value pair.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags to assign to the resource.
    member tags : ::Array(AWS::BackupGateway::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the resource you tagged.
    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  class TestHypervisorConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to the hypervisor to
    # test.
    member gateway_arn : ::String, "GatewayArn", required: true

    # **Required.**
    # The server host of the hypervisor. This can be either an IP address or
    # a fully-qualified domain name (FQDN).
    member host : ::String, "Host", required: true

    # The username for the hypervisor.
    member username : ::String, "Username"

    # The password for the hypervisor.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", host="
      @host.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TestHypervisorConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Error: TPS has been limited to protect against intentional or
    # unintentional high request volumes.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # TPS has been limited to protect against intentional or unintentional
  # high request volumes.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to remove
    # tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of tag keys specifying which tags to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the resource from which you removed
    # tags.
    member resource_arn : ::String, "ResourceARN"

    define_shape_methods
  end

  class UpdateGatewayInformationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to update.
    member gateway_arn : ::String, "GatewayArn", required: true

    # The updated display name of the gateway.
    member gateway_display_name : ::String, "GatewayDisplayName"

    define_shape_methods
  end

  class UpdateGatewayInformationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway you updated.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  class UpdateGatewaySoftwareNowRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to be updated.
    member gateway_arn : ::String, "GatewayArn", required: true

    define_shape_methods
  end

  class UpdateGatewaySoftwareNowResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the gateway you updated.
    member gateway_arn : ::String, "GatewayArn"

    define_shape_methods
  end

  class UpdateHypervisorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the hypervisor to update.
    member hypervisor_arn : ::String, "HypervisorArn", required: true

    # The updated host of the hypervisor. This can be either an IP address
    # or a fully-qualified domain name (FQDN).
    member host : ::String, "Host"

    # The updated username for the hypervisor.
    member username : ::String, "Username"

    # The updated password for the hypervisor.
    member password : ::String, "Password"

    # The updated name for the hypervisor
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the group of gateways within the
    # requested log.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hypervisor_arn="
      @hypervisor_arn.inspect(io)
      io << ", host="
      @host.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", log_group_arn="
      @log_group_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateHypervisorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the hypervisor you updated.
    member hypervisor_arn : ::String, "HypervisorArn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description of what caused the validation error.
    member error_code : ::String, "ErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation did not succeed because a validation error occurred.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # A virtual machine that is on a hypervisor.
  class VirtualMachine
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The host name of the virtual machine.
    member host_name : ::String, "HostName"

    # The ID of the virtual machine's hypervisor.
    member hypervisor_id : ::String, "HypervisorId"

    # The name of the virtual machine.
    member name : ::String, "Name"

    # The path of the virtual machine.
    member path : ::String, "Path"

    # The Amazon Resource Name (ARN) of the virtual machine. For example,
    # `arn:aws:backup-gateway:us-west-1:0000000000000:vm/vm-0000ABCDEFGIJKL`.
    member resource_arn : ::String, "ResourceArn"

    # The most recent date a virtual machine was backed up, in Unix format
    # and UTC time.
    member last_backup_date : ::Time, "LastBackupDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Your `VirtualMachine` objects, ordered by their Amazon Resource Names
  # (ARNs).
  class VirtualMachineDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The host name of the virtual machine.
    member host_name : ::String, "HostName"

    # The ID of the virtual machine's hypervisor.
    member hypervisor_id : ::String, "HypervisorId"

    # The name of the virtual machine.
    member name : ::String, "Name"

    # The path of the virtual machine.
    member path : ::String, "Path"

    # The Amazon Resource Name (ARN) of the virtual machine. For example,
    # `arn:aws:backup-gateway:us-west-1:0000000000000:vm/vm-0000ABCDEFGIJKL`.
    member resource_arn : ::String, "ResourceArn"

    # The most recent date a virtual machine was backed up, in Unix format
    # and UTC time.
    member last_backup_date : ::Time, "LastBackupDate", converter: AWS::JSON::EpochSecondsConverter

    # These are the details of the VMware tags associated with the specified
    # virtual machine.
    member vmware_tags : ::Array(AWS::BackupGateway::VmwareTag), "VmwareTags"

    define_shape_methods
  end

  # A VMware tag is a tag attached to a specific virtual machine. A
  # [tag](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BGW_Tag.html)
  # is a key-value pair you can use to manage, filter, and search for your
  # resources.
  #
  # The content of VMware tags can be matched to Amazon Web Services tags.
  class VmwareTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The is the category of VMware.
    member vmware_category : ::String, "VmwareCategory"

    # This is the user-defined name of a VMware tag.
    member vmware_tag_name : ::String, "VmwareTagName"

    # This is a user-defined description of a VMware tag.
    member vmware_tag_description : ::String, "VmwareTagDescription"

    define_shape_methods
  end

  # This displays the mapping of VMware tags to the corresponding Amazon Web
  # Services tags.
  class VmwareToAwsTagMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The is the category of VMware.
    member vmware_category : ::String, "VmwareCategory", required: true

    # **Required.**
    # This is the user-defined name of a VMware tag.
    member vmware_tag_name : ::String, "VmwareTagName", required: true

    # **Required.**
    # The key part of the Amazon Web Services tag's key-value pair.
    member aws_tag_key : ::String, "AwsTagKey", required: true

    # **Required.**
    # The value part of the Amazon Web Services tag's key-value pair.
    member aws_tag_value : ::String, "AwsTagValue", required: true

    define_shape_methods
  end
end
