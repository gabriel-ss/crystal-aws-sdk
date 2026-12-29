require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BackupExternal
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied because you do not have permission to perform the
  # requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::AgentPlatform, AgentPlatform,
    {Windows, "WINDOWS", ""},
    {LinuxRpm, "LINUX_RPM", ""},
    {LinuxSuseRpm, "LINUX_SUSE_RPM", ""},
    {LinuxDeb, "LINUX_DEB", ""},
    {LinuxScript, "LINUX_SCRIPT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ApplianceEnvironmentType, ApplianceEnvironmentType,
    {Ec2, "EC2", ""},
    {Vmware, "VMWARE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ApplianceHealthStatus, ApplianceHealthStatus,
    {Unknown, "UNKNOWN", ""},
    {Healthy, "HEALTHY", ""},
    {Warning, "WARNING", ""},
    {Critical, "CRITICAL", ""},
  )

  # Contains summary information about an appliance.
  class ApplianceListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The name of the appliance.
    member appliance_name : ::String, "ApplianceName", required: true

    # **Required.**
    # The environment in which the appliance runs.
    member environment_type : (AWS::BackupExternal::ApplianceEnvironmentType | ::String), "EnvironmentType", converter: AWS::BackupExternal::Converters::ApplianceEnvironmentType, required: true

    # **Required.**
    # The management status of the appliance.
    member appliance_management_status : (AWS::BackupExternal::ApplianceManagementStatus | ::String), "ApplianceManagementStatus", converter: AWS::BackupExternal::Converters::ApplianceManagementStatus, required: true

    # **Required.**
    # The operation mode of the appliance.
    member appliance_operation_mode : (AWS::BackupExternal::ApplianceOperationMode | ::String), "ApplianceOperationMode", converter: AWS::BackupExternal::Converters::ApplianceOperationMode, required: true

    # **Required.**
    # The date and time that the appliance was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The health status of the appliance.
    member health_status : (AWS::BackupExternal::ApplianceHealthStatus | ::String), "HealthStatus", converter: AWS::BackupExternal::Converters::ApplianceHealthStatus

    # The notifications for the appliance.
    member notifications : ::Array(AWS::BackupExternal::Notification), "Notifications"

    # The date and time that the appliance was deleted.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the appliance was last patched.
    member patched_at : ::Time, "PatchedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ApplianceManagementStatus, ApplianceManagementStatus,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Updating, "UPDATING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # The network configuration for creating an appliance.
  class ApplianceNetworkConfigurationForCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subnet gateway for the appliance.
    member subnet_gateway : ::String, "SubnetGateway", required: true

    # **Required.**
    # The subnet mask for the appliance.
    member subnet_mask : ::String, "SubnetMask", required: true

    # **Required.**
    # The Domain Name System (DNS) servers for the appliance.
    member dns_servers : ::Array(::String), "DnsServers", required: true

    # **Required.**
    # The Network Time Protocol (NTP) servers for the appliance.
    member ntp_servers : ::Array(::String), "NtpServers", required: true

    # The domain name for the appliance.
    member domain_name : ::String, "DomainName"

    # The domain search list for the appliance.
    member search_domains : ::Array(::String), "SearchDomains"

    define_shape_methods
  end

  # The network configuration of an appliance.
  class ApplianceNetworkConfigurationForGetAppliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subnet gateway for the appliance.
    member subnet_gateway : ::String, "SubnetGateway", required: true

    # **Required.**
    # The subnet mask for the appliance.
    member subnet_mask : ::String, "SubnetMask", required: true

    # The domain name for the appliance.
    member domain_name : ::String, "DomainName"

    # The domain search list for the appliance.
    member search_domains : ::Array(::String), "SearchDomains"

    # The Domain Name System (DNS) servers for the appliance.
    member dns_servers : ::Array(::String), "DnsServers"

    # The Network Time Protocol (NTP) servers for the appliance.
    member ntp_servers : ::Array(::String), "NtpServers"

    define_shape_methods
  end

  # The network configuration to update for an appliance.
  class ApplianceNetworkConfigurationForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain name for the appliance.
    member domain_name : ::String, "DomainName"

    # The domain search list for the appliance.
    member search_domains : ::Array(::String), "SearchDomains"

    # The Domain Name System (DNS) servers for the appliance.
    member dns_servers : ::Array(::String), "DnsServers"

    # The Network Time Protocol (NTP) servers for the appliance.
    member ntp_servers : ::Array(::String), "NtpServers"

    define_shape_methods
  end

  # Contains summary information about an appliance node.
  class ApplianceNodeListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", required: true

    # **Required.**
    # The IP address of the appliance node.
    member ip_address : ::String, "IpAddress", required: true

    # **Required.**
    # The environment in which the appliance runs.
    member environment_type : (AWS::BackupExternal::ApplianceEnvironmentType | ::String), "EnvironmentType", converter: AWS::BackupExternal::Converters::ApplianceEnvironmentType, required: true

    # **Required.**
    # The management status of the appliance node.
    member node_management_status : (AWS::BackupExternal::NodeManagementStatus | ::String), "NodeManagementStatus", converter: AWS::BackupExternal::Converters::NodeManagementStatus, required: true

    # **Required.**
    # The date and time that the appliance node was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The health status of the appliance node.
    member health_status : (AWS::BackupExternal::NodeHealthStatus | ::String), "HealthStatus", converter: AWS::BackupExternal::Converters::NodeHealthStatus

    # The notifications for the appliance node.
    member notifications : ::Array(AWS::BackupExternal::Notification), "Notifications"

    # The date and time that the appliance node was deleted.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The software version of the appliance node.
    member software_version : ::String, "SoftwareVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ApplianceOperationMode, ApplianceOperationMode,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Paused, "PAUSED", ""},
  )

  # The operation mode an appliance can be set to. `PENDING` is absent
  # because it is reached only while an appliance is being brought up, and
  # cannot be requested.
  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ApplianceOperationModeForUpdate, ApplianceOperationModeForUpdate,
    {Running, "RUNNING", ""},
    {Paused, "PAUSED", ""},
  )

  class AssociateDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeArn"}

    # **Required.**
    # The identifier of the disk attached to the appliance node.
    member disk_identifier : ::String, "DiskIdentifier", required: true

    # **Required.**
    # The type of storage provided by the disk.
    member disk_type : (AWS::BackupExternal::DiskType | ::String), "DiskType", converter: AWS::BackupExternal::Converters::DiskType, required: true

    define_shape_methods
  end

  class AssociateDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request conflicts with the current state of the specified resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateApplianceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the appliance.
    member appliance_name : ::String, "ApplianceName", required: true

    # **Required.**
    # The environment in which the appliance runs.
    member environment_type : (AWS::BackupExternal::ApplianceEnvironmentType | ::String), "EnvironmentType", converter: AWS::BackupExternal::Converters::ApplianceEnvironmentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role used by the appliance.
    member appliance_iam_role_arn : ::String, "ApplianceIamRoleArn", required: true

    # **Required.**
    # The number of node failures that the appliance can tolerate.
    member node_fault_tolerance : ::Int32, "NodeFaultTolerance", required: true

    # **Required.**
    # The network configuration of the appliance.
    member network_configuration : AWS::BackupExternal::ApplianceNetworkConfigurationForCreate, "NetworkConfiguration", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent.
    member client_token : ::String, "ClientToken"

    # The tags to associate with the appliance.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplianceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The date and time that the appliance was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The token used to activate the appliance.
    member activation_token : ::String, "ActivationToken", required: true

    # **Required.**
    # The date and time that the activation token expires.
    member activation_token_expires_at : ::Time, "ActivationTokenExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The appliance image to deploy: the Amazon Machine Image (AMI) ID for
    # an `EC2` appliance, or the URL to download the Open Virtual Appliance
    # (OVA) image for a `VMWARE` appliance.
    member image : ::String, "Image"

    # The URL to download the root certificate for the appliance's Open
    # Virtual Appliance (OVA) image.
    member aws_ova_image_root_certificate_download_url : ::String, "AwsOvaImageRootCertificateDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " appliance_arn="
      @appliance_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", activation_token="
      io << "[REDACTED]"
      io << ", activation_token_expires_at="
      @activation_token_expires_at.inspect(io)
      io << ", image="
      io << "[REDACTED]"
      io << ", aws_ova_image_root_certificate_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateResourceProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent.
    member client_token : ::String, "ClientToken"

    # The name of the resource provider.
    member name : ::String, "Name"

    # **Required.**
    # The configuration of the resource provider.
    member provider_configuration : AWS::BackupExternal::ResourceProviderConfiguration::Type, "ProviderConfiguration", converter: AWS::BackupExternal::ResourceProviderConfiguration, required: true

    # **Required.**
    # The type of resource provider.
    member provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, required: true

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    # to access the resource provider.
    member secret_configuration_arn : ::String, "SecretConfigurationArn"

    # The tags to associate with the resource provider.
    member tags : ::Hash(::String, ::String), "Tags"

    # **Required.**
    # The default backup configurations for the resource provider's resource
    # targets, by target type.
    member target_configuration : AWS::BackupExternal::ResourceTargetConfigurations, "TargetConfiguration", required: true

    # The tags to apply when the resource provider's resource targets are
    # created.
    member target_tags_on_create : ::Hash(::String, ::String), "TargetTagsOnCreate"

    # The tag keys whose values are synchronized from external resources to
    # their resource targets.
    member target_tag_keys_to_sync : ::Array(::String), "TargetTagKeysToSync"

    # The number of days after which resource targets with a status of
    # `NOT_FOUND` are automatically deleted.
    member auto_delete_not_found_targets_after_days : ::Int32, "AutoDeleteNotFoundTargetsAfterDays"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " appliance_arn="
      @appliance_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provider_configuration="
      @provider_configuration.inspect(io)
      io << ", provider_type="
      @provider_type.inspect(io)
      io << ", secret_configuration_arn="
      @secret_configuration_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", target_tags_on_create="
      @target_tags_on_create.inspect(io)
      io << ", target_tag_keys_to_sync="
      @target_tag_keys_to_sync.inspect(io)
      io << ", auto_delete_not_found_targets_after_days="
      @auto_delete_not_found_targets_after_days.inspect(io)
      io << ">"
    end
  end

  class CreateResourceProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteApplianceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # Specifies whether to delete the appliance without waiting for the
    # appliance to confirm the deletion. You can force deletion only when
    # the appliance management status is `DISCONNECTED` or `DELETE_FAILED`.
    member force : ::Bool, "Force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteApplianceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The management status of the appliance.
    member appliance_management_status : (AWS::BackupExternal::ApplianceManagementStatus | ::String), "ApplianceManagementStatus", converter: AWS::BackupExternal::Converters::ApplianceManagementStatus, required: true

    define_shape_methods
  end

  class DeleteNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeArn"}

    define_shape_methods
  end

  class DeleteNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", required: true

    # **Required.**
    # The management status of the appliance node.
    member node_management_status : (AWS::BackupExternal::NodeManagementStatus | ::String), "NodeManagementStatus", converter: AWS::BackupExternal::Converters::NodeManagementStatus, required: true

    define_shape_methods
  end

  class DeleteResourceProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteResourceProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourceTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteResourceTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::DiskStatus, DiskStatus,
    {Available, "AVAILABLE", ""},
    {Associated, "ASSOCIATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::DiskType, DiskType,
    {Data, "DATA", ""},
    {Metadata, "METADATA", ""},
  )

  class GetActivationCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    define_shape_methods
  end

  class GetActivationCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that the activation token expires.
    member activation_token_expires_at : ::Time, "ActivationTokenExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The token used to activate the appliance.
    member activation_token : ::String, "ActivationToken", required: true

    # The appliance image to deploy: the Amazon Machine Image (AMI) ID for
    # an `EC2` appliance, or the URL to download the Open Virtual Appliance
    # (OVA) image for a `VMWARE` appliance.
    member image : ::String, "Image"

    # The URL to download the root certificate for the appliance's Open
    # Virtual Appliance (OVA) image.
    member aws_ova_image_root_certificate_download_url : ::String, "AwsOvaImageRootCertificateDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " activation_token_expires_at="
      @activation_token_expires_at.inspect(io)
      io << ", activation_token="
      io << "[REDACTED]"
      io << ", image="
      io << "[REDACTED]"
      io << ", aws_ova_image_root_certificate_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentDownloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # The platform and installation format for the agent download.
    member platform : (AWS::BackupExternal::AgentPlatform | ::String), "Platform", converter: AWS::BackupExternal::Converters::AgentPlatform, ignore_serialize: true, required: true, http: {location: :query, wire: "platform"}

    define_shape_methods
  end

  class GetAgentDownloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL to download the agent installer.
    member agent_download_url : ::String, "AgentDownloadUrl", required: true

    # **Required.**
    # The version of the agent available for download.
    member agent_version : ::String, "AgentVersion", required: true

    # Public URL of the certificate that signed the installer.
    member signing_certificate_download_url : ::String, "SigningCertificateDownloadUrl"

    # Presigned URL for this appliance's agent certificate bundle, passed to
    # the agent installer. Valid for 15 minutes.
    member agent_certificate_bundle_download_url : ::String, "AgentCertificateBundleDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_download_url="
      io << "[REDACTED]"
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", signing_certificate_download_url="
      io << "[REDACTED]"
      io << ", agent_certificate_bundle_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentUpgradeSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    define_shape_methods
  end

  class GetAgentUpgradeSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether automatic agent upgrades are enabled for the
    # appliance.
    member enable_auto_upgrade : ::Bool, "EnableAutoUpgrade", required: true

    member start_hour_utc : ::Int32, "StartHourUtc"

    member end_hour_utc : ::Int32, "EndHourUtc"

    define_shape_methods
  end

  class GetApplianceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    define_shape_methods
  end

  class GetApplianceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The name of the appliance.
    member appliance_name : ::String, "ApplianceName", required: true

    # **Required.**
    # The environment in which the appliance runs.
    member environment_type : (AWS::BackupExternal::ApplianceEnvironmentType | ::String), "EnvironmentType", converter: AWS::BackupExternal::Converters::ApplianceEnvironmentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role used by the appliance.
    member appliance_iam_role_arn : ::String, "ApplianceIamRoleArn", required: true

    # **Required.**
    # The number of node failures that the appliance can tolerate.
    member node_fault_tolerance : ::Int32, "NodeFaultTolerance", required: true

    # **Required.**
    # The network configuration of the appliance.
    member network_configuration : AWS::BackupExternal::ApplianceNetworkConfigurationForGetAppliance, "NetworkConfiguration", required: true

    # **Required.**
    # The management status of the appliance.
    member appliance_management_status : (AWS::BackupExternal::ApplianceManagementStatus | ::String), "ApplianceManagementStatus", converter: AWS::BackupExternal::Converters::ApplianceManagementStatus, required: true

    # **Required.**
    # The operation mode of the appliance.
    member appliance_operation_mode : (AWS::BackupExternal::ApplianceOperationMode | ::String), "ApplianceOperationMode", converter: AWS::BackupExternal::Converters::ApplianceOperationMode, required: true

    # **Required.**
    # The date and time that the appliance was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The health status of the appliance.
    member health_status : (AWS::BackupExternal::ApplianceHealthStatus | ::String), "HealthStatus", converter: AWS::BackupExternal::Converters::ApplianceHealthStatus

    # The notifications for the appliance.
    member notifications : ::Array(AWS::BackupExternal::Notification), "Notifications"

    # The date and time that the appliance was deleted.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the appliance was last patched.
    member patched_at : ::Time, "PatchedAt", converter: AWS::JSON::EpochSecondsConverter

    # The software version of the appliance.
    member software_version : ::String, "SoftwareVersion"

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetApplianceSizingRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workloads for which to calculate appliance sizing recommendations.
    member workloads : ::Array(AWS::BackupExternal::SizingWorkload), "Workloads", required: true

    # **Required.**
    # The number of years for which to calculate appliance sizing
    # projections.
    member projection_years : ::Int32, "ProjectionYears", required: true

    # The number of node failures that the appliance can tolerate.
    member node_fault_tolerance : ::Int32, "NodeFaultTolerance"

    # **Required.**
    # The type of appliance node to use in the sizing calculation.
    member node_type : (AWS::BackupExternal::SizingNodeType | ::String), "NodeType", converter: AWS::BackupExternal::Converters::SizingNodeType, required: true

    define_shape_methods
  end

  class GetApplianceSizingRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The yearly appliance sizing projections for the specified workloads.
    member projections : ::Array(AWS::BackupExternal::SizingProjection), "Projections", required: true

    define_shape_methods
  end

  class GetNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeArn"}

    define_shape_methods
  end

  class GetNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", required: true

    # **Required.**
    # The IP address of the appliance node.
    member ip_address : ::String, "IpAddress", required: true

    # **Required.**
    # The environment in which the appliance runs.
    member environment_type : (AWS::BackupExternal::ApplianceEnvironmentType | ::String), "EnvironmentType", converter: AWS::BackupExternal::Converters::ApplianceEnvironmentType, required: true

    # **Required.**
    # The management status of the appliance node.
    member node_management_status : (AWS::BackupExternal::NodeManagementStatus | ::String), "NodeManagementStatus", converter: AWS::BackupExternal::Converters::NodeManagementStatus, required: true

    # **Required.**
    # The date and time that the appliance node was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The health status of the appliance node.
    member health_status : (AWS::BackupExternal::NodeHealthStatus | ::String), "HealthStatus", converter: AWS::BackupExternal::Converters::NodeHealthStatus

    # The notifications for the appliance node.
    member notifications : ::Array(AWS::BackupExternal::Notification), "Notifications"

    # The date and time that the appliance node was deleted.
    member deleted_at : ::Time, "DeletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The software version of the appliance node.
    member software_version : ::String, "SoftwareVersion"

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetResourceProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetResourceProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the resource provider was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The configuration of the resource provider.
    member provider_configuration : AWS::BackupExternal::ResourceProviderConfiguration::Type, "ProviderConfiguration", converter: AWS::BackupExternal::ResourceProviderConfiguration, required: true

    # **Required.**
    # The type of resource provider.
    member provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, required: true

    # **Required.**
    # The status of the resource provider.
    member status : (AWS::BackupExternal::ResourceProviderStatus | ::String), "Status", converter: AWS::BackupExternal::Converters::ResourceProviderStatus, required: true

    # **Required.**
    # The default backup configurations for the resource provider's resource
    # targets, by target type.
    member target_configuration : AWS::BackupExternal::ResourceTargetConfigurations, "TargetConfiguration", required: true

    # The compliance status of the resource provider's agent version.
    member agent_compliance_status : (AWS::BackupExternal::ResourceProviderAgentComplianceStatus | ::String), "AgentComplianceStatus", converter: AWS::BackupExternal::Converters::ResourceProviderAgentComplianceStatus

    # The status of the resource provider's agent upgrade.
    member agent_upgrade_status : (AWS::BackupExternal::ResourceProviderAgentUpgradeStatus | ::String), "AgentUpgradeStatus", converter: AWS::BackupExternal::Converters::ResourceProviderAgentUpgradeStatus

    # The message describing the status of the resource provider's agent
    # upgrade.
    member agent_upgrade_status_message : ::String, "AgentUpgradeStatusMessage"

    # The current version of the resource provider's agent.
    member agent_version_current : ::String, "AgentVersionCurrent"

    # The latest version of the agent available for the resource provider.
    member agent_version_latest : ::String, "AgentVersionLatest"

    # The date and time that the resource provider's most recent
    # synchronization started.
    member last_sync_started_at : ::Time, "LastSyncStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the resource provider's most recent
    # synchronization completed.
    member last_sync_completed_at : ::Time, "LastSyncCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the resource provider.
    member name : ::String, "Name"

    # The metadata describing the resource provider.
    member provider_metadata : AWS::BackupExternal::ResourceProviderMetadata::Type, "ProviderMetadata", converter: AWS::BackupExternal::ResourceProviderMetadata

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    # to access the resource provider.
    member secret_configuration_arn : ::String, "SecretConfigurationArn"

    # The message describing the status of the resource provider.
    member status_message : ::String, "StatusMessage"

    # The tags to apply when the resource provider's resource targets are
    # created.
    member target_tags_on_create : ::Hash(::String, ::String), "TargetTagsOnCreate"

    # The tag keys whose values are synchronized from external resources to
    # their resource targets.
    member target_tag_keys_to_sync : ::Array(::String), "TargetTagKeysToSync"

    # The number of days after which resource targets with a status of
    # `NOT_FOUND` are automatically deleted.
    member auto_delete_not_found_targets_after_days : ::Int32, "AutoDeleteNotFoundTargetsAfterDays"

    # The date and time that the resource provider was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " appliance_arn="
      @appliance_arn.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", provider_configuration="
      @provider_configuration.inspect(io)
      io << ", provider_type="
      @provider_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", agent_compliance_status="
      @agent_compliance_status.inspect(io)
      io << ", agent_upgrade_status="
      @agent_upgrade_status.inspect(io)
      io << ", agent_upgrade_status_message="
      @agent_upgrade_status_message.inspect(io)
      io << ", agent_version_current="
      @agent_version_current.inspect(io)
      io << ", agent_version_latest="
      @agent_version_latest.inspect(io)
      io << ", last_sync_started_at="
      @last_sync_started_at.inspect(io)
      io << ", last_sync_completed_at="
      @last_sync_completed_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provider_metadata="
      @provider_metadata.inspect(io)
      io << ", secret_configuration_arn="
      @secret_configuration_arn.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", target_tags_on_create="
      @target_tags_on_create.inspect(io)
      io << ", target_tag_keys_to_sync="
      @target_tag_keys_to_sync.inspect(io)
      io << ", auto_delete_not_found_targets_after_days="
      @auto_delete_not_found_targets_after_days.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetResourceTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetResourceTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the resource target was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target's provider.
    member provider_arn : ::String, "ProviderArn", required: true

    # **Required.**
    # The type of resource provider.
    member provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, required: true

    # **Required.**
    # The status of the resource target.
    member status : (AWS::BackupExternal::ResourceTargetStatus | ::String), "Status", converter: AWS::BackupExternal::Converters::ResourceTargetStatus, required: true

    # **Required.**
    # The source of the resource target's backup configuration.
    member target_configuration_source : (AWS::BackupExternal::ResourceTargetConfigurationSource | ::String), "TargetConfigurationSource", converter: AWS::BackupExternal::Converters::ResourceTargetConfigurationSource, required: true

    # **Required.**
    # The type of resource target.
    member target_type : (AWS::BackupExternal::ResourceTargetType | ::String), "TargetType", converter: AWS::BackupExternal::Converters::ResourceTargetType, required: true

    # The identifier of the resource target in the external system.
    member external_identifier : ::String, "ExternalIdentifier"

    # The name of the resource target in the external system.
    member external_name : ::String, "ExternalName"

    # The date and time that the resource target was last synchronized with
    # its resource provider.
    member last_synced_at : ::Time, "LastSyncedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the resource target.
    member name : ::String, "Name"

    # The message describing the status of the resource target.
    member status_message : ::String, "StatusMessage"

    # The backup configuration for the resource target.
    member target_configuration : AWS::BackupExternal::ResourceTargetConfiguration::Type, "TargetConfiguration", converter: AWS::BackupExternal::ResourceTargetConfiguration

    # The metadata describing the resource target.
    member target_metadata : AWS::BackupExternal::ResourceTargetMetadata::Type, "TargetMetadata", converter: AWS::BackupExternal::ResourceTargetMetadata

    # The date and time that the resource target was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", provider_arn="
      @provider_arn.inspect(io)
      io << ", provider_type="
      @provider_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target_configuration_source="
      @target_configuration_source.inspect(io)
      io << ", target_type="
      @target_type.inspect(io)
      io << ", external_identifier="
      @external_identifier.inspect(io)
      io << ", external_name="
      @external_name.inspect(io)
      io << ", last_synced_at="
      @last_synced_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", target_metadata="
      @target_metadata.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListAppliancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAppliancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of appliance summaries.
    member appliances : ::Array(AWS::BackupExternal::ApplianceListMember), "Appliances", required: true

    # The token to use to retrieve the next page of results. If there are no
    # additional results, this value is not returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains information about a disk attached to an appliance node.
  class ListDisksDiskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the disk attached to the appliance node.
    member disk_identifier : ::String, "DiskIdentifier", required: true

    # **Required.**
    # The device path of the disk on the appliance node.
    member device_path : ::String, "DevicePath", required: true

    # **Required.**
    # The size of the disk, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes", required: true

    # **Required.**
    # The association status of the disk.
    member status : (AWS::BackupExternal::DiskStatus | ::String), "Status", converter: AWS::BackupExternal::Converters::DiskStatus, required: true

    # The date and time that the disk was associated with the appliance
    # node.
    member associated_at : ::Time, "AssociatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of storage provided by the disk.
    member disk_type : (AWS::BackupExternal::DiskType | ::String), "DiskType", converter: AWS::BackupExternal::Converters::DiskType

    define_shape_methods
  end

  class ListDisksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeArn"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDisksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of disks attached to the appliance node.
    member disks : ::Array(AWS::BackupExternal::ListDisksDiskSummary), "Disks", required: true

    # The token to use to retrieve the next page of results. If there are no
    # additional results, this value is not returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of nodes belonging to the appliance.
    member nodes : ::Array(AWS::BackupExternal::ApplianceNodeListMember), "Nodes", required: true

    # The token to use to retrieve the next page of results. If there are no
    # additional results, this value is not returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the appliance by which to filter the
    # results.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, http: {location: :query, wire: "applianceArn"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The resource provider type by which to filter the results.
    member resource_provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ResourceProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, ignore_serialize: true, http: {location: :query, wire: "resourceProviderType"}

    define_shape_methods
  end

  class ListResourceProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource provider summaries.
    member items : ::Array(AWS::BackupExternal::ResourceProviderListItem), "Items", required: true

    # The token to use to retrieve the next page of results. If there are no
    # additional results, this value is not returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The Amazon Resource Name (ARN) of the resource provider by which to
    # filter the results.
    member resource_provider_arn : ::String, "ResourceProviderArn", ignore_serialize: true, http: {location: :query, wire: "resourceProviderArn"}

    # The resource target type by which to filter the results.
    member resource_target_type : (AWS::BackupExternal::ResourceTargetType | ::String), "ResourceTargetType", converter: AWS::BackupExternal::Converters::ResourceTargetType, ignore_serialize: true, http: {location: :query, wire: "resourceTargetType"}

    define_shape_methods
  end

  class ListResourceTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource target summaries.
    member items : ::Array(AWS::BackupExternal::ResourceTargetListItem), "Items", required: true

    # The token to use to retrieve the next page of results. If there are no
    # additional results, this value is not returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::MssqlDatabaseRecoveryModel, MssqlDatabaseRecoveryModel,
    {Simple, "SIMPLE", ""},
    {Full, "FULL", ""},
    {BulkLogged, "BULK_LOGGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::NasProtocol, NasProtocol,
    {Nfs3, "NFS_3", ""},
    {Nfs41, "NFS_4_1", ""},
    {Smb, "SMB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::NodeHealthStatus, NodeHealthStatus,
    {Unknown, "UNKNOWN", ""},
    {Healthy, "HEALTHY", ""},
    {Warning, "WARNING", ""},
    {Critical, "CRITICAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::NodeManagementStatus, NodeManagementStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {PendingNodeAddition, "PENDING_NODE_ADDITION", ""},
    {Available, "AVAILABLE", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains a notification about an appliance or node.
  class Notification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The notification message.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class PutAgentUpgradeSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # **Required.**
    # Specifies whether automatic agent upgrades are enabled for the
    # appliance.
    member enable_auto_upgrade : ::Bool, "EnableAutoUpgrade", required: true

    member start_hour_utc : ::Int32, "StartHourUtc"

    member end_hour_utc : ::Int32, "EndHourUtc"

    define_shape_methods
  end

  class PutAgentUpgradeSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceProviderAgentComplianceStatus, ResourceProviderAgentComplianceStatus,
    {NonCompliant, "NON_COMPLIANT", ""},
    {UpToDate, "UP_TO_DATE", ""},
    {UpgradeAvailable, "UPGRADE_AVAILABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceProviderAgentUpgradeStatus, ResourceProviderAgentUpgradeStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The configuration for a resource provider, according to its type.
  module ResourceProviderConfiguration
    module Readers
      define_variant_readers(
        {as_mssql_server, Variants::MssqlServer, AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer},
        {as_nas_share, Variants::NasShare, AWS::BackupExternal::ResourceProviderConfigurationForNasShare},
        {as_oracledb_server, Variants::OracledbServer, AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer},
        {as_oracledb_cluster, Variants::OracledbCluster, AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster},
        {as_server_host, Variants::ServerHost, AWS::BackupExternal::ResourceProviderConfigurationForServerHost},
        {as_vmware_esxi, Variants::VmwareEsxi, AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi},
        {as_vmware_vcenter, Variants::VmwareVcenter, AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a Microsoft SQL Server.
      class MssqlServer
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer)
        end

        include Readers
        override_variant_reader(as_mssql_server, AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a network-attached storage (NAS) share.
      class NasShare
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForNasShare

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForNasShare)
        end

        include Readers
        override_variant_reader(as_nas_share, AWS::BackupExternal::ResourceProviderConfigurationForNasShare)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForNasShare.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an Oracle database server.
      class OracledbServer
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer)
        end

        include Readers
        override_variant_reader(as_oracledb_server, AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an Oracle database cluster.
      class OracledbCluster
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster)
        end

        include Readers
        override_variant_reader(as_oracledb_cluster, AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a server host.
      class ServerHost
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForServerHost

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForServerHost)
        end

        include Readers
        override_variant_reader(as_server_host, AWS::BackupExternal::ResourceProviderConfigurationForServerHost)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForServerHost.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a VMware ESXi host.
      class VmwareEsxi
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi)
        end

        include Readers
        override_variant_reader(as_vmware_esxi, AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a VMware vCenter Server.
      class VmwareVcenter
        getter value : AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter

        def initialize(@value : AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter)
        end

        include Readers
        override_variant_reader(as_vmware_vcenter, AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MssqlServer | Variants::NasShare | Variants::OracledbServer | Variants::OracledbCluster | Variants::ServerHost | Variants::VmwareEsxi | Variants::VmwareVcenter | Unknown

    define_variant_factories(
      {mssql_server, MssqlServer, AWS::BackupExternal::ResourceProviderConfigurationForMssqlServer},
      {nas_share, NasShare, AWS::BackupExternal::ResourceProviderConfigurationForNasShare},
      {oracledb_server, OracledbServer, AWS::BackupExternal::ResourceProviderConfigurationForOracledbServer},
      {oracledb_cluster, OracledbCluster, AWS::BackupExternal::ResourceProviderConfigurationForOracledbCluster},
      {server_host, ServerHost, AWS::BackupExternal::ResourceProviderConfigurationForServerHost},
      {vmware_esxi, VmwareEsxi, AWS::BackupExternal::ResourceProviderConfigurationForVmwareEsxi},
      {vmware_vcenter, VmwareVcenter, AWS::BackupExternal::ResourceProviderConfigurationForVmwareVcenter},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "MssqlServer"     then Variants::MssqlServer.new(pull)
                 when "NasShare"        then Variants::NasShare.new(pull)
                 when "OracledbServer"  then Variants::OracledbServer.new(pull)
                 when "OracledbCluster" then Variants::OracledbCluster.new(pull)
                 when "ServerHost"      then Variants::ServerHost.new(pull)
                 when "VmwareEsxi"      then Variants::VmwareEsxi.new(pull)
                 when "VmwareVcenter"   then Variants::VmwareVcenter.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceProviderConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceProviderConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::MssqlServer     then "MssqlServer"
              in Variants::NasShare        then "NasShare"
              in Variants::OracledbServer  then "OracledbServer"
              in Variants::OracledbCluster then "OracledbCluster"
              in Variants::ServerHost      then "ServerHost"
              in Variants::VmwareEsxi      then "VmwareEsxi"
              in Variants::VmwareVcenter   then "VmwareVcenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupExternal::ResourceProviderConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::BackupExternal::ResourceProviderConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupExternal::ResourceProviderConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupExternal::ResourceProviderConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupExternal::ResourceProviderConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for a Microsoft SQL Server.
  class ResourceProviderConfigurationForMssqlServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint : ::String, "Endpoint", required: true

    define_shape_methods
  end

  # The configuration for a network-attached storage (NAS) share.
  class ResourceProviderConfigurationForNasShare
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # NAS share path (e.g., "10.0.0.1:/nfs_share" or
    # "//10.0.0.1/smb_share").
    member share_path : ::String, "SharePath", required: true

    # **Required.**
    # The network protocol used to access the network-attached storage (NAS)
    # share.
    member protocol : (AWS::BackupExternal::NasProtocol | ::String), "Protocol", converter: AWS::BackupExternal::Converters::NasProtocol, required: true

    define_shape_methods
  end

  # The configuration for an Oracle database cluster.
  class ResourceProviderConfigurationForOracledbCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # SCAN endpoint used to connect to the cluster.
    member endpoint : ::String, "Endpoint", required: true

    # Alternative endpoint used if the SCAN endpoint is not directly
    # reachable.
    member alternative_endpoint : ::String, "AlternativeEndpoint"

    define_shape_methods
  end

  # The configuration for an Oracle database server.
  class ResourceProviderConfigurationForOracledbServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint : ::String, "Endpoint", required: true

    define_shape_methods
  end

  # The configuration for a server host.
  class ResourceProviderConfigurationForServerHost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint : ::String, "Endpoint", required: true

    define_shape_methods
  end

  # The configuration for a VMware ESXi host.
  class ResourceProviderConfigurationForVmwareEsxi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint : ::String, "Endpoint", required: true

    # Maximum number of concurrent backup streams per datastore.
    member max_concurrent_streams_per_datastore : ::Int32, "MaxConcurrentStreamsPerDatastore"

    # Minimum percentage of free datastore space required for a backup to
    # proceed. Only one of percentage or GB may be passed.
    member min_free_datastore_space_for_backup_percentage : ::Float64, "MinFreeDatastoreSpaceForBackupPercentage", converter: AWS::JSON::Float64Converter

    # Minimum GB of free datastore space required for a backup to proceed.
    # Only one of percentage or GB may be passed.
    member min_free_datastore_space_for_backup_gb : ::Float64, "MinFreeDatastoreSpaceForBackupGB", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration for a VMware vCenter Server.
  class ResourceProviderConfigurationForVmwareVcenter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint : ::String, "Endpoint", required: true

    # Maximum number of concurrent backup streams per datastore.
    member max_concurrent_streams_per_datastore : ::Int32, "MaxConcurrentStreamsPerDatastore"

    # Minimum percentage of free datastore space required for a backup to
    # proceed. Only one of percentage or GB may be passed.
    member min_free_datastore_space_for_backup_percentage : ::Float64, "MinFreeDatastoreSpaceForBackupPercentage", converter: AWS::JSON::Float64Converter

    # Minimum GB of free datastore space required for a backup to proceed.
    # Only one of percentage or GB may be passed.
    member min_free_datastore_space_for_backup_gb : ::Float64, "MinFreeDatastoreSpaceForBackupGB", converter: AWS::JSON::Float64Converter

    # Maximum number of VMs that can be backed up concurrently from a
    # vCenter.
    member max_concurrent_vm_backups : ::Int32, "MaxConcurrentVmBackups"

    define_shape_methods
  end

  # Contains summary information about a resource provider.
  class ResourceProviderListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the resource provider was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of resource provider.
    member provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, required: true

    # **Required.**
    # The status of the resource provider.
    member status : (AWS::BackupExternal::ResourceProviderStatus | ::String), "Status", converter: AWS::BackupExternal::Converters::ResourceProviderStatus, required: true

    # The compliance status of the resource provider's agent version.
    member agent_compliance_status : (AWS::BackupExternal::ResourceProviderAgentComplianceStatus | ::String), "AgentComplianceStatus", converter: AWS::BackupExternal::Converters::ResourceProviderAgentComplianceStatus

    # The status of the resource provider's agent upgrade.
    member agent_upgrade_status : (AWS::BackupExternal::ResourceProviderAgentUpgradeStatus | ::String), "AgentUpgradeStatus", converter: AWS::BackupExternal::Converters::ResourceProviderAgentUpgradeStatus

    # The message describing the status of the resource provider's agent
    # upgrade.
    member agent_upgrade_status_message : ::String, "AgentUpgradeStatusMessage"

    # The current version of the resource provider's agent.
    member agent_version_current : ::String, "AgentVersionCurrent"

    # The latest version of the agent available for the resource provider.
    member agent_version_latest : ::String, "AgentVersionLatest"

    # The date and time that the resource provider's most recent
    # synchronization started.
    member last_sync_started_at : ::Time, "LastSyncStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the resource provider's most recent
    # synchronization completed.
    member last_sync_completed_at : ::Time, "LastSyncCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the resource provider.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    # to access the resource provider.
    member secret_configuration_arn : ::String, "SecretConfigurationArn"

    # The message describing the status of the resource provider.
    member status_message : ::String, "StatusMessage"

    # The date and time that the resource provider was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains metadata about a resource provider, according to its type.
  module ResourceProviderMetadata
    module Readers
      define_variant_readers(
        {as_mssql_server, Variants::MssqlServer, AWS::BackupExternal::ResourceProviderMetadataForMssqlServer},
        {as_nas_share, Variants::NasShare, AWS::BackupExternal::ResourceProviderMetadataForNasShare},
        {as_oracledb_server, Variants::OracledbServer, AWS::BackupExternal::ResourceProviderMetadataForOracledbServer},
        {as_oracledb_cluster, Variants::OracledbCluster, AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster},
        {as_server_host, Variants::ServerHost, AWS::BackupExternal::ResourceProviderMetadataForServerHost},
        {as_vmware_esxi, Variants::VmwareEsxi, AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi},
        {as_vmware_vcenter, Variants::VmwareVcenter, AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The metadata for a Microsoft SQL Server.
      class MssqlServer
        getter value : AWS::BackupExternal::ResourceProviderMetadataForMssqlServer

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForMssqlServer)
        end

        include Readers
        override_variant_reader(as_mssql_server, AWS::BackupExternal::ResourceProviderMetadataForMssqlServer)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForMssqlServer.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a network-attached storage (NAS) share.
      class NasShare
        getter value : AWS::BackupExternal::ResourceProviderMetadataForNasShare

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForNasShare)
        end

        include Readers
        override_variant_reader(as_nas_share, AWS::BackupExternal::ResourceProviderMetadataForNasShare)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForNasShare.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for an Oracle database server.
      class OracledbServer
        getter value : AWS::BackupExternal::ResourceProviderMetadataForOracledbServer

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForOracledbServer)
        end

        include Readers
        override_variant_reader(as_oracledb_server, AWS::BackupExternal::ResourceProviderMetadataForOracledbServer)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForOracledbServer.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for an Oracle database cluster.
      class OracledbCluster
        getter value : AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster)
        end

        include Readers
        override_variant_reader(as_oracledb_cluster, AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a server host.
      class ServerHost
        getter value : AWS::BackupExternal::ResourceProviderMetadataForServerHost

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForServerHost)
        end

        include Readers
        override_variant_reader(as_server_host, AWS::BackupExternal::ResourceProviderMetadataForServerHost)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForServerHost.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a VMware ESXi host.
      class VmwareEsxi
        getter value : AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi)
        end

        include Readers
        override_variant_reader(as_vmware_esxi, AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a VMware vCenter Server.
      class VmwareVcenter
        getter value : AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter

        def initialize(@value : AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter)
        end

        include Readers
        override_variant_reader(as_vmware_vcenter, AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MssqlServer | Variants::NasShare | Variants::OracledbServer | Variants::OracledbCluster | Variants::ServerHost | Variants::VmwareEsxi | Variants::VmwareVcenter | Unknown

    define_variant_factories(
      {mssql_server, MssqlServer, AWS::BackupExternal::ResourceProviderMetadataForMssqlServer},
      {nas_share, NasShare, AWS::BackupExternal::ResourceProviderMetadataForNasShare},
      {oracledb_server, OracledbServer, AWS::BackupExternal::ResourceProviderMetadataForOracledbServer},
      {oracledb_cluster, OracledbCluster, AWS::BackupExternal::ResourceProviderMetadataForOracledbCluster},
      {server_host, ServerHost, AWS::BackupExternal::ResourceProviderMetadataForServerHost},
      {vmware_esxi, VmwareEsxi, AWS::BackupExternal::ResourceProviderMetadataForVmwareEsxi},
      {vmware_vcenter, VmwareVcenter, AWS::BackupExternal::ResourceProviderMetadataForVmwareVcenter},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "MssqlServer"     then Variants::MssqlServer.new(pull)
                 when "NasShare"        then Variants::NasShare.new(pull)
                 when "OracledbServer"  then Variants::OracledbServer.new(pull)
                 when "OracledbCluster" then Variants::OracledbCluster.new(pull)
                 when "ServerHost"      then Variants::ServerHost.new(pull)
                 when "VmwareEsxi"      then Variants::VmwareEsxi.new(pull)
                 when "VmwareVcenter"   then Variants::VmwareVcenter.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceProviderMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceProviderMetadata",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::MssqlServer     then "MssqlServer"
              in Variants::NasShare        then "NasShare"
              in Variants::OracledbServer  then "OracledbServer"
              in Variants::OracledbCluster then "OracledbCluster"
              in Variants::ServerHost      then "ServerHost"
              in Variants::VmwareEsxi      then "VmwareEsxi"
              in Variants::VmwareVcenter   then "VmwareVcenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupExternal::ResourceProviderMetadata::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::BackupExternal::ResourceProviderMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupExternal::ResourceProviderMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupExternal::ResourceProviderMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupExternal::ResourceProviderMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains metadata about a Microsoft SQL Server.
  class ResourceProviderMetadataForMssqlServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of databases on the resource provider.
    member database_count : ::Int32, "DatabaseCount"

    # The number of Microsoft SQL Server instances on the resource provider.
    member instance_count : ::Int32, "InstanceCount"

    # The name of the operating system on the resource provider.
    member os_name : ::String, "OsName"

    # The type of operating system on the resource provider.
    member os_type : ::String, "OsType"

    define_shape_methods
  end

  # Contains metadata about a network-attached storage (NAS) share.
  class ResourceProviderMetadataForNasShare
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata about an Oracle database cluster.
  class ResourceProviderMetadataForOracledbCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of nodes in the Oracle database cluster.
    member cluster_node_count : ::Int32, "ClusterNodeCount"

    # The number of databases on the resource provider.
    member database_count : ::Int32, "DatabaseCount"

    define_shape_methods
  end

  # Contains metadata about an Oracle database server.
  class ResourceProviderMetadataForOracledbServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of databases on the resource provider.
    member database_count : ::Int32, "DatabaseCount"

    # The name of the operating system on the resource provider.
    member os_name : ::String, "OsName"

    # The software version of the Oracle database.
    member software_version : ::String, "SoftwareVersion"

    define_shape_methods
  end

  # Contains metadata about a server host.
  class ResourceProviderMetadataForServerHost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical size of the server host, in bytes.
    member logical_size_in_bytes : ::Int64, "LogicalSizeInBytes"

    # The name of the operating system on the resource provider.
    member os_name : ::String, "OsName"

    # The type of operating system on the resource provider.
    member os_type : ::String, "OsType"

    define_shape_methods
  end

  # Contains metadata about a VMware ESXi host.
  class ResourceProviderMetadataForVmwareEsxi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata about a VMware vCenter Server.
  class ResourceProviderMetadataForVmwareVcenter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceProviderStatus, ResourceProviderStatus,
    {Deleting, "DELETING", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
    {Migrating, "MIGRATING", ""},
    {MigrationFailed, "MIGRATION_FAILED", ""},
    {Syncing, "SYNCING", ""},
    {SyncCompleted, "SYNC_COMPLETED", ""},
    {SyncFailed, "SYNC_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceProviderType, ResourceProviderType,
    {MssqlServer, "MSSQL_SERVER", ""},
    {NasShare, "NAS_SHARE", ""},
    {OracledbServer, "ORACLEDB_SERVER", ""},
    {OracledbCluster, "ORACLEDB_CLUSTER", ""},
    {ServerHost, "SERVER_HOST", ""},
    {VmwareEsxi, "VMWARE_ESXI", ""},
    {VmwareVcenter, "VMWARE_VCENTER", ""},
  )

  # The backup configuration for a resource target, according to its type.
  module ResourceTargetConfiguration
    module Readers
      define_variant_readers(
        {as_mssql_database, Variants::MssqlDatabase, AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase},
        {as_nas_filesystem, Variants::NasFilesystem, AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem},
        {as_oracledb_database, Variants::OracledbDatabase, AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase},
        {as_server_filesystem, Variants::ServerFilesystem, AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem},
        {as_vmware_vm, Variants::VmwareVm, AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The backup configuration for a Microsoft SQL Server database.
      class MssqlDatabase
        getter value : AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase

        def initialize(@value : AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase)
        end

        include Readers
        override_variant_reader(as_mssql_database, AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a network-attached storage (NAS)
      # filesystem.
      class NasFilesystem
        getter value : AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem

        def initialize(@value : AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem)
        end

        include Readers
        override_variant_reader(as_nas_filesystem, AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for an Oracle database.
      class OracledbDatabase
        getter value : AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase

        def initialize(@value : AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase)
        end

        include Readers
        override_variant_reader(as_oracledb_database, AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a server filesystem.
      class ServerFilesystem
        getter value : AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem

        def initialize(@value : AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem)
        end

        include Readers
        override_variant_reader(as_server_filesystem, AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a VMware virtual machine.
      class VmwareVm
        getter value : AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm

        def initialize(@value : AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm)
        end

        include Readers
        override_variant_reader(as_vmware_vm, AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MssqlDatabase | Variants::NasFilesystem | Variants::OracledbDatabase | Variants::ServerFilesystem | Variants::VmwareVm | Unknown

    define_variant_factories(
      {mssql_database, MssqlDatabase, AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase},
      {nas_filesystem, NasFilesystem, AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem},
      {oracledb_database, OracledbDatabase, AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase},
      {server_filesystem, ServerFilesystem, AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem},
      {vmware_vm, VmwareVm, AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "MssqlDatabase"    then Variants::MssqlDatabase.new(pull)
                 when "NasFilesystem"    then Variants::NasFilesystem.new(pull)
                 when "OracledbDatabase" then Variants::OracledbDatabase.new(pull)
                 when "ServerFilesystem" then Variants::ServerFilesystem.new(pull)
                 when "VmwareVm"         then Variants::VmwareVm.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceTargetConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceTargetConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::MssqlDatabase    then "MssqlDatabase"
              in Variants::NasFilesystem    then "NasFilesystem"
              in Variants::OracledbDatabase then "OracledbDatabase"
              in Variants::ServerFilesystem then "ServerFilesystem"
              in Variants::VmwareVm         then "VmwareVm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupExternal::ResourceTargetConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::BackupExternal::ResourceTargetConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupExternal::ResourceTargetConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupExternal::ResourceTargetConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupExternal::ResourceTargetConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The backup configuration for a Microsoft SQL Server database.
  class ResourceTargetConfigurationForMssqlDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A required threshold, in days, that decides whether a backup job takes
    # a full or an incremental backup. When an on-demand or scheduled backup
    # job runs, the job takes a full backup if the target's most recent full
    # backup is older than this many days; otherwise it takes an incremental
    # backup, falling back to a full backup if an incremental is not
    # possible.
    member full_backup_after_days : ::Int32, "FullBackupAfterDays", required: true

    # **Required.**
    # Whether to take a copy-only backup, which does not disturb the normal
    # backup sequence (it does not reset the differential base or truncate
    # the transaction log). Used during migration from another backup
    # solution.
    member is_copy_only_full : ::Bool, "IsCopyOnlyFull", required: true

    # An optional schedule expression that decides whether a backup job
    # takes a full or an incremental backup. When a backup job runs, the job
    # takes a full backup if none has been taken since the most recent point
    # this expression matched. It is evaluated alongside
    # `FullBackupAfterDays`; if either matches, a full backup is taken. This
    # is not a backup schedule and does not start backup jobs. Only cron
    # expressions are supported. Example: `cron(0 3 ? * SUN *)` for every
    # Sunday at 03:00 UTC.
    member full_backup_after_schedule_expression : ::String, "FullBackupAfterScheduleExpression"

    # Number of parallel streams to use for the backup.
    member backup_stream_count : ::Int32, "BackupStreamCount"

    # If log backup is enabled, the frequency for log backup in minutes
    member log_backup_frequency_in_minutes : ::Int32, "LogBackupFrequencyInMinutes"

    define_shape_methods
  end

  # The backup configuration for a network-attached storage (NAS)
  # filesystem.
  class ResourceTargetConfigurationForNasFilesystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether unencrypted data transfer is allowed for the
    # network-attached storage (NAS) filesystem.
    member allow_unencrypted_data_transfer : ::Bool, "AllowUnencryptedDataTransfer", required: true

    define_shape_methods
  end

  # The backup configuration for an Oracle database.
  class ResourceTargetConfigurationForOracledbDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A required threshold, in days, that decides whether a backup job takes
    # a full or an incremental backup. When an on-demand or scheduled backup
    # job runs, the job takes a full backup if the target's most recent full
    # backup is older than this many days; otherwise it takes an incremental
    # backup, falling back to a full backup if an incremental is not
    # possible.
    member full_backup_after_days : ::Int32, "FullBackupAfterDays", required: true

    # An optional schedule expression that decides whether a backup job
    # takes a full or an incremental backup. When a backup job runs, the job
    # takes a full backup if none has been taken since the most recent point
    # this expression matched. It is evaluated alongside
    # `FullBackupAfterDays`; if either matches, a full backup is taken. This
    # is not a backup schedule and does not start backup jobs. Only cron
    # expressions are supported. Example: `cron(0 3 ? * SUN *)` for every
    # Sunday at 03:00 UTC.
    member full_backup_after_schedule_expression : ::String, "FullBackupAfterScheduleExpression"

    # The number of backup channels to use for the Oracle database.
    member backup_channel_count : ::Int32, "BackupChannelCount"

    # Hostname of the node to use as the backup leader.
    member backup_node_host_name : ::String, "BackupNodeHostName"

    # If log backup is enabled, the frequency for log backup in minutes
    member log_backup_frequency_in_minutes : ::Int32, "LogBackupFrequencyInMinutes"

    # The log retention period for the host in hours.
    member log_retention_on_host_in_hours : ::Int32, "LogRetentionOnHostInHours"

    define_shape_methods
  end

  # The backup configuration for a server filesystem.
  class ResourceTargetConfigurationForServerFilesystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member backup_consistency : (AWS::BackupExternal::ServerFilesystemBackupConsistency | ::String), "BackupConsistency", converter: AWS::BackupExternal::Converters::ServerFilesystemBackupConsistency

    member post_backup_script : AWS::BackupExternal::ServerFilesystemPostBackupScript, "PostBackupScript"

    member pre_backup_script : AWS::BackupExternal::ServerFilesystemPreBackupScript, "PreBackupScript"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_consistency="
      @backup_consistency.inspect(io)
      io << ", post_backup_script="
      io << "[REDACTED]"
      io << ", pre_backup_script="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The backup configuration for a VMware virtual machine.
  class ResourceTargetConfigurationForVmwareVm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The consistency behavior for the VMware virtual machine backup.
    member backup_consistency : (AWS::BackupExternal::VmwareVmBackupConsistency | ::String), "BackupConsistency", converter: AWS::BackupExternal::Converters::VmwareVmBackupConsistency

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceTargetConfigurationSource, ResourceTargetConfigurationSource,
    {Provider, "PROVIDER", ""},
    {Target, "TARGET", ""},
  )

  # The default backup configurations for resource targets associated with a
  # resource provider, by target type.
  class ResourceTargetConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default backup configuration for a Microsoft SQL Server database.
    member mssql_database : AWS::BackupExternal::ResourceTargetConfigurationForMssqlDatabase, "MssqlDatabase"

    # The default backup configuration for a network-attached storage (NAS)
    # filesystem.
    member nas_filesystem : AWS::BackupExternal::ResourceTargetConfigurationForNasFilesystem, "NasFilesystem"

    # The default backup configuration for an Oracle database.
    member oracledb_database : AWS::BackupExternal::ResourceTargetConfigurationForOracledbDatabase, "OracledbDatabase"

    # The default backup configuration for a server filesystem.
    member server_filesystem : AWS::BackupExternal::ResourceTargetConfigurationForServerFilesystem, "ServerFilesystem"

    # The default backup configuration for a VMware virtual machine.
    member vmware_vm : AWS::BackupExternal::ResourceTargetConfigurationForVmwareVm, "VmwareVm"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mssql_database="
      @mssql_database.inspect(io)
      io << ", nas_filesystem="
      @nas_filesystem.inspect(io)
      io << ", oracledb_database="
      @oracledb_database.inspect(io)
      io << ", server_filesystem="
      io << "[REDACTED]"
      io << ", vmware_vm="
      @vmware_vm.inspect(io)
      io << ">"
    end
  end

  # Contains summary information about a resource target.
  class ResourceTargetListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the resource target was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target's provider.
    member provider_arn : ::String, "ProviderArn", required: true

    # **Required.**
    # The type of resource provider.
    member provider_type : (AWS::BackupExternal::ResourceProviderType | ::String), "ProviderType", converter: AWS::BackupExternal::Converters::ResourceProviderType, required: true

    # **Required.**
    # The status of the resource target.
    member status : (AWS::BackupExternal::ResourceTargetStatus | ::String), "Status", converter: AWS::BackupExternal::Converters::ResourceTargetStatus, required: true

    # **Required.**
    # The type of resource target.
    member target_type : (AWS::BackupExternal::ResourceTargetType | ::String), "TargetType", converter: AWS::BackupExternal::Converters::ResourceTargetType, required: true

    # The identifier of the resource target in the external system.
    member external_identifier : ::String, "ExternalIdentifier"

    # The name of the resource target in the external system.
    member external_name : ::String, "ExternalName"

    # The date and time that the resource target was last synchronized with
    # its resource provider.
    member last_synced_at : ::Time, "LastSyncedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the resource target.
    member name : ::String, "Name"

    # The message describing the status of the resource target.
    member status_message : ::String, "StatusMessage"

    # The date and time that the resource target was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains metadata about a resource target, according to its type.
  module ResourceTargetMetadata
    module Readers
      define_variant_readers(
        {as_mssql_database, Variants::MssqlDatabase, AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase},
        {as_nas_filesystem, Variants::NasFilesystem, AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem},
        {as_oracledb_database, Variants::OracledbDatabase, AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase},
        {as_server_filesystem, Variants::ServerFilesystem, AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem},
        {as_vmware_vm, Variants::VmwareVm, AWS::BackupExternal::ResourceTargetMetadataForVmwareVm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The metadata for a Microsoft SQL Server database.
      class MssqlDatabase
        getter value : AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase

        def initialize(@value : AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase)
        end

        include Readers
        override_variant_reader(as_mssql_database, AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a network-attached storage (NAS) filesystem.
      class NasFilesystem
        getter value : AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem

        def initialize(@value : AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem)
        end

        include Readers
        override_variant_reader(as_nas_filesystem, AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for an Oracle database.
      class OracledbDatabase
        getter value : AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase

        def initialize(@value : AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase)
        end

        include Readers
        override_variant_reader(as_oracledb_database, AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a server filesystem.
      class ServerFilesystem
        getter value : AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem

        def initialize(@value : AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem)
        end

        include Readers
        override_variant_reader(as_server_filesystem, AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metadata for a VMware virtual machine.
      class VmwareVm
        getter value : AWS::BackupExternal::ResourceTargetMetadataForVmwareVm

        def initialize(@value : AWS::BackupExternal::ResourceTargetMetadataForVmwareVm)
        end

        include Readers
        override_variant_reader(as_vmware_vm, AWS::BackupExternal::ResourceTargetMetadataForVmwareVm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::ResourceTargetMetadataForVmwareVm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MssqlDatabase | Variants::NasFilesystem | Variants::OracledbDatabase | Variants::ServerFilesystem | Variants::VmwareVm | Unknown

    define_variant_factories(
      {mssql_database, MssqlDatabase, AWS::BackupExternal::ResourceTargetMetadataForMssqlDatabase},
      {nas_filesystem, NasFilesystem, AWS::BackupExternal::ResourceTargetMetadataForNasFilesystem},
      {oracledb_database, OracledbDatabase, AWS::BackupExternal::ResourceTargetMetadataForOracledbDatabase},
      {server_filesystem, ServerFilesystem, AWS::BackupExternal::ResourceTargetMetadataForServerFilesystem},
      {vmware_vm, VmwareVm, AWS::BackupExternal::ResourceTargetMetadataForVmwareVm},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "MssqlDatabase"    then Variants::MssqlDatabase.new(pull)
                 when "NasFilesystem"    then Variants::NasFilesystem.new(pull)
                 when "OracledbDatabase" then Variants::OracledbDatabase.new(pull)
                 when "ServerFilesystem" then Variants::ServerFilesystem.new(pull)
                 when "VmwareVm"         then Variants::VmwareVm.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceTargetMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceTargetMetadata",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::MssqlDatabase    then "MssqlDatabase"
              in Variants::NasFilesystem    then "NasFilesystem"
              in Variants::OracledbDatabase then "OracledbDatabase"
              in Variants::ServerFilesystem then "ServerFilesystem"
              in Variants::VmwareVm         then "VmwareVm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupExternal::ResourceTargetMetadata::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::BackupExternal::ResourceTargetMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupExternal::ResourceTargetMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupExternal::ResourceTargetMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupExternal::ResourceTargetMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains metadata about a Microsoft SQL Server database.
  class ResourceTargetMetadataForMssqlDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compatibility level of the Microsoft SQL Server database.
    member compatibility_level : ::String, "CompatibilityLevel"

    # The name of the database.
    member database_name : ::String, "DatabaseName"

    # The identifier of the database.
    member database_identifier : ::String, "DatabaseIdentifier"

    # The FILESTREAM status of the Microsoft SQL Server database.
    member filestream_status : ::String, "FilestreamStatus"

    # The name of the Microsoft SQL Server instance that contains the
    # database.
    member instance_name : ::String, "InstanceName"

    # Specifies whether the database is a system database.
    member is_system_db : ::Bool, "IsSystemDb"

    # The logical size of the database, in bytes.
    member logical_size_in_bytes : ::Int64, "LogicalSizeInBytes"

    # The recovery model of the Microsoft SQL Server database.
    member recovery_model : (AWS::BackupExternal::MssqlDatabaseRecoveryModel | ::String), "RecoveryModel", converter: AWS::BackupExternal::Converters::MssqlDatabaseRecoveryModel

    # The software version of Microsoft SQL Server.
    member software_version : ::String, "SoftwareVersion"

    # Specifies whether transparent data encryption is enabled for the
    # database.
    member transparent_data_encryption_enabled : ::Bool, "TransparentDataEncryptionEnabled"

    define_shape_methods
  end

  # Contains metadata about a network-attached storage (NAS) filesystem.
  class ResourceTargetMetadataForNasFilesystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata about an Oracle database.
  class ResourceTargetMetadataForOracledbDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the database.
    member database_name : ::String, "DatabaseName"

    # The identifier of the database.
    member database_identifier : ::String, "DatabaseIdentifier"

    # The logical size of the database, in bytes.
    member logical_size_in_bytes : ::Int64, "LogicalSizeInBytes"

    # The software version of the Oracle database.
    member software_version : ::String, "SoftwareVersion"

    # Specifies whether transparent data encryption is enabled for the
    # database.
    member transparent_data_encryption_enabled : ::Bool, "TransparentDataEncryptionEnabled"

    define_shape_methods
  end

  # Contains metadata about a server filesystem.
  class ResourceTargetMetadataForServerFilesystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata about a VMware virtual machine.
  class ResourceTargetMetadataForVmwareVm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of guest operating system on the virtual machine.
    member guest_os_type : ::String, "GuestOsType"

    # The IP address of the virtual machine.
    member ip_address : ::String, "IpAddress"

    # The logical size of the virtual machine, in bytes.
    member logical_size_in_bytes : ::Int64, "LogicalSizeInBytes"

    # The path of the resource pool that contains the virtual machine.
    member resource_pool_path : ::String, "ResourcePoolPath"

    # The virtual hardware version of the virtual machine.
    member virtual_hardware_version : ::String, "VirtualHardwareVersion"

    # The path of the folder that contains the virtual machine.
    member vm_folder_path : ::String, "VmFolderPath"

    # The name of the virtual machine.
    member vm_name : ::String, "VmName"

    member vm_mo_id : ::String, "VmMoId"

    # The status of VMware Tools on the virtual machine.
    member vmware_tools_status : ::String, "VmwareToolsStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceTargetStatus, ResourceTargetStatus,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {NotFound, "NOT_FOUND", ""},
    {Deleting, "DELETING", ""},
    {Migrating, "MIGRATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ResourceTargetType, ResourceTargetType,
    {MssqlDatabase, "MSSQL_DATABASE", ""},
    {NasFilesystem, "NAS_FILESYSTEM", ""},
    {OracledbDatabase, "ORACLEDB_DATABASE", ""},
    {ServerFilesystem, "SERVER_FILESYSTEM", ""},
    {VmwareVm, "VMWARE_VM", ""},
  )

  # Backup consistency behavior for a server filesystem backup.
  # CRASH_CONSISTENT_* is only applicable to Windows servers.
  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ServerFilesystemBackupConsistency, ServerFilesystemBackupConsistency,
    {NonConsistent, "NON_CONSISTENT", ""},
    {CrashConsistent, "CRASH_CONSISTENT", ""},
    {CrashConsistentFallbackToNonConsistent, "CRASH_CONSISTENT_FALLBACK_TO_NON_CONSISTENT", ""},
  )

  # Script to run after a backup.
  class ServerFilesystemPostBackupScript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member script_path : ::String, "ScriptPath", required: true

    # The parameters to pass to the backup script.
    member script_params : ::String, "ScriptParams"

    # The timeout for the backup script, in minutes.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " script_path="
      io << "[REDACTED]"
      io << ", script_params="
      io << "[REDACTED]"
      io << ", timeout_in_minutes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Script to run before a backup.
  class ServerFilesystemPreBackupScript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to continue the backup if the pre-backup script
    # fails.
    member continue_backup_on_script_failure : ::Bool, "ContinueBackupOnScriptFailure", required: true

    # **Required.**
    member script_path : ::String, "ScriptPath", required: true

    # The parameters to pass to the backup script.
    member script_params : ::String, "ScriptParams"

    # The timeout for the backup script, in minutes.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " continue_backup_on_script_failure="
      io << "[REDACTED]"
      io << ", script_path="
      io << "[REDACTED]"
      io << ", script_params="
      io << "[REDACTED]"
      io << ", timeout_in_minutes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Type of the resource that ResourceId identifies.
    member resource_type : (AWS::BackupExternal::ServiceQuotaResourceType | ::String), "ResourceType", converter: AWS::BackupExternal::Converters::ServiceQuotaResourceType

    # Identifier of the resource the quota is counted within. For a
    # per-account quota, the account ID.
    member resource_id : ::String, "ResourceId"

    # Service code of the originating service.
    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # The request would exceed a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Types of resource a ServiceQuotaExceededException's ResourceId can
  # identify.
  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::ServiceQuotaResourceType, ServiceQuotaResourceType,
    {Account, "ACCOUNT", ""},
  )

  # The backup configuration for a workload used to calculate appliance sizing
  # recommendations.
  module SizingBackupConfiguration
    module Readers
      define_variant_readers(
        {as_vmware_vm, Variants::VmwareVm, AWS::BackupExternal::SizingStandardBackupConfiguration},
        {as_mssql_database, Variants::MssqlDatabase, AWS::BackupExternal::SizingDatabaseBackupConfiguration},
        {as_oracle_database, Variants::OracleDatabase, AWS::BackupExternal::SizingDatabaseBackupConfiguration},
        {as_nas, Variants::Nas, AWS::BackupExternal::SizingNasBackupConfiguration},
        {as_physical_server, Variants::PhysicalServer, AWS::BackupExternal::SizingStandardBackupConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The backup configuration for a VMware virtual machine workload.
      class VmwareVm
        getter value : AWS::BackupExternal::SizingStandardBackupConfiguration

        def initialize(@value : AWS::BackupExternal::SizingStandardBackupConfiguration)
        end

        include Readers
        override_variant_reader(as_vmware_vm, AWS::BackupExternal::SizingStandardBackupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::SizingStandardBackupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a Microsoft SQL Server database workload.
      class MssqlDatabase
        getter value : AWS::BackupExternal::SizingDatabaseBackupConfiguration

        def initialize(@value : AWS::BackupExternal::SizingDatabaseBackupConfiguration)
        end

        include Readers
        override_variant_reader(as_mssql_database, AWS::BackupExternal::SizingDatabaseBackupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::SizingDatabaseBackupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for an Oracle database workload.
      class OracleDatabase
        getter value : AWS::BackupExternal::SizingDatabaseBackupConfiguration

        def initialize(@value : AWS::BackupExternal::SizingDatabaseBackupConfiguration)
        end

        include Readers
        override_variant_reader(as_oracle_database, AWS::BackupExternal::SizingDatabaseBackupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::SizingDatabaseBackupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a network-attached storage (NAS)
      # workload.
      class Nas
        getter value : AWS::BackupExternal::SizingNasBackupConfiguration

        def initialize(@value : AWS::BackupExternal::SizingNasBackupConfiguration)
        end

        include Readers
        override_variant_reader(as_nas, AWS::BackupExternal::SizingNasBackupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::SizingNasBackupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The backup configuration for a physical server workload.
      class PhysicalServer
        getter value : AWS::BackupExternal::SizingStandardBackupConfiguration

        def initialize(@value : AWS::BackupExternal::SizingStandardBackupConfiguration)
        end

        include Readers
        override_variant_reader(as_physical_server, AWS::BackupExternal::SizingStandardBackupConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupExternal::SizingStandardBackupConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VmwareVm | Variants::MssqlDatabase | Variants::OracleDatabase | Variants::Nas | Variants::PhysicalServer | Unknown

    define_variant_factories(
      {vmware_vm, VmwareVm, AWS::BackupExternal::SizingStandardBackupConfiguration},
      {mssql_database, MssqlDatabase, AWS::BackupExternal::SizingDatabaseBackupConfiguration},
      {oracle_database, OracleDatabase, AWS::BackupExternal::SizingDatabaseBackupConfiguration},
      {nas, Nas, AWS::BackupExternal::SizingNasBackupConfiguration},
      {physical_server, PhysicalServer, AWS::BackupExternal::SizingStandardBackupConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "VmwareVm"       then Variants::VmwareVm.new(pull)
                 when "MssqlDatabase"  then Variants::MssqlDatabase.new(pull)
                 when "OracleDatabase" then Variants::OracleDatabase.new(pull)
                 when "Nas"            then Variants::Nas.new(pull)
                 when "PhysicalServer" then Variants::PhysicalServer.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SizingBackupConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SizingBackupConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::VmwareVm       then "VmwareVm"
              in Variants::MssqlDatabase  then "MssqlDatabase"
              in Variants::OracleDatabase then "OracleDatabase"
              in Variants::Nas            then "Nas"
              in Variants::PhysicalServer then "PhysicalServer"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupExternal::SizingBackupConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::BackupExternal::SizingBackupConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupExternal::SizingBackupConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupExternal::SizingBackupConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupExternal::SizingBackupConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes a backup rule used to calculate appliance sizing
  # recommendations.
  class SizingBackupRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The interval between backups, in the units specified by
    # `FrequencyUnit`. Specify `Frequency` and `FrequencyUnit` together.
    member frequency : ::Int32, "Frequency"

    # The unit of the backup frequency specified by `Frequency`.
    member frequency_unit : (AWS::BackupExternal::SizingIntervalUnit | ::String), "FrequencyUnit", converter: AWS::BackupExternal::Converters::SizingIntervalUnit

    # The backup retention period used in the sizing calculation, in days.
    member delete_after_days : ::Int64, "DeleteAfterDays"

    # Specifies whether continuous backup is included in the sizing
    # calculation.
    member enable_continuous_backup : ::Bool, "EnableContinuousBackup"

    # The interval between log backups used in the sizing calculation, in
    # minutes.
    member log_backup_frequency_in_minutes : ::Int32, "LogBackupFrequencyInMinutes"

    define_shape_methods
  end

  # The database backup configuration used to calculate appliance sizing
  # recommendations.
  class SizingDatabaseBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The backup rules used in the sizing calculation.
    member backup_rules : ::Array(AWS::BackupExternal::SizingBackupRule), "BackupRules", required: true

    # **Required.**
    # The full backup threshold used in the sizing calculation, in days.
    member full_backup_after_days : ::Int32, "FullBackupAfterDays", required: true

    # The amount of transaction log data that the database generates each
    # day, as a percentage of the database size. Required when a backup rule
    # has `EnableContinuousBackup` set to `true`, and not allowed otherwise.
    member log_change_rate_percent : ::Float64, "LogChangeRatePercent", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::SizingIntervalUnit, SizingIntervalUnit,
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )

  # The network-attached storage (NAS) backup configuration used to
  # calculate appliance sizing recommendations.
  class SizingNasBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data profile of the network-attached storage (NAS) workload used
    # in the sizing calculation.
    member data_profile : (AWS::BackupExternal::SizingNasDataProfile | ::String), "DataProfile", converter: AWS::BackupExternal::Converters::SizingNasDataProfile, required: true

    # **Required.**
    # The initial number of files in the network-attached storage (NAS)
    # workload, in millions.
    member initial_file_count_in_millions : ::Float64, "InitialFileCountInMillions", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The backup rules used in the sizing calculation.
    member backup_rules : ::Array(AWS::BackupExternal::SizingBackupRule), "BackupRules", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::SizingNasDataProfile, SizingNasDataProfile,
    {Standard, "STANDARD", ""},
    {Structured, "STRUCTURED", ""},
    {NonDedupable, "NON_DEDUPABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::SizingNodeType, SizingNodeType,
    {Ec2, "EC2", ""},
    {Vmware, "VMWARE", ""},
  )

  # Contains the recommended node count and storage capacity for one year of
  # a sizing projection.
  class SizingProjection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The year of the projection period that this projection describes,
    # numbered from 1 to the value of `ProjectionYears`.
    member year : ::Int32, "Year", required: true

    # **Required.**
    # The recommended number of appliance nodes for the projection year.
    member required_node_count : ::Int64, "RequiredNodeCount", required: true

    # **Required.**
    # The recommended data storage capacity per node, in tebibytes (TiB).
    member data_storage_size_ti_b_per_node : ::Float64, "DataStorageSizeTiBPerNode", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The recommended metadata storage capacity per node, in tebibytes
    # (TiB).
    member metadata_storage_size_ti_b_per_node : ::Float64, "MetadataStorageSizeTiBPerNode", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The backup configuration for a virtual machine or physical server
  # workload used for appliance sizing.
  class SizingStandardBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The backup rules used in the sizing calculation.
    member backup_rules : ::Array(AWS::BackupExternal::SizingBackupRule), "BackupRules", required: true

    define_shape_methods
  end

  # Describes a workload used to calculate appliance sizing recommendations.
  class SizingWorkload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The initial size of the workload, in tebibytes (TiB).
    member initial_size_ti_b : ::Float64, "InitialSizeTiB", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The percentage of the workload's data that changes each day.
    member change_rate_percent : ::Float64, "ChangeRatePercent", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The annual growth rate of the workload, as a percentage.
    member annual_growth_rate_percent : ::Float64, "AnnualGrowthRatePercent", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The backup configuration for the workload used in the sizing
    # calculation.
    member backup_configuration : AWS::BackupExternal::SizingBackupConfiguration::Type, "BackupConfiguration", converter: AWS::BackupExternal::SizingBackupConfiguration, required: true

    # The backup completion window for the workload, in minutes.
    member completion_window_minutes : ::Int32, "CompletionWindowMinutes"

    # Specifies whether copying backups to the cloud is included in the
    # sizing calculation.
    member enable_copy_to_cloud : ::Bool, "EnableCopyToCloud"

    define_shape_methods
  end

  class StartResourceProviderAgentUpgradeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StartResourceProviderAgentUpgradeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that the resource provider's agent upgrade started.
    member upgrade_started_at : ::Time, "UpgradeStartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartResourceProviderMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance to which the resource
    # provider is migrated.
    member destination_appliance_arn : ::String, "DestinationApplianceArn", required: true

    define_shape_methods
  end

  class StartResourceProviderMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that migration of the resource provider started.
    member migration_started_at : ::Time, "MigrationStartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartResourceProviderSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class StartResourceProviderSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that synchronization of the resource provider's
    # resource targets started.
    member sync_started_at : ::Time, "SyncStartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to add or update on the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied because the request rate is too high.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplianceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplianceArn"}

    # The name of the appliance.
    member appliance_name : ::String, "ApplianceName"

    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role used by the appliance.
    member appliance_iam_role_arn : ::String, "ApplianceIamRoleArn"

    # The number of node failures that the appliance can tolerate.
    member node_fault_tolerance : ::Int32, "NodeFaultTolerance"

    # The network configuration of the appliance.
    member network_configuration : AWS::BackupExternal::ApplianceNetworkConfigurationForUpdate, "NetworkConfiguration"

    # The operation mode of the appliance.
    member appliance_operation_mode : (AWS::BackupExternal::ApplianceOperationModeForUpdate | ::String), "ApplianceOperationMode", converter: AWS::BackupExternal::Converters::ApplianceOperationModeForUpdate

    define_shape_methods
  end

  class UpdateApplianceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # The name of the appliance.
    member appliance_name : ::String, "ApplianceName"

    # The operation mode of the appliance.
    member appliance_operation_mode : (AWS::BackupExternal::ApplianceOperationMode | ::String), "ApplianceOperationMode", converter: AWS::BackupExternal::Converters::ApplianceOperationMode

    define_shape_methods
  end

  class UpdateResourceProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource provider.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The name of the resource provider.
    member name : ::String, "Name"

    # The configuration of the resource provider.
    member provider_configuration : AWS::BackupExternal::ResourceProviderConfiguration::Type, "ProviderConfiguration", converter: AWS::BackupExternal::ResourceProviderConfiguration

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret used
    # to access the resource provider.
    member secret_configuration_arn : ::String, "SecretConfigurationArn"

    # The default backup configurations for the resource provider's resource
    # targets, by target type.
    member target_configuration : AWS::BackupExternal::ResourceTargetConfigurations, "TargetConfiguration"

    # The tags to apply when the resource provider's resource targets are
    # created.
    member target_tags_on_create : ::Hash(::String, ::String), "TargetTagsOnCreate"

    # The tag keys whose values are synchronized from external resources to
    # their resource targets.
    member target_tag_keys_to_sync : ::Array(::String), "TargetTagKeysToSync"

    # The number of days after which resource targets with a status of
    # `NOT_FOUND` are automatically deleted. Specify `-1` to disable
    # automatic deletion.
    member auto_delete_not_found_targets_after_days : ::Int32, "AutoDeleteNotFoundTargetsAfterDays"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provider_configuration="
      @provider_configuration.inspect(io)
      io << ", secret_configuration_arn="
      @secret_configuration_arn.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", target_tags_on_create="
      @target_tags_on_create.inspect(io)
      io << ", target_tag_keys_to_sync="
      @target_tag_keys_to_sync.inspect(io)
      io << ", auto_delete_not_found_targets_after_days="
      @auto_delete_not_found_targets_after_days.inspect(io)
      io << ">"
    end
  end

  class UpdateResourceProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource target.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The name of the resource target.
    member name : ::String, "Name"

    # The backup configuration for the resource target.
    member target_configuration : AWS::BackupExternal::ResourceTargetConfiguration::Type, "TargetConfiguration", converter: AWS::BackupExternal::ResourceTargetConfiguration

    # The source of the resource target's backup configuration.
    member target_configuration_source : (AWS::BackupExternal::ResourceTargetConfigurationSource | ::String), "TargetConfigurationSource", converter: AWS::BackupExternal::Converters::ResourceTargetConfigurationSource

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", target_configuration="
      io << "[REDACTED]"
      io << ", target_configuration_source="
      @target_configuration_source.inspect(io)
      io << ">"
    end
  end

  class UpdateResourceTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request contains invalid parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Contains the management status of a verified appliance node.
  class VerifiedApplianceNodeListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance node.
    member node_arn : ::String, "NodeArn", required: true

    # **Required.**
    # The management status of the appliance node.
    member node_management_status : (AWS::BackupExternal::NodeManagementStatus | ::String), "NodeManagementStatus", converter: AWS::BackupExternal::Converters::NodeManagementStatus, required: true

    define_shape_methods
  end

  class VerifyNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the appliance.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the appliance nodes to verify.
    member node_arns : ::Array(::String), "NodeArns", required: true

    define_shape_methods
  end

  class VerifyNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The verification results for the specified appliance nodes.
    member verified_nodes : ::Array(AWS::BackupExternal::VerifiedApplianceNodeListMember), "VerifiedNodes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupExternal::VmwareVmBackupConsistency, VmwareVmBackupConsistency,
    {AppConsistentFallbackToCrashConsistent, "APP_CONSISTENT_FALLBACK_TO_CRASH_CONSISTENT", "Attempt application-consistent snapshot; fall back to crash-consistent on\nfailure."},
    {AppConsistent, "APP_CONSISTENT", "Take an application-consistent snapshot; fail if not possible."},
    {CrashConsistent, "CRASH_CONSISTENT", "Take a crash-consistent snapshot only."},
  )
end
