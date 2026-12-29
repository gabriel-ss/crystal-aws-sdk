require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkspacesInstances
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Detailed explanation of the access denial.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates insufficient permissions to perform the requested action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::AmdSevSnpEnum, AmdSevSnpEnum,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Specifies volume attachment parameters.
  class AssociateVolumeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # WorkSpace Instance to attach volume to.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    # **Required.**
    # Volume to be attached.
    member volume_id : ::String, "VolumeId", required: true

    # **Required.**
    # Device path for volume attachment.
    member device : ::String, "Device", required: true

    define_shape_methods
  end

  # Confirms volume attachment.
  class AssociateVolumeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::AutoRecoveryEnum, AutoRecoveryEnum,
    {Disabled, "disabled", ""},
    {Default, "default", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::BandwidthWeightingEnum, BandwidthWeightingEnum,
    {Default, "default", ""},
    {Vpc1, "vpc-1", ""},
    {Ebs1, "ebs-1", ""},
  )

  # Defines billing configuration settings for WorkSpace Instances,
  # containing the billing mode selection.
  class BillingConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the billing mode for WorkSpace Instances. MONTHLY provides
    # fixed monthly rates for predictable budgeting, while HOURLY enables
    # pay-per-second billing for actual usage.
    member billing_mode : (AWS::WorkspacesInstances::BillingMode | ::String), "BillingMode", converter: AWS::WorkspacesInstances::Converters::BillingMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::BillingMode, BillingMode,
    {Monthly, "MONTHLY", ""},
    {Hourly, "HOURLY", ""},
  )

  # Defines device mapping for WorkSpace Instance storage.
  class BlockDeviceMappingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of the device for storage mapping.
    member device_name : ::String, "DeviceName"

    # EBS volume configuration for the device.
    member ebs : AWS::WorkspacesInstances::EbsBlockDevice, "Ebs"

    # Indicates device should not be mapped.
    member no_device : ::String, "NoDevice"

    # Virtual device name for ephemeral storage.
    member virtual_name : ::String, "VirtualName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_name="
      @device_name.inspect(io)
      io << ", ebs="
      io << "[REDACTED]"
      io << ", no_device="
      @no_device.inspect(io)
      io << ", virtual_name="
      @virtual_name.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::CapacityReservationPreferenceEnum, CapacityReservationPreferenceEnum,
    {CapacityReservationsOnly, "capacity-reservations-only", ""},
    {Open, "open", ""},
    {None, "none", ""},
  )

  # Specifies capacity reservation preferences.
  class CapacityReservationSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Preference for using capacity reservation.
    member capacity_reservation_preference : (AWS::WorkspacesInstances::CapacityReservationPreferenceEnum | ::String), "CapacityReservationPreference", converter: AWS::WorkspacesInstances::Converters::CapacityReservationPreferenceEnum

    # Specific capacity reservation target.
    member capacity_reservation_target : AWS::WorkspacesInstances::CapacityReservationTarget, "CapacityReservationTarget"

    define_shape_methods
  end

  # Identifies a specific capacity reservation.
  class CapacityReservationTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the capacity reservation.
    member capacity_reservation_id : ::String, "CapacityReservationId"

    # ARN of the capacity reservation resource group.
    member capacity_reservation_resource_group_arn : ::String, "CapacityReservationResourceGroupArn"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the conflict encountered.
    member message : ::String, "Message"

    # **Required.**
    # Identifier of the conflicting resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Type of the conflicting resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Signals a conflict with the current state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Defines connection tracking parameters for network interfaces.
  class ConnectionTrackingSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Timeout for established TCP connections.
    member tcp_established_timeout : ::Int32, "TcpEstablishedTimeout"

    # Timeout for UDP stream connections.
    member udp_stream_timeout : ::Int32, "UdpStreamTimeout"

    # General timeout for UDP connections.
    member udp_timeout : ::Int32, "UdpTimeout"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::CpuCreditsEnum, CpuCreditsEnum,
    {Standard, "standard", ""},
    {Unlimited, "unlimited", ""},
  )

  # Configures CPU-specific settings for WorkSpace Instance.
  class CpuOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # AMD Secure Encrypted Virtualization configuration.
    member amd_sev_snp : (AWS::WorkspacesInstances::AmdSevSnpEnum | ::String), "AmdSevSnp", converter: AWS::WorkspacesInstances::Converters::AmdSevSnpEnum

    # Number of CPU cores to allocate.
    member core_count : ::Int32, "CoreCount"

    # Number of threads per CPU core.
    member threads_per_core : ::Int32, "ThreadsPerCore"

    # Specifies whether to enable or disable nested virtualization.
    member nested_virtualization : (AWS::WorkspacesInstances::NestedVirtualizationEnum | ::String), "NestedVirtualization", converter: AWS::WorkspacesInstances::Converters::NestedVirtualizationEnum

    define_shape_methods
  end

  # Specifies volume creation parameters.
  class CreateVolumeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Availability zone for the volume.
    member availability_zone : ::String, "AvailabilityZone", required: true

    # Unique token to prevent duplicate volume creation.
    member client_token : ::String, "ClientToken"

    # Indicates if the volume should be encrypted.
    member encrypted : ::Bool, "Encrypted"

    # Input/output operations per second for the volume.
    member iops : ::Int32, "Iops"

    # KMS key for volume encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Volume size in gigabytes.
    member size_in_gb : ::Int32, "SizeInGB"

    # Source snapshot for volume creation.
    member snapshot_id : ::String, "SnapshotId"

    # Metadata tags for the volume.
    member tag_specifications : ::Array(AWS::WorkspacesInstances::TagSpecification), "TagSpecifications"

    # Volume throughput performance.
    member throughput : ::Int32, "Throughput"

    # Type of EBS volume.
    member volume_type : (AWS::WorkspacesInstances::VolumeTypeEnum | ::String), "VolumeType", converter: AWS::WorkspacesInstances::Converters::VolumeTypeEnum

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " availability_zone="
      @availability_zone.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", iops="
      @iops.inspect(io)
      io << ", kms_key_id="
      io << "[REDACTED]"
      io << ", size_in_gb="
      @size_in_gb.inspect(io)
      io << ", snapshot_id="
      @snapshot_id.inspect(io)
      io << ", tag_specifications="
      @tag_specifications.inspect(io)
      io << ", throughput="
      @throughput.inspect(io)
      io << ", volume_type="
      @volume_type.inspect(io)
      io << ">"
    end
  end

  # Returns the created volume identifier.
  class CreateVolumeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the new volume.
    member volume_id : ::String, "VolumeId"

    define_shape_methods
  end

  # Defines the configuration parameters for creating a new WorkSpaces
  # Instance.
  class CreateWorkspaceInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique token to ensure idempotent instance creation, preventing
    # duplicate workspace launches.
    member client_token : ::String, "ClientToken"

    # Optional metadata tags for categorizing and managing WorkSpaces
    # Instances.
    member tags : ::Array(AWS::WorkspacesInstances::Tag), "Tags"

    # **Required.**
    # Comprehensive configuration settings for the WorkSpaces Instance,
    # including network, compute, and storage parameters.
    member managed_instance : AWS::WorkspacesInstances::ManagedInstanceRequest, "ManagedInstance", required: true

    # Optional billing configuration for the WorkSpace Instance. Allows
    # customers to specify their preferred billing mode when creating a new
    # instance. Defaults to hourly billing if not specified.
    member billing_configuration : AWS::WorkspacesInstances::BillingConfiguration, "BillingConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", managed_instance="
      io << "[REDACTED]"
      io << ", billing_configuration="
      @billing_configuration.inspect(io)
      io << ">"
    end
  end

  # Returns the unique identifier for the newly created WorkSpaces Instance.
  class CreateWorkspaceInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier assigned to the newly created WorkSpaces Instance.
    member workspace_instance_id : ::String, "WorkspaceInstanceId"

    define_shape_methods
  end

  # Defines CPU credit configuration for burstable instances.
  class CreditSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # CPU credit specification mode.
    member cpu_credits : (AWS::WorkspacesInstances::CpuCreditsEnum | ::String), "CpuCredits", converter: AWS::WorkspacesInstances::Converters::CpuCreditsEnum

    define_shape_methods
  end

  # Specifies the volume to delete.
  class DeleteVolumeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the volume to delete.
    member volume_id : ::String, "VolumeId", required: true

    define_shape_methods
  end

  # Confirms volume deletion.
  class DeleteVolumeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The WorkSpace to delete
  class DeleteWorkspaceInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the WorkSpaces Instance targeted for deletion.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    define_shape_methods
  end

  # Confirms the successful deletion of the specified WorkSpace Instance.
  class DeleteWorkspaceInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::DisassociateModeEnum, DisassociateModeEnum,
    {Force, "FORCE", ""},
    {NoForce, "NO_FORCE", ""},
  )

  # Specifies volume detachment parameters.
  class DisassociateVolumeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # WorkSpace Instance to detach volume from.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    # **Required.**
    # Volume to be detached.
    member volume_id : ::String, "VolumeId", required: true

    # Device path of volume to detach.
    member device : ::String, "Device"

    # Mode for volume detachment.
    member disassociate_mode : (AWS::WorkspacesInstances::DisassociateModeEnum | ::String), "DisassociateMode", converter: AWS::WorkspacesInstances::Converters::DisassociateModeEnum

    define_shape_methods
  end

  # Confirms volume detachment.
  class DisassociateVolumeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Captures detailed error information for EC2 instance operations.
  class EC2InstanceError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique error code identifying the specific EC2 instance error.
    member ec2_error_code : ::String, "EC2ErrorCode"

    # Type of exception encountered during EC2 instance operation.
    member ec2_exception_type : ::String, "EC2ExceptionType"

    # Detailed description of the EC2 instance error.
    member ec2_error_message : ::String, "EC2ErrorMessage"

    define_shape_methods
  end

  # Represents an EC2 instance managed by WorkSpaces.
  class EC2ManagedInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier of the managed EC2 instance.
    member instance_id : ::String, "InstanceId"

    define_shape_methods
  end

  # Defines configuration for an Elastic Block Store volume.
  class EbsBlockDevice
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of EBS volume (e.g., gp2, io1).
    member volume_type : (AWS::WorkspacesInstances::VolumeTypeEnum | ::String), "VolumeType", converter: AWS::WorkspacesInstances::Converters::VolumeTypeEnum

    # Indicates if the volume is encrypted.
    member encrypted : ::Bool, "Encrypted"

    # KMS key used for volume encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Input/output operations per second for the volume.
    member iops : ::Int32, "Iops"

    # Volume data transfer rate.
    member throughput : ::Int32, "Throughput"

    # Size of the EBS volume in gigabytes.
    member volume_size : ::Int32, "VolumeSize"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume_type="
      @volume_type.inspect(io)
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", kms_key_id="
      io << "[REDACTED]"
      io << ", iops="
      @iops.inspect(io)
      io << ", throughput="
      @throughput.inspect(io)
      io << ", volume_size="
      @volume_size.inspect(io)
      io << ">"
    end
  end

  # Defines Elastic Network Adapter (ENA) Scalable Reliable Datagram (SRD)
  # configuration.
  class EnaSrdSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables ENA SRD for network performance.
    member ena_srd_enabled : ::Bool, "EnaSrdEnabled"

    # Configures UDP-specific ENA SRD settings.
    member ena_srd_udp_specification : AWS::WorkspacesInstances::EnaSrdUdpSpecificationRequest, "EnaSrdUdpSpecification"

    define_shape_methods
  end

  # Specifies UDP configuration for ENA SRD.
  class EnaSrdUdpSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables ENA SRD for UDP traffic.
    member ena_srd_udp_enabled : ::Bool, "EnaSrdUdpEnabled"

    define_shape_methods
  end

  # Configures AWS Nitro Enclave options for the WorkSpace Instance.
  class EnclaveOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables AWS Nitro Enclaves for enhanced security.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Identifies the WorkSpaces Instance to retrieve detailed information for.
  class GetWorkspaceInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the WorkSpace Instance to retrieve.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    define_shape_methods
  end

  # Provides comprehensive details about the requested WorkSpaces Instance.
  class GetWorkspaceInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Captures any errors specific to the WorkSpace Instance lifecycle.
    member workspace_instance_errors : ::Array(AWS::WorkspacesInstances::WorkspaceInstanceError), "WorkspaceInstanceErrors"

    # Includes any underlying EC2 instance errors encountered.
    member ec2_instance_errors : ::Array(AWS::WorkspacesInstances::EC2InstanceError), "EC2InstanceErrors"

    # Current provisioning state of the WorkSpaces Instance.
    member provision_state : (AWS::WorkspacesInstances::ProvisionStateEnum | ::String), "ProvisionState", converter: AWS::WorkspacesInstances::Converters::ProvisionStateEnum

    # Unique identifier of the retrieved WorkSpaces Instance.
    member workspace_instance_id : ::String, "WorkspaceInstanceId"

    # Details of the associated EC2 managed instance.
    member ec2_managed_instance : AWS::WorkspacesInstances::EC2ManagedInstance, "EC2ManagedInstance"

    # Returns the current billing configuration for the WorkSpace Instance,
    # indicating the active billing mode.
    member billing_configuration : AWS::WorkspacesInstances::BillingConfiguration, "BillingConfiguration"

    define_shape_methods
  end

  # Defines hibernation configuration for the WorkSpace Instance.
  class HibernationOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables instance hibernation capability.
    member configured : ::Bool, "Configured"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::HostnameTypeEnum, HostnameTypeEnum,
    {IpName, "ip-name", ""},
    {ResourceName, "resource-name", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::HttpEndpointEnum, HttpEndpointEnum,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::HttpProtocolIpv6Enum, HttpProtocolIpv6Enum,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::HttpTokensEnum, HttpTokensEnum,
    {Optional, "optional", ""},
    {Required, "required", ""},
  )

  # Defines IAM instance profile configuration for WorkSpace Instance.
  class IamInstanceProfileSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) of the IAM instance profile.
    member arn : ::String, "Arn"

    # Name of the IAM instance profile.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Defines filtering criteria for WorkSpace Instance type searches.
  # Combines multiple filter conditions including billing mode, platform
  # type, and tenancy to help customers find instance types that meet their
  # specific requirements.
  class InstanceConfigurationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Filters WorkSpace Instance types based on supported billing modes.
    # Allows customers to search for instance types that support their
    # preferred billing model, such as HOURLY or MONTHLY billing.
    member billing_mode : (AWS::WorkspacesInstances::BillingMode | ::String), "BillingMode", converter: AWS::WorkspacesInstances::Converters::BillingMode, required: true

    # **Required.**
    # Filters WorkSpace Instance types by operating system platform. Allows
    # customers to find instances that support their desired OS, such as
    # Windows, Linux/UNIX, Ubuntu Pro, RHEL, or SUSE.
    member platform_type : (AWS::WorkspacesInstances::PlatformTypeEnum | ::String), "PlatformType", converter: AWS::WorkspacesInstances::Converters::PlatformTypeEnum, required: true

    # **Required.**
    # Filters WorkSpace Instance types by tenancy model. Allows customers to
    # find instances that match their tenancy requirements, such as SHARED
    # or DEDICATED.
    member tenancy : (AWS::WorkspacesInstances::InstanceConfigurationTenancyEnum | ::String), "Tenancy", converter: AWS::WorkspacesInstances::Converters::InstanceConfigurationTenancyEnum, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::InstanceConfigurationTenancyEnum, InstanceConfigurationTenancyEnum,
    {Shared, "SHARED", ""},
    {Dedicated, "DEDICATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::InstanceInterruptionBehaviorEnum, InstanceInterruptionBehaviorEnum,
    {Hibernate, "hibernate", ""},
    {Stop, "stop", ""},
  )

  # Represents an IPv6 address configuration for a WorkSpace Instance.
  class InstanceIpv6Address
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specific IPv6 address assigned to the instance.
    member ipv6_address : ::String, "Ipv6Address"

    # Indicates if this is the primary IPv6 address for the instance.
    member is_primary_ipv6 : ::Bool, "IsPrimaryIpv6"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ipv6_address="
      io << "[REDACTED]"
      io << ", is_primary_ipv6="
      @is_primary_ipv6.inspect(io)
      io << ">"
    end
  end

  # Configures automatic maintenance settings for WorkSpace Instance.
  class InstanceMaintenanceOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables automatic instance recovery.
    member auto_recovery : (AWS::WorkspacesInstances::AutoRecoveryEnum | ::String), "AutoRecovery", converter: AWS::WorkspacesInstances::Converters::AutoRecoveryEnum

    define_shape_methods
  end

  # Configures marketplace-specific instance deployment options.
  class InstanceMarketOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the type of marketplace for instance deployment.
    member market_type : (AWS::WorkspacesInstances::MarketTypeEnum | ::String), "MarketType", converter: AWS::WorkspacesInstances::Converters::MarketTypeEnum

    # Configuration options for spot instance deployment.
    member spot_options : AWS::WorkspacesInstances::SpotMarketOptions, "SpotOptions"

    define_shape_methods
  end

  # Defines instance metadata service configuration.
  class InstanceMetadataOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables HTTP endpoint for instance metadata.
    member http_endpoint : (AWS::WorkspacesInstances::HttpEndpointEnum | ::String), "HttpEndpoint", converter: AWS::WorkspacesInstances::Converters::HttpEndpointEnum

    # Configures IPv6 support for instance metadata HTTP protocol.
    member http_protocol_ipv6 : (AWS::WorkspacesInstances::HttpProtocolIpv6Enum | ::String), "HttpProtocolIpv6", converter: AWS::WorkspacesInstances::Converters::HttpProtocolIpv6Enum

    # Sets maximum number of network hops for metadata PUT responses.
    member http_put_response_hop_limit : ::Int32, "HttpPutResponseHopLimit"

    # Configures token requirement for instance metadata retrieval.
    member http_tokens : (AWS::WorkspacesInstances::HttpTokensEnum | ::String), "HttpTokens", converter: AWS::WorkspacesInstances::Converters::HttpTokensEnum

    # Enables or disables instance metadata tags retrieval.
    member instance_metadata_tags : (AWS::WorkspacesInstances::InstanceMetadataTagsEnum | ::String), "InstanceMetadataTags", converter: AWS::WorkspacesInstances::Converters::InstanceMetadataTagsEnum

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::InstanceMetadataTagsEnum, InstanceMetadataTagsEnum,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Defines network interface configuration for WorkSpace Instance.
  class InstanceNetworkInterfaceSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables carrier IP address association.
    member associate_carrier_ip_address : ::Bool, "AssociateCarrierIpAddress"

    # Enables public IP address assignment.
    member associate_public_ip_address : ::Bool, "AssociatePublicIpAddress"

    # Configures network connection tracking parameters.
    member connection_tracking_specification : AWS::WorkspacesInstances::ConnectionTrackingSpecificationRequest, "ConnectionTrackingSpecification"

    # Descriptive text for the network interface.
    member description : ::String, "Description"

    # Unique index for the network interface.
    member device_index : ::Int32, "DeviceIndex"

    # Configures Elastic Network Adapter Scalable Reliable Datagram
    # settings.
    member ena_srd_specification : AWS::WorkspacesInstances::EnaSrdSpecificationRequest, "EnaSrdSpecification"

    # Specifies the type of network interface.
    member interface_type : (AWS::WorkspacesInstances::InterfaceTypeEnum | ::String), "InterfaceType", converter: AWS::WorkspacesInstances::Converters::InterfaceTypeEnum

    # IPv4 prefix configurations for the interface.
    member ipv4_prefixes : ::Array(AWS::WorkspacesInstances::Ipv4PrefixSpecificationRequest), "Ipv4Prefixes"

    # Number of IPv4 prefixes to assign.
    member ipv4_prefix_count : ::Int32, "Ipv4PrefixCount"

    # Number of IPv6 addresses to assign.
    member ipv6_address_count : ::Int32, "Ipv6AddressCount"

    # Specific IPv6 addresses for the interface.
    member ipv6_addresses : ::Array(AWS::WorkspacesInstances::InstanceIpv6Address), "Ipv6Addresses"

    # IPv6 prefix configurations for the interface.
    member ipv6_prefixes : ::Array(AWS::WorkspacesInstances::Ipv6PrefixSpecificationRequest), "Ipv6Prefixes"

    # Number of IPv6 prefixes to assign.
    member ipv6_prefix_count : ::Int32, "Ipv6PrefixCount"

    # Index of the network card for multiple network interfaces.
    member network_card_index : ::Int32, "NetworkCardIndex"

    # Unique identifier for the network interface.
    member network_interface_id : ::String, "NetworkInterfaceId"

    # Indicates the primary IPv6 configuration.
    member primary_ipv6 : ::Bool, "PrimaryIpv6"

    # Primary private IP address for the interface.
    member private_ip_address : ::String, "PrivateIpAddress"

    # List of private IP addresses for the interface.
    member private_ip_addresses : ::Array(AWS::WorkspacesInstances::PrivateIpAddressSpecification), "PrivateIpAddresses"

    # Number of additional private IP addresses to assign.
    member secondary_private_ip_address_count : ::Int32, "SecondaryPrivateIpAddressCount"

    # Security groups associated with the network interface.
    member groups : ::Array(::String), "Groups"

    # Subnet identifier for the network interface.
    member subnet_id : ::String, "SubnetId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " associate_carrier_ip_address="
      @associate_carrier_ip_address.inspect(io)
      io << ", associate_public_ip_address="
      @associate_public_ip_address.inspect(io)
      io << ", connection_tracking_specification="
      @connection_tracking_specification.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", device_index="
      @device_index.inspect(io)
      io << ", ena_srd_specification="
      @ena_srd_specification.inspect(io)
      io << ", interface_type="
      @interface_type.inspect(io)
      io << ", ipv4_prefixes="
      @ipv4_prefixes.inspect(io)
      io << ", ipv4_prefix_count="
      @ipv4_prefix_count.inspect(io)
      io << ", ipv6_address_count="
      @ipv6_address_count.inspect(io)
      io << ", ipv6_addresses="
      io << "[REDACTED]"
      io << ", ipv6_prefixes="
      @ipv6_prefixes.inspect(io)
      io << ", ipv6_prefix_count="
      @ipv6_prefix_count.inspect(io)
      io << ", network_card_index="
      @network_card_index.inspect(io)
      io << ", network_interface_id="
      @network_interface_id.inspect(io)
      io << ", primary_ipv6="
      @primary_ipv6.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ", private_ip_addresses="
      io << "[REDACTED]"
      io << ", secondary_private_ip_address_count="
      @secondary_private_ip_address_count.inspect(io)
      io << ", groups="
      @groups.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ">"
    end
  end

  # Configures network performance settings for WorkSpace Instance.
  class InstanceNetworkPerformanceOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines bandwidth allocation strategy for network interfaces.
    member bandwidth_weighting : (AWS::WorkspacesInstances::BandwidthWeightingEnum | ::String), "BandwidthWeighting", converter: AWS::WorkspacesInstances::Converters::BandwidthWeightingEnum

    define_shape_methods
  end

  # Provides details about a specific WorkSpace Instance type.
  class InstanceTypeInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the WorkSpace Instance type.
    member instance_type : ::String, "InstanceType"

    # Lists all valid combinations of tenancy, platform type, and billing
    # mode supported for the specific WorkSpace Instance type. Contains the
    # complete set of configuration options available for this instance
    # type.
    member supported_instance_configurations : ::Array(AWS::WorkspacesInstances::SupportedInstanceConfiguration), "SupportedInstanceConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::InterfaceTypeEnum, InterfaceTypeEnum,
    {Interface, "interface", ""},
    {Efa, "efa", ""},
    {EfaOnly, "efa-only", ""},
  )

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the internal server error.
    member message : ::String, "Message"

    # Recommended wait time before retrying the request.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # Indicates an unexpected server-side error occurred.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # Specifies IPv4 prefix configuration for network interfaces.
  class Ipv4PrefixSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specific IPv4 prefix for network interface configuration.
    member ipv4_prefix : ::String, "Ipv4Prefix"

    define_shape_methods
  end

  # Specifies IPv6 prefix configuration for network interfaces.
  class Ipv6PrefixSpecificationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specific IPv6 prefix for network interface configuration.
    member ipv6_prefix : ::String, "Ipv6Prefix"

    define_shape_methods
  end

  # Specifies license configuration for WorkSpace Instance.
  class LicenseConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ARN of the license configuration for the WorkSpace Instance.
    member license_configuration_arn : ::String, "LicenseConfigurationArn"

    define_shape_methods
  end

  # Defines input parameters for retrieving supported WorkSpaces Instances
  # instance types.
  class ListInstanceTypesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of instance types to return in a single API call.
    # Enables pagination of instance type results.
    member max_results : ::Int32, "MaxResults"

    # Pagination token for retrieving subsequent pages of instance type
    # results.
    member next_token : ::String, "NextToken"

    # Optional filter to narrow instance type results based on configuration
    # requirements. Only returns instance types that support the specified
    # combination of tenancy, platform type, and billing mode.
    member instance_configuration_filter : AWS::WorkspacesInstances::InstanceConfigurationFilter, "InstanceConfigurationFilter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", instance_configuration_filter="
      @instance_configuration_filter.inspect(io)
      io << ">"
    end
  end

  # Contains the list of instance types supported by WorkSpaces Instances.
  class ListInstanceTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Collection of supported instance types for WorkSpaces Instances.
    member instance_types : ::Array(AWS::WorkspacesInstances::InstanceTypeInfo), "InstanceTypes", required: true

    # Token for retrieving additional instance types if the result set is
    # paginated.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_types="
      @instance_types.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines input parameters for retrieving supported WorkSpaces Instances
  # regions.
  class ListRegionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of regions to return in a single API call. Enables
    # pagination of region results.
    member max_results : ::Int32, "MaxResults"

    # Pagination token for retrieving subsequent pages of region results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the list of supported AWS regions for WorkSpaces Instances.
  class ListRegionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Collection of AWS regions supported by WorkSpaces Instances.
    member regions : ::Array(AWS::WorkspacesInstances::Region), "Regions", required: true

    # Token for retrieving additional regions if the result set is
    # paginated.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " regions="
      @regions.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the WorkSpace Instance to retrieve tags for.
  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the WorkSpace Instance.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    define_shape_methods
  end

  # Returns the list of tags for the specified WorkSpace Instance.
  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Collection of tags associated with the WorkSpace Instance.
    member tags : ::Array(AWS::WorkspacesInstances::Tag), "Tags"

    define_shape_methods
  end

  # Defines filters and pagination parameters for retrieving WorkSpaces
  # Instances.
  class ListWorkspaceInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter WorkSpaces Instances by their current provisioning states.
    member provision_states : ::Array((AWS::WorkspacesInstances::ProvisionStateEnum | ::String)), "ProvisionStates", converter: ::JSON::ArrayConverter(AWS::WorkspacesInstances::Converters::ProvisionStateEnum)

    # Maximum number of WorkSpaces Instances to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # Pagination token for retrieving subsequent pages of WorkSpaces
    # Instances.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provision_states="
      @provision_states.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the list of WorkSpaces Instances matching the specified
  # criteria.
  class ListWorkspaceInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Collection of WorkSpaces Instances returned by the query.
    member workspace_instances : ::Array(AWS::WorkspacesInstances::WorkspaceInstance), "WorkspaceInstances", required: true

    # Token for retrieving additional WorkSpaces Instances if the result set
    # is paginated.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_instances="
      @workspace_instances.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines comprehensive configuration for a managed WorkSpace Instance.
  class ManagedInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configures block device mappings for storage.
    member block_device_mappings : ::Array(AWS::WorkspacesInstances::BlockDeviceMappingRequest), "BlockDeviceMappings"

    # Specifies capacity reservation preferences.
    member capacity_reservation_specification : AWS::WorkspacesInstances::CapacityReservationSpecification, "CapacityReservationSpecification"

    # Configures CPU-specific settings.
    member cpu_options : AWS::WorkspacesInstances::CpuOptionsRequest, "CpuOptions"

    # Defines CPU credit configuration for burstable instances.
    member credit_specification : AWS::WorkspacesInstances::CreditSpecificationRequest, "CreditSpecification"

    # Prevents API-initiated instance stop.
    member disable_api_stop : ::Bool, "DisableApiStop"

    # Enables optimized EBS performance.
    member ebs_optimized : ::Bool, "EbsOptimized"

    # Enables primary IPv6 address configuration.
    member enable_primary_ipv6 : ::Bool, "EnablePrimaryIpv6"

    # Configures AWS Nitro Enclave settings.
    member enclave_options : AWS::WorkspacesInstances::EnclaveOptionsRequest, "EnclaveOptions"

    # Configures instance hibernation capabilities.
    member hibernation_options : AWS::WorkspacesInstances::HibernationOptionsRequest, "HibernationOptions"

    # Specifies IAM instance profile configuration.
    member iam_instance_profile : AWS::WorkspacesInstances::IamInstanceProfileSpecification, "IamInstanceProfile"

    # Identifies the Amazon Machine Image (AMI) for the instance.
    member image_id : ::String, "ImageId"

    # Configures marketplace-specific deployment options.
    member instance_market_options : AWS::WorkspacesInstances::InstanceMarketOptionsRequest, "InstanceMarketOptions"

    # Specifies the WorkSpace Instance type.
    member instance_type : ::String, "InstanceType"

    # Configures specific IPv6 addresses.
    member ipv6_addresses : ::Array(AWS::WorkspacesInstances::InstanceIpv6Address), "Ipv6Addresses"

    # Specifies number of IPv6 addresses to assign.
    member ipv6_address_count : ::Int32, "Ipv6AddressCount"

    # Identifies the kernel for the instance.
    member kernel_id : ::String, "KernelId"

    # Specifies the key pair for instance access.
    member key_name : ::String, "KeyName"

    # Configures license-related settings.
    member license_specifications : ::Array(AWS::WorkspacesInstances::LicenseConfigurationRequest), "LicenseSpecifications"

    # Defines automatic maintenance settings.
    member maintenance_options : AWS::WorkspacesInstances::InstanceMaintenanceOptionsRequest, "MaintenanceOptions"

    # Configures instance metadata service settings.
    member metadata_options : AWS::WorkspacesInstances::InstanceMetadataOptionsRequest, "MetadataOptions"

    # Enables or disables detailed instance monitoring.
    member monitoring : AWS::WorkspacesInstances::RunInstancesMonitoringEnabled, "Monitoring"

    # Configures network interface settings.
    member network_interfaces : ::Array(AWS::WorkspacesInstances::InstanceNetworkInterfaceSpecification), "NetworkInterfaces"

    # Defines network performance configuration.
    member network_performance_options : AWS::WorkspacesInstances::InstanceNetworkPerformanceOptionsRequest, "NetworkPerformanceOptions"

    # Specifies instance placement preferences.
    member placement : AWS::WorkspacesInstances::Placement, "Placement"

    # Configures private DNS name settings.
    member private_dns_name_options : AWS::WorkspacesInstances::PrivateDnsNameOptionsRequest, "PrivateDnsNameOptions"

    # Specifies the primary private IP address.
    member private_ip_address : ::String, "PrivateIpAddress"

    # Identifies the ramdisk for the instance.
    member ramdisk_id : ::String, "RamdiskId"

    # Specifies security group identifiers.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Configures security group settings.
    member security_groups : ::Array(::String), "SecurityGroups"

    # Identifies the subnet for the instance.
    member subnet_id : ::String, "SubnetId"

    # Configures resource tagging specifications.
    member tag_specifications : ::Array(AWS::WorkspacesInstances::TagSpecification), "TagSpecifications"

    # Provides custom initialization data for the instance.
    member user_data : ::String, "UserData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " block_device_mappings="
      io << "[REDACTED]"
      io << ", capacity_reservation_specification="
      @capacity_reservation_specification.inspect(io)
      io << ", cpu_options="
      @cpu_options.inspect(io)
      io << ", credit_specification="
      @credit_specification.inspect(io)
      io << ", disable_api_stop="
      @disable_api_stop.inspect(io)
      io << ", ebs_optimized="
      @ebs_optimized.inspect(io)
      io << ", enable_primary_ipv6="
      @enable_primary_ipv6.inspect(io)
      io << ", enclave_options="
      @enclave_options.inspect(io)
      io << ", hibernation_options="
      @hibernation_options.inspect(io)
      io << ", iam_instance_profile="
      @iam_instance_profile.inspect(io)
      io << ", image_id="
      @image_id.inspect(io)
      io << ", instance_market_options="
      @instance_market_options.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", ipv6_addresses="
      io << "[REDACTED]"
      io << ", ipv6_address_count="
      @ipv6_address_count.inspect(io)
      io << ", kernel_id="
      @kernel_id.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", license_specifications="
      @license_specifications.inspect(io)
      io << ", maintenance_options="
      @maintenance_options.inspect(io)
      io << ", metadata_options="
      @metadata_options.inspect(io)
      io << ", monitoring="
      @monitoring.inspect(io)
      io << ", network_interfaces="
      io << "[REDACTED]"
      io << ", network_performance_options="
      @network_performance_options.inspect(io)
      io << ", placement="
      @placement.inspect(io)
      io << ", private_dns_name_options="
      @private_dns_name_options.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ", ramdisk_id="
      @ramdisk_id.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", security_groups="
      @security_groups.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ", tag_specifications="
      @tag_specifications.inspect(io)
      io << ", user_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::MarketTypeEnum, MarketTypeEnum,
    {Spot, "spot", ""},
    {CapacityBlock, "capacity-block", ""},
  )

  # Contains the parameters for modifying a volume, including the target
  # size, volume type, IOPS, or throughput.
  class ModifyVolumeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the identifier of the volume to modify.
    member volume_id : ::String, "VolumeId", required: true

    # Specifies the target size of the volume, in GiB. The target size must
    # be greater than or equal to the current size of the volume. If you
    # don't specify a size, the current size is retained.
    member size_in_gb : ::Int32, "SizeInGB"

    # Specifies the target Amazon Elastic Block Store (Amazon EBS) volume
    # type. If you don't specify a volume type, the current volume type is
    # retained.
    member volume_type : (AWS::WorkspacesInstances::VolumeTypeEnum | ::String), "VolumeType", converter: AWS::WorkspacesInstances::Converters::VolumeTypeEnum

    # Specifies the target IOPS rate of the volume. This parameter is valid
    # only for `gp3`, `io1`, and `io2` volumes. If you don't specify IOPS
    # and keep the same volume type, the current IOPS rate is retained.
    member iops : ::Int32, "Iops"

    # Specifies the target throughput of the volume, in MiB/s. This
    # parameter is valid only for `gp3` volumes. If you don't specify
    # throughput and the volume remains `gp3`, the current throughput is
    # retained.
    member throughput : ::Int32, "Throughput"

    # Unique token to ensure idempotent volume modification, preventing
    # duplicate volume modifications.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume_id="
      @volume_id.inspect(io)
      io << ", size_in_gb="
      @size_in_gb.inspect(io)
      io << ", volume_type="
      @volume_type.inspect(io)
      io << ", iops="
      @iops.inspect(io)
      io << ", throughput="
      @throughput.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the target configuration of the volume after the modification,
  # including the size, volume type, IOPS, and throughput where applicable.
  class ModifyVolumeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the identifier of the modified volume.
    member volume_id : ::String, "VolumeId"

    # Specifies the target size of the volume, in GiB.
    member target_size : ::Int32, "TargetSize"

    # Specifies the target Amazon EBS volume type.
    member target_volume_type : (AWS::WorkspacesInstances::VolumeTypeEnum | ::String), "TargetVolumeType", converter: AWS::WorkspacesInstances::Converters::VolumeTypeEnum

    # Specifies the target IOPS rate of the volume.
    member target_iops : ::Int32, "TargetIops"

    # Specifies the target throughput of the volume, in MiB/s.
    member target_throughput : ::Int32, "TargetThroughput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::NestedVirtualizationEnum, NestedVirtualizationEnum,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Defines instance placement configuration for WorkSpace Instance.
  class Placement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies host affinity for dedicated instances.
    member affinity : ::String, "Affinity"

    # Identifies the specific AWS availability zone.
    member availability_zone : ::String, "AvailabilityZone"

    # Unique identifier for placement group.
    member group_id : ::String, "GroupId"

    # Name of the placement group.
    member group_name : ::String, "GroupName"

    # Identifies the specific dedicated host.
    member host_id : ::String, "HostId"

    # ARN of the host resource group.
    member host_resource_group_arn : ::String, "HostResourceGroupArn"

    # Specifies partition number for partition placement groups.
    member partition_number : ::Int32, "PartitionNumber"

    # Defines instance tenancy configuration.
    member tenancy : (AWS::WorkspacesInstances::TenancyEnum | ::String), "Tenancy", converter: AWS::WorkspacesInstances::Converters::TenancyEnum

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::PlatformTypeEnum, PlatformTypeEnum,
    {Windows, "Windows", ""},
    {WindowsByol, "Windows BYOL", ""},
    {LinuxUnix, "Linux/UNIX", ""},
    {UbuntuPro, "Ubuntu Pro Linux", ""},
    {Rhel, "Red Hat Enterprise Linux", ""},
    {LinuxByol, "Red Hat BYOL Linux", ""},
    {Suse, "SUSE Linux", ""},
  )

  # Configures private DNS name settings for WorkSpace Instance.
  class PrivateDnsNameOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the type of hostname configuration.
    member hostname_type : (AWS::WorkspacesInstances::HostnameTypeEnum | ::String), "HostnameType", converter: AWS::WorkspacesInstances::Converters::HostnameTypeEnum

    # Enables DNS A record for resource name resolution.
    member enable_resource_name_dns_a_record : ::Bool, "EnableResourceNameDnsARecord"

    # Enables DNS AAAA record for resource name resolution.
    member enable_resource_name_dns_aaaa_record : ::Bool, "EnableResourceNameDnsAAAARecord"

    define_shape_methods
  end

  # Defines private IP address configuration for network interface.
  class PrivateIpAddressSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates if this is the primary private IP address.
    member primary : ::Bool, "Primary"

    # Specific private IP address for the network interface.
    member private_ip_address : ::String, "PrivateIpAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary="
      @primary.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::ProvisionStateEnum, ProvisionStateEnum,
    {Allocating, "ALLOCATING", ""},
    {Allocated, "ALLOCATED", ""},
    {Deallocating, "DEALLOCATING", ""},
    {Deallocated, "DEALLOCATED", ""},
    {ErrorAllocating, "ERROR_ALLOCATING", ""},
    {ErrorDeallocating, "ERROR_DEALLOCATING", ""},
  )

  # Represents an AWS region supported by WorkSpaces Instances.
  class Region
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of the AWS region.
    member region_name : ::String, "RegionName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Details about the missing resource.
    member message : ::String, "Message"

    # **Required.**
    # Identifier of the resource that was not found.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Type of the resource that was not found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Indicates the requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::ResourceTypeEnum, ResourceTypeEnum,
    {Instance, "instance", ""},
    {Volume, "volume", ""},
    {SpotInstancesRequest, "spot-instances-request", ""},
    {NetworkInterface, "network-interface", ""},
  )

  # Configures detailed monitoring for WorkSpace Instance.
  class RunInstancesMonitoringEnabled
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables or disables detailed instance monitoring.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the quota limitation.
    member message : ::String, "Message"

    # **Required.**
    # Identifier of the resource related to the quota.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Type of resource related to the quota.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # Code identifying the service with the quota limitation.
    member service_code : ::String, "ServiceCode"

    # **Required.**
    # Specific code for the exceeded quota.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # Indicates that a service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::SpotInstanceTypeEnum, SpotInstanceTypeEnum,
    {OneTime, "one-time", ""},
    {Persistent, "persistent", ""},
  )

  # Defines configuration for spot instance deployment.
  class SpotMarketOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Duration of spot instance block reservation.
    member block_duration_minutes : ::Int32, "BlockDurationMinutes"

    # Specifies behavior when spot instance is interrupted.
    member instance_interruption_behavior : (AWS::WorkspacesInstances::InstanceInterruptionBehaviorEnum | ::String), "InstanceInterruptionBehavior", converter: AWS::WorkspacesInstances::Converters::InstanceInterruptionBehaviorEnum

    # Maximum hourly price for spot instance.
    member max_price : ::String, "MaxPrice"

    # Defines the type of spot instance request.
    member spot_instance_type : (AWS::WorkspacesInstances::SpotInstanceTypeEnum | ::String), "SpotInstanceType", converter: AWS::WorkspacesInstances::Converters::SpotInstanceTypeEnum

    # Timestamp until which spot instance request is valid.
    member valid_until_utc : ::Time, "ValidUntilUtc", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a single valid configuration combination that an instance
  # type supports, combining tenancy, platform type, and billing mode into
  # one complete configuration specification.
  class SupportedInstanceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the billing mode supported in this configuration
    # combination.
    member billing_mode : (AWS::WorkspacesInstances::BillingMode | ::String), "BillingMode", converter: AWS::WorkspacesInstances::Converters::BillingMode

    # Specifies the operating system platform supported in this
    # configuration combination.
    member platform_type : (AWS::WorkspacesInstances::PlatformTypeEnum | ::String), "PlatformType", converter: AWS::WorkspacesInstances::Converters::PlatformTypeEnum

    # Specifies the tenancy model supported in this configuration
    # combination.
    member tenancy : (AWS::WorkspacesInstances::InstanceConfigurationTenancyEnum | ::String), "Tenancy", converter: AWS::WorkspacesInstances::Converters::InstanceConfigurationTenancyEnum

    define_shape_methods
  end

  # Represents a key-value metadata tag.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the tag.
    member key : ::String, "Key"

    # Value associated with the tag key.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Specifies tags to add to a WorkSpace Instance.
  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the WorkSpace Instance to tag.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    # **Required.**
    # Tags to be added to the WorkSpace Instance.
    member tags : ::Array(AWS::WorkspacesInstances::Tag), "Tags", required: true

    define_shape_methods
  end

  # Confirms successful tag addition.
  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Defines tagging configuration for a resource.
  class TagSpecification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of resource being tagged.
    member resource_type : (AWS::WorkspacesInstances::ResourceTypeEnum | ::String), "ResourceType", converter: AWS::WorkspacesInstances::Converters::ResourceTypeEnum

    # Collection of tags for the specified resource.
    member tags : ::Array(AWS::WorkspacesInstances::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::TenancyEnum, TenancyEnum,
    {Default, "default", ""},
    {Dedicated, "dedicated", ""},
    {Host, "host", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Description of the throttling event.
    member message : ::String, "Message"

    # Code identifying the service experiencing throttling.
    member service_code : ::String, "ServiceCode"

    # Specific code for the throttling quota.
    member quota_code : ::String, "QuotaCode"

    # Recommended wait time before retrying the request.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # Indicates the request rate has exceeded limits.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Specifies tags to remove from a WorkSpace Instance.
  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the WorkSpace Instance to untag.
    member workspace_instance_id : ::String, "WorkspaceInstanceId", required: true

    # **Required.**
    # Keys of tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # Confirms successful tag removal.
  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Overall description of validation failures.
    member message : ::String, "Message"

    # **Required.**
    # Specific reason for the validation failure.
    member reason : (AWS::WorkspacesInstances::ValidationExceptionReason | ::String), "Reason", converter: AWS::WorkspacesInstances::Converters::ValidationExceptionReason

    # List of fields that failed validation.
    member field_list : ::Array(AWS::WorkspacesInstances::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # Indicates invalid input parameters in the request.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Represents a validation error field in an API request.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name of the field that failed validation.
    member name : ::String, "Name", required: true

    # **Required.**
    # Reason for the validation failure.
    member reason : ::String, "Reason", required: true

    # **Required.**
    # Detailed error message describing the validation issue.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {UnsupportedOperation, "UNSUPPORTED_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {DependencyFailure, "DEPENDENCY_FAILURE", ""},
    {Other, "OTHER", ""},
  )

  struct VolumeModificationRateExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the reason that the modification request was rejected.
    member message : ::String, "Message"

    # **Required.**
    # Specifies the identifier of the volume for which the modification
    # request was rejected.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Specifies the type of the resource for which the modification request
    # was rejected.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The volume has a previous modification that is still in progress, or has
  # reached the limit of four modifications in a rolling 24-hour period.
  # Wait for the current modification to finish, or wait until the time
  # indicated in the error message, and then retry the request.
  class VolumeModificationRateExceededException < ServiceError
    cbor_error VolumeModificationRateExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkspacesInstances::VolumeTypeEnum, VolumeTypeEnum,
    {Standard, "standard", ""},
    {Io1, "io1", ""},
    {Io2, "io2", ""},
    {Gp2, "gp2", ""},
    {Sc1, "sc1", ""},
    {St1, "st1", ""},
    {Gp3, "gp3", ""},
  )

  # Represents a single WorkSpace Instance.
  class WorkspaceInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Current provisioning state of the WorkSpace Instance.
    member provision_state : (AWS::WorkspacesInstances::ProvisionStateEnum | ::String), "ProvisionState", converter: AWS::WorkspacesInstances::Converters::ProvisionStateEnum

    # Unique identifier for the WorkSpace Instance.
    member workspace_instance_id : ::String, "WorkspaceInstanceId"

    # Details of the associated EC2 managed instance.
    member ec2_managed_instance : AWS::WorkspacesInstances::EC2ManagedInstance, "EC2ManagedInstance"

    define_shape_methods
  end

  # Captures errors specific to WorkSpace Instance operations.
  class WorkspaceInstanceError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique error code for the WorkSpace Instance error.
    member error_code : ::String, "ErrorCode"

    # Detailed description of the WorkSpace Instance error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end
end
