require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DataSync
  # Represents a single entry in a list (or array) of DataSync agents when
  # you call the
  # [ListAgents](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListAgents.html)
  # operation.
  class AgentListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of a DataSync agent.
    member agent_arn : ::String, "AgentArn"

    # The name of an agent.
    member name : ::String, "Name"

    # The status of an agent.
    #
    # - If the status is `ONLINE`, the agent is configured properly and
    #   ready to use.
    # - If the status is `OFFLINE`, the agent has been out of contact with
    #   DataSync for five minutes or longer. This can happen for a few
    #   reasons. For more information, see [What do I do if my agent is
    #   offline?](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-agents.html#troubleshoot-agent-offline)
    member status : (AWS::DataSync::AgentStatus | ::String), "Status", converter: AWS::DataSync::Converters::AgentStatus

    # The platform-related details about the agent, such as the version
    # number.
    member platform : AWS::DataSync::Platform, "Platform"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::AgentStatus, AgentStatus,
    {Online, "ONLINE", ""},
    {Offline, "OFFLINE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::Atime, Atime,
    {None, "NONE", ""},
    {BestEffort, "BEST_EFFORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::AzureAccessTier, AzureAccessTier,
    {Hot, "HOT", ""},
    {Cool, "COOL", ""},
    {Archive, "ARCHIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::AzureBlobAuthenticationType, AzureBlobAuthenticationType,
    {Sas, "SAS", ""},
    {None, "NONE", ""},
    {Oidc, "OIDC", ""},
  )

  # The shared access signature (SAS) configuration that allows DataSync to
  # access your Microsoft Azure Blob Storage.
  #
  # For more information, see [SAS
  # tokens](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-sas-tokens)
  # for accessing your Azure Blob Storage.
  class AzureBlobSasConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies a SAS token that provides permissions to access your Azure
    # Blob Storage.
    #
    # The token is part of the SAS URI string that comes after the storage
    # resource URI and a question mark. A token looks something like this:
    #
    # `sp=r&st=2023-12-20T14:54:52Z&se=2023-12-20T22:54:52Z&spr=https&sv=2021-06-08&sr=c&sig=aBBKDWQvyuVcTPH9EBp%2FXTI9E%2F%2Fmq171%2BZU178wcwqU%3D`
    member token : ::String, "Token", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::AzureBlobType, AzureBlobType,
    {Block, "BLOCK", ""},
  )

  # Specifies federated identity parameters that allow DataSync to obtain an
  # OpenID Connect token for access to customer Azure Blob Storage. The
  # token allows for temporary, short-term access to the storage. DataSync
  # automatically refreshes the token to assure uninterrupted access to the
  # storage.
  #
  # **Note:**
  #
  # Federated identity parameters are an alternative to the
  # `SasConfiguration` credentials that are expected to be valid long-term
  # (e.g. at least for the duration of DataSync task execution). Do not
  # specify federated identity and the SAS configuration for the same Azure
  # Blob location.
  class AzureFederatedIdentityConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN for an Amazon Web Services role that allows DataSync
    # to invoke STS GetWebIdentityToken API on behalf of the customer
    # account and to obtain Amazon Web Services STS JWT (web token).
    member aws_iam_role : ::String, "AwsIamRole"

    # External identity parameters for Azure Blob Storage.
    member azure_oidc : AWS::DataSync::AzureOidcConfig, "AzureOidc"

    define_shape_methods
  end

  # External identity parameters for Azure Blob Storage.
  class AzureOidcConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Azure tenant ID string.
    member tenant_id : ::String, "TenantId", required: true

    # **Required.**
    # Azure client ID string.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods
  end

  # CancelTaskExecutionRequest
  class CancelTaskExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the task execution to stop.
    member task_execution_arn : ::String, "TaskExecutionArn", required: true

    define_shape_methods
  end

  class CancelTaskExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Specifies configuration information for a DataSync-managed secret, such
  # as an authentication token, secret key, password, or Kerberos keytab
  # that DataSync uses to access a specific storage location, with a
  # customer-managed KMS key.
  #
  # **Note:**
  #
  # You can use either `CmkSecretConfig` or `CustomSecretConfig` to provide
  # credentials for a `CreateLocation` request. Do not provide both
  # parameters for the same request.
  class CmkSecretConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN for the DataSync-managed Secrets Manager secret that
    # that is used to access a specific storage location. This property is
    # generated by DataSync and is read-only. DataSync encrypts this secret
    # with the KMS key that you specify for `KmsKeyArn`.
    member secret_arn : ::String, "SecretArn"

    # Specifies the ARN for the customer-managed KMS key that DataSync uses
    # to encrypt the DataSync-managed secret stored for `SecretArn`.
    # DataSync provides this key to Secrets Manager.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # CreateAgentRequest
  class CreateAgentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies your DataSync agent's activation key. If you don't have an
    # activation key, see [Activating your
    # agent](https://docs.aws.amazon.com/datasync/latest/userguide/activate-agent.html).
    member activation_key : ::String, "ActivationKey", required: true

    # Specifies a name for your agent. We recommend specifying a name that
    # you can remember.
    member agent_name : ::String, "AgentName"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least one tag
    # for your agent.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies the ID of the [VPC service
    # endpoint](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html#datasync-in-vpc)
    # that you're using. For example, a VPC endpoint ID looks like
    # `vpce-01234d5aff67890e1`.
    #
    # **Important:**
    #
    # The VPC service endpoint you use must include the DataSync service
    # name (for example, `com.amazonaws.us-east-2.datasync`).
    #
    # The endpoint ID is informational. DataSync doesn't verify it or use it
    # to connect to your agent. For more information, see [Using a single
    # VPC service endpoint across multiple
    # subnets](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html#vpc-endpoint-multiple-subnets).
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # Specifies the ARN of the subnet where DataSync creates the [network
    # interfaces](https://docs.aws.amazon.com/datasync/latest/userguide/required-network-interfaces.html)
    # that handle data transfer traffic for your tasks. You can only specify
    # one ARN.
    #
    # The subnet doesn't have to be the subnet that contains your VPC
    # service endpoint. The subnet can be one that another Amazon Web
    # Services account shared with you through
    # [RAM](https://docs.aws.amazon.com/ram/latest/userguide/what-is.html),
    # in which case the ARN must specify the account that owns the subnet.
    # For more information, see [Using a single VPC service endpoint across
    # multiple
    # subnets](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html#vpc-endpoint-multiple-subnets).
    member subnet_arns : ::Array(::String), "SubnetArns"

    # Specifies the Amazon Resource Name (ARN) of the security group that
    # allows traffic between your agent and VPC service endpoint. You can
    # only specify one ARN.
    #
    # The ARN must specify your own account, even when the security group
    # was shared with you from the account that owns the VPC. The security
    # group must belong to the same VPC as the subnet that you specify in
    # `SubnetArns`.
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    define_shape_methods
  end

  # CreateAgentResponse
  class CreateAgentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the agent that you just activated. Use the
    # [ListAgents](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListAgents.html)
    # operation to return a list of agents in your Amazon Web Services
    # account and Amazon Web Services Region.
    member agent_arn : ::String, "AgentArn"

    define_shape_methods
  end

  class CreateLocationAzureBlobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the URL of the Azure Blob Storage container involved in your
    # transfer.
    member container_url : ::String, "ContainerUrl", required: true

    # **Required.**
    # Specifies the authentication method DataSync uses to access your Azure
    # Blob Storage. DataSync can access blob storage using a shared access
    # signature (SAS) or an OpenID Connect (OIDC) token.
    member authentication_type : (AWS::DataSync::AzureBlobAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::AzureBlobAuthenticationType, required: true

    # Specifies the SAS configuration that allows DataSync to access your
    # Azure Blob Storage.
    #
    # **Note:**
    #
    # If you provide an authentication token using `SasConfiguration`, but
    # do not provide secret configuration details using `CmkSecretConfig` or
    # `CustomSecretConfig`, then DataSync stores the token using your Amazon
    # Web Services account's secrets manager secret.
    member sas_configuration : AWS::DataSync::AzureBlobSasConfiguration, "SasConfiguration"

    # Specifies the federated identity configuration that allows DataSync to
    # access your Azure Blob Storage using an OpenID Connect (OIDC) token
    # instead of a shared access signature (SAS). Provide either
    # `FederatedIdentity` or `SasConfiguration`, but not both.
    member federated_identity : AWS::DataSync::AzureFederatedIdentityConfig, "FederatedIdentity"

    # Specifies the type of blob that you want your objects or files to be
    # when transferring them into Azure Blob Storage. Currently, DataSync
    # only supports moving data into Azure Blob Storage as block blobs. For
    # more information on blob types, see the [Azure Blob Storage
    # documentation](https://learn.microsoft.com/en-us/rest/api/storageservices/understanding-block-blobs--append-blobs--and-page-blobs).
    member blob_type : (AWS::DataSync::AzureBlobType | ::String), "BlobType", converter: AWS::DataSync::Converters::AzureBlobType

    # Specifies the access tier that you want your objects or files
    # transferred into. This only applies when using the location as a
    # transfer destination. For more information, see [Access
    # tiers](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-access-tiers).
    member access_tier : (AWS::DataSync::AzureAccessTier | ::String), "AccessTier", converter: AWS::DataSync::Converters::AzureAccessTier

    # Specifies path segments if you want to limit your transfer to a
    # virtual directory in your container (for example, `/my/images`).
    member subdirectory : ::String, "Subdirectory"

    # (Optional) Specifies the Amazon Resource Name (ARN) of the DataSync
    # agent that can connect with your Azure Blob Storage container. If you
    # are setting up an agentless cross-cloud transfer, you do not need to
    # specify a value for this parameter.
    #
    # You can specify more than one agent. For more information, see [Using
    # multiple agents for your
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/multiple-agents.html).
    #
    # **Note:**
    #
    # Make sure you configure this parameter correctly when you first create
    # your storage location. You cannot add or remove agents from a storage
    # location after you create it.
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your transfer location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies configuration information for a DataSync-managed secret,
    # which includes the authentication token that DataSync uses to access a
    # specific AzureBlob storage location, with a customer-managed KMS key.
    #
    # When you include this parameter as part of a `CreateLocationAzureBlob`
    # request, you provide only the KMS key ARN. DataSync uses this KMS key
    # together with the authentication token you specify for
    # `SasConfiguration` to create a DataSync-managed secret to store the
    # location access credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `SasConfiguration`) or
    # `CustomSecretConfig` (without `SasConfiguration`) to provide
    # credentials for a `CreateLocationAzureBlob` request. Do not provide
    # both parameters for the same request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the authentication token for an AzureBlob storage
    # location is stored in plain text, in Secrets Manager. This
    # configuration includes the secret ARN, and the ARN for an IAM role
    # that provides access to the secret. For more information, see [Using a
    # secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `SasConfiguration`) or
    # `CustomSecretConfig` (without `SasConfiguration`) to provide
    # credentials for a `CreateLocationAzureBlob` request. Do not provide
    # both parameters for the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " container_url="
      @container_url.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", sas_configuration="
      io << "[REDACTED]"
      io << ", federated_identity="
      @federated_identity.inspect(io)
      io << ", blob_type="
      @blob_type.inspect(io)
      io << ", access_tier="
      @access_tier.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  class CreateLocationAzureBlobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the Azure Blob Storage transfer location that you created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateLocationEfsRequest
  class CreateLocationEfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a mount path for your Amazon EFS file system. This is where
    # DataSync reads or writes data on your file system (depending on if
    # this is a source or destination location).
    #
    # By default, DataSync uses the root directory (or [access
    # point](https://docs.aws.amazon.com/efs/latest/ug/efs-access-points.html)
    # if you provide one by using `AccessPointArn`). You can also include
    # subdirectories using forward slashes (for example, `/path/to/folder`).
    member subdirectory : ::String, "Subdirectory"

    # **Required.**
    # Specifies the ARN for your Amazon EFS file system.
    member efs_filesystem_arn : ::String, "EfsFilesystemArn", required: true

    # **Required.**
    # Specifies the subnet and security groups DataSync uses to connect to
    # one of your Amazon EFS file system's [mount
    # targets](https://docs.aws.amazon.com/efs/latest/ug/accessing-fs.html).
    member ec2_config : AWS::DataSync::Ec2Config, "Ec2Config", required: true

    # Specifies the key-value pair that represents a tag that you want to
    # add to the resource. The value can be an empty string. This value
    # helps you manage, filter, and search for your resources. We recommend
    # that you create a name tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies the Amazon Resource Name (ARN) of the access point that
    # DataSync uses to mount your Amazon EFS file system.
    #
    # For more information, see [Accessing restricted file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam).
    member access_point_arn : ::String, "AccessPointArn"

    # Specifies an Identity and Access Management (IAM) role that allows
    # DataSync to access your Amazon EFS file system.
    #
    # For information on creating this role, see [Creating a DataSync IAM
    # role for file system
    # access](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam-role).
    member file_system_access_role_arn : ::String, "FileSystemAccessRoleArn"

    # Specifies whether you want DataSync to use Transport Layer Security
    # (TLS) 1.2 encryption when it transfers data to or from your Amazon EFS
    # file system.
    #
    # If you specify an access point using `AccessPointArn` or an IAM role
    # using `FileSystemAccessRoleArn`, you must set this parameter to
    # `TLS1_2`.
    member in_transit_encryption : (AWS::DataSync::EfsInTransitEncryption | ::String), "InTransitEncryption", converter: AWS::DataSync::Converters::EfsInTransitEncryption

    define_shape_methods
  end

  # CreateLocationEfs
  class CreateLocationEfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the Amazon EFS file system location
    # that you create.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  class CreateLocationFsxLustreRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for Lustre file
    # system.
    member fsx_filesystem_arn : ::String, "FsxFilesystemArn", required: true

    # **Required.**
    # Specifies the Amazon Resource Names (ARNs) of up to five security
    # groups that provide access to your FSx for Lustre file system.
    #
    # The security groups must be able to access the file system's ports.
    # The file system must also allow access from the security groups. For
    # information about file system access, see the [Amazon FSx for Lustre
    # User
    # Guide](https://docs.aws.amazon.com/fsx/latest/LustreGuide/limit-access-security-groups.html).
    member security_group_arns : ::Array(::String), "SecurityGroupArns", required: true

    # Specifies a mount path for your FSx for Lustre file system. The path
    # can include subdirectories.
    #
    # When the location is used as a source, DataSync reads data from the
    # mount path. When the location is used as a destination, DataSync
    # writes data to the mount path. If you don't include this parameter,
    # DataSync uses the file system's root directory (`/`).
    member subdirectory : ::String, "Subdirectory"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods
  end

  class CreateLocationFsxLustreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the FSx for Lustre file system
    # location that you created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  class CreateLocationFsxOntapRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member protocol : AWS::DataSync::FsxProtocol, "Protocol", required: true

    # **Required.**
    # Specifies the Amazon EC2 security groups that provide access to your
    # file system's preferred subnet.
    #
    # The security groups must allow outbound traffic on the following ports
    # (depending on the protocol you use):
    #
    # - **Network File System (NFS)**: TCP ports 111, 635, and 2049
    # - **Server Message Block (SMB)**: TCP port 445
    #
    # Your file system's security groups must also allow inbound traffic on
    # the same ports.
    member security_group_arns : ::Array(::String), "SecurityGroupArns", required: true

    # **Required.**
    # Specifies the ARN of the storage virtual machine (SVM) in your file
    # system where you want to copy data to or from.
    member storage_virtual_machine_arn : ::String, "StorageVirtualMachineArn", required: true

    # Specifies a path to the file share in the SVM where you want to
    # transfer data to or from.
    #
    # You can specify a junction path (also known as a mount point), qtree
    # path (for NFS file shares), or share name (for SMB file shares). For
    # example, your mount path might be `/vol1`, `/vol1/tree1`, or
    # `/share1`.
    #
    # **Note:**
    #
    # Don't specify a junction path in the SVM's root volume. For more
    # information, see [Managing FSx for ONTAP storage virtual
    # machines](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-svms.html)
    # in the *Amazon FSx for NetApp ONTAP User Guide*.
    member subdirectory : ::String, "Subdirectory"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " protocol="
      io << "[REDACTED]"
      io << ", security_group_arns="
      @security_group_arns.inspect(io)
      io << ", storage_virtual_machine_arn="
      @storage_virtual_machine_arn.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateLocationFsxOntapResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN of the FSx for ONTAP file system location that you
    # create.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  class CreateLocationFsxOpenZfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the FSx for OpenZFS file system.
    member fsx_filesystem_arn : ::String, "FsxFilesystemArn", required: true

    # **Required.**
    # The type of protocol that DataSync uses to access your file system.
    member protocol : AWS::DataSync::FsxProtocol, "Protocol", required: true

    # **Required.**
    # The ARNs of the security groups that are used to configure the FSx for
    # OpenZFS file system.
    member security_group_arns : ::Array(::String), "SecurityGroupArns", required: true

    # A subdirectory in the location's path that must begin with `/fsx`.
    # DataSync uses this subdirectory to read or write data (depending on
    # whether the file system is a source or destination location).
    member subdirectory : ::String, "Subdirectory"

    # The key-value pair that represents a tag that you want to add to the
    # resource. The value can be an empty string. This value helps you
    # manage, filter, and search for your resources. We recommend that you
    # create a name tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fsx_filesystem_arn="
      @fsx_filesystem_arn.inspect(io)
      io << ", protocol="
      io << "[REDACTED]"
      io << ", security_group_arns="
      @security_group_arns.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateLocationFsxOpenZfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the FSx for OpenZFS file system location that you created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  class CreateLocationFsxWindowsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a mount path for your file system using forward slashes.
    # This is where DataSync reads or writes data (depending on if this is a
    # source or destination location).
    member subdirectory : ::String, "Subdirectory"

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) for the FSx for Windows File
    # Server file system.
    member fsx_filesystem_arn : ::String, "FsxFilesystemArn", required: true

    # **Required.**
    # Specifies the ARNs of the Amazon EC2 security groups that provide
    # access to your file system's preferred subnet.
    #
    # The security groups that you specify must be able to communicate with
    # your file system's security groups. For information about configuring
    # security groups for file system access, see the [Amazon FSx for
    # Windows File Server User
    # Guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/limit-access-security-groups.html).
    #
    # **Note:**
    #
    # If you choose a security group that doesn't allow connections from
    # within itself, do one of the following:
    #
    # - Configure the security group to allow it to communicate within
    #   itself.
    # - Choose a different security group that can communicate with the
    #   mount target's security group.
    member security_group_arns : ::Array(::String), "SecurityGroupArns", required: true

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # **Required.**
    # Specifies the user with the permissions to mount and access the files,
    # folders, and file metadata in your FSx for Windows File Server file
    # system.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [required
    # permissions](https://docs.aws.amazon.com/datasync/latest/userguide/create-fsx-location.html#create-fsx-windows-location-permissions)
    # for FSx for Windows File Server locations.
    member user : ::String, "User", required: true

    # Specifies the name of the Windows domain that the FSx for Windows File
    # Server file system belongs to.
    #
    # If you have multiple Active Directory domains in your environment,
    # configuring this parameter makes sure that DataSync connects to the
    # right file system.
    member domain : ::String, "Domain"

    # Specifies the password of the user with the permissions to mount and
    # access the files, folders, and file metadata in your FSx for Windows
    # File Server file system.
    member password : ::String, "Password"

    # Specifies configuration information for a DataSync-managed secret,
    # which includes the password that DataSync uses to access a specific
    # FSx Windows storage location, with a customer-managed KMS key.
    #
    # When you include this parameter as part of a
    # `CreateLocationFsxWindows` request, you provide only the KMS key ARN.
    # DataSync uses this KMS key together with the `Password` you specify
    # for to create a DataSync-managed secret to store the location access
    # credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `Password`) or
    # `CustomSecretConfig` (without `Password`) to provide credentials for a
    # `CreateLocationFsxWindows` request. Do not provide both parameters for
    # the same request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the password for an FSx for Windows File Server
    # storage location is stored in plain text, in Secrets Manager. This
    # configuration includes the secret ARN, and the ARN for an IAM role
    # that provides access to the secret. For more information, see [Using a
    # secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `Password`) or
    # `CustomSecretConfig` (without `Password`) to provide credentials for a
    # `CreateLocationFsxWindows` request. Do not provide both parameters for
    # the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subdirectory="
      @subdirectory.inspect(io)
      io << ", fsx_filesystem_arn="
      @fsx_filesystem_arn.inspect(io)
      io << ", security_group_arns="
      @security_group_arns.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  class CreateLocationFsxWindowsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the FSx for Windows File Server file system location you
    # created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  class CreateLocationHdfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A subdirectory in the HDFS cluster. This subdirectory is used to read
    # data from or write data to the HDFS cluster. If the subdirectory isn't
    # specified, it will default to `/`.
    member subdirectory : ::String, "Subdirectory"

    # **Required.**
    # The NameNode that manages the HDFS namespace. The NameNode performs
    # operations such as opening, closing, and renaming files and
    # directories. The NameNode contains the information to map blocks of
    # data to the DataNodes.
    #
    # The number of NameNodes you can specify depends on the task mode:
    #
    # - **Enhanced mode** – You can specify multiple NameNodes for HDFS
    #   High Availability (HA) configurations.
    # - **Basic mode** – You can specify only one NameNode.
    member name_nodes : ::Array(AWS::DataSync::HdfsNameNode), "NameNodes", required: true

    # The size of data blocks to write into the HDFS cluster. The block size
    # must be a multiple of 512 bytes. The default block size is 128
    # mebibytes (MiB).
    member block_size : ::Int32, "BlockSize"

    # The number of DataNodes to replicate the data to when writing to the
    # HDFS cluster. By default, data is replicated to three DataNodes.
    member replication_factor : ::Int32, "ReplicationFactor"

    # The URI of the HDFS cluster's Key Management Server (KMS).
    member kms_key_provider_uri : ::String, "KmsKeyProviderUri"

    # The Quality of Protection (QOP) configuration specifies the Remote
    # Procedure Call (RPC) and data transfer protection settings configured
    # on the Hadoop Distributed File System (HDFS) cluster. If
    # `QopConfiguration` isn't specified, `RpcProtection` and
    # `DataTransferProtection` default to `PRIVACY`. If you set
    # `RpcProtection` or `DataTransferProtection`, the other parameter
    # assumes the same value.
    member qop_configuration : AWS::DataSync::QopConfiguration, "QopConfiguration"

    # **Required.**
    # The type of authentication used to determine the identity of the user.
    member authentication_type : (AWS::DataSync::HdfsAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::HdfsAuthenticationType, required: true

    # The user name used to identify the client on the host operating
    # system.
    #
    # **Note:**
    #
    # If `SIMPLE` is specified for `AuthenticationType`, this parameter is
    # required.
    member simple_user : ::String, "SimpleUser"

    # The Kerberos principal with access to the files and folders on the
    # HDFS cluster.
    #
    # **Note:**
    #
    # If `KERBEROS` is specified for `AuthenticationType`, this parameter is
    # required.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # The Kerberos key table (keytab) that contains mappings between the
    # defined Kerberos principal and the encrypted keys. You can load the
    # keytab from a file by providing the file's address.
    #
    # **Note:**
    #
    # If `KERBEROS` is specified for `AuthenticationType`, this parameter is
    # required.
    member kerberos_keytab : ::Bytes, "KerberosKeytab", converter: AWS::JSON::Base64Converter

    # The `krb5.conf` file that contains the Kerberos configuration
    # information. You can load the `krb5.conf` file by providing the file's
    # address. If you're using the CLI, it performs the base64 encoding for
    # you. Otherwise, provide the base64-encoded text.
    #
    # **Note:**
    #
    # If `KERBEROS` is specified for `AuthenticationType`, this parameter is
    # required.
    member kerberos_krb5_conf : ::Bytes, "KerberosKrb5Conf", converter: AWS::JSON::Base64Converter

    # **Required.**
    # The Amazon Resource Names (ARNs) of the DataSync agents that can
    # connect to your HDFS cluster.
    member agent_arns : ::Array(::String), "AgentArns", required: true

    # The key-value pair that represents the tag that you want to add to the
    # location. The value can be an empty string. We recommend using tags to
    # name your resources.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies configuration information for a DataSync-managed secret,
    # which includes the Kerberos keytab that DataSync uses to access a
    # specific Hadoop Distributed File System (HDFS) storage location, with
    # a customer-managed KMS key.
    #
    # When you include this parameter as part of a `CreateLocationHdfs`
    # request, you provide only the KMS key ARN. DataSync uses this KMS key
    # together with the `KerberosKeytab` you specify for to create a
    # DataSync-managed secret to store the location access credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `KerberosKeytab`) or
    # `CustomSecretConfig` (without `KerberosKeytab`) to provide credentials
    # for a `CreateLocationHdfs` request. Do not provide both parameters for
    # the same request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the Kerberos keytab for the HDFS storage location
    # is stored in binary, in Secrets Manager. This configuration includes
    # the secret ARN, and the ARN for an IAM role that provides access to
    # the secret. For more information, see [Using a secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `KerberosKeytab`) or
    # `CustomSecretConfig` (without `KerberosKeytab`) to provide credentials
    # for a `CreateLocationHdfs` request. Do not provide both parameters for
    # the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  class CreateLocationHdfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the source HDFS cluster location that you create.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateLocationNfsRequest
  class CreateLocationNfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the export path in your NFS file server that you want
    # DataSync to mount.
    #
    # This path (or a subdirectory of the path) is where DataSync transfers
    # data to or from. For information on configuring an export for
    # DataSync, see [Accessing NFS file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-nfs-location.html#accessing-nfs).
    member subdirectory : ::String, "Subdirectory", required: true

    # **Required.**
    # Specifies the DNS name or IP address (IPv4 or IPv6) of the NFS file
    # server that your DataSync agent connects to.
    member server_hostname : ::String, "ServerHostname", required: true

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the DataSync agent that
    # can connect to your NFS file server.
    #
    # You can specify more than one agent. For more information, see [Using
    # multiple DataSync
    # agents](https://docs.aws.amazon.com/datasync/latest/userguide/do-i-need-datasync-agent.html#multiple-agents).
    member on_prem_config : AWS::DataSync::OnPremConfig, "OnPremConfig", required: true

    # Specifies the options that DataSync can use to mount your NFS file
    # server.
    member mount_options : AWS::DataSync::NfsMountOptions, "MountOptions"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods
  end

  # CreateLocationNfsResponse
  class CreateLocationNfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the transfer location that you created for your NFS file
    # server.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateLocationObjectStorageRequest
  class CreateLocationObjectStorageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the domain name or IP address (IPv4 or IPv6) of the object
    # storage server that your DataSync agent connects to.
    member server_hostname : ::String, "ServerHostname", required: true

    # Specifies the port that your object storage server accepts inbound
    # network traffic on (for example, port 443).
    member server_port : ::Int32, "ServerPort"

    # Specifies the protocol that your object storage server uses to
    # communicate. If not specified, the default value is `HTTPS`.
    member server_protocol : (AWS::DataSync::ObjectStorageServerProtocol | ::String), "ServerProtocol", converter: AWS::DataSync::Converters::ObjectStorageServerProtocol

    # Specifies the object prefix for your object storage server. If this is
    # a source location, DataSync only copies objects with this prefix. If
    # this is a destination location, DataSync writes all objects with this
    # prefix.
    member subdirectory : ::String, "Subdirectory"

    # **Required.**
    # Specifies the name of the object storage bucket involved in the
    # transfer.
    member bucket_name : ::String, "BucketName", required: true

    # Specifies the access key (for example, a user name) if credentials are
    # required to authenticate with the object storage server.
    member access_key : ::String, "AccessKey"

    # Specifies the secret key (for example, a password) if credentials are
    # required to authenticate with the object storage server.
    #
    # **Note:**
    #
    # If you provide a secret using `SecretKey`, but do not provide secret
    # configuration details using `CmkSecretConfig` or `CustomSecretConfig`,
    # then DataSync stores the token using your Amazon Web Services
    # account's Secrets Manager secret.
    member secret_key : ::String, "SecretKey"

    # Specifies the federated identity configuration that allows DataSync to
    # access your object storage using an OpenID Connect (OIDC) token
    # instead of a long-term access key and secret key. Provide either
    # `FederatedIdentity` or the `AccessKey`/`SecretKey` credentials, but
    # not both.
    member federated_identity : AWS::DataSync::ObjectStorageFederatedIdentityConfig, "FederatedIdentity"

    # (Optional) Specifies the Amazon Resource Names (ARNs) of the DataSync
    # agents that can connect with your object storage system. If you are
    # setting up an agentless cross-cloud transfer, you do not need to
    # specify a value for this parameter.
    #
    # **Note:**
    #
    # Make sure you configure this parameter correctly when you first create
    # your storage location. You cannot add or remove agents from a storage
    # location after you create it.
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies the key-value pair that represents a tag that you want to
    # add to the resource. Tags can help you manage, filter, and search for
    # your resources. We recommend creating a name tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies a certificate chain for DataSync to authenticate with your
    # object storage system if the system uses a private or self-signed
    # certificate authority (CA). You must specify a single `.pem` file with
    # a full certificate chain (for example,
    # `file:///home/user/.ssh/object_storage_certificates.pem`).
    #
    # The certificate chain might include:
    #
    # - The object storage system's certificate
    # - All intermediate certificates (if there are any)
    # - The root certificate of the signing CA
    #
    # You can concatenate your certificates into a `.pem` file (which can be
    # up to 32768 bytes before base64 encoding). The following example `cat`
    # command creates an `object_storage_certificates.pem` file that
    # includes three certificates:
    #
    # `cat object_server_certificate.pem intermediate_certificate.pem
    # ca_root_certificate.pem > object_storage_certificates.pem`
    #
    # To use this parameter, configure `ServerProtocol` to `HTTPS`.
    member server_certificate : ::Bytes, "ServerCertificate", converter: AWS::JSON::Base64Converter

    # Specifies configuration information for a DataSync-managed secret,
    # which includes the `SecretKey` that DataSync uses to access a specific
    # object storage location, with a customer-managed KMS key.
    #
    # When you include this parameter as part of a
    # `CreateLocationObjectStorage` request, you provide only the KMS key
    # ARN. DataSync uses this KMS key together with the value you specify
    # for the `SecretKey` parameter to create a DataSync-managed secret to
    # store the location access credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `SecretKey`) or
    # `CustomSecretConfig` (without `SecretKey`) to provide credentials for
    # a `CreateLocationObjectStorage` request. Do not provide both
    # parameters for the same request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the secret key for a specific object storage
    # location is stored in plain text, in Secrets Manager. This
    # configuration includes the secret ARN, and the ARN for an IAM role
    # that provides access to the secret. For more information, see [Using a
    # secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `SecretKey`) or
    # `CustomSecretConfig` (without `SecretKey`) to provide credentials for
    # a `CreateLocationObjectStorage` request. Do not provide both
    # parameters for the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " server_hostname="
      @server_hostname.inspect(io)
      io << ", server_port="
      @server_port.inspect(io)
      io << ", server_protocol="
      @server_protocol.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", bucket_name="
      @bucket_name.inspect(io)
      io << ", access_key="
      @access_key.inspect(io)
      io << ", secret_key="
      io << "[REDACTED]"
      io << ", federated_identity="
      @federated_identity.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", server_certificate="
      @server_certificate.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  # CreateLocationObjectStorageResponse
  class CreateLocationObjectStorageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN of the object storage system location that you
    # create.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateLocationS3Request
  class CreateLocationS3Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a prefix in the S3 bucket that DataSync reads from or writes
    # to (depending on whether the bucket is a source or destination
    # location).
    #
    # **Note:**
    #
    # DataSync can't transfer objects with a prefix that begins with a slash
    # (`/`) or includes `//`, `/./`, or `/../` patterns. For example:
    #
    # - `/photos`
    # - `photos//2006/January`
    # - `photos/./2006/February`
    # - `photos/../2006/March`
    member subdirectory : ::String, "Subdirectory"

    # **Required.**
    # Specifies the ARN of the S3 bucket that you want to use as a location.
    # (When creating your DataSync task later, you specify whether this
    # location is a transfer source or destination.)
    #
    # If your S3 bucket is located on an Outposts resource, you must specify
    # an Amazon S3 access point. For more information, see [Managing data
    # access with Amazon S3 access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points.html)
    # in the *Amazon S3 User Guide*.
    member s3_bucket_arn : ::String, "S3BucketArn", required: true

    # Specifies the storage class that you want your objects to use when
    # Amazon S3 is a transfer destination.
    #
    # For buckets in Amazon Web Services Regions, the storage class defaults
    # to `STANDARD`. For buckets on Outposts, the storage class defaults to
    # `OUTPOSTS`.
    #
    # For more information, see [Storage class considerations with Amazon S3
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    member s3_storage_class : (AWS::DataSync::S3StorageClass | ::String), "S3StorageClass", converter: AWS::DataSync::Converters::S3StorageClass

    # **Required.**
    member s3_config : AWS::DataSync::S3Config, "S3Config", required: true

    # (Amazon S3 on Outposts only) Specifies the Amazon Resource Name (ARN)
    # of the DataSync agent on your Outpost.
    #
    # For more information, see [Deploy your DataSync agent on
    # Outposts](https://docs.aws.amazon.com/datasync/latest/userguide/deploy-agents.html#outposts-agent).
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your transfer location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods
  end

  # CreateLocationS3Response
  class CreateLocationS3Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the S3 location that you created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateLocationSmbRequest
  class CreateLocationSmbRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the name of the share exported by your SMB file server where
    # DataSync will read or write data. You can include a subdirectory in
    # the share path (for example, `/path/to/subdirectory`). Make sure that
    # other SMB clients in your network can also mount this path.
    #
    # To copy all data in the subdirectory, DataSync must be able to mount
    # the SMB share and access all of its data. For more information, see
    # [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member subdirectory : ::String, "Subdirectory", required: true

    # **Required.**
    # Specifies the domain name or IP address (IPv4 or IPv6) of the SMB file
    # server that your DataSync agent connects to.
    #
    # **Note:**
    #
    # If you're using Kerberos authentication, you must specify a domain
    # name.
    member server_hostname : ::String, "ServerHostname", required: true

    # Specifies the user that can mount and access the files, folders, and
    # file metadata in your SMB file server. This parameter applies only if
    # `AuthenticationType` is set to `NTLM`.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member user : ::String, "User"

    # Specifies the Windows domain name that your SMB file server belongs
    # to. This parameter applies only if `AuthenticationType` is set to
    # `NTLM`.
    #
    # If you have multiple domains in your environment, configuring this
    # parameter makes sure that DataSync connects to the right file server.
    member domain : ::String, "Domain"

    # Specifies the password of the user who can mount your SMB file server
    # and has permission to access the files and folders involved in your
    # transfer. This parameter applies only if `AuthenticationType` is set
    # to `NTLM`.
    member password : ::String, "Password"

    # Specifies configuration information for a DataSync-managed secret,
    # either a `Password` or `KerberosKeytab` (for `NTLM` (default) and
    # `KERBEROS` authentication types, respectively) that DataSync uses to
    # access a specific SMB storage location, with a customer-managed KMS
    # key.
    #
    # When you include this parameter as part of a
    # `CreateLocationSmbRequest` request, you provide only the KMS key ARN.
    # DataSync uses this KMS key together with either the `Password` or
    # `KerberosKeytab` you specify to create a DataSync-managed secret to
    # store the location access credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with either `Password` or
    # `KerberosKeytab`) or `CustomSecretConfig` (without any `Password` and
    # `KerberosKeytab`) to provide credentials for a
    # `CreateLocationSmbRequest` request. Do not provide both
    # `CmkSecretConfig` and `CustomSecretConfig` parameters for the same
    # request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the SMB storage location credentials is stored in
    # Secrets Manager as plain text (for `Password`) or binary (for
    # `KerberosKeytab`). This configuration includes the secret ARN, and the
    # ARN for an IAM role that provides access to the secret. For more
    # information, see [Using a secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `SasConfiguration`) or
    # `CustomSecretConfig` (without `SasConfiguration`) to provide
    # credentials for a `CreateLocationSmbRequest` request. Do not provide
    # both parameters for the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    # **Required.**
    # Specifies the DataSync agent (or agents) that can connect to your SMB
    # file server. You specify an agent by using its Amazon Resource Name
    # (ARN).
    member agent_arns : ::Array(::String), "AgentArns", required: true

    # Specifies the version of the SMB protocol that DataSync uses to access
    # your SMB file server.
    member mount_options : AWS::DataSync::SmbMountOptions, "MountOptions"

    # Specifies labels that help you categorize, filter, and search for your
    # Amazon Web Services resources. We recommend creating at least a name
    # tag for your location.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies the authentication protocol that DataSync uses to connect to
    # your SMB file server. DataSync supports `NTLM` (default) and
    # `KERBEROS` authentication.
    #
    # For more information, see [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member authentication_type : (AWS::DataSync::SmbAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::SmbAuthenticationType

    # Specifies the IPv4 or IPv6 addresses for the DNS servers that your SMB
    # file server belongs to. This parameter applies only if
    # `AuthenticationType` is set to `KERBEROS`.
    #
    # If you have multiple domains in your environment, configuring this
    # parameter makes sure that DataSync connects to the right SMB file
    # server.
    member dns_ip_addresses : ::Array(::String), "DnsIpAddresses"

    # Specifies a Kerberos principal, which is an identity in your Kerberos
    # realm that has permission to access the files, folders, and file
    # metadata in your SMB file server.
    #
    # A Kerberos principal might look like `HOST/kerberosuser@MYDOMAIN.ORG`.
    #
    # Principal names are case sensitive. Your DataSync task execution will
    # fail if the principal that you specify for this parameter doesn’t
    # exactly match the principal that you use to create the keytab file.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # Specifies your Kerberos key table (keytab) file, which includes
    # mappings between your Kerberos principal and encryption keys.
    #
    # To avoid task execution errors, make sure that the Kerberos principal
    # that you use to create the keytab file matches exactly what you
    # specify for `KerberosPrincipal`.
    member kerberos_keytab : ::Bytes, "KerberosKeytab", converter: AWS::JSON::Base64Converter

    # Specifies a Kerberos configuration file (`krb5.conf`) that defines
    # your Kerberos realm configuration.
    #
    # The file must be base64 encoded. If you're using the CLI, the encoding
    # is done for you.
    member kerberos_krb5_conf : ::Bytes, "KerberosKrb5Conf", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subdirectory="
      @subdirectory.inspect(io)
      io << ", server_hostname="
      @server_hostname.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", mount_options="
      @mount_options.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", dns_ip_addresses="
      @dns_ip_addresses.inspect(io)
      io << ", kerberos_principal="
      @kerberos_principal.inspect(io)
      io << ", kerberos_keytab="
      @kerberos_keytab.inspect(io)
      io << ", kerberos_krb5_conf="
      @kerberos_krb5_conf.inspect(io)
      io << ">"
    end
  end

  # CreateLocationSmbResponse
  class CreateLocationSmbResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the SMB location that you created.
    member location_arn : ::String, "LocationArn"

    define_shape_methods
  end

  # CreateTaskRequest
  class CreateTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of your transfer's source location.
    member source_location_arn : ::String, "SourceLocationArn", required: true

    # **Required.**
    # Specifies the ARN of your transfer's destination location.
    member destination_location_arn : ::String, "DestinationLocationArn", required: true

    # Specifies the Amazon Resource Name (ARN) of an Amazon CloudWatch log
    # group for monitoring your task.
    #
    # For Enhanced mode tasks, you don't need to specify anything. DataSync
    # automatically sends logs to a CloudWatch log group named
    # `/aws/datasync`.
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupArn"

    # Specifies the name of your task.
    member name : ::String, "Name"

    # Specifies your task's settings, such as preserving file metadata,
    # verifying data integrity, among other options.
    member options : AWS::DataSync::Options, "Options"

    # Specifies exclude filters that define the files, objects, and folders
    # in your source location that you don't want DataSync to transfer. For
    # more information and examples, see [Specifying what DataSync transfers
    # by using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member excludes : ::Array(AWS::DataSync::FilterRule), "Excludes"

    # Specifies a schedule for when you want your task to run. For more
    # information, see [Scheduling your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html).
    member schedule : AWS::DataSync::TaskSchedule, "Schedule"

    # Specifies the tags that you want to apply to your task.
    #
    # *Tags* are key-value pairs that help you manage, filter, and search
    # for your DataSync resources.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # Specifies include filters that define the files, objects, and folders
    # in your source location that you want DataSync to transfer. For more
    # information and examples, see [Specifying what DataSync transfers by
    # using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member includes : ::Array(AWS::DataSync::FilterRule), "Includes"

    # Configures a manifest, which is a list of files or objects that you
    # want DataSync to transfer. For more information and configuration
    # examples, see [Specifying what DataSync transfers by using a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
    #
    # When using this parameter, your caller identity (the role that you're
    # using DataSync with) must have the `iam:PassRole` permission. The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    member manifest_config : AWS::DataSync::ManifestConfig, "ManifestConfig"

    # Specifies how you want to configure a task report, which provides
    # detailed information about your DataSync transfer. For more
    # information, see [Monitoring your DataSync transfers with task
    # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    #
    # When using this parameter, your caller identity (the role that you're
    # using DataSync with) must have the `iam:PassRole` permission. The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    member task_report_config : AWS::DataSync::TaskReportConfig, "TaskReportConfig"

    # Specifies one of the following task modes for your data transfer:
    #
    # - `ENHANCED` - Transfer virtually unlimited numbers of objects with
    #   higher performance than Basic mode. Enhanced mode tasks optimize the
    #   data transfer process by listing, preparing, transferring, and
    #   verifying data in parallel. Enhanced mode is currently available for
    #   all transfers except those that use Amazon S3 on Outposts. To create
    #   an Enhanced mode task, the IAM role that you use to call the
    #   `CreateTask` operation must have the `iam:CreateServiceLinkedRole`
    #   permission.
    # - `BASIC` (default) - Transfer files or objects between Amazon Web
    #   Services storage and all other supported DataSync locations. Basic
    #   mode tasks are subject to
    #   [quotas](https://docs.aws.amazon.com/datasync/latest/userguide/datasync-limits.html)
    #   on the number of files, objects, and directories in a dataset. Basic
    #   mode sequentially prepares, transfers, and verifies data, making it
    #   slower than Enhanced mode for most workloads.
    #
    # For more information, see [Understanding task mode
    # differences](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html#task-mode-differences).
    member task_mode : (AWS::DataSync::TaskMode | ::String), "TaskMode", converter: AWS::DataSync::Converters::TaskMode

    define_shape_methods
  end

  # CreateTaskResponse
  class CreateTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "TaskArn"

    define_shape_methods
  end

  # Specifies configuration information for a customer-managed Secrets
  # Manager secret where a storage location credentials is stored in Secrets
  # Manager as plain text (for authentication token, secret key, or
  # password) or as binary (for Kerberos keytab). This configuration
  # includes the secret ARN, and the ARN for an IAM role that provides
  # access to the secret.
  #
  # **Note:**
  #
  # You can use either `CmkSecretConfig` or `CustomSecretConfig` to provide
  # credentials for a `CreateLocation` request. Do not provide both
  # parameters for the same request.
  class CustomSecretConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN for an Secrets Manager secret.
    member secret_arn : ::String, "SecretArn"

    # Specifies the ARN for the Identity and Access Management role that
    # DataSync uses to access the secret specified for `SecretArn`.
    member secret_access_role_arn : ::String, "SecretAccessRoleArn"

    define_shape_methods
  end

  # DeleteAgentRequest
  class DeleteAgentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent to delete. Use the
    # `ListAgents` operation to return a list of agents for your account and
    # Amazon Web Services Region.
    member agent_arn : ::String, "AgentArn", required: true

    define_shape_methods
  end

  class DeleteAgentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # DeleteLocation
  class DeleteLocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the location to delete.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DeleteLocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # DeleteTask
  class DeleteTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the task that you want to
    # delete.
    member task_arn : ::String, "TaskArn", required: true

    define_shape_methods
  end

  class DeleteTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # DescribeAgent
  class DescribeAgentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the DataSync agent that
    # you want information about.
    member agent_arn : ::String, "AgentArn", required: true

    define_shape_methods
  end

  # DescribeAgentResponse
  class DescribeAgentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the agent.
    member agent_arn : ::String, "AgentArn"

    # The name of the agent.
    member name : ::String, "Name"

    # The status of the agent.
    #
    # - If the status is `ONLINE`, the agent is configured properly and
    #   ready to use.
    # - If the status is `OFFLINE`, the agent has been out of contact with
    #   DataSync for five minutes or longer. This can happen for a few
    #   reasons. For more information, see [What do I do if my agent is
    #   offline?](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-agents.html#troubleshoot-agent-offline)
    member status : (AWS::DataSync::AgentStatus | ::String), "Status", converter: AWS::DataSync::Converters::AgentStatus

    # The last time that the agent was communicating with the DataSync
    # service.
    member last_connection_time : ::Time, "LastConnectionTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the agent was
    # [activated](https://docs.aws.amazon.com/datasync/latest/userguide/activate-agent.html).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of [service
    # endpoint](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html)
    # that your agent is connected to.
    member endpoint_type : (AWS::DataSync::EndpointType | ::String), "EndpointType", converter: AWS::DataSync::Converters::EndpointType

    # The network configuration that the agent uses when connecting to a
    # [VPC service
    # endpoint](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html#choose-service-endpoint-vpc).
    member private_link_config : AWS::DataSync::PrivateLinkConfig, "PrivateLinkConfig"

    # The platform-related details about the agent, such as the version
    # number.
    member platform : AWS::DataSync::Platform, "Platform"

    define_shape_methods
  end

  class DescribeLocationAzureBlobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of your Azure Blob Storage
    # transfer location.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationAzureBlobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of your Azure Blob Storage transfer location.
    member location_arn : ::String, "LocationArn"

    # The URL of the Azure Blob Storage container involved in your transfer.
    member location_uri : ::String, "LocationUri"

    # The authentication method DataSync uses to access your Azure Blob
    # Storage. DataSync can access blob storage using a shared access
    # signature (SAS) or an OpenID Connect (OIDC) token.
    member authentication_type : (AWS::DataSync::AzureBlobAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::AzureBlobAuthenticationType

    # The federated identity configuration that DataSync uses to access your
    # Azure Blob Storage using an OpenID Connect (OIDC) token.
    member federated_identity : AWS::DataSync::AzureFederatedIdentityConfig, "FederatedIdentity"

    # The type of blob that you want your objects or files to be when
    # transferring them into Azure Blob Storage. Currently, DataSync only
    # supports moving data into Azure Blob Storage as block blobs. For more
    # information on blob types, see the [Azure Blob Storage
    # documentation](https://learn.microsoft.com/en-us/rest/api/storageservices/understanding-block-blobs--append-blobs--and-page-blobs).
    member blob_type : (AWS::DataSync::AzureBlobType | ::String), "BlobType", converter: AWS::DataSync::Converters::AzureBlobType

    # The access tier that you want your objects or files transferred into.
    # This only applies when using the location as a transfer destination.
    # For more information, see [Access
    # tiers](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-access-tiers).
    member access_tier : (AWS::DataSync::AzureAccessTier | ::String), "AccessTier", converter: AWS::DataSync::Converters::AzureAccessTier

    # The ARNs of the DataSync agents that can connect with your Azure Blob
    # Storage container.
    member agent_arns : ::Array(::String), "AgentArns"

    # The time that your Azure Blob Storage transfer location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes configuration information for a DataSync-managed secret,
    # such as an authentication token that DataSync uses to access a
    # specific storage location. DataSync uses the default Amazon Web
    # Services-managed KMS key to encrypt this secret in Secrets Manager.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Describes configuration information for a DataSync-managed secret,
    # such as an authentication token that DataSync uses to access a
    # specific storage location, with a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Describes configuration information for a customer-managed secret,
    # such as an authentication token that DataSync uses to access a
    # specific storage location, with a customer-managed Identity and Access
    # Management (IAM) role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  # DescribeLocationEfsRequest
  class DescribeLocationEfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon EFS file system location
    # that you want information about.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  # DescribeLocationEfsResponse
  class DescribeLocationEfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the Amazon EFS file system location.
    member location_arn : ::String, "LocationArn"

    # The URL of the Amazon EFS file system location.
    member location_uri : ::String, "LocationUri"

    member ec2_config : AWS::DataSync::Ec2Config, "Ec2Config"

    # The time that the location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the access point that DataSync uses to access the Amazon
    # EFS file system.
    #
    # For more information, see [Accessing restricted file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam).
    member access_point_arn : ::String, "AccessPointArn"

    # The Identity and Access Management (IAM) role that allows DataSync to
    # access your Amazon EFS file system.
    #
    # For more information, see [Creating a DataSync IAM role for file
    # system
    # access](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam-role).
    member file_system_access_role_arn : ::String, "FileSystemAccessRoleArn"

    # Indicates whether DataSync uses Transport Layer Security (TLS)
    # encryption when transferring data to or from the Amazon EFS file
    # system.
    member in_transit_encryption : (AWS::DataSync::EfsInTransitEncryption | ::String), "InTransitEncryption", converter: AWS::DataSync::Converters::EfsInTransitEncryption

    define_shape_methods
  end

  class DescribeLocationFsxLustreRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the FSx for Lustre location to
    # describe.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationFsxLustreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the FSx for Lustre location that was
    # described.
    member location_arn : ::String, "LocationArn"

    # The URI of the FSx for Lustre location that was described.
    member location_uri : ::String, "LocationUri"

    # The Amazon Resource Names (ARNs) of the security groups that are
    # configured for the FSx for Lustre file system.
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    # The time that the FSx for Lustre location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeLocationFsxOntapRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for ONTAP file
    # system location that you want information about.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationFsxOntapResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time that the location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the FSx for ONTAP file system location.
    member location_arn : ::String, "LocationArn"

    # The uniform resource identifier (URI) of the FSx for ONTAP file system
    # location.
    member location_uri : ::String, "LocationUri"

    member protocol : AWS::DataSync::FsxProtocol, "Protocol"

    # The security groups that DataSync uses to access your FSx for ONTAP
    # file system.
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    # The ARN of the storage virtual machine (SVM) on your FSx for ONTAP
    # file system where you're copying data to or from.
    member storage_virtual_machine_arn : ::String, "StorageVirtualMachineArn"

    # The ARN of the FSx for ONTAP file system.
    member fsx_filesystem_arn : ::String, "FsxFilesystemArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", location_arn="
      @location_arn.inspect(io)
      io << ", location_uri="
      @location_uri.inspect(io)
      io << ", protocol="
      io << "[REDACTED]"
      io << ", security_group_arns="
      @security_group_arns.inspect(io)
      io << ", storage_virtual_machine_arn="
      @storage_virtual_machine_arn.inspect(io)
      io << ", fsx_filesystem_arn="
      @fsx_filesystem_arn.inspect(io)
      io << ">"
    end
  end

  class DescribeLocationFsxOpenZfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the FSx for OpenZFS location to
    # describe.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationFsxOpenZfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the FSx for OpenZFS location that was described.
    member location_arn : ::String, "LocationArn"

    # The uniform resource identifier (URI) of the FSx for OpenZFS location
    # that was described.
    #
    # Example: `fsxz://us-west-2.fs-1234567890abcdef02/fsx/folderA/folder`
    member location_uri : ::String, "LocationUri"

    # The ARNs of the security groups that are configured for the FSx for
    # OpenZFS file system.
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    # The type of protocol that DataSync uses to access your file system.
    member protocol : AWS::DataSync::FsxProtocol, "Protocol"

    # The time that the FSx for OpenZFS location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", location_uri="
      @location_uri.inspect(io)
      io << ", security_group_arns="
      @security_group_arns.inspect(io)
      io << ", protocol="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ">"
    end
  end

  class DescribeLocationFsxWindowsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for Windows File
    # Server location.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationFsxWindowsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the FSx for Windows File Server location.
    member location_arn : ::String, "LocationArn"

    # The uniform resource identifier (URI) of the FSx for Windows File
    # Server location.
    member location_uri : ::String, "LocationUri"

    # The ARNs of the Amazon EC2 security groups that provide access to your
    # file system's preferred subnet.
    #
    # For information about configuring security groups for file system
    # access, see the [Amazon FSx for Windows File Server User
    # Guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/limit-access-security-groups.html).
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    # The time that the FSx for Windows File Server location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The user with the permissions to mount and access the FSx for Windows
    # File Server file system.
    member user : ::String, "User"

    # The name of the Microsoft Active Directory domain that the FSx for
    # Windows File Server file system belongs to.
    member domain : ::String, "Domain"

    # Describes configuration information for a DataSync-managed secret,
    # such as a `Password` that DataSync uses to access a specific storage
    # location. DataSync uses the default Amazon Web Services-managed KMS
    # key to encrypt this secret in Secrets Manager.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Describes configuration information for a DataSync-managed secret,
    # such as a `Password` that DataSync uses to access a specific storage
    # location, with a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Describes configuration information for a customer-managed secret,
    # such as a `Password` that DataSync uses to access a specific storage
    # location, with a customer-managed Identity and Access Management (IAM)
    # role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  class DescribeLocationHdfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the HDFS location.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  class DescribeLocationHdfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the HDFS location.
    member location_arn : ::String, "LocationArn"

    # The URI of the HDFS location.
    member location_uri : ::String, "LocationUri"

    # The NameNode that manages the HDFS namespace.
    member name_nodes : ::Array(AWS::DataSync::HdfsNameNode), "NameNodes"

    # The size of the data blocks to write into the HDFS cluster.
    member block_size : ::Int32, "BlockSize"

    # The number of DataNodes to replicate the data to when writing to the
    # HDFS cluster.
    member replication_factor : ::Int32, "ReplicationFactor"

    # The URI of the HDFS cluster's Key Management Server (KMS).
    member kms_key_provider_uri : ::String, "KmsKeyProviderUri"

    # The Quality of Protection (QOP) configuration, which specifies the
    # Remote Procedure Call (RPC) and data transfer protection settings
    # configured on the HDFS cluster.
    member qop_configuration : AWS::DataSync::QopConfiguration, "QopConfiguration"

    # The type of authentication used to determine the identity of the user.
    member authentication_type : (AWS::DataSync::HdfsAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::HdfsAuthenticationType

    # The user name to identify the client on the host operating system.
    # This parameter is used if the `AuthenticationType` is defined as
    # `SIMPLE`.
    member simple_user : ::String, "SimpleUser"

    # The Kerberos principal with access to the files and folders on the
    # HDFS cluster. This parameter is used if the `AuthenticationType` is
    # defined as `KERBEROS`.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # The ARNs of the DataSync agents that can connect with your HDFS
    # cluster.
    member agent_arns : ::Array(::String), "AgentArns"

    # The time that the HDFS location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes configuration information for a DataSync-managed secret,
    # such as a `KerberosKeytab` that DataSync uses to access a specific
    # storage location. DataSync uses the default Amazon Web
    # Services-managed KMS key to encrypt this secret in Secrets Manager.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Describes configuration information for a DataSync-managed secret,
    # such as a `KerberosKeytab` that DataSync uses to access a specific
    # storage location, with a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Describes configuration information for a customer-managed secret,
    # such as a `KerberosKeytab` that DataSync uses to access a specific
    # storage location, with a customer-managed Identity and Access
    # Management (IAM) role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  # DescribeLocationNfsRequest
  class DescribeLocationNfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the NFS location that you
    # want information about.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  # DescribeLocationNfsResponse
  class DescribeLocationNfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the NFS location.
    member location_arn : ::String, "LocationArn"

    # The URI of the NFS location.
    member location_uri : ::String, "LocationUri"

    member on_prem_config : AWS::DataSync::OnPremConfig, "OnPremConfig"

    # The mount options that DataSync uses to mount your NFS file server.
    member mount_options : AWS::DataSync::NfsMountOptions, "MountOptions"

    # The time when the NFS location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # DescribeLocationObjectStorageRequest
  class DescribeLocationObjectStorageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the object storage system
    # location.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  # DescribeLocationObjectStorageResponse
  class DescribeLocationObjectStorageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the object storage system location.
    member location_arn : ::String, "LocationArn"

    # The URI of the object storage system location.
    member location_uri : ::String, "LocationUri"

    # The access key (for example, a user name) required to authenticate
    # with the object storage system.
    member access_key : ::String, "AccessKey"

    # The federated identity configuration that DataSync uses to access your
    # object storage using an OpenID Connect (OIDC) token.
    member federated_identity : AWS::DataSync::ObjectStorageFederatedIdentityConfig, "FederatedIdentity"

    # The port that your object storage server accepts inbound network
    # traffic on (for example, port 443).
    member server_port : ::Int32, "ServerPort"

    # The protocol that your object storage system uses to communicate.
    member server_protocol : (AWS::DataSync::ObjectStorageServerProtocol | ::String), "ServerProtocol", converter: AWS::DataSync::Converters::ObjectStorageServerProtocol

    # The ARNs of the DataSync agents that can connect with your object
    # storage system.
    member agent_arns : ::Array(::String), "AgentArns"

    # The time that the location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The certificate chain for DataSync to authenticate with your object
    # storage system if the system uses a private or self-signed certificate
    # authority (CA).
    member server_certificate : ::Bytes, "ServerCertificate", converter: AWS::JSON::Base64Converter

    # Describes configuration information for a DataSync-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location. DataSync uses the default
    # Amazon Web Services-managed KMS key to encrypt this secret in Secrets
    # Manager.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Describes configuration information for a DataSync-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Describes configuration information for a customer-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # Identity and Access Management (IAM) role that provides access to the
    # secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  # DescribeLocationS3Request
  class DescribeLocationS3Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the Amazon S3 location.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  # DescribeLocationS3Response
  class DescribeLocationS3Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the Amazon S3 location.
    member location_arn : ::String, "LocationArn"

    # The URL of the Amazon S3 location that was described.
    member location_uri : ::String, "LocationUri"

    # When Amazon S3 is a destination location, this is the storage class
    # that you chose for your objects.
    #
    # Some storage classes have behaviors that can affect your Amazon S3
    # storage costs. For more information, see [Storage class considerations
    # with Amazon S3
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    member s3_storage_class : (AWS::DataSync::S3StorageClass | ::String), "S3StorageClass", converter: AWS::DataSync::Converters::S3StorageClass

    member s3_config : AWS::DataSync::S3Config, "S3Config"

    # The ARNs of the DataSync agents deployed on your Outpost when using
    # working with Amazon S3 on Outposts.
    #
    # For more information, see [Deploy your DataSync agent on
    # Outposts](https://docs.aws.amazon.com/datasync/latest/userguide/deploy-agents.html#outposts-agent).
    member agent_arns : ::Array(::String), "AgentArns"

    # The time that the Amazon S3 location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # DescribeLocationSmbRequest
  class DescribeLocationSmbRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the SMB location that you
    # want information about.
    member location_arn : ::String, "LocationArn", required: true

    define_shape_methods
  end

  # DescribeLocationSmbResponse
  class DescribeLocationSmbResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the SMB location.
    member location_arn : ::String, "LocationArn"

    # The URI of the SMB location.
    member location_uri : ::String, "LocationUri"

    # The ARNs of the DataSync agents that can connect with your SMB file
    # server.
    member agent_arns : ::Array(::String), "AgentArns"

    # The user that can mount and access the files, folders, and file
    # metadata in your SMB file server. This element applies only if
    # `AuthenticationType` is set to `NTLM`.
    member user : ::String, "User"

    # The name of the Windows domain that the SMB file server belongs to.
    # This element applies only if `AuthenticationType` is set to `NTLM`.
    member domain : ::String, "Domain"

    # The SMB protocol version that DataSync uses to access your SMB file
    # server.
    member mount_options : AWS::DataSync::SmbMountOptions, "MountOptions"

    # The time that the SMB location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The IPv4 or IPv6 addresses for the DNS servers that your SMB file
    # server belongs to. This element applies only if `AuthenticationType`
    # is set to `KERBEROS`.
    member dns_ip_addresses : ::Array(::String), "DnsIpAddresses"

    # The Kerberos principal that has permission to access the files,
    # folders, and file metadata in your SMB file server.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # The authentication protocol that DataSync uses to connect to your SMB
    # file server.
    member authentication_type : (AWS::DataSync::SmbAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::SmbAuthenticationType

    # Describes configuration information for a DataSync-managed secret,
    # such as a `Password` or `KerberosKeytab` that DataSync uses to access
    # a specific storage location. DataSync uses the default Amazon Web
    # Services-managed KMS key to encrypt this secret in Secrets Manager.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Describes configuration information for a DataSync-managed secret,
    # such as a `Password` or `KerberosKeytab` that DataSync uses to access
    # a specific storage location, with a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Describes configuration information for a customer-managed secret,
    # such as a `Password` or `KerberosKeytab` that DataSync uses to access
    # a specific storage location, with a customer-managed Identity and
    # Access Management (IAM) role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  # DescribeTaskExecutionRequest
  class DescribeTaskExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the task execution that
    # you want information about.
    member task_execution_arn : ::String, "TaskExecutionArn", required: true

    define_shape_methods
  end

  # DescribeTaskExecutionResponse
  class DescribeTaskExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the task execution that you wanted information about.
    # `TaskExecutionArn` is hierarchical and includes `TaskArn` for the task
    # that was executed.
    #
    # For example, a `TaskExecution` value with the ARN
    # `arn:aws:datasync:us-east-1:111222333444:task/task-0208075f79cedf4a2/execution/exec-08ef1e88ec491019b`
    # executed the task with the ARN
    # `arn:aws:datasync:us-east-1:111222333444:task/task-0208075f79cedf4a2`.
    member task_execution_arn : ::String, "TaskExecutionArn"

    # The status of the task execution.
    member status : (AWS::DataSync::TaskExecutionStatus | ::String), "Status", converter: AWS::DataSync::Converters::TaskExecutionStatus

    member options : AWS::DataSync::Options, "Options"

    # A list of filter rules that exclude specific data during your
    # transfer. For more information and examples, see [Filtering data
    # transferred by
    # DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member excludes : ::Array(AWS::DataSync::FilterRule), "Excludes"

    # A list of filter rules that include specific data during your
    # transfer. For more information and examples, see [Filtering data
    # transferred by
    # DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member includes : ::Array(AWS::DataSync::FilterRule), "Includes"

    # The configuration of the manifest that lists the files or objects to
    # transfer. For more information, see [Specifying what DataSync
    # transfers by using a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
    member manifest_config : AWS::DataSync::ManifestConfig, "ManifestConfig"

    # The time that DataSync sends the request to start the task execution.
    # For non-queued tasks, `LaunchTime` and `StartTime` are typically the
    # same. For queued tasks, `LaunchTime` is typically later than
    # `StartTime` because previously queued tasks must finish running before
    # newer tasks can begin.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of files, objects, and directories that DataSync expects to
    # transfer over the network. This value is calculated while DataSync
    # [prepares](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses)
    # the transfer.
    #
    # How this gets calculated depends primarily on your task’s [transfer
    # mode](https://docs.aws.amazon.com/datasync/latest/userguide/API_Options.html#DataSync-Type-Options-TransferMode)
    # configuration:
    #
    # - If `TranserMode` is set to `CHANGED` - The calculation is based on
    #   comparing the content of the source and destination locations and
    #   determining the difference that needs to be transferred. The
    #   difference can include: Anything that's added or modified at the
    #   source location.
    # - Anything that's in both locations and modified at the destination
    #   after an initial transfer (unless
    #   [OverwriteMode](https://docs.aws.amazon.com/datasync/latest/userguide/API_Options.html#DataSync-Type-Options-OverwriteMode)
    #   is set to `NEVER`).
    # - **(Basic task mode only)** The number of items that DataSync expects
    #   to delete (if
    #   [PreserveDeletedFiles](https://docs.aws.amazon.com/datasync/latest/userguide/API_Options.html#DataSync-Type-Options-PreserveDeletedFiles)
    #   is set to `REMOVE`).
    #
    # If `TranserMode` is set to `ALL` - The calculation is based only on
    # the items that DataSync finds at the source location.
    #
    # **Note:**
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [EstimatedFoldersToTransfer](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-EstimatedFoldersToTransfer).
    member estimated_files_to_transfer : ::Int64, "EstimatedFilesToTransfer", default: 0_i64

    # The number of logical bytes that DataSync expects to write to the
    # destination location.
    member estimated_bytes_to_transfer : ::Int64, "EstimatedBytesToTransfer", default: 0_i64

    # The number of files, objects, and directories that DataSync actually
    # transfers over the network. This value is updated periodically during
    # your task execution when something is read from the source and sent
    # over the network.
    #
    # If DataSync fails to transfer something, this value can be less than
    # `EstimatedFilesToTransfer`. In some cases, this value can also be
    # greater than `EstimatedFilesToTransfer`. This element is
    # implementation-specific for some location types, so don't use it as an
    # exact indication of what's transferring or to monitor your task
    # execution.
    #
    # **Note:**
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [FoldersTransferred](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-FoldersTransferred).
    member files_transferred : ::Int64, "FilesTransferred", default: 0_i64

    # The number of logical bytes that DataSync actually writes to the
    # destination location.
    member bytes_written : ::Int64, "BytesWritten", default: 0_i64

    # The number of bytes that DataSync sends to the network before
    # compression (if compression is possible). For the number of bytes
    # transferred over the network, see
    # [BytesCompressed](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-BytesCompressed).
    member bytes_transferred : ::Int64, "BytesTransferred", default: 0_i64

    # The number of physical bytes that DataSync transfers over the network
    # after compression (if compression is possible). This number is
    # typically less than
    # [BytesTransferred](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-BytesTransferred)
    # unless the data isn't compressible.
    member bytes_compressed : ::Int64, "BytesCompressed", default: 0_i64

    # The result of the task execution.
    member result : AWS::DataSync::TaskExecutionResultDetail, "Result"

    # The configuration of your task report, which provides detailed
    # information about for your DataSync transfer. For more information,
    # see [Creating a task
    # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    member task_report_config : AWS::DataSync::TaskReportConfig, "TaskReportConfig"

    # The number of files, objects, and directories that DataSync actually
    # deletes in your destination location. If you don't configure your task
    # to [delete data in the destination that isn't in the
    # source](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html),
    # the value is always `0`.
    #
    # **Note:**
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [FoldersDeleted](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-FoldersDeleted).
    member files_deleted : ::Int64, "FilesDeleted", default: 0_i64

    # The number of files, objects, and directories that DataSync skips
    # during your transfer.
    #
    # **Note:**
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [FoldersSkipped](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-FoldersSkipped).
    member files_skipped : ::Int64, "FilesSkipped", default: 0_i64

    # The number of files, objects, and directories that DataSync verifies
    # during your transfer.
    #
    # **Note:**
    #
    # When you configure your task to [verify only the data that's
    # transferred](https://docs.aws.amazon.com/datasync/latest/userguide/configure-data-verification-options.html),
    # DataSync doesn't verify directories in some situations or files that
    # fail to transfer.
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [FoldersVerified](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-FoldersVerified).
    member files_verified : ::Int64, "FilesVerified", default: 0_i64

    # Indicates whether DataSync generated a complete [task
    # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html)
    # for your transfer.
    member report_result : AWS::DataSync::ReportResult, "ReportResult"

    # The number of files, objects, and directories that DataSync expects to
    # delete in your destination location. If you don't configure your task
    # to [delete data in the destination that isn't in the
    # source](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html),
    # the value is always `0`.
    #
    # **Note:**
    #
    # For [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html),
    # this counter only includes files or objects. Directories are counted
    # in
    # [EstimatedFoldersToDelete](https://docs.aws.amazon.com/datasync/latest/userguide/API_DescribeTaskExecution.html#DataSync-DescribeTaskExecution-response-EstimatedFoldersToDelete).
    member estimated_files_to_delete : ::Int64, "EstimatedFilesToDelete", default: 0_i64

    # The task mode that you're using. For more information, see [Choosing a
    # task mode for your data
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member task_mode : (AWS::DataSync::TaskMode | ::String), "TaskMode", converter: AWS::DataSync::Converters::TaskMode

    # The number of files or objects that DataSync will attempt to transfer
    # after comparing your source and destination locations.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    #
    # This counter isn't applicable if you configure your task to [transfer
    # all
    # data](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html#task-option-transfer-mode).
    # In that scenario, DataSync copies everything from the source to the
    # destination without comparing differences between the locations.
    member files_prepared : ::Int64, "FilesPrepared", default: 0_i64

    # The number of files or objects that DataSync finds at your locations.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member files_listed : AWS::DataSync::TaskExecutionFilesListedDetail, "FilesListed"

    # The number of files or objects that DataSync fails to prepare,
    # transfer, verify, and delete during your task execution.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member files_failed : AWS::DataSync::TaskExecutionFilesFailedDetail, "FilesFailed"

    # The number of directories that DataSync expects to delete in your
    # destination location. If you don't configure your task to [delete data
    # in the destination that isn't in the
    # source](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html),
    # the value is always `0`.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member estimated_folders_to_delete : ::Int64, "EstimatedFoldersToDelete"

    # The number of directories that DataSync expects to transfer over the
    # network. This value is calculated as DataSync
    # [prepares](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses)
    # directories to transfer.
    #
    # How this gets calculated depends primarily on your task’s [transfer
    # mode](https://docs.aws.amazon.com/datasync/latest/userguide/API_Options.html#DataSync-Type-Options-TransferMode)
    # configuration:
    #
    # - If `TranserMode` is set to `CHANGED` - The calculation is based on
    #   comparing the content of the source and destination locations and
    #   determining the difference that needs to be transferred. The
    #   difference can include: Anything that's added or modified at the
    #   source location.
    # - Anything that's in both locations and modified at the destination
    #   after an initial transfer (unless
    #   [OverwriteMode](https://docs.aws.amazon.com/datasync/latest/userguide/API_Options.html#DataSync-Type-Options-OverwriteMode)
    #   is set to `NEVER`).
    #
    # If `TranserMode` is set to `ALL` - The calculation is based only on
    # the items that DataSync finds at the source location.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member estimated_folders_to_transfer : ::Int64, "EstimatedFoldersToTransfer"

    # The number of directories that DataSync skips during your transfer.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_skipped : ::Int64, "FoldersSkipped"

    # The number of directories that DataSync will attempt to transfer after
    # comparing your source and destination locations.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    #
    # This counter isn't applicable if you configure your task to [transfer
    # all
    # data](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html#task-option-transfer-mode).
    # In that scenario, DataSync copies everything from the source to the
    # destination without comparing differences between the locations.
    member folders_prepared : ::Int64, "FoldersPrepared"

    # The number of directories that DataSync actually transfers over the
    # network. This value is updated periodically during your task execution
    # when something is read from the source and sent over the network.
    #
    # If DataSync fails to transfer something, this value can be less than
    # `EstimatedFoldersToTransfer`. In some cases, this value can also be
    # greater than `EstimatedFoldersToTransfer`.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_transferred : ::Int64, "FoldersTransferred"

    # The number of directories that DataSync verifies during your transfer.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_verified : ::Int64, "FoldersVerified"

    # The number of directories that DataSync actually deletes in your
    # destination location. If you don't configure your task to [delete data
    # in the destination that isn't in the
    # source](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html),
    # the value is always `0`.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_deleted : ::Int64, "FoldersDeleted"

    # The number of directories that DataSync finds at your locations.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_listed : AWS::DataSync::TaskExecutionFoldersListedDetail, "FoldersListed"

    # The number of directories that DataSync fails to list, prepare,
    # transfer, verify, and delete during your task execution.
    #
    # **Note:**
    #
    # Applies only to [Enhanced mode
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member folders_failed : AWS::DataSync::TaskExecutionFoldersFailedDetail, "FoldersFailed"

    # The time that the task execution actually begins. For non-queued
    # tasks, `LaunchTime` and `StartTime` are typically the same. For queued
    # tasks, `LaunchTime` is typically later than `StartTime` because
    # previously queued tasks must finish running before newer tasks can
    # begin.
    member launch_time : ::Time, "LaunchTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the transfer task ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # DescribeTaskRequest
  class DescribeTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the transfer task that you
    # want information about.
    member task_arn : ::String, "TaskArn", required: true

    define_shape_methods
  end

  # DescribeTaskResponse
  class DescribeTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of your task.
    member task_arn : ::String, "TaskArn"

    # The status of your task. For information about what each status means,
    # see [Task
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/create-task-how-to.html#understand-task-creation-statuses).
    member status : (AWS::DataSync::TaskStatus | ::String), "Status", converter: AWS::DataSync::Converters::TaskStatus

    # The name of your task.
    member name : ::String, "Name"

    # The ARN of the most recent task execution.
    member current_task_execution_arn : ::String, "CurrentTaskExecutionArn"

    # The ARN of your transfer's source location.
    member source_location_arn : ::String, "SourceLocationArn"

    # The ARN of your transfer's destination location.
    member destination_location_arn : ::String, "DestinationLocationArn"

    # The Amazon Resource Name (ARN) of an Amazon CloudWatch log group for
    # monitoring your task.
    #
    # For more information, see [Monitoring data transfers with CloudWatch
    # Logs](https://docs.aws.amazon.com/datasync/latest/userguide/configure-logging.html).
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupArn"

    # The ARNs of the [network
    # interfaces](https://docs.aws.amazon.com/datasync/latest/userguide/datasync-network.html#required-network-interfaces)
    # that DataSync created for your source location.
    member source_network_interface_arns : ::Array(::String), "SourceNetworkInterfaceArns"

    # The ARNs of the [network
    # interfaces](https://docs.aws.amazon.com/datasync/latest/userguide/datasync-network.html#required-network-interfaces)
    # that DataSync created for your destination location.
    member destination_network_interface_arns : ::Array(::String), "DestinationNetworkInterfaceArns"

    # The task's settings. For example, what file metadata gets preserved,
    # how data integrity gets verified at the end of your transfer,
    # bandwidth limits, among other options.
    member options : AWS::DataSync::Options, "Options"

    # The exclude filters that define the files, objects, and folders in
    # your source location that you don't want DataSync to transfer. For
    # more information and examples, see [Specifying what DataSync transfers
    # by using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member excludes : ::Array(AWS::DataSync::FilterRule), "Excludes"

    # The schedule for when you want your task to run. For more information,
    # see [Scheduling your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html).
    member schedule : AWS::DataSync::TaskSchedule, "Schedule"

    # If there's an issue with your task, you can use the error code to help
    # you troubleshoot the problem. For more information, see
    # [Troubleshooting issues with DataSync
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-locations-tasks.html).
    member error_code : ::String, "ErrorCode"

    # If there's an issue with your task, you can use the error details to
    # help you troubleshoot the problem. For more information, see
    # [Troubleshooting issues with DataSync
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-locations-tasks.html).
    member error_detail : ::String, "ErrorDetail"

    # The time that the task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The include filters that define the files, objects, and folders in
    # your source location that you want DataSync to transfer. For more
    # information and examples, see [Specifying what DataSync transfers by
    # using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member includes : ::Array(AWS::DataSync::FilterRule), "Includes"

    # The configuration of the manifest that lists the files or objects that
    # you want DataSync to transfer. For more information, see [Specifying
    # what DataSync transfers by using a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
    member manifest_config : AWS::DataSync::ManifestConfig, "ManifestConfig"

    # The configuration of your task report, which provides detailed
    # information about your DataSync transfer. For more information, see
    # [Monitoring your DataSync transfers with task
    # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    member task_report_config : AWS::DataSync::TaskReportConfig, "TaskReportConfig"

    # The details about your [task
    # schedule](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html).
    member schedule_details : AWS::DataSync::TaskScheduleDetails, "ScheduleDetails"

    # The task mode that you're using. For more information, see [Choosing a
    # task mode for your data
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member task_mode : (AWS::DataSync::TaskMode | ::String), "TaskMode", converter: AWS::DataSync::Converters::TaskMode

    define_shape_methods
  end

  # The subnet and security groups that DataSync uses to connect to one of
  # your Amazon EFS file system's [mount
  # targets](https://docs.aws.amazon.com/efs/latest/ug/accessing-fs.html).
  class Ec2Config
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of a subnet where DataSync creates the [network
    # interfaces](https://docs.aws.amazon.com/datasync/latest/userguide/datasync-network.html#required-network-interfaces)
    # for managing traffic during your transfer.
    #
    # The subnet must be located:
    #
    # - In the same virtual private cloud (VPC) as the Amazon EFS file
    #   system.
    # - In the same Availability Zone as at least one mount target for the
    #   Amazon EFS file system.
    #
    # **Note:**
    #
    # You don't need to specify a subnet that includes a file system mount
    # target.
    member subnet_arn : ::String, "SubnetArn", required: true

    # **Required.**
    # Specifies the Amazon Resource Names (ARNs) of the security groups
    # associated with an Amazon EFS file system's mount target.
    member security_group_arns : ::Array(::String), "SecurityGroupArns", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::EfsInTransitEncryption, EfsInTransitEncryption,
    {None, "NONE", ""},
    {Tls12, "TLS1_2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::EndpointType, EndpointType,
    {Public, "PUBLIC", ""},
    {PrivateLink, "PRIVATE_LINK", ""},
    {Fips, "FIPS", ""},
    {FipsPrivateLink, "FIPS_PRIVATE_LINK", ""},
  )

  # Specifies which files, folders, and objects to include or exclude when
  # transferring files from source to destination.
  class FilterRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of filter rule to apply. DataSync only supports the
    # SIMPLE_PATTERN rule type.
    member filter_type : (AWS::DataSync::FilterType | ::String), "FilterType", converter: AWS::DataSync::Converters::FilterType

    # A single filter string that consists of the patterns to include or
    # exclude. The patterns are delimited by "|" (that is, a pipe), for
    # example: `/folder1|/folder2`
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::FilterType, FilterType,
    {SimplePattern, "SIMPLE_PATTERN", ""},
  )

  # Specifies the data transfer protocol that DataSync uses to access your
  # Amazon FSx file system.
  class FsxProtocol
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the Network File System (NFS) protocol configuration that
    # DataSync uses to access your FSx for OpenZFS file system or FSx for
    # ONTAP file system's storage virtual machine (SVM).
    member nfs : AWS::DataSync::FsxProtocolNfs, "NFS"

    # Specifies the Server Message Block (SMB) protocol configuration that
    # DataSync uses to access your FSx for ONTAP file system's SVM.
    member smb : AWS::DataSync::FsxProtocolSmb, "SMB"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " nfs="
      @nfs.inspect(io)
      io << ", smb="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the Network File System (NFS) protocol configuration that
  # DataSync uses to access your FSx for OpenZFS file system or FSx for
  # ONTAP file system's storage virtual machine (SVM).
  class FsxProtocolNfs
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member mount_options : AWS::DataSync::NfsMountOptions, "MountOptions"

    define_shape_methods
  end

  # Specifies the Server Message Block (SMB) protocol configuration that
  # DataSync uses to access your Amazon FSx for NetApp ONTAP file system's
  # storage virtual machine (SVM). For more information, see [Providing
  # DataSync access to FSx for ONTAP file
  # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-access).
  class FsxProtocolSmb
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies a user that can mount and access the files, folders, and
    # metadata in your SVM.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [Using the SMB
    # protocol](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-smb).
    member user : ::String, "User", required: true

    # Specifies the name of the Windows domain that your storage virtual
    # machine (SVM) belongs to.
    #
    # If you have multiple domains in your environment, configuring this
    # setting makes sure that DataSync connects to the right SVM.
    #
    # If you have multiple Active Directory domains in your environment,
    # configuring this parameter makes sure that DataSync connects to the
    # right SVM.
    member domain : ::String, "Domain"

    member mount_options : AWS::DataSync::SmbMountOptions, "MountOptions"

    # Specifies the password of a user who has permission to access your
    # SVM.
    member password : ::String, "Password", default: ""

    # Describes configuration information for a DataSync-managed secret,
    # such as a `Password` that DataSync uses to access a specific storage
    # location. DataSync uses the default Amazon Web Services-managed KMS
    # key to encrypt this secret in Secrets Manager.
    #
    # **Note:**
    #
    # Do not provide this for a `CreateLocation` request.
    # `ManagedSecretConfig` is a ReadOnly property and is only be populated
    # in the `DescribeLocation` response.
    member managed_secret_config : AWS::DataSync::ManagedSecretConfig, "ManagedSecretConfig"

    # Specifies configuration information for a DataSync-managed secret,
    # which includes the password that DataSync uses to access a specific
    # FSx for ONTAP storage location (using SMB), with a customer-managed
    # KMS key.
    #
    # When you include this parameter as part of a `CreateLocationFsxOntap`
    # request, you provide only the KMS key ARN. DataSync uses this KMS key
    # together with the `Password` you specify for to create a
    # DataSync-managed secret to store the location access credentials.
    #
    # Make sure that DataSync has permission to access the KMS key that you
    # specify. For more information, see [Using a service-managed secret
    # encrypted with a custom KMS
    # key](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#service-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `Password`) or
    # `CustomSecretConfig` (without `Password`) to provide credentials for a
    # `CreateLocationFsxOntap` request. Do not provide both parameters for
    # the same request.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed Secrets
    # Manager secret where the password for an FSx for ONTAP storage
    # location (using SMB) is stored in plain text, in Secrets Manager. This
    # configuration includes the secret ARN, and the ARN for an IAM role
    # that provides access to the secret. For more information, see [Using a
    # secret that you
    # manage](https://docs.aws.amazon.com/datasync/latest/userguide/location-credentials.html#custom-secret-custom-key).
    #
    # **Note:**
    #
    # You can use either `CmkSecretConfig` (with `Password`) or
    # `CustomSecretConfig` (without `Password`) to provide credentials for a
    # `CreateLocationFsxOntap` request. Do not provide both parameters for
    # the same request.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      @user.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", mount_options="
      @mount_options.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", managed_secret_config="
      @managed_secret_config.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  # Specifies the data transfer protocol that DataSync uses to access your
  # Amazon FSx file system.
  #
  # **Note:**
  #
  # You can't update the Network File System (NFS) protocol configuration
  # for FSx for ONTAP locations. DataSync currently only supports NFS
  # version 3 with this location type.
  class FsxUpdateProtocol
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member nfs : AWS::DataSync::FsxProtocolNfs, "NFS"

    # Specifies the Server Message Block (SMB) protocol configuration that
    # DataSync uses to access your FSx for ONTAP file system's storage
    # virtual machine (SVM).
    member smb : AWS::DataSync::FsxUpdateProtocolSmb, "SMB"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " nfs="
      @nfs.inspect(io)
      io << ", smb="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the Server Message Block (SMB) protocol configuration that
  # DataSync uses to access your Amazon FSx for NetApp ONTAP file system's
  # storage virtual machine (SVM). For more information, see [Providing
  # DataSync access to FSx for ONTAP file
  # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-access).
  class FsxUpdateProtocolSmb
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the name of the Windows domain that your storage virtual
    # machine (SVM) belongs to.
    #
    # If you have multiple Active Directory domains in your environment,
    # configuring this parameter makes sure that DataSync connects to the
    # right SVM.
    member domain : ::String, "Domain"

    member mount_options : AWS::DataSync::SmbMountOptions, "MountOptions"

    # Specifies the password of a user who has permission to access your
    # SVM.
    member password : ::String, "Password"

    # Specifies a user that can mount and access the files, folders, and
    # metadata in your SVM.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [Using the SMB
    # protocol](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-smb).
    member user : ::String, "User"

    # Specifies configuration information for a DataSync-managed secret,
    # such as a `Password` or set of credentials that DataSync uses to
    # access a specific transfer location, and a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as a `Password` or set of credentials that DataSync uses to
    # access a specific transfer location. This configuration includes the
    # secret ARN, and the ARN for an IAM role that provides access to the
    # secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain="
      @domain.inspect(io)
      io << ", mount_options="
      @mount_options.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", user="
      @user.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::Gid, Gid,
    {None, "NONE", ""},
    {IntValue, "INT_VALUE", ""},
    {Name, "NAME", ""},
    {Both, "BOTH", ""},
  )

  # External identity parameters for Google Cloud Storage.
  class GoogleOidcConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Human-readable project name (e.g. "my-project").
    member project_name : ::String, "ProjectName", required: true

    # **Required.**
    # Numeric project ID as a string (e.g. "123456789").
    member project_number : ::String, "ProjectNumber", required: true

    # **Required.**
    # Human-readable pool name (e.g. "my-pool").
    member identity_pool_name : ::String, "IdentityPoolName", required: true

    # **Required.**
    # Human-readable provider name (e.g. "my-oidc-provider").
    member identity_provider_name : ::String, "IdentityProviderName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::HdfsAuthenticationType, HdfsAuthenticationType,
    {Simple, "SIMPLE", ""},
    {Kerberos, "KERBEROS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::HdfsDataTransferProtection, HdfsDataTransferProtection,
    {Disabled, "DISABLED", ""},
    {Authentication, "AUTHENTICATION", ""},
    {Integrity, "INTEGRITY", ""},
    {Privacy, "PRIVACY", ""},
  )

  # The NameNode of the Hadoop Distributed File System (HDFS). The NameNode
  # manages the file system's namespace. The NameNode performs operations
  # such as opening, closing, and renaming files and directories. The
  # NameNode contains the information to map blocks of data to the
  # DataNodes.
  class HdfsNameNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The hostname of the NameNode in the HDFS cluster. This value is the IP
    # address or Domain Name Service (DNS) name of the NameNode. An agent
    # that's installed on-premises uses this hostname to communicate with
    # the NameNode in the network.
    member hostname : ::String, "Hostname", required: true

    # **Required.**
    # The port that the NameNode uses to listen to client requests.
    member port : ::Int32, "Port", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::HdfsRpcProtection, HdfsRpcProtection,
    {Disabled, "DISABLED", ""},
    {Authentication, "AUTHENTICATION", ""},
    {Integrity, "INTEGRITY", ""},
    {Privacy, "PRIVACY", ""},
  )

  struct InternalExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # This exception is thrown when an error occurs in the DataSync service.
  class InternalException < ServiceError
    cbor_error InternalExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    member error_code : ::String, "errorCode"

    member datasync_error_code : ::String, "datasyncErrorCode"

    define_shape_methods
  end

  # This exception is thrown when the client submits a malformed request.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  # ListAgentsRequest
  class ListAgentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the maximum number of DataSync agents to list in a response.
    # By default, a response shows a maximum of 100 agents.
    member max_results : ::Int32, "MaxResults"

    # Specifies an opaque string that indicates the position to begin the
    # next list of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListAgentsResponse
  class ListAgentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of DataSync agents in your Amazon Web Services account in the
    # Amazon Web Services Region specified in the request. The list is
    # ordered by the agents' Amazon Resource Names (ARNs).
    member agents : ::Array(AWS::DataSync::AgentListEntry), "Agents"

    # The opaque string that indicates the position to begin the next list
    # of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListLocationsRequest
  class ListLocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of locations to return.
    member max_results : ::Int32, "MaxResults"

    # An opaque string that indicates the position at which to begin the
    # next list of locations.
    member next_token : ::String, "NextToken"

    # You can use API filters to narrow down the list of resources returned
    # by `ListLocations`. For example, to retrieve all tasks on a specific
    # source location, you can use `ListLocations` with filter name
    # `LocationType S3` and `Operator Equals`.
    member filters : ::Array(AWS::DataSync::LocationFilter), "Filters"

    define_shape_methods
  end

  # ListLocationsResponse
  class ListLocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that contains a list of locations.
    member locations : ::Array(AWS::DataSync::LocationListEntry), "Locations"

    # An opaque string that indicates the position at which to begin
    # returning the next list of locations.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListTagsForResourceRequest
  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the resource that you want
    # tag information on.
    member resource_arn : ::String, "ResourceArn", required: true

    # Specifies how many results that you want in the response.
    member max_results : ::Int32, "MaxResults"

    # Specifies an opaque string that indicates the position to begin the
    # next list of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListTagsForResourceResponse
  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of tags applied to the specified resource.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    # The opaque string that indicates the position to begin the next list
    # of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListTaskExecutions
  class ListTaskExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the Amazon Resource Name (ARN) of the task that you want
    # execution information about.
    member task_arn : ::String, "TaskArn"

    # Specifies how many results you want in the response.
    member max_results : ::Int32, "MaxResults"

    # Specifies an opaque string that indicates the position at which to
    # begin the next list of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListTaskExecutionsResponse
  class ListTaskExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of the task's executions.
    member task_executions : ::Array(AWS::DataSync::TaskExecutionListEntry), "TaskExecutions"

    # The opaque string that indicates the position to begin the next list
    # of results in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # ListTasksRequest
  class ListTasksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of tasks to return.
    member max_results : ::Int32, "MaxResults"

    # An opaque string that indicates the position at which to begin the
    # next list of tasks.
    member next_token : ::String, "NextToken"

    # You can use API filters to narrow down the list of resources returned
    # by `ListTasks`. For example, to retrieve all tasks on a specific
    # source location, you can use `ListTasks` with filter name `LocationId`
    # and `Operator Equals` with the ARN for the location.
    member filters : ::Array(AWS::DataSync::TaskFilter), "Filters"

    define_shape_methods
  end

  # ListTasksResponse
  class ListTasksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of all the tasks that are returned.
    member tasks : ::Array(AWS::DataSync::TaskListEntry), "Tasks"

    # An opaque string that indicates the position at which to begin
    # returning the next list of tasks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Narrow down the list of resources returned by `ListLocations`. For
  # example, to see all your Amazon S3 locations, create a filter using
  # `"Name": "LocationType"`, `"Operator": "Equals"`, and `"Values": "S3"`.
  #
  # For more information, see [filtering
  # resources](https://docs.aws.amazon.com/datasync/latest/userguide/query-resources.html).
  class LocationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter being used. Each API call supports a list of
    # filters that are available for it (for example, `LocationType` for
    # `ListLocations`).
    member name : (AWS::DataSync::LocationFilterName | ::String), "Name", converter: AWS::DataSync::Converters::LocationFilterName, required: true

    # **Required.**
    # The values that you want to filter for. For example, you might want to
    # display only Amazon S3 locations.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator that is used to compare filter values (for example,
    # `Equals` or `Contains`).
    member operator : (AWS::DataSync::Operator | ::String), "Operator", converter: AWS::DataSync::Converters::Operator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::LocationFilterName, LocationFilterName,
    {LocationUri, "LocationUri", ""},
    {LocationType, "LocationType", ""},
    {CreationTime, "CreationTime", ""},
  )

  # Represents a single entry in a list of locations. `LocationListEntry`
  # returns an array that contains a list of locations when the
  # [ListLocations](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListLocations.html)
  # operation is called.
  class LocationListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the location. For Network File
    # System (NFS) or Amazon EFS, the location is the export path. For
    # Amazon S3, the location is the prefix path that you want to mount and
    # use as the root of the location.
    member location_arn : ::String, "LocationArn"

    # Represents a list of URIs of a location. `LocationUri` returns an
    # array that contains a list of locations when the
    # [ListLocations](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListLocations.html)
    # operation is called.
    #
    # Format: `TYPE://GLOBAL_ID/SUBDIR`.
    #
    # TYPE designates the type of location (for example, `nfs` or `s3`).
    #
    # GLOBAL_ID is the globally unique identifier of the resource that backs
    # the location. An example for EFS is `us-east-2.fs-abcd1234`. An
    # example for Amazon S3 is the bucket name, such as `myBucket`. An
    # example for NFS is a valid IPv4 or IPv6 address or a hostname that is
    # compliant with DNS.
    #
    # SUBDIR is a valid file system path, delimited by forward slashes as is
    # the *nix convention. For NFS and Amazon EFS, it's the export path to
    # mount the location. For Amazon S3, it's the prefix path that you mount
    # to and treat as the root of the location.
    member location_uri : ::String, "LocationUri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::LogLevel, LogLevel,
    {Off, "OFF", ""},
    {Basic, "BASIC", ""},
    {Transfer, "TRANSFER", ""},
  )

  # Specifies configuration information for a DataSync-managed secret, such
  # as an authentication token or set of credentials that DataSync uses to
  # access a specific transfer location. DataSync uses the default Amazon
  # Web Services-managed KMS key to encrypt this secret in Secrets Manager.
  class ManagedSecretConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN for an Secrets Manager secret.
    member secret_arn : ::String, "SecretArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ManifestAction, ManifestAction,
    {Transfer, "TRANSFER", ""},
  )

  # Configures a manifest, which is a list of files or objects that you want
  # DataSync to transfer. For more information and configuration examples,
  # see [Specifying what DataSync transfers by using a
  # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
  class ManifestConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies what DataSync uses the manifest for.
    member action : (AWS::DataSync::ManifestAction | ::String), "Action", converter: AWS::DataSync::Converters::ManifestAction

    # Specifies the file format of your manifest. For more information, see
    # [Creating a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html#transferring-with-manifest-create).
    member format : (AWS::DataSync::ManifestFormat | ::String), "Format", converter: AWS::DataSync::Converters::ManifestFormat

    # Specifies the manifest that you want DataSync to use and where it's
    # hosted.
    #
    # **Note:**
    #
    # You must specify this parameter if you're configuring a new manifest
    # on or after February 7, 2024.
    #
    # If you don't, you'll get a 400 status code and `ValidationException`
    # error stating that you're missing the IAM role for DataSync to access
    # the S3 bucket where you're hosting your manifest. For more
    # information, see [Providing DataSync access to your
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html#transferring-with-manifest-access).
    member source : AWS::DataSync::SourceManifestConfig, "Source"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ManifestFormat, ManifestFormat,
    {Csv, "CSV", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::Mtime, Mtime,
    {None, "NONE", ""},
    {Preserve, "PRESERVE", ""},
  )

  # Specifies how DataSync can access a location using the NFS protocol.
  class NfsMountOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the NFS version that you want DataSync to use when mounting
    # your NFS share. If the server refuses to use the version specified,
    # the task fails.
    #
    # You can specify the following options:
    #
    # - `AUTOMATIC` (default): DataSync chooses NFS version 4.1. For Amazon
    #   FSx for OpenZFS locations, DataSync first attempts to use NFS
    #   version 4.2, then falls back to version 4.1, and then to earlier
    #   versions if needed.
    # - `NFS3`: Stateless protocol version that allows for asynchronous
    #   writes on the server.
    # - `NFSv4_0`: Stateful, firewall-friendly protocol version that
    #   supports delegations and pseudo file systems.
    # - `NFSv4_1`: Stateful protocol version that supports sessions,
    #   directory delegations, and parallel data processing. NFS version 4.1
    #   also includes all features available in version 4.0.
    # - `NFSv4_2`: Stateful protocol version that supports sparse file
    #   operations, space reservation, and server-side copy operations, in
    #   addition to all features available in version 4.1. Selecting NFS
    #   version 4.2 requires an Enhanced mode task.
    #
    # **Note:**
    #
    # DataSync currently only supports NFS version 3 with Amazon FSx for
    # NetApp ONTAP locations.
    member version : (AWS::DataSync::NfsVersion | ::String), "Version", converter: AWS::DataSync::Converters::NfsVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::NfsVersion, NfsVersion,
    {Automatic, "AUTOMATIC", ""},
    {Nfs3, "NFS3", ""},
    {Nfs40, "NFS4_0", ""},
    {Nfs41, "NFS4_1", ""},
    {Nfs42, "NFS4_2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ObjectMetadata, ObjectMetadata,
    {Preserve, "PRESERVE", ""},
    {None, "NONE", ""},
  )

  # Specifies cloud-provider-specific external identity parameters used when
  # exchanging the Amazon Web Services web token for an OpenID Connect token
  # at the object storage provider.
  class ObjectStorageExternalIdentityConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # External identity parameters for Google Cloud Storage.
    member google_oidc : AWS::DataSync::GoogleOidcConfig, "GoogleOidc"

    define_shape_methods
  end

  # Specifies federated identity parameters that allow DataSync to obtain
  # OpenID Connect token for access to customer object storage. The token
  # allows for temporary, short-term access to the storage. DataSync
  # automatically refreshes the token to assure uninterrupted access to the
  # storage.
  #
  # **Note:**
  #
  # Federated identity parameters are an alternative to the
  # `AccessKey`/`SecretKey` credentials that are expected to be valid
  # long-term (e.g. at least for the duration of DataSync task execution).
  # Do not specify federated identity and the key parameters for the same
  # object storage location.
  class ObjectStorageFederatedIdentityConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ARN for an Amazon Web Services role that allows DataSync
    # to invoke STS GetWebIdentityToken API on behalf of the customer
    # account and to obtain Amazon Web Services STS JWT (web token).
    member aws_iam_role : ::String, "AwsIamRole"

    # Specifies cloud-provider-specific external identity parameters used
    # when exchanging the Amazon Web Services web token for an OpenID
    # Connect token at the object storage provider.
    member external_identity : AWS::DataSync::ObjectStorageExternalIdentityConfig, "ExternalIdentity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ObjectStorageServerProtocol, ObjectStorageServerProtocol,
    {Https, "HTTPS", ""},
    {Http, "HTTP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ObjectTags, ObjectTags,
    {Preserve, "PRESERVE", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ObjectVersionIds, ObjectVersionIds,
    {Include, "INCLUDE", ""},
    {None, "NONE", ""},
  )

  # The DataSync agents that can connect to your Network File System (NFS)
  # file server.
  class OnPremConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Names (ARNs) of the DataSync agents that can
    # connect to your NFS file server.
    #
    # You can specify more than one agent. For more information, see [Using
    # multiple DataSync
    # agents](https://docs.aws.amazon.com/datasync/latest/userguide/do-i-need-datasync-agent.html#multiple-agents).
    member agent_arns : ::Array(::String), "AgentArns", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::Operator, Operator,
    {Eq, "Equals", ""},
    {Ne, "NotEquals", ""},
    {In, "In", ""},
    {Le, "LessThanOrEqual", ""},
    {Lt, "LessThan", ""},
    {Ge, "GreaterThanOrEqual", ""},
    {Gt, "GreaterThan", ""},
    {Contains, "Contains", ""},
    {NotContains, "NotContains", ""},
    {BeginsWith, "BeginsWith", ""},
  )

  # Indicates how your transfer task is configured. These options include
  # how DataSync handles files, objects, and their associated metadata
  # during your transfer. You also can specify how to verify data integrity,
  # set bandwidth limits for your task, among other options.
  #
  # Each option has a default value. Unless you need to, you don't have to
  # configure any option before calling
  # [StartTaskExecution](https://docs.aws.amazon.com/datasync/latest/userguide/API_StartTaskExecution.html).
  #
  # You also can override your task options for each task execution. For
  # example, you might want to adjust the `LogLevel` for an individual
  # execution.
  class Options
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies if and how DataSync checks the integrity of your data at the
    # end of your transfer.
    #
    # - `ONLY_FILES_TRANSFERRED` (recommended) - DataSync calculates the
    #   checksum of transferred data (including metadata) at the source
    #   location. At the end of the transfer, DataSync then compares this
    #   checksum to the checksum calculated on that data at the destination.
    #   This is the default option for [Enhanced mode
    #   tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    #   We recommend this option when transferring to S3 Glacier Flexible
    #   Retrieval or S3 Glacier Deep Archive storage classes. For more
    #   information, see [Storage class considerations with Amazon S3
    #   locations](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    # - `POINT_IN_TIME_CONSISTENT` - At the end of the transfer, DataSync
    #   checks the entire source and destination to verify that both
    #   locations are fully synchronized. The is the default option for
    #   [Basic mode
    #   tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html)
    #   and isn't currently supported with Enhanced mode tasks. If you use a
    #   [manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html),
    #   DataSync only scans and verifies what's listed in the manifest. You
    #   can't use this option when transferring to S3 Glacier Flexible
    #   Retrieval or S3 Glacier Deep Archive storage classes. For more
    #   information, see [Storage class considerations with Amazon S3
    #   locations](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    # - `NONE` - DataSync performs data integrity checks only during your
    #   transfer. Unlike other options, there's no additional verification
    #   at the end of your transfer.
    member verify_mode : (AWS::DataSync::VerifyMode | ::String), "VerifyMode", converter: AWS::DataSync::Converters::VerifyMode

    # Specifies whether DataSync should modify or preserve data at the
    # destination location.
    #
    # - `ALWAYS` (default) - DataSync modifies data in the destination
    #   location when source data (including metadata) has changed. If
    #   DataSync overwrites objects, you might incur additional charges for
    #   certain Amazon S3 storage classes (for example, for retrieval or
    #   early deletion). For more information, see [Storage class
    #   considerations with Amazon S3
    #   transfers](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    # - `NEVER` - DataSync doesn't overwrite data in the destination
    #   location even if the source data has changed. You can use this
    #   option to protect against overwriting changes made to files or
    #   objects in the destination.
    member overwrite_mode : (AWS::DataSync::OverwriteMode | ::String), "OverwriteMode", converter: AWS::DataSync::Converters::OverwriteMode

    # Specifies whether to preserve metadata indicating the last time a file
    # was read or written to.
    #
    # **Note:**
    #
    # The behavior of `Atime` isn't fully standard across platforms, so
    # DataSync can only do this on a best-effort basis.
    #
    # - `BEST_EFFORT` (default) - DataSync attempts to preserve the original
    #   `Atime` attribute on all source files (that is, the version before
    #   the `PREPARING` steps of the task execution). This option is
    #   recommended.
    # - `NONE` - Ignores `Atime`.
    #
    # **Note:**
    #
    # The following applies only to Basic mode tasks:
    #
    # If `Atime` is set to `BEST_EFFORT`, `Mtime` must be set to `PRESERVE`.
    #
    # If `Atime` is set to `NONE`, `Mtime` must also be `NONE`.
    #
    # Enhanced mode tasks support configuring `Atime` independently of
    # `Mtime`.
    member atime : (AWS::DataSync::Atime | ::String), "Atime", converter: AWS::DataSync::Converters::Atime

    # Specifies whether to preserve metadata indicating the last time that a
    # file was written to before the `PREPARING` step of your task
    # execution. This option is required when you need to run the a task
    # more than once.
    #
    # - `PRESERVE` (default) - Preserves original `Mtime`, which is
    #   recommended.
    # - `NONE` - Ignores `Mtime`.
    #
    # **Note:**
    #
    # The following applies only to Basic mode tasks:
    #
    # If `Mtime` is set to `PRESERVE`, `Atime` must be set to `BEST_EFFORT`.
    #
    # If `Mtime` is set to `NONE`, `Atime` must also be set to `NONE`.
    #
    # Enhanced mode tasks don't support `Mtime` set to `NONE`.
    member mtime : (AWS::DataSync::Mtime | ::String), "Mtime", converter: AWS::DataSync::Converters::Mtime

    # Specifies the POSIX user ID (UID) of the file's owner.
    #
    # - `INT_VALUE` (default) - Preserves the integer value of UID and group
    #   ID (GID), which is recommended.
    # - `NONE` - Ignores UID and GID.
    #
    # For more information, see [Metadata copied by
    # DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/special-files.html#metadata-copied).
    member uid : (AWS::DataSync::Uid | ::String), "Uid", converter: AWS::DataSync::Converters::Uid

    # Specifies the POSIX group ID (GID) of the file's owners.
    #
    # - `INT_VALUE` (default) - Preserves the integer value of user ID (UID)
    #   and GID, which is recommended.
    # - `NONE` - Ignores UID and GID.
    #
    # For more information, see [Understanding how DataSync handles file and
    # object
    # metadata](https://docs.aws.amazon.com/datasync/latest/userguide/metadata-copied.html).
    member gid : (AWS::DataSync::Gid | ::String), "Gid", converter: AWS::DataSync::Converters::Gid

    # Specifies whether files in the destination location that don't exist
    # in the source should be preserved. This option can affect your Amazon
    # S3 storage cost. If your task deletes objects, you might incur minimum
    # storage duration charges for certain storage classes. For detailed
    # information, see [Considerations when working with Amazon S3 storage
    # classes in
    # DataSync](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    #
    # - `PRESERVE` (default) - Ignores such destination files, which is
    #   recommended.
    # - `REMOVE` - Deletes destination files that aren’t present in the
    #   source.
    #
    # **Note:**
    #
    # If you set this parameter to `REMOVE`, you can't set `TransferMode` to
    # `ALL`. When you transfer all data, DataSync doesn't scan your
    # destination location and doesn't know what to delete.
    member preserve_deleted_files : (AWS::DataSync::PreserveDeletedFiles | ::String), "PreserveDeletedFiles", converter: AWS::DataSync::Converters::PreserveDeletedFiles

    # Specifies whether DataSync should preserve the metadata of block and
    # character devices in the source location and recreate the files with
    # that device name and metadata on the destination. DataSync copies only
    # the name and metadata of such devices.
    #
    # **Note:**
    #
    # DataSync can't copy the actual contents of these devices because
    # they're nonterminal and don't return an end-of-file (EOF) marker.
    #
    # - `NONE` (default) - Ignores special devices (recommended).
    # - `PRESERVE` - Preserves character and block device metadata. This
    #   option currently isn't supported for Amazon EFS.
    member preserve_devices : (AWS::DataSync::PreserveDevices | ::String), "PreserveDevices", converter: AWS::DataSync::Converters::PreserveDevices

    # Specifies which users or groups can access a file for a specific
    # purpose such as reading, writing, or execution of the file.
    #
    # For more information, see [Understanding how DataSync handles file and
    # object
    # metadata](https://docs.aws.amazon.com/datasync/latest/userguide/metadata-copied.html).
    #
    # - `PRESERVE` (default) - Preserves POSIX-style permissions, which is
    #   recommended.
    # - `NONE` - Ignores POSIX-style permissions.
    #
    # **Note:**
    #
    # DataSync can preserve extant permissions of a source location.
    member posix_permissions : (AWS::DataSync::PosixPermissions | ::String), "PosixPermissions", converter: AWS::DataSync::Converters::PosixPermissions

    # Limits the bandwidth used by a DataSync task. For example, if you want
    # DataSync to use a maximum of 1 MB, set this value to `1048576`
    # (`=1024*1024`).
    member bytes_per_second : ::Int64, "BytesPerSecond"

    # Specifies whether your transfer tasks should be put into a queue
    # during certain scenarios when [running multiple
    # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#running-multiple-tasks).
    # This is `ENABLED` by default.
    member task_queueing : (AWS::DataSync::TaskQueueing | ::String), "TaskQueueing", converter: AWS::DataSync::Converters::TaskQueueing

    # Specifies the type of logs that DataSync publishes to a Amazon
    # CloudWatch Logs log group. To specify the log group, see
    # [CloudWatchLogGroupArn](https://docs.aws.amazon.com/datasync/latest/userguide/API_CreateTask.html#DataSync-CreateTask-request-CloudWatchLogGroupArn).
    #
    # - `BASIC` - Publishes logs with only basic information (such as
    #   transfer errors).
    # - `TRANSFER` - Publishes logs for all files or objects that your
    #   DataSync task transfers and performs data-integrity checks on.
    # - `OFF` - No logs are published.
    member log_level : (AWS::DataSync::LogLevel | ::String), "LogLevel", converter: AWS::DataSync::Converters::LogLevel

    # Specifies whether DataSync transfers only the data (including
    # metadata) that differs between locations following an initial copy or
    # transfers all data every time you run the task. If you're planning on
    # recurring transfers, you might only want to transfer what's changed
    # since your previous task execution.
    #
    # - `CHANGED` (default) - After your initial full transfer, DataSync
    #   copies only the data and metadata that differs between the source
    #   and destination location.
    # - `ALL` - DataSync copies everything in the source to the destination
    #   without comparing differences between the locations.
    member transfer_mode : (AWS::DataSync::TransferMode | ::String), "TransferMode", converter: AWS::DataSync::Converters::TransferMode

    # Specifies which components of the SMB security descriptor are copied
    # from source to destination objects.
    #
    # This value is only used for transfers between SMB and Amazon FSx for
    # Windows File Server locations or between two FSx for Windows File
    # Server locations. For more information, see [Understanding how
    # DataSync handles file and object
    # metadata](https://docs.aws.amazon.com/datasync/latest/userguide/metadata-copied.html).
    #
    # - `OWNER_DACL` (default) - For each copied object, DataSync copies the
    #   following metadata: The object owner.
    # - NTFS discretionary access control lists (DACLs), which determine
    #   whether to grant access to an object. DataSync won't copy NTFS
    #   system access control lists (SACLs) with this option.
    #
    # `OWNER_DACL_SACL` - For each copied object, DataSync copies the
    # following metadata:
    #
    # - The object owner.
    # - NTFS discretionary access control lists (DACLs), which determine
    #   whether to grant access to an object.
    # - SACLs, which are used by administrators to log attempts to access a
    #   secured object. Copying SACLs requires granting additional
    #   permissions to the Windows user that DataSync uses to access your
    #   SMB location. For information about choosing a user with the right
    #   permissions, see required permissions for
    #   [SMB](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions),
    #   [FSx for Windows File
    #   Server](https://docs.aws.amazon.com/datasync/latest/userguide/create-fsx-location.html#create-fsx-windows-location-permissions),
    #   or [FSx for
    #   ONTAP](https://docs.aws.amazon.com/datasync/latest/userguide/create-ontap-location.html#create-ontap-location-smb)
    #   (depending on the type of location in your transfer).
    #
    # `NONE` - None of the SMB security descriptor components are copied.
    # Destination objects are owned by the user that was provided for
    # accessing the destination location. DACLs and SACLs are set based on
    # the destination server’s configuration.
    member security_descriptor_copy_flags : (AWS::DataSync::SmbSecurityDescriptorCopyFlags | ::String), "SecurityDescriptorCopyFlags", converter: AWS::DataSync::Converters::SmbSecurityDescriptorCopyFlags

    # Specifies whether you want DataSync to `PRESERVE` object tags (default
    # behavior) when transferring between object storage systems. If you
    # want your DataSync task to ignore object tags, specify the `NONE`
    # value.
    member object_tags : (AWS::DataSync::ObjectTags | ::String), "ObjectTags", converter: AWS::DataSync::Converters::ObjectTags

    # Specifies whether you want DataSync to `PRESERVE` object metadata
    # (default behavior) when transferring between object storage systems.
    # If you want your DataSync task to ignore object metadata, specify the
    # `NONE` value.
    #
    # **Note:**
    #
    # Even if you specify `NONE`, metadata for the last modified time is
    # still preserved.
    member object_metadata : (AWS::DataSync::ObjectMetadata | ::String), "ObjectMetadata", converter: AWS::DataSync::Converters::ObjectMetadata

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::OverwriteMode, OverwriteMode,
    {Always, "ALWAYS", ""},
    {Never, "NEVER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::PhaseStatus, PhaseStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  # The platform-related details about the DataSync agent, such as the
  # version number.
  class Platform
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The version of the DataSync agent.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::PosixPermissions, PosixPermissions,
    {None, "NONE", ""},
    {Preserve, "PRESERVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::PreserveDeletedFiles, PreserveDeletedFiles,
    {Preserve, "PRESERVE", ""},
    {Remove, "REMOVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::PreserveDevices, PreserveDevices,
    {None, "NONE", ""},
    {Preserve, "PRESERVE", ""},
  )

  # Specifies how your DataSync agent connects to Amazon Web Services using
  # a [virtual private cloud (VPC) service
  # endpoint](https://docs.aws.amazon.com/datasync/latest/userguide/choose-service-endpoint.html#choose-service-endpoint-vpc).
  # An agent that uses a VPC endpoint isn't accessible over the public
  # internet.
  class PrivateLinkConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the ID of the VPC service endpoint that's recorded for your
    # agent. The endpoint ID is informational and isn't verified by
    # DataSync. Your agent communicates through the private IP address in
    # `PrivateLinkEndpoint`, which is set when you activate the agent.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # Specifies the VPC endpoint provided by [Amazon Web Services
    # PrivateLink](https://docs.aws.amazon.com/vpc/latest/privatelink/privatelink-share-your-services.html)
    # that your agent connects to.
    member private_link_endpoint : ::String, "PrivateLinkEndpoint"

    # Specifies the ARN of the subnet where DataSync creates the network
    # interfaces that handle data transfer traffic for your tasks. You can
    # only specify one ARN.
    #
    # The subnet doesn't have to be the subnet that contains your VPC
    # endpoint.
    member subnet_arns : ::Array(::String), "SubnetArns"

    # Specifies the Amazon Resource Names (ARN) of the security group that
    # provides DataSync access to your VPC endpoint. You can only specify
    # one ARN.
    member security_group_arns : ::Array(::String), "SecurityGroupArns"

    define_shape_methods
  end

  # The Quality of Protection (QOP) configuration specifies the Remote
  # Procedure Call (RPC) and data transfer privacy settings configured on
  # the Hadoop Distributed File System (HDFS) cluster.
  class QopConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The RPC protection setting configured on the HDFS cluster. This
    # setting corresponds to your `hadoop.rpc.protection` setting in your
    # `core-site.xml` file on your Hadoop cluster.
    member rpc_protection : (AWS::DataSync::HdfsRpcProtection | ::String), "RpcProtection", converter: AWS::DataSync::Converters::HdfsRpcProtection

    # The data transfer protection setting configured on the HDFS cluster.
    # This setting corresponds to your `dfs.data.transfer.protection`
    # setting in the `hdfs-site.xml` file on your Hadoop cluster.
    member data_transfer_protection : (AWS::DataSync::HdfsDataTransferProtection | ::String), "DataTransferProtection", converter: AWS::DataSync::Converters::HdfsDataTransferProtection

    define_shape_methods
  end

  # Specifies where DataSync uploads your [task
  # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
  class ReportDestination
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the Amazon S3 bucket where DataSync uploads your task
    # report.
    member s3 : AWS::DataSync::ReportDestinationS3, "S3"

    define_shape_methods
  end

  # Specifies the Amazon S3 bucket where DataSync uploads your [task
  # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
  class ReportDestinationS3
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the S3 bucket where DataSync uploads your report.
    member s3_bucket_arn : ::String, "S3BucketArn", required: true

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the IAM policy that allows
    # DataSync to upload a task report to your S3 bucket. For more
    # information, see [Allowing DataSync to upload a task report to an
    # Amazon S3
    # bucket](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    member bucket_access_role_arn : ::String, "BucketAccessRoleArn", required: true

    # Specifies a bucket prefix for your report.
    member subdirectory : ::String, "Subdirectory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ReportLevel, ReportLevel,
    {ErrorsOnly, "ERRORS_ONLY", ""},
    {SuccessesAndErrors, "SUCCESSES_AND_ERRORS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ReportOutputType, ReportOutputType,
    {SummaryOnly, "SUMMARY_ONLY", ""},
    {Standard, "STANDARD", ""},
  )

  # Specifies the level of detail for a particular aspect of your DataSync
  # [task
  # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
  class ReportOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether your task report includes errors only or successes
    # and errors.
    #
    # For example, your report might mostly include only what didn't go well
    # in your transfer (`ERRORS_ONLY`). At the same time, you want to verify
    # that your [task
    # filter](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html)
    # is working correctly. In this situation, you can get a list of what
    # files DataSync successfully skipped and if something transferred that
    # you didn't to transfer (`SUCCESSES_AND_ERRORS`).
    member report_level : (AWS::DataSync::ReportLevel | ::String), "ReportLevel", converter: AWS::DataSync::Converters::ReportLevel

    define_shape_methods
  end

  # The level of detail included in each aspect of your DataSync [task
  # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
  class ReportOverrides
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the level of reporting for the files, objects, and
    # directories that DataSync attempted to transfer.
    member transferred : AWS::DataSync::ReportOverride, "Transferred"

    # Specifies the level of reporting for the files, objects, and
    # directories that DataSync attempted to verify at the end of your
    # transfer.
    member verified : AWS::DataSync::ReportOverride, "Verified"

    # Specifies the level of reporting for the files, objects, and
    # directories that DataSync attempted to delete in your destination
    # location. This only applies if you [configure your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html)
    # to delete data in the destination that isn't in the source.
    member deleted : AWS::DataSync::ReportOverride, "Deleted"

    # Specifies the level of reporting for the files, objects, and
    # directories that DataSync attempted to skip during your transfer.
    member skipped : AWS::DataSync::ReportOverride, "Skipped"

    define_shape_methods
  end

  # Indicates whether DataSync created a complete [task
  # report](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html)
  # for your transfer.
  class ReportResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether DataSync is still working on your report, created a
    # report, or can't create a complete report.
    member status : (AWS::DataSync::PhaseStatus | ::String), "Status", converter: AWS::DataSync::Converters::PhaseStatus

    # Indicates the code associated with the error if DataSync can't create
    # a complete report.
    member error_code : ::String, "ErrorCode"

    # Provides details about issues creating a report.
    member error_detail : ::String, "ErrorDetail"

    define_shape_methods
  end

  # Specifies the Amazon Resource Name (ARN) of the Identity and Access
  # Management (IAM) role that DataSync uses to access your S3 bucket.
  #
  # For more information, see [Providing DataSync access to S3
  # buckets](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#create-s3-location-access).
  class S3Config
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the IAM role that DataSync uses to access your S3
    # bucket.
    member bucket_access_role_arn : ::String, "BucketAccessRoleArn", required: true

    define_shape_methods
  end

  # Specifies the S3 bucket where you're hosting the manifest that you want
  # DataSync to use. For more information and configuration examples, see
  # [Specifying what DataSync transfers by using a
  # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
  class S3ManifestConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 object key of your manifest. This can include
    # a prefix (for example, `prefix/my-manifest.csv`).
    member manifest_object_path : ::String, "ManifestObjectPath", required: true

    # **Required.**
    # Specifies the Identity and Access Management (IAM) role that allows
    # DataSync to access your manifest. For more information, see [Providing
    # DataSync access to your
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html#transferring-with-manifest-access).
    member bucket_access_role_arn : ::String, "BucketAccessRoleArn", required: true

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the S3 bucket where you're
    # hosting your manifest.
    member s3_bucket_arn : ::String, "S3BucketArn", required: true

    # Specifies the object version ID of the manifest that you want DataSync
    # to use. If you don't set this, DataSync uses the latest version of the
    # object.
    member manifest_object_version_id : ::String, "ManifestObjectVersionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::S3StorageClass, S3StorageClass,
    {Standard, "STANDARD", ""},
    {StandardIa, "STANDARD_IA", ""},
    {OnezoneIa, "ONEZONE_IA", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
    {Glacier, "GLACIER", ""},
    {DeepArchive, "DEEP_ARCHIVE", ""},
    {Outposts, "OUTPOSTS", ""},
    {GlacierInstantRetrieval, "GLACIER_INSTANT_RETRIEVAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ScheduleDisabledBy, ScheduleDisabledBy,
    {User, "USER", ""},
    {Service, "SERVICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::ScheduleStatus, ScheduleStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::SmbAuthenticationType, SmbAuthenticationType,
    {Ntlm, "NTLM", ""},
    {Kerberos, "KERBEROS", ""},
  )

  # Specifies the version of the Server Message Block (SMB) protocol that
  # DataSync uses to access an SMB file server.
  class SmbMountOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # By default, DataSync automatically chooses an SMB protocol version
    # based on negotiation with your SMB file server. You also can configure
    # DataSync to use a specific SMB version, but we recommend doing this
    # only if DataSync has trouble negotiating with the SMB file server
    # automatically.
    #
    # These are the following options for configuring the SMB version:
    #
    # - `AUTOMATIC` (default): DataSync and the SMB file server negotiate
    #   the highest version of SMB that they mutually support between 2.1
    #   and 3.1.1. This is the recommended option. If you instead choose a
    #   specific version that your file server doesn't support, you may get
    #   an `Operation Not Supported` error.
    # - `SMB3`: Restricts the protocol negotiation to only SMB version
    #   3.0.2.
    # - `SMB2`: Restricts the protocol negotiation to only SMB version 2.1.
    # - `SMB2_0`: Restricts the protocol negotiation to only SMB version
    #   2.0.
    # - `SMB1`: Restricts the protocol negotiation to only SMB version 1.0.
    #   The `SMB1` option isn't available when [creating an Amazon FSx for
    #   NetApp ONTAP
    #   location](https://docs.aws.amazon.com/datasync/latest/userguide/API_CreateLocationFsxOntap.html).
    member version : (AWS::DataSync::SmbVersion | ::String), "Version", converter: AWS::DataSync::Converters::SmbVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::SmbSecurityDescriptorCopyFlags, SmbSecurityDescriptorCopyFlags,
    {None, "NONE", ""},
    {OwnerDacl, "OWNER_DACL", ""},
    {OwnerDaclSacl, "OWNER_DACL_SACL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::SmbVersion, SmbVersion,
    {Automatic, "AUTOMATIC", ""},
    {Smb2, "SMB2", ""},
    {Smb3, "SMB3", ""},
    {Smb1, "SMB1", ""},
    {Smb20, "SMB2_0", ""},
  )

  # Specifies the manifest that you want DataSync to use and where it's
  # hosted. For more information and configuration examples, see [Specifying
  # what DataSync transfers by using a
  # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
  class SourceManifestConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the S3 bucket where you're hosting your manifest.
    member s3 : AWS::DataSync::S3ManifestConfig, "S3", required: true

    define_shape_methods
  end

  # StartTaskExecutionRequest
  class StartTaskExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the task that you want to
    # start.
    member task_arn : ::String, "TaskArn", required: true

    member override_options : AWS::DataSync::Options, "OverrideOptions"

    # Specifies a list of filter rules that determines which files to
    # include when running a task. The pattern should contain a single
    # filter string that consists of the patterns to include. The patterns
    # are delimited by "|" (that is, a pipe), for example,
    # `"/folder1|/folder2"`.
    member includes : ::Array(AWS::DataSync::FilterRule), "Includes"

    # Specifies a list of filter rules that determines which files to
    # exclude from a task. The list contains a single filter string that
    # consists of the patterns to exclude. The patterns are delimited by "|"
    # (that is, a pipe), for example, `"/folder1|/folder2"`.
    member excludes : ::Array(AWS::DataSync::FilterRule), "Excludes"

    # Configures a manifest, which is a list of files or objects that you
    # want DataSync to transfer. For more information and configuration
    # examples, see [Specifying what DataSync transfers by using a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
    #
    # When using this parameter, your caller identity (the role that you're
    # using DataSync with) must have the `iam:PassRole` permission. The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    #
    # To remove a manifest configuration, specify this parameter with an
    # empty value.
    member manifest_config : AWS::DataSync::ManifestConfig, "ManifestConfig"

    # Specifies how you want to configure a task report, which provides
    # detailed information about your DataSync transfer. For more
    # information, see [Monitoring your DataSync transfers with task
    # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    #
    # When using this parameter, your caller identity (the role that you're
    # using DataSync with) must have the `iam:PassRole` permission. The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    #
    # To remove a task report configuration, specify this parameter as
    # empty.
    member task_report_config : AWS::DataSync::TaskReportConfig, "TaskReportConfig"

    # Specifies the tags that you want to apply to the Amazon Resource Name
    # (ARN) representing the task execution.
    #
    # *Tags* are key-value pairs that help you manage, filter, and search
    # for your DataSync resources.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags"

    define_shape_methods
  end

  # StartTaskExecutionResponse
  class StartTaskExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the running task execution.
    member task_execution_arn : ::String, "TaskExecutionArn"

    define_shape_methods
  end

  # A key-value pair representing a single tag that's been applied to an
  # Amazon Web Services resource.
  class TagListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key for an Amazon Web Services resource tag.
    member key : ::String, "Key", required: true

    # The value for an Amazon Web Services resource tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  # TagResourceRequest
  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the resource to apply the
    # tag to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the tags that you want to apply to the resource.
    member tags : ::Array(AWS::DataSync::TagListEntry), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The number of files or objects that DataSync fails to prepare, transfer,
  # verify, and delete during your task execution.
  #
  # **Note:**
  #
  # Applies only to [Enhanced mode
  # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
  class TaskExecutionFilesFailedDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of files or objects that DataSync fails to prepare during
    # your task execution.
    member prepare : ::Int64, "Prepare", default: 0_i64

    # The number of files or objects that DataSync fails to transfer during
    # your task execution.
    member transfer : ::Int64, "Transfer", default: 0_i64

    # The number of files or objects that DataSync fails to verify during
    # your task execution.
    member verify : ::Int64, "Verify", default: 0_i64

    # The number of files or objects that DataSync fails to delete during
    # your task execution.
    member delete : ::Int64, "Delete", default: 0_i64

    define_shape_methods
  end

  # The number of files or objects that DataSync finds at your locations.
  #
  # **Note:**
  #
  # Applies only to [Enhanced mode
  # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
  class TaskExecutionFilesListedDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of files or objects that DataSync finds at your source
    # location.
    #
    # - With a
    #   [manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html),
    #   DataSync lists only what's in your manifest (and not everything at
    #   your source location).
    # - With an include
    #   [filter](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html),
    #   DataSync lists only what matches the filter at your source location.
    # - With an exclude filter, DataSync lists everything at your source
    #   location before applying the filter.
    member at_source : ::Int64, "AtSource", default: 0_i64

    # The number of files or objects that DataSync finds at your destination
    # location. This counter is only applicable if you [configure your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html#task-option-file-object-handling)
    # to delete data in the destination that isn't in the source.
    member at_destination_for_delete : ::Int64, "AtDestinationForDelete", default: 0_i64

    define_shape_methods
  end

  # The number of directories that DataSync fails to list, prepare,
  # transfer, verify, and delete during your task execution.
  #
  # **Note:**
  #
  # Applies only to [Enhanced mode
  # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
  class TaskExecutionFoldersFailedDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of directories that DataSync fails to list during your task
    # execution.
    member list : ::Int64, "List", default: 0_i64

    # The number of directories that DataSync fails to prepare during your
    # task execution.
    member prepare : ::Int64, "Prepare", default: 0_i64

    # The number of directories that DataSync fails to transfer during your
    # task execution.
    member transfer : ::Int64, "Transfer", default: 0_i64

    # The number of directories that DataSync fails to verify during your
    # task execution.
    member verify : ::Int64, "Verify", default: 0_i64

    # The number of directories that DataSync fails to delete during your
    # task execution.
    member delete : ::Int64, "Delete", default: 0_i64

    define_shape_methods
  end

  # The number of directories that DataSync finds at your locations.
  #
  # **Note:**
  #
  # Applies only to [Enhanced mode
  # tasks](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
  class TaskExecutionFoldersListedDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of directories that DataSync finds at your source location.
    #
    # - With a
    #   [manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html),
    #   DataSync lists only what's in your manifest (and not everything at
    #   your source location).
    # - With an include
    #   [filter](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html),
    #   DataSync lists only what matches the filter at your source location.
    # - With an exclude filter, DataSync lists everything at your source
    #   location before applying the filter.
    member at_source : ::Int64, "AtSource", default: 0_i64

    # The number of directories that DataSync finds at your destination
    # location. This counter is only applicable if you [configure your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/configure-metadata.html#task-option-file-object-handling)
    # to delete data in the destination that isn't in the source.
    member at_destination_for_delete : ::Int64, "AtDestinationForDelete", default: 0_i64

    define_shape_methods
  end

  # Represents a single entry in a list of DataSync task executions that's
  # returned with the
  # [ListTaskExecutions](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListTaskExecutions.html)
  # operation.
  class TaskExecutionListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of a task execution.
    member task_execution_arn : ::String, "TaskExecutionArn"

    # The status of a task execution. For more information, see [Task
    # execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    member status : (AWS::DataSync::TaskExecutionStatus | ::String), "Status", converter: AWS::DataSync::Converters::TaskExecutionStatus

    # The task mode that you're using. For more information, see [Choosing a
    # task mode for your data
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member task_mode : (AWS::DataSync::TaskMode | ::String), "TaskMode", converter: AWS::DataSync::Converters::TaskMode

    define_shape_methods
  end

  # Provides detailed information about the result of your DataSync task
  # execution.
  class TaskExecutionResultDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time in milliseconds that your task execution was in the
    # `PREPARING` step. For more information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    #
    # For Enhanced mode tasks, the value is always `0`. For more
    # information, see [How DataSync prepares your data
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/how-datasync-transfer-works.html#how-datasync-prepares).
    member prepare_duration : ::Int64, "PrepareDuration"

    # The status of the `PREPARING` step for your task execution. For more
    # information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    member prepare_status : (AWS::DataSync::PhaseStatus | ::String), "PrepareStatus", converter: AWS::DataSync::Converters::PhaseStatus

    # The time in milliseconds that your task execution ran.
    member total_duration : ::Int64, "TotalDuration"

    # The time in milliseconds that your task execution was in the
    # `TRANSFERRING` step. For more information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    #
    # For Enhanced mode tasks, the value is always `0`. For more
    # information, see [How DataSync transfers your
    # data](https://docs.aws.amazon.com/datasync/latest/userguide/how-datasync-transfer-works.html#how-datasync-transfers).
    member transfer_duration : ::Int64, "TransferDuration"

    # The status of the `TRANSFERRING` step for your task execution. For
    # more information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    member transfer_status : (AWS::DataSync::PhaseStatus | ::String), "TransferStatus", converter: AWS::DataSync::Converters::PhaseStatus

    # The time in milliseconds that your task execution was in the
    # `VERIFYING` step. For more information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    #
    # For Enhanced mode tasks, the value is always `0`. For more
    # information, see [How DataSync verifies your data's
    # integrity](https://docs.aws.amazon.com/datasync/latest/userguide/how-datasync-transfer-works.html#how-verifying-works).
    member verify_duration : ::Int64, "VerifyDuration"

    # The status of the `VERIFYING` step for your task execution. For more
    # information, see [Task execution
    # statuses](https://docs.aws.amazon.com/datasync/latest/userguide/run-task.html#understand-task-execution-statuses).
    member verify_status : (AWS::DataSync::PhaseStatus | ::String), "VerifyStatus", converter: AWS::DataSync::Converters::PhaseStatus

    # An error that DataSync encountered during your task execution. You can
    # use this information to help [troubleshoot
    # issues](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-locations-tasks.html).
    member error_code : ::String, "ErrorCode"

    # The detailed description of an error that DataSync encountered during
    # your task execution. You can use this information to help
    # [troubleshoot
    # issues](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-locations-tasks.html).
    member error_detail : ::String, "ErrorDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TaskExecutionStatus, TaskExecutionStatus,
    {Queued, "QUEUED", ""},
    {Cancelling, "CANCELLING", ""},
    {Launching, "LAUNCHING", ""},
    {Preparing, "PREPARING", ""},
    {Transferring, "TRANSFERRING", ""},
    {Verifying, "VERIFYING", ""},
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  # You can use API filters to narrow down the list of resources returned by
  # `ListTasks`. For example, to retrieve all tasks on a source location,
  # you can use `ListTasks` with filter name `LocationId` and `Operator
  # Equals` with the ARN for the location.
  #
  # For more information, see [filtering DataSync
  # resources](https://docs.aws.amazon.com/datasync/latest/userguide/query-resources.html).
  class TaskFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the filter being used. Each API call supports a list of
    # filters that are available for it. For example, `LocationId` for
    # `ListTasks`.
    member name : (AWS::DataSync::TaskFilterName | ::String), "Name", converter: AWS::DataSync::Converters::TaskFilterName, required: true

    # **Required.**
    # The values that you want to filter for. For example, you might want to
    # display only tasks for a specific destination location.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator that is used to compare filter values (for example,
    # `Equals` or `Contains`).
    member operator : (AWS::DataSync::Operator | ::String), "Operator", converter: AWS::DataSync::Converters::Operator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TaskFilterName, TaskFilterName,
    {LocationId, "LocationId", ""},
    {CreationTime, "CreationTime", ""},
  )

  # Represents a single entry in a list of tasks. `TaskListEntry` returns an
  # array that contains a list of tasks when the
  # [ListTasks](https://docs.aws.amazon.com/datasync/latest/userguide/API_ListTasks.html)
  # operation is called. A task includes the source and destination file
  # systems to sync and the options to use for the tasks.
  class TaskListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "TaskArn"

    # The status of the task.
    member status : (AWS::DataSync::TaskStatus | ::String), "Status", converter: AWS::DataSync::Converters::TaskStatus

    # The name of the task.
    member name : ::String, "Name"

    # The task mode that you're using. For more information, see [Choosing a
    # task mode for your data
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/choosing-task-mode.html).
    member task_mode : (AWS::DataSync::TaskMode | ::String), "TaskMode", converter: AWS::DataSync::Converters::TaskMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TaskMode, TaskMode,
    {Basic, "BASIC", ""},
    {Enhanced, "ENHANCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TaskQueueing, TaskQueueing,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies how you want to configure a task report, which provides
  # detailed information about for your DataSync transfer.
  #
  # For more information, see [Task
  # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
  class TaskReportConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the Amazon S3 bucket where DataSync uploads your task
    # report. For more information, see [Task
    # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html#task-report-access).
    member destination : AWS::DataSync::ReportDestination, "Destination"

    # Specifies the type of task report that you want:
    #
    # - `SUMMARY_ONLY`: Provides necessary details about your task,
    #   including the number of files, objects, and directories transferred
    #   and transfer duration.
    # - `STANDARD`: Provides complete details about your task, including a
    #   full list of files, objects, and directories that were transferred,
    #   skipped, verified, and more.
    member output_type : (AWS::DataSync::ReportOutputType | ::String), "OutputType", converter: AWS::DataSync::Converters::ReportOutputType

    # Specifies whether you want your task report to include only what went
    # wrong with your transfer or a list of what succeeded and didn't.
    #
    # - `ERRORS_ONLY`: A report shows what DataSync was unable to transfer,
    #   skip, verify, and delete.
    # - `SUCCESSES_AND_ERRORS`: A report shows what DataSync was able and
    #   unable to transfer, skip, verify, and delete.
    member report_level : (AWS::DataSync::ReportLevel | ::String), "ReportLevel", converter: AWS::DataSync::Converters::ReportLevel

    # Specifies whether your task report includes the new version of each
    # object transferred into an S3 bucket. This only applies if you [enable
    # versioning on your
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/manage-versioning-examples.html).
    # Keep in mind that setting this to `INCLUDE` can increase the duration
    # of your task execution.
    member object_version_ids : (AWS::DataSync::ObjectVersionIds | ::String), "ObjectVersionIds", converter: AWS::DataSync::Converters::ObjectVersionIds

    # Customizes the reporting level for aspects of your task report. For
    # example, your report might generally only include errors, but you
    # could specify that you want a list of successes and errors just for
    # the files that DataSync attempted to delete in your destination
    # location.
    member overrides : AWS::DataSync::ReportOverrides, "Overrides"

    define_shape_methods
  end

  # Configures your DataSync task to run on a
  # [schedule](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html)
  # (at a minimum interval of 1 hour).
  class TaskSchedule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies your task schedule by using a cron or rate expression.
    #
    # Use cron expressions for task schedules that run on a specific time
    # and day. For example, the following cron expression creates a task
    # schedule that runs at 8 AM on the first Wednesday of every month:
    #
    # `cron(0 8 * * 3#1)`
    #
    # Use rate expressions for task schedules that run on a regular
    # interval. For example, the following rate expression creates a task
    # schedule that runs every 12 hours:
    #
    # `rate(12 hours)`
    #
    # For information about cron and rate expression syntax, see the [Amazon
    # EventBridge User
    # Guide](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-scheduled-rule-pattern.html).
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # Specifies whether to enable or disable your task schedule. Your
    # schedule is enabled by default, but there can be situations where you
    # need to disable it. For example, you might need to pause a recurring
    # transfer to fix an issue with your task or perform maintenance on your
    # storage system.
    #
    # DataSync might disable your schedule automatically if your task fails
    # repeatedly with the same error. For more information, see
    # [TaskScheduleDetails](https://docs.aws.amazon.com/datasync/latest/userguide/API_TaskScheduleDetails.html).
    member status : (AWS::DataSync::ScheduleStatus | ::String), "Status", converter: AWS::DataSync::Converters::ScheduleStatus

    define_shape_methods
  end

  # Provides information about your DataSync [task
  # schedule](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html).
  class TaskScheduleDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the last time the status of your task schedule changed. For
    # example, if DataSync automatically disables your schedule because of a
    # repeated error, you can see when the schedule was disabled.
    member status_update_time : ::Time, "StatusUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Provides a reason if the task schedule is disabled.
    #
    # If your schedule is disabled by `USER`, you see a `Manually disabled
    # by user.` message.
    #
    # If your schedule is disabled by `SERVICE`, you see an error message to
    # help you understand why the task keeps failing. For information on
    # resolving DataSync errors, see [Troubleshooting issues with DataSync
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/troubleshooting-datasync-locations-tasks.html).
    member disabled_reason : ::String, "DisabledReason"

    # Indicates how your task schedule was disabled.
    #
    # - `USER` - Your schedule was manually disabled by using the
    #   [UpdateTask](https://docs.aws.amazon.com/datasync/latest/userguide/API_UpdateTask.html)
    #   operation or DataSync console.
    # - `SERVICE` - Your schedule was automatically disabled by DataSync
    #   because the task failed repeatedly with the same error.
    member disabled_by : (AWS::DataSync::ScheduleDisabledBy | ::String), "DisabledBy", converter: AWS::DataSync::Converters::ScheduleDisabledBy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TaskStatus, TaskStatus,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::TransferMode, TransferMode,
    {Changed, "CHANGED", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataSync::Uid, Uid,
    {None, "NONE", ""},
    {IntValue, "INT_VALUE", ""},
    {Name, "NAME", ""},
    {Both, "BOTH", ""},
  )

  # UntagResourceRequest
  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the resource to remove the
    # tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the keys in the tags that you want to remove.
    member keys : ::Array(::String), "Keys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # UpdateAgentRequest
  class UpdateAgentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent to update.
    member agent_arn : ::String, "AgentArn", required: true

    # The name that you want to use to configure the agent.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateAgentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationAzureBlobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the Azure Blob Storage transfer location that
    # you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies path segments if you want to limit your transfer to a
    # virtual directory in your container (for example, `/my/images`).
    member subdirectory : ::String, "Subdirectory"

    # Specifies the authentication method DataSync uses to access your Azure
    # Blob Storage. DataSync can access blob storage using a shared access
    # signature (SAS) or an OpenID Connect (OIDC) token.
    member authentication_type : (AWS::DataSync::AzureBlobAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::AzureBlobAuthenticationType

    # Specifies the SAS configuration that allows DataSync to access your
    # Azure Blob Storage.
    member sas_configuration : AWS::DataSync::AzureBlobSasConfiguration, "SasConfiguration"

    # Specifies the federated identity configuration that allows DataSync to
    # access your Azure Blob Storage using an OpenID Connect (OIDC) token
    # instead of a shared access signature (SAS). Provide either
    # `FederatedIdentity` or `SasConfiguration`, but not both.
    member federated_identity : AWS::DataSync::AzureFederatedIdentityConfig, "FederatedIdentity"

    # Specifies the type of blob that you want your objects or files to be
    # when transferring them into Azure Blob Storage. Currently, DataSync
    # only supports moving data into Azure Blob Storage as block blobs. For
    # more information on blob types, see the [Azure Blob Storage
    # documentation](https://learn.microsoft.com/en-us/rest/api/storageservices/understanding-block-blobs--append-blobs--and-page-blobs).
    member blob_type : (AWS::DataSync::AzureBlobType | ::String), "BlobType", converter: AWS::DataSync::Converters::AzureBlobType

    # Specifies the access tier that you want your objects or files
    # transferred into. This only applies when using the location as a
    # transfer destination. For more information, see [Access
    # tiers](https://docs.aws.amazon.com/datasync/latest/userguide/creating-azure-blob-location.html#azure-blob-access-tiers).
    member access_tier : (AWS::DataSync::AzureAccessTier | ::String), "AccessTier", converter: AWS::DataSync::Converters::AzureAccessTier

    # (Optional) Specifies the Amazon Resource Name (ARN) of the DataSync
    # agent that can connect with your Azure Blob Storage container. If you
    # are setting up an agentless cross-cloud transfer, you do not need to
    # specify a value for this parameter.
    #
    # You can specify more than one agent. For more information, see [Using
    # multiple agents for your
    # transfer](https://docs.aws.amazon.com/datasync/latest/userguide/multiple-agents.html).
    #
    # **Note:**
    #
    # You cannot add or remove agents from a storage location after you
    # initially create it.
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies configuration information for a DataSync-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # Identity and Access Management (IAM) role that provides access to the
    # secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", sas_configuration="
      io << "[REDACTED]"
      io << ", federated_identity="
      @federated_identity.inspect(io)
      io << ", blob_type="
      @blob_type.inspect(io)
      io << ", access_tier="
      @access_tier.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationAzureBlobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationEfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the Amazon EFS transfer
    # location that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies a mount path for your Amazon EFS file system. This is where
    # DataSync reads or writes data on your file system (depending on if
    # this is a source or destination location).
    #
    # By default, DataSync uses the root directory (or [access
    # point](https://docs.aws.amazon.com/efs/latest/ug/efs-access-points.html)
    # if you provide one by using `AccessPointArn`). You can also include
    # subdirectories using forward slashes (for example, `/path/to/folder`).
    member subdirectory : ::String, "Subdirectory"

    # Specifies the Amazon Resource Name (ARN) of the access point that
    # DataSync uses to mount your Amazon EFS file system.
    #
    # For more information, see [Accessing restricted Amazon EFS file
    # systems](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam).
    member access_point_arn : ::String, "AccessPointArn"

    # Specifies an Identity and Access Management (IAM) role that allows
    # DataSync to access your Amazon EFS file system.
    #
    # For information on creating this role, see [Creating a DataSync IAM
    # role for Amazon EFS file system
    # access](https://docs.aws.amazon.com/datasync/latest/userguide/create-efs-location.html#create-efs-location-iam-role).
    member file_system_access_role_arn : ::String, "FileSystemAccessRoleArn"

    # Specifies whether you want DataSync to use Transport Layer Security
    # (TLS) 1.2 encryption when it transfers data to or from your Amazon EFS
    # file system.
    #
    # If you specify an access point using `AccessPointArn` or an IAM role
    # using `FileSystemAccessRoleArn`, you must set this parameter to
    # `TLS1_2`.
    member in_transit_encryption : (AWS::DataSync::EfsInTransitEncryption | ::String), "InTransitEncryption", converter: AWS::DataSync::Converters::EfsInTransitEncryption

    define_shape_methods
  end

  class UpdateLocationEfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationFsxLustreRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for Lustre
    # transfer location that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies a mount path for your FSx for Lustre file system. The path
    # can include subdirectories.
    #
    # When the location is used as a source, DataSync reads data from the
    # mount path. When the location is used as a destination, DataSync
    # writes data to the mount path. If you don't include this parameter,
    # DataSync uses the file system's root directory (`/`).
    member subdirectory : ::String, "Subdirectory"

    define_shape_methods
  end

  class UpdateLocationFsxLustreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationFsxOntapRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for ONTAP transfer
    # location that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies the data transfer protocol that DataSync uses to access your
    # Amazon FSx file system.
    member protocol : AWS::DataSync::FsxUpdateProtocol, "Protocol"

    # Specifies a path to the file share in the storage virtual machine
    # (SVM) where you want to transfer data to or from.
    #
    # You can specify a junction path (also known as a mount point), qtree
    # path (for NFS file shares), or share name (for SMB file shares). For
    # example, your mount path might be `/vol1`, `/vol1/tree1`, or
    # `/share1`.
    #
    # **Note:**
    #
    # Don't specify a junction path in the SVM's root volume. For more
    # information, see [Managing FSx for ONTAP storage virtual
    # machines](https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-svms.html)
    # in the *Amazon FSx for NetApp ONTAP User Guide*.
    member subdirectory : ::String, "Subdirectory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", protocol="
      io << "[REDACTED]"
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationFsxOntapResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationFsxOpenZfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the FSx for OpenZFS
    # transfer location that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    member protocol : AWS::DataSync::FsxProtocol, "Protocol"

    # Specifies a subdirectory in the location's path that must begin with
    # `/fsx`. DataSync uses this subdirectory to read or write data
    # (depending on whether the file system is a source or destination
    # location).
    member subdirectory : ::String, "Subdirectory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", protocol="
      io << "[REDACTED]"
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationFsxOpenZfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationFsxWindowsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the FSx for Windows File Server transfer location
    # that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies a mount path for your file system using forward slashes.
    # DataSync uses this subdirectory to read or write data (depending on
    # whether the file system is a source or destination location).
    member subdirectory : ::String, "Subdirectory"

    # Specifies the name of the Windows domain that your FSx for Windows
    # File Server file system belongs to.
    #
    # If you have multiple Active Directory domains in your environment,
    # configuring this parameter makes sure that DataSync connects to the
    # right file system.
    member domain : ::String, "Domain"

    # Specifies the user with the permissions to mount and access the files,
    # folders, and file metadata in your FSx for Windows File Server file
    # system.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [required
    # permissions](https://docs.aws.amazon.com/datasync/latest/userguide/create-fsx-location.html#create-fsx-windows-location-permissions)
    # for FSx for Windows File Server locations.
    member user : ::String, "User"

    # Specifies the password of the user with the permissions to mount and
    # access the files, folders, and file metadata in your FSx for Windows
    # File Server file system.
    member password : ::String, "Password"

    # Specifies configuration information for a DataSync-managed secret,
    # such as a `Password` or set of credentials that DataSync uses to
    # access a specific transfer location, and a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as a `Password` or set of credentials that DataSync uses to
    # access a specific transfer location, and a customer-managed Identity
    # and Access Management (IAM) role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationFsxWindowsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationHdfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the source HDFS cluster location.
    member location_arn : ::String, "LocationArn", required: true

    # A subdirectory in the HDFS cluster. This subdirectory is used to read
    # data from or write data to the HDFS cluster.
    member subdirectory : ::String, "Subdirectory"

    # The NameNode that manages the HDFS namespace. The NameNode performs
    # operations such as opening, closing, and renaming files and
    # directories. The NameNode contains the information to map blocks of
    # data to the DataNodes.
    #
    # The number of NameNodes you can specify depends on the task mode:
    #
    # - **Enhanced mode** – You can specify multiple NameNodes for HDFS
    #   High Availability (HA) configurations.
    # - **Basic mode** – You can specify only one NameNode.
    member name_nodes : ::Array(AWS::DataSync::HdfsNameNode), "NameNodes"

    # The size of the data blocks to write into the HDFS cluster.
    member block_size : ::Int32, "BlockSize"

    # The number of DataNodes to replicate the data to when writing to the
    # HDFS cluster.
    member replication_factor : ::Int32, "ReplicationFactor"

    # The URI of the HDFS cluster's Key Management Server (KMS).
    member kms_key_provider_uri : ::String, "KmsKeyProviderUri"

    # The Quality of Protection (QOP) configuration specifies the Remote
    # Procedure Call (RPC) and data transfer privacy settings configured on
    # the Hadoop Distributed File System (HDFS) cluster.
    member qop_configuration : AWS::DataSync::QopConfiguration, "QopConfiguration"

    # The type of authentication used to determine the identity of the user.
    member authentication_type : (AWS::DataSync::HdfsAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::HdfsAuthenticationType

    # The user name used to identify the client on the host operating
    # system.
    member simple_user : ::String, "SimpleUser"

    # The Kerberos principal with access to the files and folders on the
    # HDFS cluster.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # The Kerberos key table (keytab) that contains mappings between the
    # defined Kerberos principal and the encrypted keys. You can load the
    # keytab from a file by providing the file's address.
    member kerberos_keytab : ::Bytes, "KerberosKeytab", converter: AWS::JSON::Base64Converter

    # The `krb5.conf` file that contains the Kerberos configuration
    # information. You can load the `krb5.conf` file by providing the file's
    # address. If you're using the CLI, it performs the base64 encoding for
    # you. Otherwise, provide the base64-encoded text.
    member kerberos_krb5_conf : ::Bytes, "KerberosKrb5Conf", converter: AWS::JSON::Base64Converter

    # The Amazon Resource Names (ARNs) of the DataSync agents that can
    # connect to your HDFS cluster.
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies configuration information for a DataSync-managed secret,
    # such as a `KerberosKeytab` or set of credentials that DataSync uses to
    # access a specific transfer location, and a customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as a `KerberosKeytab` or set of credentials that DataSync uses to
    # access a specific transfer location, and a customer-managed Identity
    # and Access Management (IAM) role that provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods
  end

  class UpdateLocationHdfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationNfsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the NFS transfer location
    # that you want to update.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies the export path in your NFS file server that you want
    # DataSync to mount.
    #
    # This path (or a subdirectory of the path) is where DataSync transfers
    # data to or from. For information on configuring an export for
    # DataSync, see [Accessing NFS file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-nfs-location.html#accessing-nfs).
    member subdirectory : ::String, "Subdirectory"

    # Specifies the DNS name or IP address (IPv4 or IPv6) of the NFS file
    # server that your DataSync agent connects to.
    member server_hostname : ::String, "ServerHostname"

    member on_prem_config : AWS::DataSync::OnPremConfig, "OnPremConfig"

    member mount_options : AWS::DataSync::NfsMountOptions, "MountOptions"

    define_shape_methods
  end

  class UpdateLocationNfsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationObjectStorageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the object storage system location that you're
    # updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies the port that your object storage server accepts inbound
    # network traffic on (for example, port 443).
    member server_port : ::Int32, "ServerPort"

    # Specifies the protocol that your object storage server uses to
    # communicate.
    member server_protocol : (AWS::DataSync::ObjectStorageServerProtocol | ::String), "ServerProtocol", converter: AWS::DataSync::Converters::ObjectStorageServerProtocol

    # Specifies the object prefix for your object storage server. If this is
    # a source location, DataSync only copies objects with this prefix. If
    # this is a destination location, DataSync writes all objects with this
    # prefix.
    member subdirectory : ::String, "Subdirectory"

    # Specifies the domain name or IP address (IPv4 or IPv6) of the object
    # storage server that your DataSync agent connects to.
    member server_hostname : ::String, "ServerHostname"

    # Specifies the access key (for example, a user name) if credentials are
    # required to authenticate with the object storage server.
    member access_key : ::String, "AccessKey"

    # Specifies the secret key (for example, a password) if credentials are
    # required to authenticate with the object storage server.
    #
    # **Note:**
    #
    # If you provide a secret using `SecretKey`, but do not provide secret
    # configuration details using `CmkSecretConfig` or `CustomSecretConfig`,
    # then DataSync stores the token using your Amazon Web Services
    # account's Secrets Manager secret.
    member secret_key : ::String, "SecretKey"

    # Specifies the federated identity configuration that allows DataSync to
    # access your object storage using an OpenID Connect (OIDC) token
    # instead of a long-term access key and secret key. Provide either
    # `FederatedIdentity` or the `AccessKey`/`SecretKey` credentials, but
    # not both.
    member federated_identity : AWS::DataSync::ObjectStorageFederatedIdentityConfig, "FederatedIdentity"

    # (Optional) Specifies the Amazon Resource Names (ARNs) of the DataSync
    # agents that can connect with your object storage system. If you are
    # setting up an agentless cross-cloud transfer, you do not need to
    # specify a value for this parameter.
    #
    # **Note:**
    #
    # You cannot add or remove agents from a storage location after you
    # initially create it.
    member agent_arns : ::Array(::String), "AgentArns"

    # Specifies a certificate chain for DataSync to authenticate with your
    # object storage system if the system uses a private or self-signed
    # certificate authority (CA). You must specify a single `.pem` file with
    # a full certificate chain (for example,
    # `file:///home/user/.ssh/object_storage_certificates.pem`).
    #
    # The certificate chain might include:
    #
    # - The object storage system's certificate
    # - All intermediate certificates (if there are any)
    # - The root certificate of the signing CA
    #
    # You can concatenate your certificates into a `.pem` file (which can be
    # up to 32768 bytes before base64 encoding). The following example `cat`
    # command creates an `object_storage_certificates.pem` file that
    # includes three certificates:
    #
    # `cat object_server_certificate.pem intermediate_certificate.pem
    # ca_root_certificate.pem > object_storage_certificates.pem`
    #
    # To use this parameter, configure `ServerProtocol` to `HTTPS`.
    #
    # Updating this parameter doesn't interfere with tasks that you have in
    # progress.
    member server_certificate : ::Bytes, "ServerCertificate", converter: AWS::JSON::Base64Converter

    # Specifies configuration information for a DataSync-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as an authentication token or set of credentials that DataSync
    # uses to access a specific transfer location, and a customer-managed
    # Identity and Access Management (IAM) role that provides access to the
    # secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", server_port="
      @server_port.inspect(io)
      io << ", server_protocol="
      @server_protocol.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", server_hostname="
      @server_hostname.inspect(io)
      io << ", access_key="
      @access_key.inspect(io)
      io << ", secret_key="
      io << "[REDACTED]"
      io << ", federated_identity="
      @federated_identity.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", server_certificate="
      @server_certificate.inspect(io)
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationObjectStorageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationS3Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the Amazon S3 transfer
    # location that you're updating.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies a prefix in the S3 bucket that DataSync reads from or writes
    # to (depending on whether the bucket is a source or destination
    # location).
    #
    # **Note:**
    #
    # DataSync can't transfer objects with a prefix that begins with a slash
    # (`/`) or includes `//`, `/./`, or `/../` patterns. For example:
    #
    # - `/photos`
    # - `photos//2006/January`
    # - `photos/./2006/February`
    # - `photos/../2006/March`
    member subdirectory : ::String, "Subdirectory"

    # Specifies the storage class that you want your objects to use when
    # Amazon S3 is a transfer destination.
    #
    # For buckets in Amazon Web Services Regions, the storage class defaults
    # to `STANDARD`. For buckets on Outposts, the storage class defaults to
    # `OUTPOSTS`.
    #
    # For more information, see [Storage class considerations with Amazon S3
    # transfers](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes).
    member s3_storage_class : (AWS::DataSync::S3StorageClass | ::String), "S3StorageClass", converter: AWS::DataSync::Converters::S3StorageClass

    member s3_config : AWS::DataSync::S3Config, "S3Config"

    define_shape_methods
  end

  class UpdateLocationS3Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateLocationSmbRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the SMB location that you want to update.
    member location_arn : ::String, "LocationArn", required: true

    # Specifies the name of the share exported by your SMB file server where
    # DataSync will read or write data. You can include a subdirectory in
    # the share path (for example, `/path/to/subdirectory`). Make sure that
    # other SMB clients in your network can also mount this path.
    #
    # To copy all data in the specified subdirectory, DataSync must be able
    # to mount the SMB share and access all of its data. For more
    # information, see [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member subdirectory : ::String, "Subdirectory"

    # Specifies the domain name or IP address (IPv4 or IPv6) of the SMB file
    # server that your DataSync agent connects to.
    #
    # **Note:**
    #
    # If you're using Kerberos authentication, you must specify a domain
    # name.
    member server_hostname : ::String, "ServerHostname"

    # Specifies the user name that can mount your SMB file server and has
    # permission to access the files and folders involved in your transfer.
    # This parameter applies only if `AuthenticationType` is set to `NTLM`.
    #
    # For information about choosing a user with the right level of access
    # for your transfer, see [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member user : ::String, "User"

    # Specifies the Windows domain name that your SMB file server belongs
    # to. This parameter applies only if `AuthenticationType` is set to
    # `NTLM`.
    #
    # If you have multiple domains in your environment, configuring this
    # parameter makes sure that DataSync connects to the right file server.
    member domain : ::String, "Domain"

    # Specifies the password of the user who can mount your SMB file server
    # and has permission to access the files and folders involved in your
    # transfer. This parameter applies only if `AuthenticationType` is set
    # to `NTLM`.
    member password : ::String, "Password"

    # Specifies configuration information for a DataSync-managed secret,
    # such as a `Password` or `KerberosKeytab` or set of credentials that
    # DataSync uses to access a specific transfer location, and a
    # customer-managed KMS key.
    member cmk_secret_config : AWS::DataSync::CmkSecretConfig, "CmkSecretConfig"

    # Specifies configuration information for a customer-managed secret,
    # such as a `Password` or `KerberosKeytab` or set of credentials that
    # DataSync uses to access a specific transfer location, and a
    # customer-managed Identity and Access Management (IAM) role that
    # provides access to the secret.
    member custom_secret_config : AWS::DataSync::CustomSecretConfig, "CustomSecretConfig"

    # Specifies the DataSync agent (or agents) that can connect to your SMB
    # file server. You specify an agent by using its Amazon Resource Name
    # (ARN).
    member agent_arns : ::Array(::String), "AgentArns"

    member mount_options : AWS::DataSync::SmbMountOptions, "MountOptions"

    # Specifies the authentication protocol that DataSync uses to connect to
    # your SMB file server. DataSync supports `NTLM` (default) and
    # `KERBEROS` authentication.
    #
    # For more information, see [Providing DataSync access to SMB file
    # servers](https://docs.aws.amazon.com/datasync/latest/userguide/create-smb-location.html#configuring-smb-permissions).
    member authentication_type : (AWS::DataSync::SmbAuthenticationType | ::String), "AuthenticationType", converter: AWS::DataSync::Converters::SmbAuthenticationType

    # Specifies the IP addresses (IPv4 or IPv6) for the DNS servers that
    # your SMB file server belongs to. This parameter applies only if
    # `AuthenticationType` is set to `KERBEROS`.
    #
    # If you have multiple domains in your environment, configuring this
    # parameter makes sure that DataSync connects to the right SMB file
    # server.
    member dns_ip_addresses : ::Array(::String), "DnsIpAddresses"

    # Specifies a Kerberos prinicpal, which is an identity in your Kerberos
    # realm that has permission to access the files, folders, and file
    # metadata in your SMB file server.
    #
    # A Kerberos principal might look like `HOST/kerberosuser@MYDOMAIN.ORG`.
    #
    # Principal names are case sensitive. Your DataSync task execution will
    # fail if the principal that you specify for this parameter doesn’t
    # exactly match the principal that you use to create the keytab file.
    member kerberos_principal : ::String, "KerberosPrincipal"

    # Specifies your Kerberos key table (keytab) file, which includes
    # mappings between your Kerberos principal and encryption keys.
    #
    # To avoid task execution errors, make sure that the Kerberos principal
    # that you use to create the keytab file matches exactly what you
    # specify for `KerberosPrincipal`.
    member kerberos_keytab : ::Bytes, "KerberosKeytab", converter: AWS::JSON::Base64Converter

    # Specifies a Kerberos configuration file (`krb5.conf`) that defines
    # your Kerberos realm configuration.
    #
    # The file must be base64 encoded. If you're using the CLI, the encoding
    # is done for you.
    member kerberos_krb5_conf : ::Bytes, "KerberosKrb5Conf", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " location_arn="
      @location_arn.inspect(io)
      io << ", subdirectory="
      @subdirectory.inspect(io)
      io << ", server_hostname="
      @server_hostname.inspect(io)
      io << ", user="
      @user.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", cmk_secret_config="
      @cmk_secret_config.inspect(io)
      io << ", custom_secret_config="
      @custom_secret_config.inspect(io)
      io << ", agent_arns="
      @agent_arns.inspect(io)
      io << ", mount_options="
      @mount_options.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", dns_ip_addresses="
      @dns_ip_addresses.inspect(io)
      io << ", kerberos_principal="
      @kerberos_principal.inspect(io)
      io << ", kerberos_keytab="
      @kerberos_keytab.inspect(io)
      io << ", kerberos_krb5_conf="
      @kerberos_krb5_conf.inspect(io)
      io << ">"
    end
  end

  class UpdateLocationSmbResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateTaskExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the task execution that
    # you're updating.
    member task_execution_arn : ::String, "TaskExecutionArn", required: true

    # **Required.**
    member options : AWS::DataSync::Options, "Options", required: true

    define_shape_methods
  end

  class UpdateTaskExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # UpdateTaskResponse
  class UpdateTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the ARN of the task that you want to update.
    member task_arn : ::String, "TaskArn", required: true

    member options : AWS::DataSync::Options, "Options"

    # Specifies exclude filters that define the files, objects, and folders
    # in your source location that you don't want DataSync to transfer. For
    # more information and examples, see [Specifying what DataSync transfers
    # by using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member excludes : ::Array(AWS::DataSync::FilterRule), "Excludes"

    # Specifies a schedule for when you want your task to run. For more
    # information, see [Scheduling your
    # task](https://docs.aws.amazon.com/datasync/latest/userguide/task-scheduling.html).
    member schedule : AWS::DataSync::TaskSchedule, "Schedule"

    # Specifies the name of your task.
    member name : ::String, "Name"

    # Specifies the Amazon Resource Name (ARN) of an Amazon CloudWatch log
    # group for monitoring your task.
    #
    # For Enhanced mode tasks, you must use `/aws/datasync` as your log
    # group name. For example:
    #
    # `arn:aws:logs:us-east-1:111222333444:log-group:/aws/datasync:*`
    #
    # For more information, see [Monitoring data transfers with CloudWatch
    # Logs](https://docs.aws.amazon.com/datasync/latest/userguide/configure-logging.html).
    member cloud_watch_log_group_arn : ::String, "CloudWatchLogGroupArn"

    # Specifies include filters define the files, objects, and folders in
    # your source location that you want DataSync to transfer. For more
    # information and examples, see [Specifying what DataSync transfers by
    # using
    # filters](https://docs.aws.amazon.com/datasync/latest/userguide/filtering.html).
    member includes : ::Array(AWS::DataSync::FilterRule), "Includes"

    # Configures a manifest, which is a list of files or objects that you
    # want DataSync to transfer. For more information and configuration
    # examples, see [Specifying what DataSync transfers by using a
    # manifest](https://docs.aws.amazon.com/datasync/latest/userguide/transferring-with-manifest.html).
    #
    # When using this parameter, your caller identity (the IAM role that
    # you're using DataSync with) must have the `iam:PassRole` permission.
    # The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    #
    # To remove a manifest configuration, specify this parameter as empty.
    member manifest_config : AWS::DataSync::ManifestConfig, "ManifestConfig"

    # Specifies how you want to configure a task report, which provides
    # detailed information about your DataSync transfer. For more
    # information, see [Monitoring your DataSync transfers with task
    # reports](https://docs.aws.amazon.com/datasync/latest/userguide/task-reports.html).
    #
    # When using this parameter, your caller identity (the IAM role that
    # you're using DataSync with) must have the `iam:PassRole` permission.
    # The
    # [AWSDataSyncFullAccess](https://docs.aws.amazon.com/datasync/latest/userguide/security-iam-awsmanpol.html#security-iam-awsmanpol-awsdatasyncfullaccess)
    # policy includes this permission.
    #
    # To remove a task report configuration, specify this parameter as
    # empty.
    member task_report_config : AWS::DataSync::TaskReportConfig, "TaskReportConfig"

    define_shape_methods
  end

  class UpdateTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataSync::VerifyMode, VerifyMode,
    {PointInTimeConsistent, "POINT_IN_TIME_CONSISTENT", ""},
    {OnlyFilesTransferred, "ONLY_FILES_TRANSFERRED", ""},
    {None, "NONE", ""},
  )
end
