require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Transfer
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::AgreementStatusType, AgreementStatusType,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Contains the configuration details for asynchronous Message Disposition
  # Notification (MDN) responses in AS2 connectors. This configuration
  # specifies where asynchronous MDN responses should be sent and which
  # servers should handle them.
  class As2AsyncMdnConnectorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL endpoint where asynchronous MDN responses should be sent.
    member url : ::String, "Url"

    # A list of server identifiers that can handle asynchronous MDN
    # responses. You can specify between 1 and 10 server IDs.
    member server_ids : ::Array(::String), "ServerIds"

    define_shape_methods
  end

  # Contains the details for an AS2 connector object. The connector object
  # is used for AS2 outbound processes, to connect the Transfer Family
  # customer with the trading partner.
  class As2ConnectorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the AS2 local profile.
    member local_profile_id : ::String, "LocalProfileId"

    # A unique identifier for the partner profile for the connector.
    member partner_profile_id : ::String, "PartnerProfileId"

    # Used as the `Subject` HTTP header attribute in AS2 messages that are
    # being sent with the connector.
    member message_subject : ::String, "MessageSubject"

    # Specifies whether the AS2 file is compressed.
    member compression : (AWS::Transfer::CompressionEnum | ::String), "Compression", converter: AWS::Transfer::Converters::CompressionEnum

    # The algorithm that is used to encrypt the file.
    #
    # Note the following:
    #
    # - Do not use the `DES_EDE3_CBC` algorithm unless you must support a
    #   legacy client that requires it, as it is a weak encryption
    #   algorithm.
    # - You can only specify `NONE` if the URL for your connector uses
    #   HTTPS. Using HTTPS ensures that no traffic is sent in clear text.
    member encryption_algorithm : (AWS::Transfer::EncryptionAlg | ::String), "EncryptionAlgorithm", converter: AWS::Transfer::Converters::EncryptionAlg

    # The algorithm that is used to sign the AS2 messages sent with the
    # connector.
    member signing_algorithm : (AWS::Transfer::SigningAlg | ::String), "SigningAlgorithm", converter: AWS::Transfer::Converters::SigningAlg

    # The signing algorithm for the MDN response.
    #
    # **Note:**
    #
    # If set to DEFAULT (or not set at all), the value for
    # `SigningAlgorithm` is used.
    member mdn_signing_algorithm : (AWS::Transfer::MdnSigningAlg | ::String), "MdnSigningAlgorithm", converter: AWS::Transfer::Converters::MdnSigningAlg

    # Used for outbound requests (from an Transfer Family connector to a
    # partner AS2 server) to determine whether the partner response for
    # transfers is synchronous or asynchronous. Specify either of the
    # following values:
    #
    # - `ASYNC`: The system expects an asynchronous MDN response, confirming
    #   that the file was transferred successfully (or not).
    # - `SYNC`: The system expects a synchronous MDN response, confirming
    #   that the file was transferred successfully (or not).
    # - `NONE`: Specifies that no MDN response is required.
    member mdn_response : (AWS::Transfer::MdnResponse | ::String), "MdnResponse", converter: AWS::Transfer::Converters::MdnResponse

    # Provides Basic authentication support to the AS2 Connectors API. To
    # use Basic authentication, you must provide the name or Amazon Resource
    # Name (ARN) of a secret in Secrets Manager.
    #
    # The default value for this parameter is `null`, which indicates that
    # Basic authentication is not enabled for the connector.
    #
    # If the connector should use Basic authentication, the secret needs to
    # be in the following format:
    #
    # `{ "Username": "user-name", "Password": "user-password" }`
    #
    # Replace `user-name` and `user-password` with the credentials for the
    # actual user that is being authenticated.
    #
    # Note the following:
    #
    # - You are storing these credentials in Secrets Manager, *not passing
    #   them directly* into this API.
    # - If you are using the API, SDKs, or CloudFormation to configure your
    #   connector, then you must create the secret before you can enable
    #   Basic authentication. However, if you are using the Amazon Web
    #   Services management console, you can have the system create the
    #   secret for you.
    #
    # If you have previously enabled Basic authentication for a connector,
    # you can disable it by using the `UpdateConnector` API call. For
    # example, if you are using the CLI, you can run the following command
    # to remove Basic authentication:
    #
    # `update-connector --connector-id my-connector-id --as2-config
    # 'BasicAuthSecretId=""'`
    member basic_auth_secret_id : ::String, "BasicAuthSecretId"

    # Allows you to use the Amazon S3 `Content-Type` that is associated with
    # objects in S3 instead of having the content type mapped based on the
    # file extension. This parameter is enabled by default when you create
    # an AS2 connector from the console, but disabled by default when you
    # create an AS2 connector by calling the API directly.
    member preserve_content_type : (AWS::Transfer::PreserveContentType | ::String), "PreserveContentType", converter: AWS::Transfer::Converters::PreserveContentType

    # Configuration settings for asynchronous Message Disposition
    # Notification (MDN) responses. This allows you to configure where
    # asynchronous MDN responses should be sent and which servers should
    # handle them.
    member async_mdn_config : AWS::Transfer::As2AsyncMdnConnectorConfig, "AsyncMdnConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " local_profile_id="
      @local_profile_id.inspect(io)
      io << ", partner_profile_id="
      @partner_profile_id.inspect(io)
      io << ", message_subject="
      io << "[REDACTED]"
      io << ", compression="
      @compression.inspect(io)
      io << ", encryption_algorithm="
      @encryption_algorithm.inspect(io)
      io << ", signing_algorithm="
      @signing_algorithm.inspect(io)
      io << ", mdn_signing_algorithm="
      @mdn_signing_algorithm.inspect(io)
      io << ", mdn_response="
      @mdn_response.inspect(io)
      io << ", basic_auth_secret_id="
      @basic_auth_secret_id.inspect(io)
      io << ", preserve_content_type="
      @preserve_content_type.inspect(io)
      io << ", async_mdn_config="
      @async_mdn_config.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::As2Transport, As2Transport,
    {Http, "HTTP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CertificateStatusType, CertificateStatusType,
    {Active, "ACTIVE", ""},
    {PendingRotation, "PENDING_ROTATION", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CertificateType, CertificateType,
    {Certificate, "CERTIFICATE", ""},
    {CertificateWithPrivateKey, "CERTIFICATE_WITH_PRIVATE_KEY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CertificateUsageType, CertificateUsageType,
    {Signing, "SIGNING", ""},
    {Encryption, "ENCRYPTION", ""},
    {Tls, "TLS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CommunicationMode, CommunicationMode,
    {ClientTalkFirst, "CLIENT_TALK_FIRST", ""},
    {ServerTalkFirst, "SERVER_TALK_FIRST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CompressionEnum, CompressionEnum,
    {Zlib, "ZLIB", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the `UpdateServer` is called for a file
  # transfer protocol-enabled server that has VPC as the endpoint type and
  # the server's `VpcEndpointID` is not in the available state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration structure that defines how traffic is routed from the
  # connector to the SFTP server. Contains VPC Lattice settings when using
  # VPC_LATTICE egress type for private connectivity through customer VPCs.
  module ConnectorEgressConfig
    module Readers
      define_variant_readers(
        {as_vpc_lattice, Variants::VpcLattice, AWS::Transfer::ConnectorVpcLatticeEgressConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # VPC_LATTICE configuration for routing connector traffic through
      # customer VPCs. Enables private connectivity to SFTP servers without
      # requiring public internet access or complex network configurations.
      class VpcLattice
        getter value : AWS::Transfer::ConnectorVpcLatticeEgressConfig

        def initialize(@value : AWS::Transfer::ConnectorVpcLatticeEgressConfig)
        end

        include Readers
        override_variant_reader(as_vpc_lattice, AWS::Transfer::ConnectorVpcLatticeEgressConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::ConnectorVpcLatticeEgressConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VpcLattice | Unknown

    define_variant_factories(
      {vpc_lattice, VpcLattice, AWS::Transfer::ConnectorVpcLatticeEgressConfig},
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
                 when "VpcLattice" then Variants::VpcLattice.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConnectorEgressConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConnectorEgressConfig",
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
              in Variants::VpcLattice then "VpcLattice"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::ConnectorEgressConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::ConnectorEgressConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::ConnectorEgressConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::ConnectorEgressConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::ConnectorEgressConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ConnectorEgressType, ConnectorEgressType,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {VpcLattice, "VPC_LATTICE", ""},
  )

  # A structure that contains the details for files transferred using an
  # SFTP connector, during a single transfer.
  class ConnectorFileTransferResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filename and path to where the file was sent to or retrieved from.
    member file_path : ::String, "FilePath", required: true

    # **Required.**
    # The current status for the transfer.
    member status_code : (AWS::Transfer::TransferTableStatus | ::String), "StatusCode", converter: AWS::Transfer::Converters::TransferTableStatus, required: true

    # For transfers that fail, this parameter contains a code indicating the
    # reason. For example, `RETRIEVE_FILE_NOT_FOUND`
    member failure_code : ::String, "FailureCode"

    # For transfers that fail, this parameter describes the reason for the
    # failure.
    member failure_message : ::String, "FailureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ConnectorStatus, ConnectorStatus,
    {Active, "ACTIVE", ""},
    {Errored, "ERRORED", ""},
    {Pending, "PENDING", ""},
  )

  # VPC_LATTICE egress configuration that specifies the Resource
  # Configuration ARN and port for connecting to SFTP servers through
  # customer VPCs. Requires a valid Resource Configuration with appropriate
  # network access.
  class ConnectorVpcLatticeEgressConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the VPC_LATTICE Resource Configuration that defines the target
    # SFTP server location. Must point to a valid Resource Configuration in
    # the customer's VPC with appropriate network connectivity to the SFTP
    # server.
    member resource_configuration_arn : ::String, "ResourceConfigurationArn", required: true

    # Port number for connecting to the SFTP server through VPC_LATTICE.
    # Defaults to 22 if not specified. Must match the port on which the
    # target SFTP server is listening.
    member port_number : ::Int32, "PortNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ConnectorsIpAddressType, ConnectorsIpAddressType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  # Each step type has its own `StepDetails` structure.
  class CopyStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step, used as an identifier.
    member name : ::String, "Name"

    # Specifies the location for the file being copied. Use
    # `${Transfer:UserName}` or `${Transfer:UploadDate}` in this field to
    # parametrize the destination prefix by username or uploaded date.
    #
    # - Set the value of `DestinationFileLocation` to `${Transfer:UserName}`
    #   to copy uploaded files to an Amazon S3 bucket that is prefixed with
    #   the name of the Transfer Family user that uploaded the file.
    # - Set the value of `DestinationFileLocation` to
    #   `${Transfer:UploadDate}` to copy uploaded files to an Amazon S3
    #   bucket that is prefixed with the date of the upload. The system
    #   resolves `UploadDate` to a date format of *YYYY-MM-DD*, based on the
    #   date the file is uploaded in UTC.
    member destination_file_location : AWS::Transfer::InputFileLocation, "DestinationFileLocation"

    # A flag that indicates whether to overwrite an existing file of the
    # same name. The default is `FALSE`.
    #
    # If the workflow is processing a file that has the same name as an
    # existing file, the behavior is as follows:
    #
    # - If `OverwriteExisting` is `TRUE`, the existing file is replaced with
    #   the file being processed.
    # - If `OverwriteExisting` is `FALSE`, nothing happens, and the workflow
    #   processing stops.
    member overwrite_existing : (AWS::Transfer::OverwriteExisting | ::String), "OverwriteExisting", converter: AWS::Transfer::Converters::OverwriteExisting

    # Specifies which file to use as input to the workflow step: either the
    # output from the previous step, or the originally uploaded file for the
    # workflow.
    #
    # - To use the previous file as the input, enter `${previous.file}`. In
    #   this case, this workflow step uses the output file from the previous
    #   workflow step as input. This is the default value.
    # - To use the originally uploaded file location as input for this step,
    #   enter `${original.file}`.
    member source_file_location : ::String, "SourceFileLocation"

    define_shape_methods
  end

  class CreateAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # The following is an `Entry` and `Target` pair example.
    #
    # `[ { "Entry": "/directory1", "Target": "/bucket_name/home/mydirectory"
    # } ]`
    #
    # In most cases, you can use this value instead of the session policy to
    # lock down your user to the designated home directory ("`chroot`"). To
    # do this, you can set `Entry` to `/` and set `Target` to the
    # `HomeDirectory` parameter value.
    #
    # The following is an `Entry` and `Target` pair example for `chroot`.
    #
    # `[ { "Entry": "/", "Target": "/bucket_name/home/mydirectory" } ]`
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    #
    # **Note:**
    #
    # This policy applies only when the domain of `ServerId` is Amazon S3.
    # Amazon EFS does not use session policies.
    #
    # For session policies, Transfer Family stores the policy as a JSON
    # blob, instead of the Amazon Resource Name (ARN) of the policy. You
    # save the policy as a JSON blob and pass it in the `Policy` argument.
    #
    # For an example of a session policy, see [Example session
    # policy](https://docs.aws.amazon.com/transfer/latest/userguide/session-policy.html).
    #
    # For more information, see
    # [AssumeRole](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
    # in the *Security Token Service API Reference*.
    member policy : ::String, "Policy"

    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role", required: true

    # **Required.**
    # A system-assigned unique identifier for a server instance. This is the
    # specific server that you added your user to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class CreateAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that the user is attached to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The external identifier of the group whose users have access to your
    # Amazon S3 or Amazon EFS resources over the enabled protocols using
    # Transfer Family.
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class CreateAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name or short description to identify the agreement.
    member description : ::String, "Description"

    # **Required.**
    # A system-assigned unique identifier for a server instance. This is the
    # specific server that the agreement uses.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier for the AS2 local profile.
    member local_profile_id : ::String, "LocalProfileId", required: true

    # **Required.**
    # A unique identifier for the partner profile used in the agreement.
    member partner_profile_id : ::String, "PartnerProfileId", required: true

    # The landing directory (folder) for files transferred by using the AS2
    # protocol.
    #
    # A `BaseDirectory` example is `/amzn-s3-demo-bucket/home/mydirectory`.
    member base_directory : ::String, "BaseDirectory"

    # **Required.**
    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole", required: true

    # The status of the agreement. The agreement can be either `ACTIVE` or
    # `INACTIVE`.
    member status : (AWS::Transfer::AgreementStatusType | ::String), "Status", converter: AWS::Transfer::Converters::AgreementStatusType

    # Key-value pairs that can be used to group and search for agreements.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Determines whether or not Transfer Family appends a unique string of
    # characters to the end of the AS2 message payload filename when saving
    # it.
    #
    # - `ENABLED`: the filename provided by your trading parter is preserved
    #   when the file is saved.
    # - `DISABLED` (default value): when Transfer Family saves the file, the
    #   filename is adjusted, as described in [File names and
    #   locations](https://docs.aws.amazon.com/transfer/latest/userguide/send-as2-messages.html#file-names-as2).
    member preserve_filename : (AWS::Transfer::PreserveFilenameType | ::String), "PreserveFilename", converter: AWS::Transfer::Converters::PreserveFilenameType

    # Determines whether or not unsigned messages from your trading partners
    # will be accepted.
    #
    # - `ENABLED`: Transfer Family rejects unsigned messages from your
    #   trading partner.
    # - `DISABLED` (default value): Transfer Family accepts unsigned
    #   messages from your trading partner.
    member enforce_message_signing : (AWS::Transfer::EnforceMessageSigningType | ::String), "EnforceMessageSigning", converter: AWS::Transfer::Converters::EnforceMessageSigningType

    # A `CustomDirectoriesType` structure. This structure specifies custom
    # directories for storing various AS2 message files. You can specify
    # directories for the following types of files.
    #
    # - Failed files
    # - MDN files
    # - Payload files
    # - Status files
    # - Temporary files
    member custom_directories : AWS::Transfer::CustomDirectoriesType, "CustomDirectories"

    define_shape_methods
  end

  class CreateAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the agreement. Use this ID for deleting, or
    # updating an agreement, as well as in any other API calls that require
    # that you specify the agreement ID.
    member agreement_id : ::String, "AgreementId", required: true

    define_shape_methods
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the partner's AS2 or SFTP endpoint.
    #
    # When creating AS2 connectors or service-managed SFTP connectors
    # (connectors without egress configuration), you must provide a URL to
    # specify the remote server endpoint. For VPC Lattice type connectors,
    # the URL must be null.
    member url : ::String, "Url"

    # A structure that contains the parameters for an AS2 connector object.
    member as2_config : AWS::Transfer::As2ConnectorConfig, "As2Config"

    # **Required.**
    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole", required: true

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a connector to turn on CloudWatch logging for
    # Amazon S3 events. When set, you can view connector activity in your
    # CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Key-value pairs that can be used to group and search for connectors.
    # Tags are metadata attached to connectors for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # A structure that contains the parameters for an SFTP connector object.
    member sftp_config : AWS::Transfer::SftpConnectorConfig, "SftpConfig"

    # Specifies the name of the security policy for the connector.
    member security_policy_name : ::String, "SecurityPolicyName"

    # Specifies the egress configuration for the connector, which determines
    # how traffic is routed from the connector to the SFTP server. When set
    # to VPC, enables routing through customer VPCs using VPC_LATTICE for
    # private connectivity.
    member egress_config : AWS::Transfer::ConnectorEgressConfig::Type, "EgressConfig", converter: AWS::Transfer::ConnectorEgressConfig

    # Specifies the IP address type for the connector's network connections.
    # When set to `IPV4`, the connector uses IPv4 addresses only. When set
    # to `DUALSTACK`, the connector supports both IPv4 and IPv6 addresses,
    # with IPv6 preferred when available.
    member ip_address_type : (AWS::Transfer::ConnectorsIpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::ConnectorsIpAddressType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      @url.inspect(io)
      io << ", as2_config="
      io << "[REDACTED]"
      io << ", access_role="
      @access_role.inspect(io)
      io << ", logging_role="
      @logging_role.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", sftp_config="
      @sftp_config.inspect(io)
      io << ", security_policy_name="
      @security_policy_name.inspect(io)
      io << ", egress_config="
      @egress_config.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ">"
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector, returned after the API call
    # succeeds.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `As2Id` is the *AS2-name*, as defined in the [RFC
    # 4130](https://datatracker.ietf.org/doc/html/rfc4130). For inbound
    # transfers, this is the `AS2-From` header for the AS2 messages sent
    # from the partner. For outbound connectors, this is the `AS2-To` header
    # for the AS2 messages sent to the partner using the `StartFileTransfer`
    # API operation. This ID cannot include spaces.
    member as2_id : ::String, "As2Id", required: true

    # **Required.**
    # Determines the type of profile to create:
    #
    # - Specify `LOCAL` to create a local profile. A local profile
    #   represents the AS2-enabled Transfer Family server organization or
    #   party.
    # - Specify `PARTNER` to create a partner profile. A partner profile
    #   represents a remote organization, external to Transfer Family.
    member profile_type : (AWS::Transfer::ProfileType | ::String), "ProfileType", converter: AWS::Transfer::Converters::ProfileType, required: true

    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_ids : ::Array(::String), "CertificateIds"

    # Key-value pairs that can be used to group and search for AS2 profiles.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    define_shape_methods
  end

  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the AS2 profile, returned after the API call
    # succeeds.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class CreateServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Certificate Manager (ACM)
    # certificate. Required when `Protocols` is set to `FTPS`.
    #
    # To request a new public certificate, see [Request a public
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-public.html)
    # in the *Certificate Manager User Guide*.
    #
    # To import an existing certificate into ACM, see [Importing
    # certificates into
    # ACM](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    #
    # To request a private certificate to use FTPS through private IP
    # addresses, see [Request a private
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-private.html)
    # in the *Certificate Manager User Guide*.
    #
    # Certificates with the following cryptographic algorithms and key sizes
    # are supported:
    #
    # - 2048-bit RSA (RSA_2048)
    # - 4096-bit RSA (RSA_4096)
    # - Elliptic Prime Curve 256 bit (EC_prime256v1)
    # - Elliptic Prime Curve 384 bit (EC_secp384r1)
    # - Elliptic Prime Curve 521 bit (EC_secp521r1)
    #
    # **Note:**
    #
    # The certificate must be a valid SSL/TLS X.509 version 3 certificate
    # with FQDN or IP address specified and information about the issuer.
    member certificate : ::String, "Certificate"

    # The domain of the storage system that is used for file transfers.
    # There are two domains available: Amazon Simple Storage Service (Amazon
    # S3) and Amazon Elastic File System (Amazon EFS). The default value is
    # S3.
    #
    # **Note:**
    #
    # After the server is created, the domain cannot be changed.
    member domain : (AWS::Transfer::Domain | ::String), "Domain", converter: AWS::Transfer::Converters::Domain

    # The virtual private cloud (VPC) endpoint settings that are configured
    # for your server. When you host your endpoint within your VPC, you can
    # make your endpoint accessible only to resources within your VPC, or
    # you can attach Elastic IP addresses and make your endpoint accessible
    # to clients over the internet. Your VPC's default security groups are
    # automatically assigned to your endpoint.
    member endpoint_details : AWS::Transfer::EndpointDetails, "EndpointDetails"

    # The type of endpoint that you want your server to use. You can choose
    # to make your server's endpoint publicly accessible (PUBLIC) or host it
    # inside your VPC. With an endpoint that is hosted in a VPC, you can
    # restrict access to your server and resources only within your VPC or
    # choose to make it internet facing by attaching Elastic IP addresses
    # directly to it.
    #
    # **Note:**
    #
    # After May 19, 2021, you won't be able to create a server using
    # `EndpointType=VPC_ENDPOINT` in your Amazon Web Services account if
    # your account hasn't already done so before May 19, 2021. If you have
    # already created servers with `EndpointType=VPC_ENDPOINT` in your
    # Amazon Web Services account on or before May 19, 2021, you will not be
    # affected. After this date, use `EndpointType`=`VPC`.
    #
    # For more information, see
    # https://docs.aws.amazon.com/transfer/latest/userguide/create-server-in-vpc.html#deprecate-vpc-endpoint.
    #
    # It is recommended that you use `VPC` as the `EndpointType`. With this
    # endpoint type, you have the option to directly associate up to three
    # Elastic IPv4 addresses (BYO IP included) with your server's endpoint
    # and use VPC security groups to restrict traffic by the client's public
    # IP address. This is not possible with `EndpointType` set to
    # `VPC_ENDPOINT`.
    member endpoint_type : (AWS::Transfer::EndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::EndpointType

    # The RSA, ECDSA, or ED25519 private key to use for your SFTP-enabled
    # server. You can add multiple host keys, in case you want to rotate
    # keys, or have a set of active keys that use different algorithms.
    #
    # Use the following command to generate an RSA 2048 bit key with no
    # passphrase:
    #
    # `ssh-keygen -t rsa -b 2048 -N "" -m PEM -f my-new-server-key`.
    #
    # Use a minimum value of 2048 for the `-b` option. You can create a
    # stronger key by using 3072 or 4096.
    #
    # Use the following command to generate an ECDSA 256 bit key with no
    # passphrase:
    #
    # `ssh-keygen -t ecdsa -b 256 -N "" -m PEM -f my-new-server-key`.
    #
    # Valid values for the `-b` option for ECDSA are 256, 384, and 521.
    #
    # Use the following command to generate an ED25519 key with no
    # passphrase:
    #
    # `ssh-keygen -t ed25519 -N "" -f my-new-server-key`.
    #
    # For all of these commands, you can replace *my-new-server-key* with a
    # string of your choice.
    #
    # **Important:**
    #
    # If you aren't planning to migrate existing users from an existing
    # SFTP-enabled server to a new server, don't update the host key.
    # Accidentally changing a server's host key can be disruptive.
    #
    # For more information, see [Manage host keys for your SFTP-enabled
    # server](https://docs.aws.amazon.com/transfer/latest/userguide/edit-server-config.html#configuring-servers-change-host-key)
    # in the *Transfer Family User Guide*.
    member host_key : ::String, "HostKey"

    # Required when `IdentityProviderType` is set to
    # `AWS_DIRECTORY_SERVICE`, `Amazon Web Services_LAMBDA` or
    # `API_GATEWAY`. Accepts an array containing all of the information
    # required to use a directory in `AWS_DIRECTORY_SERVICE` or invoke a
    # customer-supplied authentication API, including the API Gateway URL.
    # Cannot be specified when `IdentityProviderType` is set to
    # `SERVICE_MANAGED`.
    member identity_provider_details : AWS::Transfer::IdentityProviderDetails, "IdentityProviderDetails"

    # The mode of authentication for a server. The default value is
    # `SERVICE_MANAGED`, which allows you to store and access user
    # credentials within the Transfer Family service.
    #
    # Use `AWS_DIRECTORY_SERVICE` to provide access to Active Directory
    # groups in Directory Service for Microsoft Active Directory or
    # Microsoft Active Directory in your on-premises environment or in
    # Amazon Web Services using AD Connector. This option also requires you
    # to provide a Directory ID by using the `IdentityProviderDetails`
    # parameter.
    #
    # Use the `API_GATEWAY` value to integrate with an identity provider of
    # your choosing. The `API_GATEWAY` setting requires you to provide an
    # Amazon API Gateway endpoint URL to call for authentication by using
    # the `IdentityProviderDetails` parameter.
    #
    # Use the `AWS_LAMBDA` value to directly use an Lambda function as your
    # identity provider. If you choose this value, you must specify the ARN
    # for the Lambda function in the `Function` parameter for the
    # `IdentityProviderDetails` data type.
    member identity_provider_type : (AWS::Transfer::IdentityProviderType | ::String), "IdentityProviderType", converter: AWS::Transfer::Converters::IdentityProviderType

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a server to turn on Amazon CloudWatch logging
    # for Amazon S3 or Amazon EFS events. When set, you can view user
    # activity in your CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Specifies a string to display when users connect to a server. This
    # string is displayed after the user authenticates.
    #
    # **Note:**
    #
    # The SFTP protocol does not support post-authentication display
    # banners.
    member post_authentication_login_banner : ::String, "PostAuthenticationLoginBanner"

    # Specifies a string to display when users connect to a server. This
    # string is displayed before the user authenticates. For example, the
    # following banner displays details about using the system:
    #
    # `This system is for the use of authorized users only. Individuals
    # using this computer system without authority, or in excess of their
    # authority, are subject to having all of their activities on this
    # system monitored and recorded by system personnel.`
    member pre_authentication_login_banner : ::String, "PreAuthenticationLoginBanner"

    # Specifies the file transfer protocol or protocols over which your file
    # transfer protocol client can connect to your server's endpoint. The
    # available protocols are:
    #
    # - `SFTP` (Secure Shell (SSH) File Transfer Protocol): File transfer
    #   over SSH
    # - `FTPS` (File Transfer Protocol Secure): File transfer with TLS
    #   encryption
    # - `FTP` (File Transfer Protocol): Unencrypted file transfer
    # - `AS2` (Applicability Statement 2): used for transporting structured
    #   business-to-business data
    #
    # **Note:**
    #
    # - If you select `FTPS`, you must choose a certificate stored in
    #   Certificate Manager (ACM) which is used to identify your server when
    #   clients connect to it over FTPS.
    # - If `Protocol` includes either `FTP` or `FTPS`, then the
    #   `EndpointType` must be `VPC` and the `IdentityProviderType` must be
    #   either `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `FTP`, then `AddressAllocationIds` cannot be
    #   associated.
    # - If `Protocol` is set only to `SFTP`, the `EndpointType` can be set
    #   to `PUBLIC` and the `IdentityProviderType` can be set any of the
    #   supported identity types: `SERVICE_MANAGED`,
    #   `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `AS2`, then the `EndpointType` must be `VPC`,
    #   and domain must be Amazon S3.
    member protocols : ::Array((AWS::Transfer::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Transfer::Converters::Protocol)

    # The protocol settings that are configured for your server.
    #
    # **Note:**
    #
    # Avoid placing Network Load Balancers (NLBs) or NAT gateways in front
    # of Transfer Family servers, as this increases costs and can cause
    # performance issues, including reduced connection limits for FTPS. For
    # more details, see [Avoid placing NLBs and NATs in front of Transfer
    # Family](https://docs.aws.amazon.com/transfer/latest/userguide/infrastructure-security.html#nlb-considerations).
    #
    # - To indicate passive mode (for FTP and FTPS protocols), use the
    #   `PassiveIp` parameter. Enter a single dotted-quad IPv4 address, such
    #   as the external IP address of a firewall, router, or load balancer.
    # - To ignore the error that is generated when the client attempts to
    #   use the `SETSTAT` command on a file that you are uploading to an
    #   Amazon S3 bucket, use the `SetStatOption` parameter. To have the
    #   Transfer Family server ignore the `SETSTAT` command and upload files
    #   without needing to make any changes to your SFTP client, set the
    #   value to `ENABLE_NO_OP`. If you set the `SetStatOption` parameter to
    #   `ENABLE_NO_OP`, Transfer Family generates a log entry to Amazon
    #   CloudWatch Logs, so that you can determine when the client is making
    #   a `SETSTAT` call.
    # - To specify which ports your Transfer Family server listens to, use
    #   the `SftpPorts` parameter.
    # - To determine whether your Transfer Family server resumes recent,
    #   negotiated sessions through a unique session ID, use the
    #   `TlsSessionResumptionMode` parameter.
    # - `As2Transports` indicates the transport method for the AS2 messages.
    #   Currently, only HTTP is supported.
    member protocol_details : AWS::Transfer::ProtocolDetails, "ProtocolDetails"

    # Specifies the name of the security policy for the server.
    member security_policy_name : ::String, "SecurityPolicyName"

    # Key-value pairs that can be used to group and search for servers.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies the workflow ID for the workflow to assign and the execution
    # role that's used for executing the workflow.
    #
    # In addition to a workflow to execute when a file is uploaded
    # completely, `WorkflowDetails` can also contain a workflow ID (and
    # execution role) for a workflow to execute on partial upload. A partial
    # upload occurs when the server session disconnects while the file is
    # still being uploaded.
    member workflow_details : AWS::Transfer::WorkflowDetails, "WorkflowDetails"

    # Specifies the log groups to which your server logs are sent.
    #
    # To specify a log group, you must provide the ARN for an existing log
    # group. In this case, the format of the log group is as follows:
    #
    # `arn:partition:logs:region-name:amazon-account-id:log-group:log-group-name:*`
    #
    # For example,
    # `arn:aws:logs:us-east-1:111122223333:log-group:mytestgroup:*`
    #
    # If you have previously specified a log group for a server, you can
    # clear it, and in effect turn off structured logging, by providing an
    # empty value for this parameter in an `update-server` call. For
    # example:
    #
    # `update-server --server-id s-1234567890abcdef0
    # --structured-log-destinations`
    member structured_log_destinations : ::Array(::String), "StructuredLogDestinations"

    # Specifies whether or not performance for your Amazon S3 directories is
    # optimized.
    #
    # - If using the console, this is enabled by default.
    # - If using the API or CLI, this is disabled by default.
    #
    # By default, home directory mappings have a `TYPE` of `DIRECTORY`. If
    # you enable this option, you would then need to explicitly set the
    # `HomeDirectoryMapEntry` `Type` to `FILE` if you want a mapping to have
    # a file target.
    member s3_storage_options : AWS::Transfer::S3StorageOptions, "S3StorageOptions"

    # Specifies whether to use IPv4 only, or to use dual-stack (IPv4 and
    # IPv6) for your Transfer Family endpoint. The default value is `IPV4`.
    #
    # **Important:**
    #
    # The `IpAddressType` parameter has the following limitations:
    #
    # - It cannot be changed while the server is online. You must stop the
    #   server before modifying this parameter.
    # - It cannot be updated to `DUALSTACK` if the server has
    #   `AddressAllocationIds` specified.
    #
    # **Note:**
    #
    # When using `DUALSTACK` as the `IpAddressType`, you cannot set the
    # `AddressAllocationIds` parameter for the
    # [EndpointDetails](https://docs.aws.amazon.com/transfer/latest/APIReference/API_EndpointDetails.html)
    # for the server.
    member ip_address_type : (AWS::Transfer::IpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::IpAddressType

    # Specifies whether the host key is stored by Transfer Family
    # (`SERVICE_MANAGED`) or in Secrets Manager (`SECRETS_MANAGER`). When
    # you specify `SECRETS_MANAGER`, Transfer Family stores the private host
    # key material in an Secrets Manager secret.
    member host_key_storage_type : (AWS::Transfer::HostKeyStorageType | ::String), "HostKeyStorageType", converter: AWS::Transfer::Converters::HostKeyStorageType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate="
      @certificate.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", endpoint_details="
      @endpoint_details.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", host_key="
      io << "[REDACTED]"
      io << ", identity_provider_details="
      @identity_provider_details.inspect(io)
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ", logging_role="
      @logging_role.inspect(io)
      io << ", post_authentication_login_banner="
      @post_authentication_login_banner.inspect(io)
      io << ", pre_authentication_login_banner="
      @pre_authentication_login_banner.inspect(io)
      io << ", protocols="
      @protocols.inspect(io)
      io << ", protocol_details="
      @protocol_details.inspect(io)
      io << ", security_policy_name="
      @security_policy_name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", workflow_details="
      @workflow_details.inspect(io)
      io << ", structured_log_destinations="
      @structured_log_destinations.inspect(io)
      io << ", s3_storage_options="
      @s3_storage_options.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", host_key_storage_type="
      @host_key_storage_type.inspect(io)
      io << ">"
    end
  end

  class CreateServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-assigned identifier of the server that is created.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # The following is an `Entry` and `Target` pair example.
    #
    # `[ { "Entry": "/directory1", "Target": "/bucket_name/home/mydirectory"
    # } ]`
    #
    # In most cases, you can use this value instead of the session policy to
    # lock your user down to the designated home directory ("`chroot`"). To
    # do this, you can set `Entry` to `/` and set `Target` to the value the
    # user should see for their home directory when they log in.
    #
    # The following is an `Entry` and `Target` pair example for `chroot`.
    #
    # `[ { "Entry": "/", "Target": "/bucket_name/home/mydirectory" } ]`
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    #
    # **Note:**
    #
    # This policy applies only when the domain of `ServerId` is Amazon S3.
    # Amazon EFS does not use session policies.
    #
    # For session policies, Transfer Family stores the policy as a JSON
    # blob, instead of the Amazon Resource Name (ARN) of the policy. You
    # save the policy as a JSON blob and pass it in the `Policy` argument.
    #
    # For an example of a session policy, see [Example session
    # policy](https://docs.aws.amazon.com/transfer/latest/userguide/session-policy.html).
    #
    # For more information, see
    # [AssumeRole](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
    # in the *Amazon Web Services Security Token Service API Reference*.
    member policy : ::String, "Policy"

    # Specifies the full POSIX identity, including user ID (`Uid`), group ID
    # (`Gid`), and any secondary groups IDs (`SecondaryGids`), that controls
    # your users' access to your Amazon EFS file systems. The POSIX
    # permissions that are set on files and directories in Amazon EFS
    # determine the level of access your users get when transferring files
    # into and out of your Amazon EFS file systems.
    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role", required: true

    # **Required.**
    # A system-assigned unique identifier for a server instance. This is the
    # specific server that you added your user to.
    member server_id : ::String, "ServerId", required: true

    # The public portion of the Secure Shell (SSH) key used to authenticate
    # the user to the server.
    #
    # The three standard SSH public key format elements are ``, ``, and an
    # optional ``, with spaces between each element.
    #
    # Transfer Family accepts RSA, ECDSA, and ED25519 keys.
    #
    # - For RSA keys, the key type is `ssh-rsa`.
    # - For ED25519 keys, the key type is `ssh-ed25519`.
    # - For ECDSA keys, the key type is either `ecdsa-sha2-nistp256`,
    #   `ecdsa-sha2-nistp384`, or `ecdsa-sha2-nistp521`, depending on the
    #   size of the key you generated.
    member ssh_public_key_body : ::String, "SshPublicKeyBody"

    # Key-value pairs that can be used to group and search for users. Tags
    # are metadata attached to users for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # **Required.**
    # A unique string that identifies a user and is associated with a
    # `ServerId`. This user name must be a minimum of 3 and a maximum of 100
    # characters long. The following are valid characters: a-z, A-Z, 0-9,
    # underscore '_', hyphen '-', period '.', and at sign '@'. The user name
    # can't start with a hyphen, period, or at sign.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that the user is attached to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique string that identifies a Transfer Family user.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class CreateWebAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You can provide a structure that contains the details for the identity
    # provider to use with your web app.
    #
    # For more details about this parameter, see [Configure your identity
    # provider for Transfer Family web
    # apps](https://docs.aws.amazon.com/transfer/latest/userguide/webapp-identity-center.html).
    member identity_provider_details : AWS::Transfer::WebAppIdentityProviderDetails::Type, "IdentityProviderDetails", converter: AWS::Transfer::WebAppIdentityProviderDetails, required: true

    # The `AccessEndpoint` is the URL that you provide to your users for
    # them to interact with the Transfer Family web app. You can specify a
    # custom URL or use the default value.
    #
    # Before you enter a custom URL for this parameter, follow the steps
    # described in [Update your access endpoint with a custom
    # URL](https://docs.aws.amazon.com/transfer/latest/userguide/webapp-customize.html).
    member access_endpoint : ::String, "AccessEndpoint"

    # A union that contains the value for number of concurrent connections
    # or the user sessions on your web app.
    member web_app_units : AWS::Transfer::WebAppUnits::Type, "WebAppUnits", converter: AWS::Transfer::WebAppUnits

    # Key-value pairs that can be used to group and search for web apps.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Setting for the type of endpoint policy for the web app. The default
    # value is `STANDARD`.
    #
    # If you are creating the web app in an Amazon Web Services GovCloud
    # (US) Region, you can set this parameter to `FIPS`.
    member web_app_endpoint_policy : (AWS::Transfer::WebAppEndpointPolicy | ::String), "WebAppEndpointPolicy", converter: AWS::Transfer::Converters::WebAppEndpointPolicy

    # The endpoint configuration for the web app. You can specify whether
    # the web app endpoint is publicly accessible or hosted within a VPC.
    member endpoint_details : AWS::Transfer::WebAppEndpointDetails::Type, "EndpointDetails", converter: AWS::Transfer::WebAppEndpointDetails

    define_shape_methods
  end

  class CreateWebAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a unique identifier for the web app.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  class CreateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A textual description for the workflow.
    member description : ::String, "Description"

    # **Required.**
    # Specifies the details for the steps that are in the specified
    # workflow.
    #
    # The `TYPE` specifies which of the following actions is being taken for
    # this step.
    #
    # - **`COPY`** - Copy the file to another location.
    # - **`CUSTOM`** - Perform a custom step with an Lambda function target.
    # - **`DECRYPT`** - Decrypt a file that was encrypted before it was
    #   uploaded.
    # - **`DELETE`** - Delete the file.
    # - **`TAG`** - Add a tag to the file.
    #
    # **Note:**
    #
    # Currently, copying and tagging are supported only on S3.
    #
    # For file location, you specify either the Amazon S3 bucket and key, or
    # the Amazon EFS file system ID and path.
    member steps : ::Array(AWS::Transfer::WorkflowStep), "Steps", required: true

    # Specifies the steps (actions) to take if errors are encountered during
    # execution of the workflow.
    #
    # **Note:**
    #
    # For custom steps, the Lambda function needs to send `FAILURE` to the
    # call back API to kick off the exception steps. Additionally, if the
    # Lambda does not send `SUCCESS` before it times out, the exception
    # steps are executed.
    member on_exception_steps : ::Array(AWS::Transfer::WorkflowStep), "OnExceptionSteps"

    # Key-value pairs that can be used to group and search for workflows.
    # Tags are metadata attached to workflows for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies the log groups to which your workflow logs are sent.
    #
    # To specify a log group, you must provide the ARN for an existing log
    # group. In this case, the format of the log group is as follows:
    #
    # `arn:partition:logs:region-name:amazon-account-id:log-group:log-group-name:*`
    #
    # For example,
    # `arn:aws:logs:us-east-1:111122223333:log-group:mytestgroup:*`
    member structured_log_destinations : ::Array(::String), "StructuredLogDestinations"

    define_shape_methods
  end

  class CreateWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    define_shape_methods
  end

  # Contains Amazon S3 locations for storing specific types of AS2 message
  # files.
  class CustomDirectoriesType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a location to store failed AS2 message files.
    member failed_files_directory : ::String, "FailedFilesDirectory", required: true

    # **Required.**
    # Specifies a location to store MDN files.
    member mdn_files_directory : ::String, "MdnFilesDirectory", required: true

    # **Required.**
    # Specifies a location to store the payload for AS2 message files.
    member payload_files_directory : ::String, "PayloadFilesDirectory", required: true

    # **Required.**
    # Specifies a location to store AS2 status messages.
    member status_files_directory : ::String, "StatusFilesDirectory", required: true

    # **Required.**
    # Specifies a location to store temporary AS2 message files.
    member temporary_files_directory : ::String, "TemporaryFilesDirectory", required: true

    define_shape_methods
  end

  # Represents a custom HTTP header that can be included in AS2 messages.
  # Each header consists of a key-value pair.
  class CustomHttpHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom HTTP header.
    member key : ::String, "Key"

    # The value of the custom HTTP header.
    member value : ::String, "Value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Each step type has its own `StepDetails` structure.
  class CustomStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step, used as an identifier.
    member name : ::String, "Name"

    # The ARN for the Lambda function that is being called.
    member target : ::String, "Target"

    # Timeout, in seconds, for the step.
    member timeout_seconds : ::Int32, "TimeoutSeconds"

    # Specifies which file to use as input to the workflow step: either the
    # output from the previous step, or the originally uploaded file for the
    # workflow.
    #
    # - To use the previous file as the input, enter `${previous.file}`. In
    #   this case, this workflow step uses the output file from the previous
    #   workflow step as input. This is the default value.
    # - To use the originally uploaded file location as input for this step,
    #   enter `${original.file}`.
    member source_file_location : ::String, "SourceFileLocation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::CustomStepStatus, CustomStepStatus,
    {Success, "SUCCESS", ""},
    {Failure, "FAILURE", ""},
  )

  # Each step type has its own `StepDetails` structure.
  class DecryptStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption used. Currently, this value must be `PGP`.
    member type_ : (AWS::Transfer::EncryptionType | ::String), "Type", converter: AWS::Transfer::Converters::EncryptionType, required: true

    # **Required.**
    # Specifies the location for the file being decrypted. Use
    # `${Transfer:UserName}` or `${Transfer:UploadDate}` in this field to
    # parametrize the destination prefix by username or uploaded date.
    #
    # - Set the value of `DestinationFileLocation` to `${Transfer:UserName}`
    #   to decrypt uploaded files to an Amazon S3 bucket that is prefixed
    #   with the name of the Transfer Family user that uploaded the file.
    # - Set the value of `DestinationFileLocation` to
    #   `${Transfer:UploadDate}` to decrypt uploaded files to an Amazon S3
    #   bucket that is prefixed with the date of the upload. The system
    #   resolves `UploadDate` to a date format of *YYYY-MM-DD*, based on the
    #   date the file is uploaded in UTC.
    member destination_file_location : AWS::Transfer::InputFileLocation, "DestinationFileLocation", required: true

    # The name of the step, used as an identifier.
    member name : ::String, "Name"

    # Specifies which file to use as input to the workflow step: either the
    # output from the previous step, or the originally uploaded file for the
    # workflow.
    #
    # - To use the previous file as the input, enter `${previous.file}`. In
    #   this case, this workflow step uses the output file from the previous
    #   workflow step as input. This is the default value.
    # - To use the originally uploaded file location as input for this step,
    #   enter `${original.file}`.
    member source_file_location : ::String, "SourceFileLocation"

    # A flag that indicates whether to overwrite an existing file of the
    # same name. The default is `FALSE`.
    #
    # If the workflow is processing a file that has the same name as an
    # existing file, the behavior is as follows:
    #
    # - If `OverwriteExisting` is `TRUE`, the existing file is replaced with
    #   the file being processed.
    # - If `OverwriteExisting` is `FALSE`, nothing happens, and the workflow
    #   processing stops.
    member overwrite_existing : (AWS::Transfer::OverwriteExisting | ::String), "OverwriteExisting", converter: AWS::Transfer::Converters::OverwriteExisting

    define_shape_methods
  end

  class DeleteAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has this user
    # assigned.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class DeleteAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId", required: true

    # **Required.**
    # The server identifier associated with the agreement that you are
    # deleting.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class DeleteCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate object that you are deleting.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  class DeleteHostKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that contains the host key that you are
    # deleting.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The identifier of the host key that you are deleting.
    member host_key_id : ::String, "HostKeyId", required: true

    define_shape_methods
  end

  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the profile that you are deleting.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class DeleteServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique system-assigned identifier for a server instance.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class DeleteSshPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a file transfer
    # protocol-enabled server instance that has the user assigned to it.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier used to reference your user's specific SSH key.
    member ssh_public_key_id : ::String, "SshPublicKeyId", required: true

    # **Required.**
    # A unique string that identifies a user whose public key is being
    # deleted.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  # The name of the step, used to identify the delete step.
  class DeleteStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step, used as an identifier.
    member name : ::String, "Name"

    # Specifies which file to use as input to the workflow step: either the
    # output from the previous step, or the originally uploaded file for the
    # workflow.
    #
    # - To use the previous file as the input, enter `${previous.file}`. In
    #   this case, this workflow step uses the output file from the previous
    #   workflow step as input. This is the default value.
    # - To use the originally uploaded file location as input for this step,
    #   enter `${original.file}`.
    member source_file_location : ::String, "SourceFileLocation"

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server instance that has the
    # user assigned to it.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique string that identifies a user that is being deleted from a
    # server.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class DeleteWebAppCustomizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the unique identifier for the web app that contains the
    # customizations that you are deleting.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  class DeleteWebAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the unique identifier for the web app that you are deleting.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  class DeleteWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    define_shape_methods
  end

  class DescribeAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has this access
    # assigned.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class DescribeAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has this access
    # assigned.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The external identifier of the server that the access is attached to.
    member access : AWS::Transfer::DescribedAccess, "Access", required: true

    define_shape_methods
  end

  class DescribeAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId", required: true

    # **Required.**
    # The server identifier that's associated with the agreement.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class DescribeAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details for the specified agreement, returned as a
    # `DescribedAgreement` object.
    member agreement : AWS::Transfer::DescribedAgreement, "Agreement", required: true

    define_shape_methods
  end

  class DescribeCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  class DescribeCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details for the specified certificate, returned as an object.
    member certificate : AWS::Transfer::DescribedCertificate, "Certificate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  class DescribeConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The structure that contains the details of the connector.
    member connector : AWS::Transfer::DescribedConnector, "Connector", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the execution of a workflow.
    member execution_id : ::String, "ExecutionId", required: true

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    define_shape_methods
  end

  class DescribeExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # The structure that contains the details of the workflow' execution.
    member execution : AWS::Transfer::DescribedExecution, "Execution", required: true

    define_shape_methods
  end

  class DescribeHostKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that contains the host key that you want
    # described.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The identifier of the host key that you want described.
    member host_key_id : ::String, "HostKeyId", required: true

    define_shape_methods
  end

  class DescribeHostKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the details for the specified host key.
    member host_key : AWS::Transfer::DescribedHostKey, "HostKey", required: true

    define_shape_methods
  end

  class DescribeProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the profile that you want described.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class DescribeProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the specified profile, returned as an object.
    member profile : AWS::Transfer::DescribedProfile, "Profile", required: true

    define_shape_methods
  end

  class DescribeSecurityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the text name of the security policy for which you want the
    # details.
    member security_policy_name : ::String, "SecurityPolicyName", required: true

    define_shape_methods
  end

  class DescribeSecurityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the properties of the security policy.
    member security_policy : AWS::Transfer::DescribedSecurityPolicy, "SecurityPolicy", required: true

    define_shape_methods
  end

  class DescribeServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class DescribeServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing the properties of a server with the `ServerID` you
    # specified.
    member server : AWS::Transfer::DescribedServer, "Server", required: true

    define_shape_methods
  end

  class DescribeUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has this user
    # assigned.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The name of the user assigned to one or more servers. User names are
    # part of the sign-in credentials to use the Transfer Family service and
    # perform file transfer tasks.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class DescribeUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has this user
    # assigned.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # An array containing the properties of the Transfer Family user for the
    # `ServerID` value that you specified.
    member user : AWS::Transfer::DescribedUser, "User", required: true

    define_shape_methods
  end

  class DescribeWebAppCustomizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the unique identifier for the web app.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  class DescribeWebAppCustomizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a structure that contains the details of the web app
    # customizations.
    member web_app_customization : AWS::Transfer::DescribedWebAppCustomization, "WebAppCustomization", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " web_app_customization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeWebAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the unique identifier for the web app.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  class DescribeWebAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a structure that contains the details of the web app.
    member web_app : AWS::Transfer::DescribedWebApp, "WebApp", required: true

    define_shape_methods
  end

  class DescribeWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    define_shape_methods
  end

  class DescribeWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The structure that contains the details of the workflow.
    member workflow : AWS::Transfer::DescribedWorkflow, "Workflow", required: true

    define_shape_methods
  end

  # Describes the properties of the access that was specified.
  class DescribedAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # In most cases, you can use this value instead of the session policy to
    # lock down the associated access to the designated home directory
    # ("`chroot`"). To do this, you can set `Entry` to '/' and set `Target`
    # to the `HomeDirectory` parameter value.
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    member policy : ::String, "Policy"

    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role"

    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId"

    define_shape_methods
  end

  # Describes the properties of an agreement.
  class DescribedAgreement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the agreement.
    member arn : ::String, "Arn", required: true

    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId"

    # The name or short description that's used to identify the agreement.
    member description : ::String, "Description"

    # The current status of the agreement, either `ACTIVE` or `INACTIVE`.
    member status : (AWS::Transfer::AgreementStatusType | ::String), "Status", converter: AWS::Transfer::Converters::AgreementStatusType

    # A system-assigned unique identifier for a server instance. This
    # identifier indicates the specific server that the agreement uses.
    member server_id : ::String, "ServerId"

    # A unique identifier for the AS2 local profile.
    member local_profile_id : ::String, "LocalProfileId"

    # A unique identifier for the partner profile used in the agreement.
    member partner_profile_id : ::String, "PartnerProfileId"

    # The landing directory (folder) for files that are transferred by using
    # the AS2 protocol.
    member base_directory : ::String, "BaseDirectory"

    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole"

    # Key-value pairs that can be used to group and search for agreements.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Determines whether or not Transfer Family appends a unique string of
    # characters to the end of the AS2 message payload filename when saving
    # it.
    #
    # - `ENABLED`: the filename provided by your trading parter is preserved
    #   when the file is saved.
    # - `DISABLED` (default value): when Transfer Family saves the file, the
    #   filename is adjusted, as described in [File names and
    #   locations](https://docs.aws.amazon.com/transfer/latest/userguide/send-as2-messages.html#file-names-as2).
    member preserve_filename : (AWS::Transfer::PreserveFilenameType | ::String), "PreserveFilename", converter: AWS::Transfer::Converters::PreserveFilenameType

    # Determines whether or not unsigned messages from your trading partners
    # will be accepted.
    #
    # - `ENABLED`: Transfer Family rejects unsigned messages from your
    #   trading partner.
    # - `DISABLED` (default value): Transfer Family accepts unsigned
    #   messages from your trading partner.
    member enforce_message_signing : (AWS::Transfer::EnforceMessageSigningType | ::String), "EnforceMessageSigning", converter: AWS::Transfer::Converters::EnforceMessageSigningType

    # A `CustomDirectoriesType` structure. This structure specifies custom
    # directories for storing various AS2 message files. You can specify
    # directories for the following types of files.
    #
    # - Failed files
    # - MDN files
    # - Payload files
    # - Status files
    # - Temporary files
    member custom_directories : AWS::Transfer::CustomDirectoriesType, "CustomDirectories"

    define_shape_methods
  end

  # Describes the properties of a certificate.
  class DescribedCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the certificate.
    member arn : ::String, "Arn", required: true

    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_id : ::String, "CertificateId"

    # Specifies how this certificate is used. It can be used in the
    # following ways:
    #
    # - `SIGNING`: For signing AS2 messages
    # - `ENCRYPTION`: For encrypting AS2 messages
    # - `TLS`: For securing AS2 communications sent over HTTPS
    member usage : (AWS::Transfer::CertificateUsageType | ::String), "Usage", converter: AWS::Transfer::Converters::CertificateUsageType

    # A certificate's status can be either `ACTIVE` or `INACTIVE`.
    #
    # You can set `ActiveDate` and `InactiveDate` in the `UpdateCertificate`
    # call. If you set values for these parameters, those values are used to
    # determine whether the certificate has a status of `ACTIVE` or
    # `INACTIVE`.
    #
    # If you don't set values for `ActiveDate` and `InactiveDate`, we use
    # the `NotBefore` and `NotAfter` date as specified on the X509
    # certificate to determine when a certificate is active and when it is
    # inactive.
    member status : (AWS::Transfer::CertificateStatusType | ::String), "Status", converter: AWS::Transfer::Converters::CertificateStatusType

    # The file name for the certificate.
    member certificate : ::String, "Certificate"

    # The list of certificates that make up the chain for the certificate.
    member certificate_chain : ::String, "CertificateChain"

    # An optional date that specifies when the certificate becomes active.
    # If you do not specify a value, `ActiveDate` takes the same value as
    # `NotBeforeDate`, which is specified by the CA.
    member active_date : ::Time, "ActiveDate", converter: AWS::JSON::EpochSecondsConverter

    # An optional date that specifies when the certificate becomes inactive.
    # If you do not specify a value, `InactiveDate` takes the same value as
    # `NotAfterDate`, which is specified by the CA.
    member inactive_date : ::Time, "InactiveDate", converter: AWS::JSON::EpochSecondsConverter

    # The serial number for the certificate.
    member serial : ::String, "Serial"

    # The earliest date that the certificate is valid.
    member not_before_date : ::Time, "NotBeforeDate", converter: AWS::JSON::EpochSecondsConverter

    # The final date that the certificate is valid.
    member not_after_date : ::Time, "NotAfterDate", converter: AWS::JSON::EpochSecondsConverter

    # If a private key has been specified for the certificate, its type is
    # `CERTIFICATE_WITH_PRIVATE_KEY`. If there is no private key, the type
    # is `CERTIFICATE`.
    member type_ : (AWS::Transfer::CertificateType | ::String), "Type", converter: AWS::Transfer::Converters::CertificateType

    # The name or description that's used to identity the certificate.
    member description : ::String, "Description"

    # Key-value pairs that can be used to group and search for certificates.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", certificate_id="
      @certificate_id.inspect(io)
      io << ", usage="
      @usage.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", certificate="
      io << "[REDACTED]"
      io << ", certificate_chain="
      io << "[REDACTED]"
      io << ", active_date="
      @active_date.inspect(io)
      io << ", inactive_date="
      @inactive_date.inspect(io)
      io << ", serial="
      @serial.inspect(io)
      io << ", not_before_date="
      @not_before_date.inspect(io)
      io << ", not_after_date="
      @not_after_date.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Describes the parameters for the connector, as identified by the
  # `ConnectorId`.
  class DescribedConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Type of egress configuration for the connector. SERVICE_MANAGED uses
    # Transfer Family managed NAT gateways, while VPC_LATTICE routes traffic
    # through customer VPCs using VPC Lattice.
    member egress_type : (AWS::Transfer::ConnectorEgressType | ::String), "EgressType", default: AWS::Transfer::ConnectorEgressType::ServiceManaged, converter: AWS::Transfer::Converters::ConnectorEgressType, required: true

    # **Required.**
    # Current status of the connector. PENDING indicates creation/update in
    # progress, ACTIVE means ready for operations, and ERRORED indicates a
    # failure requiring attention.
    member status : (AWS::Transfer::ConnectorStatus | ::String), "Status", default: AWS::Transfer::ConnectorStatus::Active, converter: AWS::Transfer::Converters::ConnectorStatus, required: true

    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId"

    # The URL of the partner's AS2 or SFTP endpoint.
    #
    # When creating AS2 connectors or service-managed SFTP connectors
    # (connectors without egress configuration), you must provide a URL to
    # specify the remote server endpoint. For VPC Lattice type connectors,
    # the URL must be null.
    member url : ::String, "Url"

    # A structure that contains the parameters for an AS2 connector object.
    member as2_config : AWS::Transfer::As2ConnectorConfig, "As2Config"

    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a connector to turn on CloudWatch logging for
    # Amazon S3 events. When set, you can view connector activity in your
    # CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Key-value pairs that can be used to group and search for connectors.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # A structure that contains the parameters for an SFTP connector object.
    member sftp_config : AWS::Transfer::SftpConnectorConfig, "SftpConfig"

    # The list of egress IP addresses of this connector. These IP addresses
    # are assigned automatically when you create the connector.
    member service_managed_egress_ip_addresses : ::Array(::String), "ServiceManagedEgressIpAddresses"

    # The text name of the security policy for the specified connector.
    member security_policy_name : ::String, "SecurityPolicyName"

    # Current egress configuration of the connector, showing how traffic is
    # routed to the SFTP server. Contains VPC Lattice settings when using
    # VPC_LATTICE egress type.
    #
    # When using the VPC_LATTICE egress type, Transfer Family uses a managed
    # Service Network to simplify the resource sharing process.
    member egress_config : AWS::Transfer::DescribedConnectorEgressConfig::Type, "EgressConfig", converter: AWS::Transfer::DescribedConnectorEgressConfig

    # Error message providing details when the connector is in ERRORED
    # status. Contains information to help troubleshoot connector creation
    # or operation failures.
    member error_message : ::String, "ErrorMessage"

    # IP address type for the connector's network connections. When set to
    # `IPV4`, the connector uses IPv4 addresses only. When set to
    # `DUALSTACK`, the connector supports both IPv4 and IPv6 addresses, with
    # IPv6 preferred when available.
    member ip_address_type : (AWS::Transfer::ConnectorsIpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::ConnectorsIpAddressType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", egress_type="
      @egress_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", connector_id="
      @connector_id.inspect(io)
      io << ", url="
      @url.inspect(io)
      io << ", as2_config="
      io << "[REDACTED]"
      io << ", access_role="
      @access_role.inspect(io)
      io << ", logging_role="
      @logging_role.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", sftp_config="
      @sftp_config.inspect(io)
      io << ", service_managed_egress_ip_addresses="
      @service_managed_egress_ip_addresses.inspect(io)
      io << ", security_policy_name="
      @security_policy_name.inspect(io)
      io << ", egress_config="
      @egress_config.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ">"
    end
  end

  # Response structure containing the current egress configuration details for
  # the connector. Shows how traffic is currently routed from the connector to
  # the SFTP server.
  module DescribedConnectorEgressConfig
    module Readers
      define_variant_readers(
        {as_vpc_lattice, Variants::VpcLattice, AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # VPC_LATTICE configuration details in the response, showing the current
      # Resource Configuration ARN and port settings for VPC-based
      # connectivity.
      class VpcLattice
        getter value : AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig

        def initialize(@value : AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig)
        end

        include Readers
        override_variant_reader(as_vpc_lattice, AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VpcLattice | Unknown

    define_variant_factories(
      {vpc_lattice, VpcLattice, AWS::Transfer::DescribedConnectorVpcLatticeEgressConfig},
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
                 when "VpcLattice" then Variants::VpcLattice.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DescribedConnectorEgressConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DescribedConnectorEgressConfig",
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
              in Variants::VpcLattice then "VpcLattice"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::DescribedConnectorEgressConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::DescribedConnectorEgressConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::DescribedConnectorEgressConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::DescribedConnectorEgressConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::DescribedConnectorEgressConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # VPC_LATTICE egress configuration details in the response, containing the
  # Resource Configuration ARN and port number currently configured for the
  # connector.
  class DescribedConnectorVpcLatticeEgressConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the VPC_LATTICE Resource Configuration currently used by the
    # connector. This Resource Configuration defines the network path to the
    # SFTP server through the customer's VPC.
    member resource_configuration_arn : ::String, "ResourceConfigurationArn", required: true

    # Port number currently configured for SFTP connections through
    # VPC_LATTICE. Shows the port on which the connector attempts to connect
    # to the target SFTP server.
    member port_number : ::Int32, "PortNumber"

    define_shape_methods
  end

  # The details for an execution object.
  class DescribedExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the execution of a workflow.
    member execution_id : ::String, "ExecutionId"

    # A structure that describes the Amazon S3 or EFS file location. This is
    # the file location when the execution begins: if the file is being
    # copied, this is the initial (as opposed to destination) file location.
    member initial_file_location : AWS::Transfer::FileLocation, "InitialFileLocation"

    # A container object for the session details that are associated with a
    # workflow.
    member service_metadata : AWS::Transfer::ServiceMetadata, "ServiceMetadata"

    # The IAM role associated with the execution.
    member execution_role : ::String, "ExecutionRole"

    # The IAM logging role associated with the execution.
    member logging_configuration : AWS::Transfer::LoggingConfiguration, "LoggingConfiguration"

    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # The status is one of the execution. Can be in progress, completed,
    # exception encountered, or handling the exception.
    member status : (AWS::Transfer::ExecutionStatus | ::String), "Status", converter: AWS::Transfer::Converters::ExecutionStatus

    # A structure that describes the execution results. This includes a list
    # of the steps along with the details of each step, error type and
    # message (if any), and the `OnExceptionSteps` structure.
    member results : AWS::Transfer::ExecutionResults, "Results"

    define_shape_methods
  end

  # The details for a server host key.
  class DescribedHostKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the host key.
    member arn : ::String, "Arn", required: true

    # A unique identifier for the host key.
    member host_key_id : ::String, "HostKeyId"

    # The public key fingerprint, which is a short sequence of bytes used to
    # identify the longer public key.
    member host_key_fingerprint : ::String, "HostKeyFingerprint"

    # The text description for this host key.
    member description : ::String, "Description"

    # The encryption algorithm that is used for the host key. The `Type`
    # parameter is specified by using one of the following values:
    #
    # - `ssh-rsa`
    # - `ssh-ed25519`
    # - `ecdsa-sha2-nistp256`
    # - `ecdsa-sha2-nistp384`
    # - `ecdsa-sha2-nistp521`
    member type_ : ::String, "Type"

    # The date on which the host key was added to the server.
    member date_imported : ::Time, "DateImported", converter: AWS::JSON::EpochSecondsConverter

    # Key-value pairs that can be used to group and search for host keys.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies whether the host key is stored by Transfer Family
    # (`SERVICE_MANAGED`) or in Secrets Manager (`SECRETS_MANAGER`).
    member storage_type : (AWS::Transfer::HostKeyStorageType | ::String), "StorageType", converter: AWS::Transfer::Converters::HostKeyStorageType

    # The ARN of the Secrets Manager secret that stores the host key
    # material, when `StorageType` is `SECRETS_MANAGER`.
    member secret_id : ::String, "SecretId"

    define_shape_methods
  end

  # A structure that contains the details of the IAM Identity Center used
  # for your web app. Returned during a call to `DescribeWebApp`.
  class DescribedIdentityCenterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the IAM Identity Center
    # application: this value is set automatically when you create your web
    # app.
    member application_arn : ::String, "ApplicationArn"

    # The Amazon Resource Name (ARN) for the IAM Identity Center used for
    # the web app.
    member instance_arn : ::String, "InstanceArn"

    # The IAM role in IAM Identity Center used for the web app.
    member role : ::String, "Role"

    define_shape_methods
  end

  # The details for a local or partner AS2 profile.
  class DescribedProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) for the profile.
    member arn : ::String, "Arn", required: true

    # A unique identifier for the local or partner AS2 profile.
    member profile_id : ::String, "ProfileId"

    # Indicates whether to list only `LOCAL` type profiles or only `PARTNER`
    # type profiles. If not supplied in the request, the command lists all
    # types of profiles.
    member profile_type : (AWS::Transfer::ProfileType | ::String), "ProfileType", converter: AWS::Transfer::Converters::ProfileType

    # The `As2Id` is the *AS2-name*, as defined in the [RFC
    # 4130](https://datatracker.ietf.org/doc/html/rfc4130). For inbound
    # transfers, this is the `AS2-From` header for the AS2 messages sent
    # from the partner. For outbound connectors, this is the `AS2-To` header
    # for the AS2 messages sent to the partner using the `StartFileTransfer`
    # API operation. This ID cannot include spaces.
    member as2_id : ::String, "As2Id"

    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_ids : ::Array(::String), "CertificateIds"

    # Key-value pairs that can be used to group and search for profiles.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    define_shape_methods
  end

  # Describes the properties of a security policy that you specify. For more
  # information about security policies, see [Working with security policies
  # for
  # servers](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies.html)
  # or [Working with security policies for SFTP
  # connectors](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies-connectors.html).
  class DescribedSecurityPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text name of the specified security policy.
    member security_policy_name : ::String, "SecurityPolicyName", required: true

    # Specifies whether this policy enables Federal Information Processing
    # Standards (FIPS). This parameter applies to both server and connector
    # security policies.
    member fips : ::Bool, "Fips"

    # Lists the enabled Secure Shell (SSH) cipher encryption algorithms in
    # the security policy that is attached to the server or connector. This
    # parameter applies to both server and connector security policies.
    member ssh_ciphers : ::Array(::String), "SshCiphers"

    # Lists the enabled SSH key exchange (KEX) encryption algorithms in the
    # security policy that is attached to the server or connector. This
    # parameter applies to both server and connector security policies.
    member ssh_kexs : ::Array(::String), "SshKexs"

    # Lists the enabled SSH message authentication code (MAC) encryption
    # algorithms in the security policy that is attached to the server or
    # connector. This parameter applies to both server and connector
    # security policies.
    member ssh_macs : ::Array(::String), "SshMacs"

    # Lists the enabled Transport Layer Security (TLS) cipher encryption
    # algorithms in the security policy that is attached to the server.
    #
    # **Note:**
    #
    # This parameter only applies to security policies for servers.
    member tls_ciphers : ::Array(::String), "TlsCiphers"

    # Lists the host key algorithms for the security policy.
    #
    # **Note:**
    #
    # This parameter only applies to security policies for connectors.
    member ssh_host_key_algorithms : ::Array(::String), "SshHostKeyAlgorithms"

    # The resource type to which the security policy applies, either server
    # or connector.
    member type_ : (AWS::Transfer::SecurityPolicyResourceType | ::String), "Type", converter: AWS::Transfer::Converters::SecurityPolicyResourceType

    # Lists the file transfer protocols that the security policy applies to.
    member protocols : ::Array((AWS::Transfer::SecurityPolicyProtocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Transfer::Converters::SecurityPolicyProtocol)

    define_shape_methods
  end

  # Describes the properties of a file transfer protocol-enabled server that
  # was specified.
  class DescribedServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique Amazon Resource Name (ARN) of the server.
    member arn : ::String, "Arn", required: true

    # Specifies the ARN of the Amazon Web ServicesCertificate Manager (ACM)
    # certificate. Required when `Protocols` is set to `FTPS`.
    member certificate : ::String, "Certificate"

    # The protocol settings that are configured for your server.
    #
    # **Note:**
    #
    # Avoid placing Network Load Balancers (NLBs) or NAT gateways in front
    # of Transfer Family servers, as this increases costs and can cause
    # performance issues, including reduced connection limits for FTPS. For
    # more details, see [Avoid placing NLBs and NATs in front of Transfer
    # Family](https://docs.aws.amazon.com/transfer/latest/userguide/infrastructure-security.html#nlb-considerations).
    #
    # - To indicate passive mode (for FTP and FTPS protocols), use the
    #   `PassiveIp` parameter. Enter a single dotted-quad IPv4 address, such
    #   as the external IP address of a firewall, router, or load balancer.
    # - To ignore the error that is generated when the client attempts to
    #   use the `SETSTAT` command on a file that you are uploading to an
    #   Amazon S3 bucket, use the `SetStatOption` parameter. To have the
    #   Transfer Family server ignore the `SETSTAT` command and upload files
    #   without needing to make any changes to your SFTP client, set the
    #   value to `ENABLE_NO_OP`. If you set the `SetStatOption` parameter to
    #   `ENABLE_NO_OP`, Transfer Family generates a log entry to Amazon
    #   CloudWatch Logs, so that you can determine when the client is making
    #   a `SETSTAT` call.
    # - To specify which ports your Transfer Family server listens to, use
    #   the `SftpPorts` parameter.
    # - To determine whether your Transfer Family server resumes recent,
    #   negotiated sessions through a unique session ID, use the
    #   `TlsSessionResumptionMode` parameter.
    # - `As2Transports` indicates the transport method for the AS2 messages.
    #   Currently, only HTTP is supported.
    member protocol_details : AWS::Transfer::ProtocolDetails, "ProtocolDetails"

    # Specifies the domain of the storage system that is used for file
    # transfers. There are two domains available: Amazon Simple Storage
    # Service (Amazon S3) and Amazon Elastic File System (Amazon EFS). The
    # default value is S3.
    member domain : (AWS::Transfer::Domain | ::String), "Domain", converter: AWS::Transfer::Converters::Domain

    # The virtual private cloud (VPC) endpoint settings that are configured
    # for your server. When you host your endpoint within your VPC, you can
    # make your endpoint accessible only to resources within your VPC, or
    # you can attach Elastic IP addresses and make your endpoint accessible
    # to clients over the internet. Your VPC's default security groups are
    # automatically assigned to your endpoint.
    member endpoint_details : AWS::Transfer::EndpointDetails, "EndpointDetails"

    # Defines the type of endpoint that your server is connected to. If your
    # server is connected to a VPC endpoint, your server isn't accessible
    # over the public internet.
    member endpoint_type : (AWS::Transfer::EndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::EndpointType

    # Specifies the Base64-encoded SHA256 fingerprint of the server's host
    # key. This value is equivalent to the output of the `ssh-keygen -l -f
    # my-new-server-key` command.
    member host_key_fingerprint : ::String, "HostKeyFingerprint"

    # Specifies information to call a customer-supplied authentication API.
    # This field is not populated when the `IdentityProviderType` of a
    # server is `AWS_DIRECTORY_SERVICE` or `SERVICE_MANAGED`.
    member identity_provider_details : AWS::Transfer::IdentityProviderDetails, "IdentityProviderDetails"

    # The mode of authentication for a server. The default value is
    # `SERVICE_MANAGED`, which allows you to store and access user
    # credentials within the Transfer Family service.
    #
    # Use `AWS_DIRECTORY_SERVICE` to provide access to Active Directory
    # groups in Directory Service for Microsoft Active Directory or
    # Microsoft Active Directory in your on-premises environment or in
    # Amazon Web Services using AD Connector. This option also requires you
    # to provide a Directory ID by using the `IdentityProviderDetails`
    # parameter.
    #
    # Use the `API_GATEWAY` value to integrate with an identity provider of
    # your choosing. The `API_GATEWAY` setting requires you to provide an
    # Amazon API Gateway endpoint URL to call for authentication by using
    # the `IdentityProviderDetails` parameter.
    #
    # Use the `AWS_LAMBDA` value to directly use an Lambda function as your
    # identity provider. If you choose this value, you must specify the ARN
    # for the Lambda function in the `Function` parameter for the
    # `IdentityProviderDetails` data type.
    member identity_provider_type : (AWS::Transfer::IdentityProviderType | ::String), "IdentityProviderType", converter: AWS::Transfer::Converters::IdentityProviderType

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a server to turn on Amazon CloudWatch logging
    # for Amazon S3 or Amazon EFS events. When set, you can view user
    # activity in your CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Specifies a string to display when users connect to a server. This
    # string is displayed after the user authenticates.
    #
    # **Note:**
    #
    # The SFTP protocol does not support post-authentication display
    # banners.
    member post_authentication_login_banner : ::String, "PostAuthenticationLoginBanner"

    # Specifies a string to display when users connect to a server. This
    # string is displayed before the user authenticates. For example, the
    # following banner displays details about using the system:
    #
    # `This system is for the use of authorized users only. Individuals
    # using this computer system without authority, or in excess of their
    # authority, are subject to having all of their activities on this
    # system monitored and recorded by system personnel.`
    member pre_authentication_login_banner : ::String, "PreAuthenticationLoginBanner"

    # Specifies the file transfer protocol or protocols over which your file
    # transfer protocol client can connect to your server's endpoint. The
    # available protocols are:
    #
    # - `SFTP` (Secure Shell (SSH) File Transfer Protocol): File transfer
    #   over SSH
    # - `FTPS` (File Transfer Protocol Secure): File transfer with TLS
    #   encryption
    # - `FTP` (File Transfer Protocol): Unencrypted file transfer
    # - `AS2` (Applicability Statement 2): used for transporting structured
    #   business-to-business data
    #
    # **Note:**
    #
    # - If you select `FTPS`, you must choose a certificate stored in
    #   Certificate Manager (ACM) which is used to identify your server when
    #   clients connect to it over FTPS.
    # - If `Protocol` includes either `FTP` or `FTPS`, then the
    #   `EndpointType` must be `VPC` and the `IdentityProviderType` must be
    #   either `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `FTP`, then `AddressAllocationIds` cannot be
    #   associated.
    # - If `Protocol` is set only to `SFTP`, the `EndpointType` can be set
    #   to `PUBLIC` and the `IdentityProviderType` can be set any of the
    #   supported identity types: `SERVICE_MANAGED`,
    #   `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `AS2`, then the `EndpointType` must be `VPC`,
    #   and domain must be Amazon S3.
    member protocols : ::Array((AWS::Transfer::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Transfer::Converters::Protocol)

    # Specifies the name of the security policy for the server.
    member security_policy_name : ::String, "SecurityPolicyName"

    # Specifies the unique system-assigned identifier for a server that you
    # instantiate.
    member server_id : ::String, "ServerId"

    # The condition of the server that was described. A value of `ONLINE`
    # indicates that the server can accept jobs and transfer files. A
    # `State` value of `OFFLINE` means that the server cannot perform file
    # transfer operations.
    #
    # The states of `STARTING` and `STOPPING` indicate that the server is in
    # an intermediate state, either not fully able to respond, or not fully
    # offline. The values of `START_FAILED` or `STOP_FAILED` can indicate an
    # error condition.
    member state : (AWS::Transfer::State | ::String), "State", converter: AWS::Transfer::Converters::State

    # Specifies the key-value pairs that you can use to search for and group
    # servers that were assigned to the server that was described.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies the number of users that are assigned to a server you
    # specified with the `ServerId`.
    member user_count : ::Int32, "UserCount"

    # Specifies the workflow ID for the workflow to assign and the execution
    # role that's used for executing the workflow.
    #
    # In addition to a workflow to execute when a file is uploaded
    # completely, `WorkflowDetails` can also contain a workflow ID (and
    # execution role) for a workflow to execute on partial upload. A partial
    # upload occurs when the server session disconnects while the file is
    # still being uploaded.
    member workflow_details : AWS::Transfer::WorkflowDetails, "WorkflowDetails"

    # Specifies the log groups to which your server logs are sent.
    #
    # To specify a log group, you must provide the ARN for an existing log
    # group. In this case, the format of the log group is as follows:
    #
    # `arn:partition:logs:region-name:amazon-account-id:log-group:log-group-name:*`
    #
    # For example,
    # `arn:aws:logs:us-east-1:111122223333:log-group:mytestgroup:*`
    #
    # If you have previously specified a log group for a server, you can
    # clear it, and in effect turn off structured logging, by providing an
    # empty value for this parameter in an `update-server` call. For
    # example:
    #
    # `update-server --server-id s-1234567890abcdef0
    # --structured-log-destinations`
    member structured_log_destinations : ::Array(::String), "StructuredLogDestinations"

    # Specifies whether or not performance for your Amazon S3 directories is
    # optimized.
    #
    # - If using the console, this is enabled by default.
    # - If using the API or CLI, this is disabled by default.
    #
    # By default, home directory mappings have a `TYPE` of `DIRECTORY`. If
    # you enable this option, you would then need to explicitly set the
    # `HomeDirectoryMapEntry` `Type` to `FILE` if you want a mapping to have
    # a file target.
    member s3_storage_options : AWS::Transfer::S3StorageOptions, "S3StorageOptions"

    # The list of egress IP addresses of this server. These IP addresses are
    # only relevant for servers that use the AS2 protocol. They are used for
    # sending asynchronous MDNs.
    #
    # These IP addresses are assigned automatically when you create an AS2
    # server. Additionally, if you update an existing server and add the AS2
    # protocol, static IP addresses are assigned as well.
    member as2_service_managed_egress_ip_addresses : ::Array(::String), "As2ServiceManagedEgressIpAddresses"

    # Specifies whether to use IPv4 only, or to use dual-stack (IPv4 and
    # IPv6) for your Transfer Family endpoint. The default value is `IPV4`.
    #
    # **Important:**
    #
    # The `IpAddressType` parameter has the following limitations:
    #
    # - It cannot be changed while the server is online. You must stop the
    #   server before modifying this parameter.
    # - It cannot be updated to `DUALSTACK` if the server has
    #   `AddressAllocationIds` specified.
    #
    # **Note:**
    #
    # When using `DUALSTACK` as the `IpAddressType`, you cannot set the
    # `AddressAllocationIds` parameter for the
    # [EndpointDetails](https://docs.aws.amazon.com/transfer/latest/APIReference/API_EndpointDetails.html)
    # for the server.
    member ip_address_type : (AWS::Transfer::IpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::IpAddressType

    define_shape_methods
  end

  # Describes the properties of a user that was specified.
  class DescribedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique Amazon Resource Name (ARN) for the user that was
    # requested to be described.
    member arn : ::String, "Arn", required: true

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # In most cases, you can use this value instead of the session policy to
    # lock your user down to the designated home directory ("`chroot`"). To
    # do this, you can set `Entry` to '/' and set `Target` to the
    # HomeDirectory parameter value.
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    member policy : ::String, "Policy"

    # Specifies the full POSIX identity, including user ID (`Uid`), group ID
    # (`Gid`), and any secondary groups IDs (`SecondaryGids`), that controls
    # your users' access to your Amazon Elastic File System (Amazon EFS)
    # file systems. The POSIX permissions that are set on files and
    # directories in your file system determine the level of access your
    # users get when transferring files into and out of your Amazon EFS file
    # systems.
    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role"

    # Specifies the public key portion of the Secure Shell (SSH) keys stored
    # for the described user.
    #
    # **Note:**
    #
    # To delete the public key body, set its value to zero keys, as shown
    # here:
    #
    # `SshPublicKeys: []`
    member ssh_public_keys : ::Array(AWS::Transfer::SshPublicKey), "SshPublicKeys"

    # Specifies the key-value pairs for the user requested. Tag can be used
    # to search for and group users for a variety of purposes.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies the name of the user that was requested to be described.
    # User names are used for authentication purposes. This is the string
    # that will be used by your user when they log in to your server.
    member user_name : ::String, "UserName"

    define_shape_methods
  end

  # A structure that describes the parameters for the web app, as identified
  # by the `WebAppId`.
  class DescribedWebApp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web app.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier for the web app.
    member web_app_id : ::String, "WebAppId", required: true

    # A structure that contains the details for the identity provider used
    # by the web app.
    member described_identity_provider_details : AWS::Transfer::DescribedWebAppIdentityProviderDetails::Type, "DescribedIdentityProviderDetails", converter: AWS::Transfer::DescribedWebAppIdentityProviderDetails

    # The `AccessEndpoint` is the URL that you provide to your users for
    # them to interact with the Transfer Family web app. You can specify a
    # custom URL or use the default value.
    member access_endpoint : ::String, "AccessEndpoint"

    # The `WebAppEndpoint` is the unique URL for your Transfer Family web
    # app. This is the value that you use when you configure **Origins** on
    # CloudFront.
    member web_app_endpoint : ::String, "WebAppEndpoint"

    # A union that contains the value for number of concurrent connections
    # or the user sessions on your web app.
    member web_app_units : AWS::Transfer::WebAppUnits::Type, "WebAppUnits", converter: AWS::Transfer::WebAppUnits

    # Key-value pairs that can be used to group and search for web apps.
    # Tags are metadata attached to web apps for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Setting for the type of endpoint policy for the web app. The default
    # value is `STANDARD`.
    #
    # If your web app was created in an Amazon Web Services GovCloud (US)
    # Region, the value of this parameter can be `FIPS`, which indicates the
    # web app endpoint is FIPS-compliant.
    member web_app_endpoint_policy : (AWS::Transfer::WebAppEndpointPolicy | ::String), "WebAppEndpointPolicy", converter: AWS::Transfer::Converters::WebAppEndpointPolicy

    # The type of endpoint hosting the web app. Valid values are `PUBLIC`
    # for publicly accessible endpoints and `VPC` for VPC-hosted endpoints
    # that provide network isolation.
    member endpoint_type : (AWS::Transfer::WebAppEndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::WebAppEndpointType

    # The endpoint configuration details for the web app, including VPC
    # settings if the endpoint is hosted within a VPC.
    member described_endpoint_details : AWS::Transfer::DescribedWebAppEndpointDetails::Type, "DescribedEndpointDetails", converter: AWS::Transfer::DescribedWebAppEndpointDetails

    define_shape_methods
  end

  # A structure that contains the customization fields for the web app. You
  # can provide a title, logo, and icon to customize the appearance of your
  # web app.
  class DescribedWebAppCustomization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the Amazon Resource Name (ARN) for the web app.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Returns the unique identifier for your web app.
    member web_app_id : ::String, "WebAppId", required: true

    # Returns the page title that you defined for your web app.
    member title : ::String, "Title"

    # Returns a logo file data string (in base64 encoding).
    member logo_file : ::Bytes, "LogoFile", converter: AWS::JSON::Base64Converter

    # Returns an icon file data string (in base64 encoding).
    member favicon_file : ::Bytes, "FaviconFile", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", web_app_id="
      @web_app_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", logo_file="
      io << "[REDACTED]"
      io << ", favicon_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the endpoint configuration details for a web app, including VPC
  # configuration when the endpoint is hosted within a VPC.
  module DescribedWebAppEndpointDetails
    module Readers
      define_variant_readers(
        {as_vpc, Variants::Vpc, AWS::Transfer::DescribedWebAppVpcConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The VPC configuration details when the web app endpoint is hosted
      # within a VPC. This includes the VPC ID, subnet IDs, and VPC endpoint
      # ID.
      class Vpc
        getter value : AWS::Transfer::DescribedWebAppVpcConfig

        def initialize(@value : AWS::Transfer::DescribedWebAppVpcConfig)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::Transfer::DescribedWebAppVpcConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::DescribedWebAppVpcConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vpc | Unknown

    define_variant_factories(
      {vpc, Vpc, AWS::Transfer::DescribedWebAppVpcConfig},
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
                 when "Vpc" then Variants::Vpc.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DescribedWebAppEndpointDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DescribedWebAppEndpointDetails",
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
              in Variants::Vpc then "Vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::DescribedWebAppEndpointDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::DescribedWebAppEndpointDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::DescribedWebAppEndpointDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::DescribedWebAppEndpointDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::DescribedWebAppEndpointDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Returns a structure that contains the identity provider details for your
  # web app.
  module DescribedWebAppIdentityProviderDetails
    module Readers
      define_variant_readers(
        {as_identity_center_config, Variants::IdentityCenterConfig, AWS::Transfer::DescribedIdentityCenterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Returns a structure for your identity provider details. This structure
      # contains the instance ARN and role being used for the web app.
      class IdentityCenterConfig
        getter value : AWS::Transfer::DescribedIdentityCenterConfig

        def initialize(@value : AWS::Transfer::DescribedIdentityCenterConfig)
        end

        include Readers
        override_variant_reader(as_identity_center_config, AWS::Transfer::DescribedIdentityCenterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::DescribedIdentityCenterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityCenterConfig | Unknown

    define_variant_factories(
      {identity_center_config, IdentityCenterConfig, AWS::Transfer::DescribedIdentityCenterConfig},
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
                 when "IdentityCenterConfig" then Variants::IdentityCenterConfig.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DescribedWebAppIdentityProviderDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DescribedWebAppIdentityProviderDetails",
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
              in Variants::IdentityCenterConfig then "IdentityCenterConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::DescribedWebAppIdentityProviderDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::DescribedWebAppIdentityProviderDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::DescribedWebAppIdentityProviderDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::DescribedWebAppIdentityProviderDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::DescribedWebAppIdentityProviderDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the VPC configuration details for a web app endpoint, including
  # the VPC identifier, subnet IDs, and VPC endpoint ID used for hosting the
  # endpoint.
  class DescribedWebAppVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of subnet IDs within the VPC where the web app endpoint is
    # deployed. These subnets must be in the same VPC and provide network
    # connectivity for the endpoint.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The identifier of the VPC where the web app endpoint is hosted.
    member vpc_id : ::String, "VpcId"

    # The identifier of the VPC endpoint created for the web app.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  # Describes the properties of the specified workflow
  class DescribedWorkflow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique Amazon Resource Name (ARN) for the workflow.
    member arn : ::String, "Arn", required: true

    # Specifies the text description for the workflow.
    member description : ::String, "Description"

    # Specifies the details for the steps that are in the specified
    # workflow.
    member steps : ::Array(AWS::Transfer::WorkflowStep), "Steps"

    # Specifies the steps (actions) to take if errors are encountered during
    # execution of the workflow.
    member on_exception_steps : ::Array(AWS::Transfer::WorkflowStep), "OnExceptionSteps"

    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # Key-value pairs that can be used to group and search for workflows.
    # Tags are metadata attached to workflows for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies the log groups to which your workflow logs are sent.
    #
    # To specify a log group, you must provide the ARN for an existing log
    # group. In this case, the format of the log group is as follows:
    #
    # `arn:partition:logs:region-name:amazon-account-id:log-group:log-group-name:*`
    #
    # For example,
    # `arn:aws:logs:us-east-1:111122223333:log-group:mytestgroup:*`
    member structured_log_destinations : ::Array(::String), "StructuredLogDestinations"

    define_shape_methods
  end

  # Indicates whether optimization to directory listing on S3 servers is
  # used. Disabled by default for compatibility.
  ::AWS::Core.define_aws_enum(::AWS::Transfer::DirectoryListingOptimization, DirectoryListingOptimization,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::Domain, Domain,
    {S3, "S3", ""},
    {Efs, "EFS", ""},
  )

  # Specifies the details for the file location for the file that's being
  # used in the workflow. Only applicable if you are using Amazon Elastic
  # File Systems (Amazon EFS) for storage.
  class EfsFileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the file system, assigned by Amazon EFS.
    member file_system_id : ::String, "FileSystemId"

    # The pathname for the folder being used by a workflow.
    member path : ::String, "Path"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::EncryptionAlg, EncryptionAlg,
    {Aes128Cbc, "AES128_CBC", ""},
    {Aes192Cbc, "AES192_CBC", ""},
    {Aes256Cbc, "AES256_CBC", ""},
    {DesEde3Cbc, "DES_EDE3_CBC", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::EncryptionType, EncryptionType,
    {Pgp, "PGP", ""},
  )

  # The virtual private cloud (VPC) endpoint settings that are configured
  # for your file transfer protocol-enabled server. With a VPC endpoint, you
  # can restrict access to your server and resources only within your VPC.
  # To control incoming internet traffic, invoke the `UpdateServer` API and
  # attach an Elastic IP address to your server's endpoint.
  #
  # **Note:**
  #
  # After May 19, 2021, you won't be able to create a server using
  # `EndpointType=VPC_ENDPOINT` in your Amazon Web Services account if your
  # account hasn't already done so before May 19, 2021. If you have already
  # created servers with `EndpointType=VPC_ENDPOINT` in your Amazon Web
  # Services account on or before May 19, 2021, you will not be affected.
  # After this date, use `EndpointType`=`VPC`.
  #
  # For more information, see
  # https://docs.aws.amazon.com/transfer/latest/userguide/create-server-in-vpc.html#deprecate-vpc-endpoint.
  #
  # It is recommended that you use `VPC` as the `EndpointType`. With this
  # endpoint type, you have the option to directly associate up to three
  # Elastic IPv4 addresses (BYO IP included) with your server's endpoint and
  # use VPC security groups to restrict traffic by the client's public IP
  # address. This is not possible with `EndpointType` set to `VPC_ENDPOINT`.
  class EndpointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of address allocation IDs that are required to attach an
    # Elastic IP address to your server's endpoint.
    #
    # An address allocation ID corresponds to the allocation ID of an
    # Elastic IP address. This value can be retrieved from the
    # `allocationId` field from the Amazon EC2
    # [Address](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_Address.html)
    # data type. One way to retrieve this value is by calling the EC2
    # [DescribeAddresses](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeAddresses.html)
    # API.
    #
    # This parameter is optional. Set this parameter if you want to make
    # your VPC endpoint public-facing. For details, see [Create an
    # internet-facing endpoint for your
    # server](https://docs.aws.amazon.com/transfer/latest/userguide/create-server-in-vpc.html#create-internet-facing-endpoint).
    #
    # **Note:**
    #
    # This property can only be set as follows:
    #
    # - `EndpointType` must be set to `VPC`
    # - The Transfer Family server must be offline.
    # - You cannot set this parameter for Transfer Family servers that use
    #   the FTP protocol.
    # - The server must already have `SubnetIds` populated (`SubnetIds` and
    #   `AddressAllocationIds` cannot be updated simultaneously).
    # - `AddressAllocationIds` can't contain duplicates, and must be equal
    #   in length to `SubnetIds`. For example, if you have three subnet IDs,
    #   you must also specify three address allocation IDs.
    # - Call the `UpdateServer` API to set or change this parameter.
    # - You can't set address allocation IDs for servers that have an
    #   `IpAddressType` set to `DUALSTACK` You can only set this property if
    #   `IpAddressType` is set to `IPV4`.
    member address_allocation_ids : ::Array(::String), "AddressAllocationIds"

    # A list of subnet IDs that are required to host your server endpoint in
    # your VPC.
    #
    # **Note:**
    #
    # This property can only be set when `EndpointType` is set to `VPC`.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The identifier of the VPC endpoint.
    #
    # **Note:**
    #
    # This property can only be set when `EndpointType` is set to
    # `VPC_ENDPOINT`.
    #
    # For more information, see
    # https://docs.aws.amazon.com/transfer/latest/userguide/create-server-in-vpc.html#deprecate-vpc-endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The VPC identifier of the VPC in which a server's endpoint will be
    # hosted.
    #
    # **Note:**
    #
    # This property can only be set when `EndpointType` is set to `VPC`.
    member vpc_id : ::String, "VpcId"

    # A list of security groups IDs that are available to attach to your
    # server's endpoint.
    #
    # **Note:**
    #
    # While `SecurityGroupIds` appears in the response syntax for
    # consistency with `CreateServer` and `UpdateServer` operations, this
    # field is not populated in `DescribeServer` responses. Security groups
    # are managed at the VPC endpoint level and can be modified outside of
    # the Transfer Family service. To retrieve current security group
    # information, use the EC2 `DescribeVpcEndpoints` API with the
    # `VpcEndpointId` returned in the response.
    #
    # This property can only be set when `EndpointType` is set to `VPC`.
    #
    # You can edit the `SecurityGroupIds` property in the
    # [UpdateServer](https://docs.aws.amazon.com/transfer/latest/userguide/API_UpdateServer.html)
    # API only if you are changing the `EndpointType` from `PUBLIC` or
    # `VPC_ENDPOINT` to `VPC`. To change security groups associated with
    # your server's VPC endpoint after creation, use the Amazon EC2
    # [ModifyVpcEndpoint](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifyVpcEndpoint.html)
    # API.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::EndpointType, EndpointType,
    {Public, "PUBLIC", ""},
    {Vpc, "VPC", ""},
    {VpcEndpoint, "VPC_ENDPOINT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::EnforceMessageSigningType, EnforceMessageSigningType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies the error message and type, for an error that occurs during
  # the execution of the workflow.
  class ExecutionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the error type.
    #
    # - `ALREADY_EXISTS`: occurs for a copy step, if the overwrite option is
    #   not selected and a file with the same name already exists in the
    #   target location.
    # - `BAD_REQUEST`: a general bad request: for example, a step that
    #   attempts to tag an EFS file returns `BAD_REQUEST`, as only S3 files
    #   can be tagged.
    # - `CUSTOM_STEP_FAILED`: occurs when the custom step provided a
    #   callback that indicates failure.
    # - `INTERNAL_SERVER_ERROR`: a catch-all error that can occur for a
    #   variety of reasons.
    # - `NOT_FOUND`: occurs when a requested entity, for example a source
    #   file for a copy step, does not exist.
    # - `PERMISSION_DENIED`: occurs if your policy does not contain the
    #   correct permissions to complete one or more of the steps in the
    #   workflow.
    # - `TIMEOUT`: occurs when the execution times out. You can set the
    #   `TimeoutSeconds` for a custom step, anywhere from 1 second to 1800
    #   seconds (30 minutes).
    # - `THROTTLED`: occurs if you exceed the new execution refill rate of
    #   one workflow per second.
    member type_ : (AWS::Transfer::ExecutionErrorType | ::String), "Type", converter: AWS::Transfer::Converters::ExecutionErrorType, required: true

    # **Required.**
    # Specifies the descriptive message that corresponds to the `ErrorType`.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ExecutionErrorType, ExecutionErrorType,
    {PermissionDenied, "PERMISSION_DENIED", ""},
    {CustomStepFailed, "CUSTOM_STEP_FAILED", ""},
    {Throttled, "THROTTLED", ""},
    {AlreadyExists, "ALREADY_EXISTS", ""},
    {NotFound, "NOT_FOUND", ""},
    {BadRequest, "BAD_REQUEST", ""},
    {Timeout, "TIMEOUT", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Specifies the steps in the workflow, as well as the steps to execute in
  # case of any errors during workflow execution.
  class ExecutionResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the details for the steps that are in the specified
    # workflow.
    member steps : ::Array(AWS::Transfer::ExecutionStepResult), "Steps"

    # Specifies the steps (actions) to take if errors are encountered during
    # execution of the workflow.
    member on_exception_steps : ::Array(AWS::Transfer::ExecutionStepResult), "OnExceptionSteps"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ExecutionStatus, ExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Exception, "EXCEPTION", ""},
    {HandlingException, "HANDLING_EXCEPTION", ""},
  )

  # Specifies the following details for the step: error (if any), outputs
  # (if any), and the step type.
  class ExecutionStepResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One of the available step types.
    #
    # - **`COPY`** - Copy the file to another location.
    # - **`CUSTOM`** - Perform a custom step with an Lambda function target.
    # - **`DECRYPT`** - Decrypt a file that was encrypted before it was
    #   uploaded.
    # - **`DELETE`** - Delete the file.
    # - **`TAG`** - Add a tag to the file.
    member step_type : (AWS::Transfer::WorkflowStepType | ::String), "StepType", converter: AWS::Transfer::Converters::WorkflowStepType

    # The values for the key/value pair applied as a tag to the file. Only
    # applicable if the step type is `TAG`.
    member outputs : ::String, "Outputs"

    # Specifies the details for an error, if it occurred during execution of
    # the specified workflow step.
    member error : AWS::Transfer::ExecutionError, "Error"

    define_shape_methods
  end

  # Specifies the Amazon S3 or EFS file details to be used in the step.
  class FileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the S3 details for the file being used, such as bucket,
    # ETag, and so forth.
    member s3_file_location : AWS::Transfer::S3FileLocation, "S3FileLocation"

    # Specifies the Amazon EFS identifier and the path for the file being
    # used.
    member efs_file_location : AWS::Transfer::EfsFileLocation, "EfsFileLocation"

    define_shape_methods
  end

  # Represents an object that contains entries and targets for
  # `HomeDirectoryMappings`.
  #
  # The following is an `Entry` and `Target` pair example for `chroot`.
  #
  # `[ { "Entry": "/", "Target": "/bucket_name/home/mydirectory" } ]`
  class HomeDirectoryMapEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents an entry for `HomeDirectoryMappings`.
    member entry : ::String, "Entry", required: true

    # **Required.**
    # Represents the map target that is used in a `HomeDirectoryMapEntry`.
    member target : ::String, "Target", required: true

    # Specifies the type of mapping. Set the type to `FILE` if you want the
    # mapping to point to a file, or `DIRECTORY` for the directory to point
    # to a directory.
    #
    # **Note:**
    #
    # By default, home directory mappings have a `Type` of `DIRECTORY` when
    # you create a Transfer Family server. You would need to explicitly set
    # `Type` to `FILE` if you want a mapping to have a file target.
    member type_ : (AWS::Transfer::MapType | ::String), "Type", converter: AWS::Transfer::Converters::MapType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::HomeDirectoryType, HomeDirectoryType,
    {Path, "PATH", ""},
    {Logical, "LOGICAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::HostKeyStorageType, HostKeyStorageType,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # A structure that describes the values to use for the IAM Identity Center
  # settings when you create or update a web app.
  class IdentityCenterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the IAM Identity Center used for
    # the web app.
    member instance_arn : ::String, "InstanceArn"

    # The IAM role in IAM Identity Center used for the web app.
    member role : ::String, "Role"

    define_shape_methods
  end

  # Returns information related to the type of user authentication that is
  # in use for a file transfer protocol-enabled server's users. A server can
  # have only one method of authentication.
  class IdentityProviderDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the location of the service endpoint used to authenticate
    # users.
    member url : ::String, "Url"

    # This parameter is only applicable if your `IdentityProviderType` is
    # `API_GATEWAY`. Provides the type of `InvocationRole` used to
    # authenticate the user account.
    member invocation_role : ::String, "InvocationRole"

    # The identifier of the Directory Service directory that you want to use
    # as your identity provider.
    member directory_id : ::String, "DirectoryId"

    # The ARN for a Lambda function to use for the Identity provider.
    member function : ::String, "Function"

    # For SFTP-enabled servers, and for custom identity providers *only*,
    # you can specify whether to authenticate using a password, SSH key
    # pair, or both.
    #
    # - `PASSWORD` - users must provide their password to connect.
    # - `PUBLIC_KEY` - users must provide their private key to connect.
    # - `PUBLIC_KEY_OR_PASSWORD` - users can authenticate with either their
    #   password or their key. This is the default value.
    # - `PUBLIC_KEY_AND_PASSWORD` - users must provide both their private
    #   key and their password to connect. The server checks the key first,
    #   and then if the key is valid, the system prompts for a password. If
    #   the private key provided does not match the public key that is
    #   stored, authentication fails.
    member sftp_authentication_methods : (AWS::Transfer::SftpAuthenticationMethods | ::String), "SftpAuthenticationMethods", converter: AWS::Transfer::Converters::SftpAuthenticationMethods

    define_shape_methods
  end

  # The mode of authentication for a server. The default value is
  # `SERVICE_MANAGED`, which allows you to store and access user credentials
  # within the Transfer Family service.
  #
  # Use `AWS_DIRECTORY_SERVICE` to provide access to Active Directory groups
  # in Directory Service for Microsoft Active Directory or Microsoft Active
  # Directory in your on-premises environment or in Amazon Web Services
  # using AD Connector. This option also requires you to provide a Directory
  # ID by using the `IdentityProviderDetails` parameter.
  #
  # Use the `API_GATEWAY` value to integrate with an identity provider of
  # your choosing. The `API_GATEWAY` setting requires you to provide an
  # Amazon API Gateway endpoint URL to call for authentication by using the
  # `IdentityProviderDetails` parameter.
  #
  # Use the `AWS_LAMBDA` value to directly use an Lambda function as your
  # identity provider. If you choose this value, you must specify the ARN
  # for the Lambda function in the `Function` parameter for the
  # `IdentityProviderDetails` data type.
  ::AWS::Core.define_aws_enum(::AWS::Transfer::IdentityProviderType, IdentityProviderType,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {ApiGateway, "API_GATEWAY", ""},
    {AwsDirectoryService, "AWS_DIRECTORY_SERVICE", ""},
    {AwsLambda, "AWS_LAMBDA", ""},
  )

  class ImportCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies how this certificate is used. It can be used in the
    # following ways:
    #
    # - `SIGNING`: For signing AS2 messages
    # - `ENCRYPTION`: For encrypting AS2 messages
    # - `TLS`: For securing AS2 communications sent over HTTPS
    member usage : (AWS::Transfer::CertificateUsageType | ::String), "Usage", converter: AWS::Transfer::Converters::CertificateUsageType, required: true

    # **Required.**
    # - For the CLI, provide a file path for a certificate in URI format.
    #   For example, `--certificate file://encryption-cert.pem`.
    #   Alternatively, you can provide the raw content.
    # - For the SDK, specify the raw content of a certificate file. For
    #   example, `--certificate "`cat encryption-cert.pem`"`.
    #
    # **Note:**
    #
    # You can provide both the certificate and its chain in this parameter,
    # without needing to use the `CertificateChain` parameter. If you use
    # this parameter for both the certificate and its chain, do not use the
    # `CertificateChain` parameter.
    member certificate : ::String, "Certificate", required: true

    # An optional list of certificates that make up the chain for the
    # certificate that's being imported.
    member certificate_chain : ::String, "CertificateChain"

    # - For the CLI, provide a file path for a private key in URI format.
    #   For example, `--private-key file://encryption-key.pem`.
    #   Alternatively, you can provide the raw content of the private key
    #   file.
    # - For the SDK, specify the raw content of a private key file. For
    #   example, `--private-key "`cat encryption-key.pem`"`
    member private_key : ::String, "PrivateKey"

    # An optional date that specifies when the certificate becomes active.
    # If you do not specify a value, `ActiveDate` takes the same value as
    # `NotBeforeDate`, which is specified by the CA.
    member active_date : ::Time, "ActiveDate", converter: AWS::JSON::EpochSecondsConverter

    # An optional date that specifies when the certificate becomes inactive.
    # If you do not specify a value, `InactiveDate` takes the same value as
    # `NotAfterDate`, which is specified by the CA.
    member inactive_date : ::Time, "InactiveDate", converter: AWS::JSON::EpochSecondsConverter

    # A short description that helps identify the certificate.
    member description : ::String, "Description"

    # Key-value pairs that can be used to group and search for certificates.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " usage="
      @usage.inspect(io)
      io << ", certificate="
      io << "[REDACTED]"
      io << ", certificate_chain="
      io << "[REDACTED]"
      io << ", private_key="
      io << "[REDACTED]"
      io << ", active_date="
      @active_date.inspect(io)
      io << ", inactive_date="
      @inactive_date.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class ImportCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  class ImportHostKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that contains the host key that you are
    # importing.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The private key portion of an SSH key pair.
    #
    # Transfer Family accepts RSA, ECDSA, and ED25519 keys.
    member host_key_body : ::String, "HostKeyBody", required: true

    # The text description that identifies this host key.
    member description : ::String, "Description"

    # Key-value pairs that can be used to group and search for host keys.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    # Specifies whether the host key is stored by Transfer Family
    # (`SERVICE_MANAGED`) or in Secrets Manager (`SECRETS_MANAGER`). When
    # you specify `SECRETS_MANAGER`, Transfer Family stores the private host
    # key material in an Secrets Manager secret.
    member storage_type : (AWS::Transfer::HostKeyStorageType | ::String), "StorageType", converter: AWS::Transfer::Converters::HostKeyStorageType

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # Secrets Manager secret that stores the host key. If you specify a
    # customer managed key, its key policy must allow the
    # `AWSServiceRoleForTransfer` service-linked role to decrypt the secret.
    # If you don't specify a value, Transfer Family uses the Amazon Web
    # Services managed key for Secrets Manager.
    member kms_key : ::String, "KmsKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " server_id="
      @server_id.inspect(io)
      io << ", host_key_body="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", kms_key="
      @kms_key.inspect(io)
      io << ">"
    end
  end

  class ImportHostKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the server identifier that contains the imported key.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # Returns the host key identifier for the imported key.
    member host_key_id : ::String, "HostKeyId", required: true

    define_shape_methods
  end

  class ImportSshPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The public key portion of an SSH key pair.
    #
    # Transfer Family accepts RSA, ECDSA, and ED25519 keys.
    member ssh_public_key_body : ::String, "SshPublicKeyBody", required: true

    # **Required.**
    # The name of the Transfer Family user that is assigned to one or more
    # servers.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  # Identifies the user, the server they belong to, and the identifier of
  # the SSH public key associated with that user. A user can have more than
  # one key on each server that they are associated with.
  class ImportSshPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The name given to a public key by the system that was imported.
    member ssh_public_key_id : ::String, "SshPublicKeyId", required: true

    # **Required.**
    # A user name assigned to the `ServerID` value that you specified.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  # Specifies the location for the file that's being processed.
  class InputFileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the details for the Amazon S3 file that's being copied or
    # decrypted.
    member s3_file_location : AWS::Transfer::S3InputFileLocation, "S3FileLocation"

    # Specifies the details for the Amazon Elastic File System (Amazon EFS)
    # file that's being decrypted.
    member efs_file_location : AWS::Transfer::EfsFileLocation, "EfsFileLocation"

    define_shape_methods
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when an error occurs in the Transfer Family
  # service.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The `NextToken` parameter that was passed is invalid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the client submits a malformed request.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  class ListAccessesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When you can get additional results from the `ListAccesses` call, a
    # `NextToken` parameter is returned in the output. You can then pass in
    # a subsequent command to the `NextToken` parameter to continue listing
    # additional accesses.
    member next_token : ::String, "NextToken"

    # **Required.**
    # A system-assigned unique identifier for a server that has users
    # assigned to it.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class ListAccessesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that has users
    # assigned to it.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # Returns the accesses and their properties for the `ServerId` value
    # that you specify.
    member accesses : ::Array(AWS::Transfer::ListedAccess), "Accesses", required: true

    # When you can get additional results from the `ListAccesses` call, a
    # `NextToken` parameter is returned in the output. You can then pass in
    # a subsequent command to the `NextToken` parameter to continue listing
    # additional accesses.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgreementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When you can get additional results from the `ListAgreements` call, a
    # `NextToken` parameter is returned in the output. You can then pass in
    # a subsequent command to the `NextToken` parameter to continue listing
    # additional agreements.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The identifier of the server for which you want a list of agreements.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class ListAgreementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array, where each item contains the details of an
    # agreement.
    member agreements : ::Array(AWS::Transfer::ListedAgreement), "Agreements", required: true

    # Returns a token that you can use to call `ListAgreements` again and
    # receive additional results, if there are any.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When you can get additional results from the `ListCertificates` call,
    # a `NextToken` parameter is returned in the output. You can then pass
    # in a subsequent command to the `NextToken` parameter to continue
    # listing additional certificates.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array of the certificates that are specified in the
    # `ListCertificates` call.
    member certificates : ::Array(AWS::Transfer::ListedCertificate), "Certificates", required: true

    # Returns the next token, which you can use to list the next
    # certificate.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When you can get additional results from the `ListConnectors` call, a
    # `NextToken` parameter is returned in the output. You can then pass in
    # a subsequent command to the `NextToken` parameter to continue listing
    # additional connectors.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array, where each item contains the details of a connector.
    member connectors : ::Array(AWS::Transfer::ListedConnector), "Connectors", required: true

    # Returns a token that you can use to call `ListConnectors` again and
    # receive additional results, if there are any.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # `ListExecutions` returns the `NextToken` parameter in the output. You
    # can then pass the `NextToken` parameter in a subsequent command to
    # continue listing additional executions.
    #
    # This is useful for pagination, for instance. If you have 100
    # executions for a workflow, you might only want to list first 10. If
    # so, call the API by specifying the `max-results`:
    #
    # `aws transfer list-executions --max-results 10`
    #
    # This returns details for the first 10 executions, as well as the
    # pointer (`NextToken`) to the eleventh execution. You can now call the
    # API again, supplying the `NextToken` value you received:
    #
    # `aws transfer list-executions --max-results 10 --next-token
    # $somePointerReturnedFromPreviousListResult`
    #
    # This call returns the next 10 executions, the 11th through the 20th.
    # You can then repeat the call until the details for all 100 executions
    # have been returned.
    member next_token : ::String, "NextToken"

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    define_shape_methods
  end

  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # Returns the details for each execution, in a `ListedExecution` array.
    member executions : ::Array(AWS::Transfer::ListedExecution), "Executions", required: true

    # `ListExecutions` returns the `NextToken` parameter in the output. You
    # can then pass the `NextToken` parameter in a subsequent command to
    # continue listing additional executions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFileTransferResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for a connector. This value should match the value
    # supplied to the corresponding `StartFileTransfer` call.
    member connector_id : ::String, "ConnectorId", required: true

    # **Required.**
    # A unique identifier for a file transfer. This value should match the
    # value supplied to the corresponding `StartFileTransfer` call.
    member transfer_id : ::String, "TransferId", required: true

    # If there are more file details than returned in this call, use this
    # value for a subsequent call to `ListFileTransferResults` to retrieve
    # them.
    member next_token : ::String, "NextToken"

    # The maximum number of files to return in a single page. Note that
    # currently you can specify a maximum of 10 file paths in a single
    # [StartFileTransfer](https://docs.aws.amazon.com/transfer/latest/APIReference/API_StartFileTransfer.html)
    # operation. Thus, the maximum number of file transfer results that can
    # be returned in a single page is 10.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFileTransferResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the details for the files transferred in the transfer
    # identified by the `TransferId` and `ConnectorId` specified.
    #
    # - `FilePath`: the filename and path to where the file was sent to or
    #   retrieved from.
    # - `StatusCode`: current status for the transfer. The status returned
    #   is one of the following values:`QUEUED`, `IN_PROGRESS`, `COMPLETED`,
    #   or `FAILED`
    # - `FailureCode`: for transfers that fail, this parameter contains a
    #   code indicating the reason. For example, `RETRIEVE_FILE_NOT_FOUND`
    # - `FailureMessage`: for transfers that fail, this parameter describes
    #   the reason for the failure.
    member file_transfer_results : ::Array(AWS::Transfer::ConnectorFileTransferResult), "FileTransferResults", required: true

    # Returns a token that you can use to call `ListFileTransferResults`
    # again and receive additional results, if there are any (against the
    # same `TransferId`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHostKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When there are additional results that were not returned, a
    # `NextToken` parameter is returned. You can use that value for a
    # subsequent call to `ListHostKeys` to continue listing results.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The identifier of the server that contains the host keys that you want
    # to view.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class ListHostKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the server identifier that contains the listed host keys.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # Returns an array, where each item contains the details of a host key.
    member host_keys : ::Array(AWS::Transfer::ListedHostKey), "HostKeys", required: true

    # Returns a token that you can use to call `ListHostKeys` again and
    # receive additional results, if there are any.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # When there are additional results that were not returned, a
    # `NextToken` parameter is returned. You can use that value for a
    # subsequent call to `ListProfiles` to continue listing results.
    member next_token : ::String, "NextToken"

    # Indicates whether to list only `LOCAL` type profiles or only `PARTNER`
    # type profiles. If not supplied in the request, the command lists all
    # types of profiles.
    member profile_type : (AWS::Transfer::ProfileType | ::String), "ProfileType", converter: AWS::Transfer::Converters::ProfileType

    define_shape_methods
  end

  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array, where each item contains the details of a profile.
    member profiles : ::Array(AWS::Transfer::ListedProfile), "Profiles", required: true

    # Returns a token that you can use to call `ListProfiles` again and
    # receive additional results, if there are any.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSecurityPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of security policies to return as a response to
    # the `ListSecurityPolicies` query.
    member max_results : ::Int32, "MaxResults"

    # When additional results are obtained from the `ListSecurityPolicies`
    # command, a `NextToken` parameter is returned in the output. You can
    # then pass the `NextToken` parameter in a subsequent command to
    # continue listing additional security policies.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSecurityPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of security policies that were listed.
    member security_policy_names : ::Array(::String), "SecurityPolicyNames", required: true

    # When you can get additional results from the `ListSecurityPolicies`
    # operation, a `NextToken` parameter is returned in the output. In a
    # following command, you can pass in the `NextToken` parameter to
    # continue listing security policies.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of servers to return as a response to the
    # `ListServers` query.
    member max_results : ::Int32, "MaxResults"

    # When additional results are obtained from the `ListServers` command, a
    # `NextToken` parameter is returned in the output. You can then pass the
    # `NextToken` parameter in a subsequent command to continue listing
    # additional servers.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of servers that were listed.
    member servers : ::Array(AWS::Transfer::ListedServer), "Servers", required: true

    # When you can get additional results from the `ListServers` operation,
    # a `NextToken` parameter is returned in the output. In a following
    # command, you can pass in the `NextToken` parameter to continue listing
    # additional servers.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Requests the tags associated with a particular Amazon Resource Name
    # (ARN). An ARN is an identifier for a specific Amazon Web Services
    # resource, such as a server, user, or role.
    member arn : ::String, "Arn", required: true

    # Specifies the number of tags to return as a response to the
    # `ListTagsForResource` request.
    member max_results : ::Int32, "MaxResults"

    # When you request additional results from the `ListTagsForResource`
    # operation, a `NextToken` parameter is returned in the input. You can
    # then pass in a subsequent command to the `NextToken` parameter to
    # continue listing additional tags.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN you specified to list the tags of.
    member arn : ::String, "Arn"

    # When you can get additional results from the `ListTagsForResource`
    # call, a `NextToken` parameter is returned in the output. You can then
    # pass in a subsequent command to the `NextToken` parameter to continue
    # listing additional tags.
    member next_token : ::String, "NextToken"

    # Key-value pairs that are assigned to a resource, usually for the
    # purpose of grouping and searching for items. Tags are metadata that
    # you define.
    member tags : ::Array(AWS::Transfer::Tag), "Tags"

    define_shape_methods
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of users to return as a response to the
    # `ListUsers` request.
    member max_results : ::Int32, "MaxResults"

    # If there are additional results from the `ListUsers` call, a
    # `NextToken` parameter is returned in the output. You can then pass the
    # `NextToken` to a subsequent `ListUsers` command, to continue listing
    # additional users.
    member next_token : ::String, "NextToken"

    # **Required.**
    # A system-assigned unique identifier for a server that has users
    # assigned to it.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that the users are
    # assigned to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # Returns the Transfer Family users and their properties for the
    # `ServerId` value that you specify.
    member users : ::Array(AWS::Transfer::ListedUser), "Users", required: true

    # When you can get additional results from the `ListUsers` call, a
    # `NextToken` parameter is returned in the output. You can then pass in
    # a subsequent command to the `NextToken` parameter to continue listing
    # additional users.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWebAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # Returns the `NextToken` parameter in the output. You can then pass the
    # `NextToken` parameter in a subsequent command to continue listing
    # additional web apps.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWebAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns, for each listed web app, a structure that contains details
    # for the web app.
    member web_apps : ::Array(AWS::Transfer::ListedWebApp), "WebApps", required: true

    # Provide this value for the `NextToken` parameter in a subsequent
    # command to continue listing additional web apps.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # `ListWorkflows` returns the `NextToken` parameter in the output. You
    # can then pass the `NextToken` parameter in a subsequent command to
    # continue listing additional workflows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the `Arn`, `WorkflowId`, and `Description` for each workflow.
    member workflows : ::Array(AWS::Transfer::ListedWorkflow), "Workflows", required: true

    # `ListWorkflows` returns the `NextToken` parameter in the output. You
    # can then pass the `NextToken` parameter in a subsequent command to
    # continue listing additional workflows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Lists the properties for one or more specified associated accesses.
  class ListedAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role"

    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId"

    define_shape_methods
  end

  # Describes the properties of an agreement.
  class ListedAgreement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified agreement.
    member arn : ::String, "Arn"

    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId"

    # The current description for the agreement. You can change it by
    # calling the `UpdateAgreement` operation and providing a new
    # description.
    member description : ::String, "Description"

    # The agreement can be either `ACTIVE` or `INACTIVE`.
    member status : (AWS::Transfer::AgreementStatusType | ::String), "Status", converter: AWS::Transfer::Converters::AgreementStatusType

    # The unique identifier for the agreement.
    member server_id : ::String, "ServerId"

    # A unique identifier for the AS2 local profile.
    member local_profile_id : ::String, "LocalProfileId"

    # A unique identifier for the partner profile.
    member partner_profile_id : ::String, "PartnerProfileId"

    define_shape_methods
  end

  # Describes the properties of a certificate.
  class ListedCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified certificate.
    member arn : ::String, "Arn"

    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_id : ::String, "CertificateId"

    # Specifies how this certificate is used. It can be used in the
    # following ways:
    #
    # - `SIGNING`: For signing AS2 messages
    # - `ENCRYPTION`: For encrypting AS2 messages
    # - `TLS`: For securing AS2 communications sent over HTTPS
    member usage : (AWS::Transfer::CertificateUsageType | ::String), "Usage", converter: AWS::Transfer::Converters::CertificateUsageType

    # The certificate can be either `ACTIVE`, `PENDING_ROTATION`, or
    # `INACTIVE`. `PENDING_ROTATION` means that this certificate will
    # replace the current certificate when it expires.
    member status : (AWS::Transfer::CertificateStatusType | ::String), "Status", converter: AWS::Transfer::Converters::CertificateStatusType

    # An optional date that specifies when the certificate becomes active.
    # If you do not specify a value, `ActiveDate` takes the same value as
    # `NotBeforeDate`, which is specified by the CA.
    member active_date : ::Time, "ActiveDate", converter: AWS::JSON::EpochSecondsConverter

    # An optional date that specifies when the certificate becomes inactive.
    # If you do not specify a value, `InactiveDate` takes the same value as
    # `NotAfterDate`, which is specified by the CA.
    member inactive_date : ::Time, "InactiveDate", converter: AWS::JSON::EpochSecondsConverter

    # The type for the certificate. If a private key has been specified for
    # the certificate, its type is `CERTIFICATE_WITH_PRIVATE_KEY`. If there
    # is no private key, the type is `CERTIFICATE`.
    member type_ : (AWS::Transfer::CertificateType | ::String), "Type", converter: AWS::Transfer::Converters::CertificateType

    # The name or short description that's used to identify the certificate.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Returns details of the connector that is specified.
  class ListedConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified connector.
    member arn : ::String, "Arn"

    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId"

    # The URL of the partner's AS2 or SFTP endpoint.
    #
    # When creating AS2 connectors or service-managed SFTP connectors
    # (connectors without egress configuration), you must provide a URL to
    # specify the remote server endpoint. For VPC Lattice type connectors,
    # the URL must be null.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Returns properties of the execution that is specified.
  class ListedExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the execution of a workflow.
    member execution_id : ::String, "ExecutionId"

    # A structure that describes the Amazon S3 or EFS file location. This is
    # the file location when the execution begins: if the file is being
    # copied, this is the initial (as opposed to destination) file location.
    member initial_file_location : AWS::Transfer::FileLocation, "InitialFileLocation"

    # A container object for the session details that are associated with a
    # workflow.
    member service_metadata : AWS::Transfer::ServiceMetadata, "ServiceMetadata"

    # The status is one of the execution. Can be in progress, completed,
    # exception encountered, or handling the exception.
    member status : (AWS::Transfer::ExecutionStatus | ::String), "Status", converter: AWS::Transfer::Converters::ExecutionStatus

    define_shape_methods
  end

  # Returns properties of the host key that's specified.
  class ListedHostKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the host key.
    member arn : ::String, "Arn", required: true

    # A unique identifier for the host key.
    member host_key_id : ::String, "HostKeyId"

    # The public key fingerprint, which is a short sequence of bytes used to
    # identify the longer public key.
    member fingerprint : ::String, "Fingerprint"

    # The current description for the host key. You can change it by calling
    # the `UpdateHostKey` operation and providing a new description.
    member description : ::String, "Description"

    # The encryption algorithm that is used for the host key. The `Type`
    # parameter is specified by using one of the following values:
    #
    # - `ssh-rsa`
    # - `ssh-ed25519`
    # - `ecdsa-sha2-nistp256`
    # - `ecdsa-sha2-nistp384`
    # - `ecdsa-sha2-nistp521`
    member type_ : ::String, "Type"

    # The date on which the host key was added to the server.
    member date_imported : ::Time, "DateImported", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the host key is stored by Transfer Family
    # (`SERVICE_MANAGED`) or in Secrets Manager (`SECRETS_MANAGER`).
    member storage_type : (AWS::Transfer::HostKeyStorageType | ::String), "StorageType", converter: AWS::Transfer::Converters::HostKeyStorageType

    # The ARN of the Secrets Manager secret that stores the host key
    # material, when `StorageType` is `SECRETS_MANAGER`.
    member secret_id : ::String, "SecretId"

    define_shape_methods
  end

  # Returns the properties of the profile that was specified.
  class ListedProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified profile.
    member arn : ::String, "Arn"

    # A unique identifier for the local or partner AS2 profile.
    member profile_id : ::String, "ProfileId"

    # The `As2Id` is the *AS2-name*, as defined in the [RFC
    # 4130](https://datatracker.ietf.org/doc/html/rfc4130). For inbound
    # transfers, this is the `AS2-From` header for the AS2 messages sent
    # from the partner. For outbound connectors, this is the `AS2-To` header
    # for the AS2 messages sent to the partner using the `StartFileTransfer`
    # API operation. This ID cannot include spaces.
    member as2_id : ::String, "As2Id"

    # Indicates whether to list only `LOCAL` type profiles or only `PARTNER`
    # type profiles. If not supplied in the request, the command lists all
    # types of profiles.
    member profile_type : (AWS::Transfer::ProfileType | ::String), "ProfileType", converter: AWS::Transfer::Converters::ProfileType

    define_shape_methods
  end

  # Returns properties of a file transfer protocol-enabled server that was
  # specified.
  class ListedServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique Amazon Resource Name (ARN) for a server to be
    # listed.
    member arn : ::String, "Arn", required: true

    # Specifies the domain of the storage system that is used for file
    # transfers. There are two domains available: Amazon Simple Storage
    # Service (Amazon S3) and Amazon Elastic File System (Amazon EFS). The
    # default value is S3.
    member domain : (AWS::Transfer::Domain | ::String), "Domain", converter: AWS::Transfer::Converters::Domain

    # The mode of authentication for a server. The default value is
    # `SERVICE_MANAGED`, which allows you to store and access user
    # credentials within the Transfer Family service.
    #
    # Use `AWS_DIRECTORY_SERVICE` to provide access to Active Directory
    # groups in Directory Service for Microsoft Active Directory or
    # Microsoft Active Directory in your on-premises environment or in
    # Amazon Web Services using AD Connector. This option also requires you
    # to provide a Directory ID by using the `IdentityProviderDetails`
    # parameter.
    #
    # Use the `API_GATEWAY` value to integrate with an identity provider of
    # your choosing. The `API_GATEWAY` setting requires you to provide an
    # Amazon API Gateway endpoint URL to call for authentication by using
    # the `IdentityProviderDetails` parameter.
    #
    # Use the `AWS_LAMBDA` value to directly use an Lambda function as your
    # identity provider. If you choose this value, you must specify the ARN
    # for the Lambda function in the `Function` parameter for the
    # `IdentityProviderDetails` data type.
    member identity_provider_type : (AWS::Transfer::IdentityProviderType | ::String), "IdentityProviderType", converter: AWS::Transfer::Converters::IdentityProviderType

    # Specifies the type of VPC endpoint that your server is connected to.
    # If your server is connected to a VPC endpoint, your server isn't
    # accessible over the public internet.
    member endpoint_type : (AWS::Transfer::EndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::EndpointType

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a server to turn on Amazon CloudWatch logging
    # for Amazon S3 or Amazon EFS events. When set, you can view user
    # activity in your CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Specifies the unique system assigned identifier for the servers that
    # were listed.
    member server_id : ::String, "ServerId"

    # The condition of the server that was described. A value of `ONLINE`
    # indicates that the server can accept jobs and transfer files. A
    # `State` value of `OFFLINE` means that the server cannot perform file
    # transfer operations.
    #
    # The states of `STARTING` and `STOPPING` indicate that the server is in
    # an intermediate state, either not fully able to respond, or not fully
    # offline. The values of `START_FAILED` or `STOP_FAILED` can indicate an
    # error condition.
    member state : (AWS::Transfer::State | ::String), "State", converter: AWS::Transfer::Converters::State

    # Specifies the number of users that are assigned to a server you
    # specified with the `ServerId`.
    member user_count : ::Int32, "UserCount"

    define_shape_methods
  end

  # Returns properties of the user that you specify.
  class ListedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the unique Amazon Resource Name (ARN) for the user that you
    # want to learn about.
    member arn : ::String, "Arn", required: true

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    #
    # **Note:**
    #
    # The IAM role that controls your users' access to your Amazon S3 bucket
    # for servers with `Domain=S3`, or your EFS file system for servers with
    # `Domain=EFS`.
    #
    # The policies attached to this role determine the level of access you
    # want to provide your users when transferring files into and out of
    # your S3 buckets or EFS file systems.
    member role : ::String, "Role"

    # Specifies the number of SSH public keys stored for the user you
    # specified.
    member ssh_public_key_count : ::Int32, "SshPublicKeyCount"

    # Specifies the name of the user whose ARN was specified. User names are
    # used for authentication purposes.
    member user_name : ::String, "UserName"

    define_shape_methods
  end

  # a structure that contains details for the web app.
  class ListedWebApp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the web app.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier for the web app.
    member web_app_id : ::String, "WebAppId", required: true

    # The `AccessEndpoint` is the URL that you provide to your users for
    # them to interact with the Transfer Family web app. You can specify a
    # custom URL or use the default value.
    member access_endpoint : ::String, "AccessEndpoint"

    # The `WebAppEndpoint` is the unique URL for your Transfer Family web
    # app. This is the value that you use when you configure **Origins** on
    # CloudFront.
    member web_app_endpoint : ::String, "WebAppEndpoint"

    # The type of endpoint hosting the web app. Valid values are `PUBLIC`
    # for publicly accessible endpoints and `VPC` for VPC-hosted endpoints.
    member endpoint_type : (AWS::Transfer::WebAppEndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::WebAppEndpointType

    define_shape_methods
  end

  # Contains the identifier, text description, and Amazon Resource Name
  # (ARN) for the workflow.
  class ListedWorkflow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # Specifies the text description for the workflow.
    member description : ::String, "Description"

    # Specifies the unique Amazon Resource Name (ARN) for the workflow.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Consists of the logging role and the log group name.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a server to turn on Amazon CloudWatch logging
    # for Amazon S3 or Amazon EFS events. When set, you can view user
    # activity in your CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # The name of the CloudWatch logging group for the Transfer Family
    # server to which this workflow belongs.
    member log_group_name : ::String, "LogGroupName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::MapType, MapType,
    {File, "FILE", ""},
    {Directory, "DIRECTORY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::MdnResponse, MdnResponse,
    {Sync, "SYNC", ""},
    {None, "NONE", ""},
    {Async, "ASYNC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::MdnSigningAlg, MdnSigningAlg,
    {Sha256, "SHA256", ""},
    {Sha384, "SHA384", ""},
    {Sha512, "SHA512", ""},
    {Sha1, "SHA1", ""},
    {None, "NONE", ""},
    {Default, "DEFAULT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::OverwriteExisting, OverwriteExisting,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
  )

  # The full POSIX identity, including user ID (`Uid`), group ID (`Gid`),
  # and any secondary groups IDs (`SecondaryGids`), that controls your
  # users' access to your Amazon EFS file systems. The POSIX permissions
  # that are set on files and directories in your file system determine the
  # level of access your users get when transferring files into and out of
  # your Amazon EFS file systems.
  class PosixProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The POSIX user ID used for all EFS operations by this user.
    member uid : ::Int64, "Uid", required: true

    # **Required.**
    # The POSIX group ID used for all EFS operations by this user.
    member gid : ::Int64, "Gid", required: true

    # The secondary POSIX group IDs used for all EFS operations by this
    # user.
    member secondary_gids : ::Array(::Int64), "SecondaryGids"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::PreserveContentType, PreserveContentType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::PreserveFilenameType, PreserveFilenameType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ProfileType, ProfileType,
    {Local, "LOCAL", ""},
    {Partner, "PARTNER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::Protocol, Protocol,
    {Sftp, "SFTP", ""},
    {Ftp, "FTP", ""},
    {Ftps, "FTPS", ""},
    {As2, "AS2", ""},
  )

  # The protocol settings that are configured for your server.
  class ProtocolDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates passive mode, for FTP and FTPS protocols. Enter a single
    # IPv4 address, such as the public IP address of a firewall, router, or
    # load balancer. For example:
    #
    # `aws transfer update-server --protocol-details PassiveIp=0.0.0.0`
    #
    # Replace `0.0.0.0` in the example above with the actual IP address you
    # want to use.
    #
    # **Note:**
    #
    # If you change the `PassiveIp` value, you must stop and then restart
    # your Transfer Family server for the change to take effect. For details
    # on using passive mode (PASV) in a NAT environment, see [Configuring
    # your FTPS server behind a firewall or NAT with Transfer
    # Family](http://aws.amazon.com/blogs/storage/configuring-your-ftps-server-behind-a-firewall-or-nat-with-aws-transfer-family/).
    #
    # Additionally, avoid placing Network Load Balancers (NLBs) or NAT
    # gateways in front of Transfer Family servers. This configuration
    # increases costs and can cause performance issues. When NLBs or NATs
    # are in the communication path, Transfer Family cannot accurately
    # recognize client IP addresses, which impacts connection sharding and
    # limits FTPS servers to only 300 simultaneous connections instead of
    # 10,000. If you must use an NLB, use port 21 for health checks and
    # enable TLS session resumption by setting `TlsSessionResumptionMode =
    # ENFORCED`. For optimal performance, migrate to VPC endpoints with
    # Elastic IP addresses instead of using NLBs. For more details, see
    # [Avoid placing NLBs and NATs in front of Transfer
    # Family](https://docs.aws.amazon.com/transfer/latest/userguide/infrastructure-security.html#nlb-considerations).
    #
    # *Special values*
    #
    # The `AUTO` and `0.0.0.0` are special values for the `PassiveIp`
    # parameter. The value `PassiveIp=AUTO` is assigned by default to FTP
    # and FTPS type servers. In this case, the server automatically responds
    # with one of the endpoint IPs within the PASV response.
    # `PassiveIp=0.0.0.0` has a more unique application for its usage. For
    # example, if you have a High Availability (HA) Network Load Balancer
    # (NLB) environment, where you have 3 subnets, you can only specify a
    # single IP address using the `PassiveIp` parameter. This reduces the
    # effectiveness of having High Availability. In this case, you can
    # specify `PassiveIp=0.0.0.0`. This tells the client to use the same IP
    # address as the Control connection and utilize all AZs for their
    # connections. Note, however, that not all FTP clients support the
    # `PassiveIp=0.0.0.0` response. FileZilla and WinSCP do support it. If
    # you are using other clients, check to see if your client supports the
    # `PassiveIp=0.0.0.0` response.
    member passive_ip : ::String, "PassiveIp"

    # A property used with Transfer Family servers that use the FTPS
    # protocol. TLS Session Resumption provides a mechanism to resume or
    # share a negotiated secret key between the control and data connection
    # for an FTPS session. `TlsSessionResumptionMode` determines whether or
    # not the server resumes recent, negotiated sessions through a unique
    # session ID. This property is available during `CreateServer` and
    # `UpdateServer` calls. If a `TlsSessionResumptionMode` value is not
    # specified during `CreateServer`, it is set to `ENFORCED` by default.
    #
    # - `DISABLED`: the server does not process TLS session resumption
    #   client requests and creates a new TLS session for each request.
    # - `ENABLED`: the server processes and accepts clients that are
    #   performing TLS session resumption. The server doesn't reject client
    #   data connections that do not perform the TLS session resumption
    #   client processing.
    # - `ENFORCED`: the server processes and accepts clients that are
    #   performing TLS session resumption. The server rejects client data
    #   connections that do not perform the TLS session resumption client
    #   processing. Before you set the value to `ENFORCED`, test your
    #   clients. Not all FTPS clients perform TLS session resumption. So, if
    #   you choose to enforce TLS session resumption, you prevent any
    #   connections from FTPS clients that don't perform the protocol
    #   negotiation. To determine whether or not you can use the `ENFORCED`
    #   value, you need to test your clients.
    member tls_session_resumption_mode : (AWS::Transfer::TlsSessionResumptionMode | ::String), "TlsSessionResumptionMode", converter: AWS::Transfer::Converters::TlsSessionResumptionMode

    # Use the `SetStatOption` to ignore the error that is generated when the
    # client attempts to use `SETSTAT` on a file you are uploading to an S3
    # bucket.
    #
    # Some SFTP file transfer clients can attempt to change the attributes
    # of remote files, including timestamp and permissions, using commands,
    # such as `SETSTAT` when uploading the file. However, these commands are
    # not compatible with object storage systems, such as Amazon S3. Due to
    # this incompatibility, file uploads from these clients can result in
    # errors even when the file is otherwise successfully uploaded.
    #
    # Set the value to `ENABLE_NO_OP` to have the Transfer Family server
    # ignore the `SETSTAT` command, and upload files without needing to make
    # any changes to your SFTP client. While the `SetStatOption`
    # `ENABLE_NO_OP` setting ignores the error, it does generate a log entry
    # in Amazon CloudWatch Logs, so you can determine when the client is
    # making a `SETSTAT` call.
    #
    # **Note:**
    #
    # If you want to preserve the original timestamp for your file, and
    # modify other file attributes using `SETSTAT`, you can use Amazon EFS
    # as backend storage with Transfer Family.
    member set_stat_option : (AWS::Transfer::SetStatOption | ::String), "SetStatOption", converter: AWS::Transfer::Converters::SetStatOption

    # A property used with Transfer Family servers that use the SFTP
    # protocol and have `PUBLIC` endpoints. This property accepts a list of
    # up to three port configurations that the service opens on the server
    # endpoint.
    #
    # Each entry in the list consists of two parameters, the `SftpPort` and
    # the `CommunicationMode`. The `SftpPort` takes any integer from 2000 to
    # 65535, or 22. `CommunicationMode` can be one of the following options:
    #
    # - `SERVER_TALK_FIRST`: The server responds to initial TCP connections
    #   first. Many older clients expect that an SFTP server responds with
    #   its server string before starting SSH negotiations.
    # - `CLIENT_TALK_FIRST`: The server responds to the initial TCP
    #   connection only after receiving a data packet. Most modern clients
    #   support this behavior and send their client string along with the
    #   initial data packets for SSH negotiation. Additionally, this mode is
    #   more resilient to TCP retransmissions that can occur during the
    #   initial TCP connection.
    #
    # The following is an `SftpPorts` example for port 2222 with
    # `CLIENT_TALK_FIRST`.
    #
    # `[ { "SftpPort": 2222, "CommunicationMode": "CLIENT_TALK_FIRST" } ]`
    #
    # If you don't specify any configurations during `CreateServer`, the
    # service uses port 22 with `SERVER_TALK_FIRST` by default.
    member sftp_ports : ::Array(AWS::Transfer::SftpPortWithOptions), "SftpPorts"

    # Indicates the transport method for the AS2 messages. Currently, only
    # HTTP is supported.
    member as2_transports : ::Array((AWS::Transfer::As2Transport | ::String)), "As2Transports", converter: ::JSON::ArrayConverter(AWS::Transfer::Converters::As2Transport)

    # The configuration for PROXY protocol version 2 (PPv2) support on the
    # Transfer Family server. For more information, see [Working with
    # Network Load
    # Balancers](https://docs.aws.amazon.com/transfer/latest/userguide/working-with-nlb.html).
    member proxy_config : AWS::Transfer::ProxyConfig, "ProxyConfig"

    define_shape_methods
  end

  # Contains configuration for PROXY protocol version 2 (PPv2) support on an
  # Transfer Family server. When enabled, Transfer Family reads the added
  # PPv2 header from incoming connections to extract the client's source IP
  # address. This address is then available in Amazon CloudWatch Logs
  # entries and is passed to custom identity providers during
  # authentication, enabling IP-based access policies. For more information,
  # see [Working with Network Load
  # Balancers](https://docs.aws.amazon.com/transfer/latest/userguide/working-with-nlb.html).
  class ProxyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the Transfer Family server requires or ignores a
    # PPv2 header containing the client's source IP address on incoming SFTP
    # connections. If you don't specify a value, the default is `NONE`
    #
    # - `NONE`: the server reads and ignores any PPv2 header on incoming
    #   SFTP connections. This is the default value. Use this value when
    #   your SFTP server is not behind an NLB, or when you do not need to
    #   preserve the client's source IP address through an NLB.
    # - `PROXY_PROTOCOL_V2_ENFORCED`: the server requires a valid PPv2
    #   header on every incoming SFTP connection. When a valid header is
    #   present, the server applies it and uses the source IP address from
    #   the header. If a connection arrives without a PPv2 header, the
    #   server refuses the connection and logs an error to Amazon CloudWatch
    #   Logs indicating that the expected PPv2 header was missing. Use this
    #   value when your SFTP server is behind an NLB with PPv2 enabled on
    #   the target group. With `PROXY_PROTOCOL_V2_ENFORCED` you must
    #   restrict the server's VPC endpoint security group to allow inbound
    #   traffic only via the trusted NLB. For more information, see [Working
    #   with Network Load
    #   Balancers](https://docs.aws.amazon.com/transfer/latest/userguide/working-with-nlb.html).
    member sftp_mode : (AWS::Transfer::ProxyMode | ::String), "SftpMode", converter: AWS::Transfer::Converters::ProxyMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::ProxyMode, ProxyMode,
    {None, "NONE", ""},
    {ProxyProtocolV2Enforced, "PROXY_PROTOCOL_V2_ENFORCED", ""},
  )

  struct ResourceExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    member resource : ::String, "Resource"

    # **Required.**
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The requested resource does not exist, or exists in a region other than
  # the one specified for the command.
  class ResourceExistsException < ServiceError
    json_error ResourceExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    member resource : ::String, "Resource"

    # **Required.**
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # This exception is thrown when a resource is not found by the Amazon Web
  # ServicesTransfer Family service.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the details for the file location for the file that's being
  # used in the workflow. Only applicable if you are using S3 storage.
  class S3FileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the S3 bucket that contains the file being used.
    member bucket : ::String, "Bucket"

    # The name assigned to the file when it was created in Amazon S3. You
    # use the object key to retrieve the object.
    member key : ::String, "Key"

    # Specifies the file version.
    member version_id : ::String, "VersionId"

    # The entity tag is a hash of the object. The ETag reflects changes only
    # to the contents of an object, not its metadata.
    member etag : ::String, "Etag"

    define_shape_methods
  end

  # Specifies the customer input Amazon S3 file location. If it is used
  # inside `copyStepDetails.DestinationFileLocation`, it should be the S3
  # copy destination.
  #
  # You need to provide the bucket and key. The key can represent either a
  # path or a file. This is determined by whether or not you end the key
  # value with the forward slash (/) character. If the final character is
  # "/", then your file is copied to the folder, and its name does not
  # change. If, rather, the final character is alphanumeric, your uploaded
  # file is renamed to the path value. In this case, if a file with that
  # name already exists, it is overwritten.
  #
  # For example, if your path is `shared-files/bob/`, your uploaded files
  # are copied to the `shared-files/bob/`, folder. If your path is
  # `shared-files/today`, each uploaded file is copied to the `shared-files`
  # folder and named `today`: each upload overwrites the previous version of
  # the *bob* file.
  class S3InputFileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the S3 bucket for the customer input file.
    member bucket : ::String, "Bucket"

    # The name assigned to the file when it was created in Amazon S3. You
    # use the object key to retrieve the object.
    member key : ::String, "Key"

    define_shape_methods
  end

  # The Amazon S3 storage options that are configured for your server.
  class S3StorageOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether or not performance for your Amazon S3 directories is
    # optimized.
    #
    # - If using the console, this is enabled by default.
    # - If using the API or CLI, this is disabled by default.
    #
    # By default, home directory mappings have a `TYPE` of `DIRECTORY`. If
    # you enable this option, you would then need to explicitly set the
    # `HomeDirectoryMapEntry` `Type` to `FILE` if you want a mapping to have
    # a file target.
    member directory_listing_optimization : (AWS::Transfer::DirectoryListingOptimization | ::String), "DirectoryListingOptimization", converter: AWS::Transfer::Converters::DirectoryListingOptimization

    define_shape_methods
  end

  # Specifies the key-value pair that are assigned to a file during the
  # execution of a Tagging step.
  class S3Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name assigned to the tag that you create.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value that corresponds to the key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::SecurityPolicyProtocol, SecurityPolicyProtocol,
    {Sftp, "SFTP", ""},
    {Ftps, "FTPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::SecurityPolicyResourceType, SecurityPolicyResourceType,
    {Server, "SERVER", ""},
    {Connector, "CONNECTOR", ""},
  )

  class SendWorkflowStepStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # A unique identifier for the execution of a workflow.
    member execution_id : ::String, "ExecutionId", required: true

    # **Required.**
    # Used to distinguish between multiple callbacks for multiple Lambda
    # steps within the same execution.
    member token : ::String, "Token", required: true

    # **Required.**
    # Indicates whether the specified step succeeded or failed.
    member status : (AWS::Transfer::CustomStepStatus | ::String), "Status", converter: AWS::Transfer::Converters::CustomStepStatus, required: true

    define_shape_methods
  end

  class SendWorkflowStepStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A container object for the session details that are associated with a
  # workflow.
  class ServiceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Server ID (`ServerId`), Session ID (`SessionId`) and user
    # (`UserName`) make up the `UserDetails`.
    member user_details : AWS::Transfer::UserDetails, "UserDetails", required: true

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request has failed because the Amazon Web ServicesTransfer Family
  # service is not available.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::SetStatOption, SetStatOption,
    {Default, "DEFAULT", ""},
    {EnableNoOp, "ENABLE_NO_OP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::SftpAuthenticationMethods, SftpAuthenticationMethods,
    {Password, "PASSWORD", ""},
    {PublicKey, "PUBLIC_KEY", ""},
    {PublicKeyOrPassword, "PUBLIC_KEY_OR_PASSWORD", ""},
    {PublicKeyAndPassword, "PUBLIC_KEY_AND_PASSWORD", ""},
  )

  # Contains the details for an SFTP connector object. The connector object
  # is used for transferring files to and from a partner's SFTP server.
  class SftpConnectorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the secret (in Amazon Web Services Secrets Manager)
    # that contains the SFTP user's private key, password, or both. The
    # identifier must be the Amazon Resource Name (ARN) of the secret.
    #
    # **Note:**
    #
    # - Required when creating an SFTP connector
    # - Optional when updating an existing SFTP connector
    member user_secret_id : ::String, "UserSecretId"

    # The public portion of the host key, or keys, that are used to identify
    # the external server to which you are connecting. You can use the
    # `ssh-keyscan` command against the SFTP server to retrieve the
    # necessary key.
    #
    # **Note:**
    #
    # `TrustedHostKeys` is optional for `CreateConnector`. If not provided,
    # you can use `TestConnection` to retrieve the server host key during
    # the initial connection attempt, and subsequently update the connector
    # with the observed host key.
    #
    # When creating connectors with egress config (VPC_LATTICE type
    # connectors), since host name is not something we can verify, the only
    # accepted trusted host key format is `key-type key-body` without the
    # host name. For example: `ssh-rsa AAAAB3Nza...`
    #
    # The three standard SSH public key format elements are ``, ``, and an
    # optional ``, with spaces between each element. Specify only the `` and
    # ``: do not enter the `` portion of the key.
    #
    # For the trusted host key, Transfer Family accepts RSA and ECDSA keys.
    #
    # - For RSA keys, the `` string is `ssh-rsa`.
    # - For ECDSA keys, the `` string is either `ecdsa-sha2-nistp256`,
    #   `ecdsa-sha2-nistp384`, or `ecdsa-sha2-nistp521`, depending on the
    #   size of the key you generated.
    #
    # Run this command to retrieve the SFTP server host key, where your SFTP
    # server name is `ftp.host.com`.
    #
    # `ssh-keyscan ftp.host.com`
    #
    # This prints the public host key to standard output.
    #
    # `ftp.host.com ssh-rsa AAAAB3Nza...`
    #
    # Copy and paste this string into the `TrustedHostKeys` field for the
    # `create-connector` command or into the **Trusted host keys** field in
    # the console.
    #
    # For VPC Lattice type connectors (VPC_LATTICE), remove the hostname
    # from the key and use only the `key-type key-body` format. In this
    # example, it should be: `ssh-rsa AAAAB3Nza...`
    member trusted_host_keys : ::Array(::String), "TrustedHostKeys"

    # Specify the number of concurrent connections that your connector
    # creates to the remote server. The default value is `1`. The maximum
    # values is `5`.
    #
    # **Note:**
    #
    # If you are using the Amazon Web Services Management Console, the
    # default value is `5`.
    #
    # This parameter specifies the number of active connections that your
    # connector can establish with the remote server at the same time.
    # Increasing this value can enhance connector performance when
    # transferring large file batches by enabling parallel operations.
    member max_concurrent_connections : ::Int32, "MaxConcurrentConnections", default: 1

    # An ordered list of Amazon Web Services Secrets Manager version stages
    # (staging labels, such as `AWSCURRENT` and `AWSPREVIOUS`) for the
    # secret identified by `UserSecretId`. When establishing a connection,
    # the connector attempts to retrieve the SFTP user's credentials from
    # each version stage in the order listed, and uses the first version it
    # can successfully retrieve. This lets you rotate the user secret
    # without interrupting connector operations.
    member ordered_user_secret_version_stages : ::Array(::String), "OrderedUserSecretVersionStages"

    define_shape_methods
  end

  # Contains the details for an SFTP connector connection.
  class SftpConnectorConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SSH public key of the remote SFTP server. This is returned during
    # the initial connection attempt when you call `TestConnection`. It
    # allows you to retrieve the valid server host key to update the
    # connector when you are unable to obtain it in advance.
    member host_key : ::String, "HostKey"

    define_shape_methods
  end

  # Specifies the configuration for a single SFTP port on a Transfer Family
  # server that uses the SFTP protocol and has a `PUBLIC` endpoint. Each
  # entry in the `SftpPorts` list is an `SftpPortWithOptions` object that
  # pairs a port number with a communication mode.
  class SftpPortWithOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The port on which the Transfer Family server listens for SFTP
    # connections. Specify any integer from 2000 to 65535, or 22. This value
    # is required for each entry in the `SftpPorts` list.
    member sftp_port : ::Int32, "SftpPort", required: true

    # Determines whether the server or the client sends data first when a
    # client establishes an SFTP connection on this port. Valid values are
    # `SERVER_TALK_FIRST` and `CLIENT_TALK_FIRST`. For a description of each
    # mode, see the `SftpPorts` property. This value is optional.
    member communication_mode : (AWS::Transfer::CommunicationMode | ::String), "CommunicationMode", converter: AWS::Transfer::Converters::CommunicationMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::SigningAlg, SigningAlg,
    {Sha256, "SHA256", ""},
    {Sha384, "SHA384", ""},
    {Sha512, "SHA512", ""},
    {Sha1, "SHA1", ""},
    {None, "NONE", ""},
  )

  # Provides information about the public Secure Shell (SSH) key that is
  # associated with a Transfer Family user for the specific file transfer
  # protocol-enabled server (as identified by `ServerId`). The information
  # returned includes the date the key was imported, the public key
  # contents, and the public key ID. A user can store more than one SSH
  # public key associated with their user name on a specific server.
  class SshPublicKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the date that the public key was added to the Transfer
    # Family user.
    member date_imported : ::Time, "DateImported", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the content of the SSH public key as specified by the
    # `PublicKeyId`.
    #
    # Transfer Family accepts RSA, ECDSA, and ED25519 keys.
    member ssh_public_key_body : ::String, "SshPublicKeyBody", required: true

    # **Required.**
    # Specifies the `SshPublicKeyId` parameter contains the identifier of
    # the public key.
    member ssh_public_key_id : ::String, "SshPublicKeyId", required: true

    define_shape_methods
  end

  class StartDirectoryListingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    # **Required.**
    # Specifies the directory on the remote SFTP server for which you want
    # to list its contents.
    member remote_directory_path : ::String, "RemoteDirectoryPath", required: true

    # An optional parameter where you can specify the maximum number of
    # file/directory names to retrieve. The default value is 1,000.
    member max_items : ::Int32, "MaxItems"

    # **Required.**
    # Specifies the path (bucket and prefix) in Amazon S3 storage to store
    # the results of the directory listing.
    member output_directory_path : ::String, "OutputDirectoryPath", required: true

    define_shape_methods
  end

  class StartDirectoryListingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a unique identifier for the directory listing call.
    member listing_id : ::String, "ListingId", required: true

    # **Required.**
    # Returns the file name where the results are stored. This is a
    # combination of the connector ID and the listing ID: `-.json`.
    member output_file_name : ::String, "OutputFileName", required: true

    define_shape_methods
  end

  class StartFileTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    # One or more source paths for the Amazon S3 storage. Each string
    # represents a source file path for one outbound file transfer. For
    # example, `amzn-s3-demo-bucket/myfile.txt`.
    #
    # **Note:**
    #
    # Replace `amzn-s3-demo-bucket` with one of your actual buckets.
    member send_file_paths : ::Array(::String), "SendFilePaths"

    # One or more source paths for the partner's SFTP server. Each string
    # represents a source file path for one inbound file transfer.
    member retrieve_file_paths : ::Array(::String), "RetrieveFilePaths"

    # For an inbound transfer, the `LocaDirectoryPath` specifies the
    # destination for one or more files that are transferred from the
    # partner's SFTP server.
    member local_directory_path : ::String, "LocalDirectoryPath"

    # For an outbound transfer, the `RemoteDirectoryPath` specifies the
    # destination for one or more files that are transferred to the
    # partner's SFTP server. If you don't specify a `RemoteDirectoryPath`,
    # the destination for transferred files is the SFTP user's home
    # directory.
    member remote_directory_path : ::String, "RemoteDirectoryPath"

    # An array of key-value pairs that represent custom HTTP headers to
    # include in AS2 messages. These headers are added to the AS2 message
    # when sending files to your trading partner.
    member custom_http_headers : ::Array(AWS::Transfer::CustomHttpHeader), "CustomHttpHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_id="
      @connector_id.inspect(io)
      io << ", send_file_paths="
      @send_file_paths.inspect(io)
      io << ", retrieve_file_paths="
      @retrieve_file_paths.inspect(io)
      io << ", local_directory_path="
      @local_directory_path.inspect(io)
      io << ", remote_directory_path="
      @remote_directory_path.inspect(io)
      io << ", custom_http_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartFileTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique identifier for the file transfer.
    member transfer_id : ::String, "TransferId", required: true

    define_shape_methods
  end

  class StartRemoteDeleteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    # **Required.**
    # The absolute path of the file or directory to delete. You can only
    # specify one path per call to this operation.
    member delete_path : ::String, "DeletePath", required: true

    define_shape_methods
  end

  class StartRemoteDeleteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a unique identifier for the delete operation.
    member delete_id : ::String, "DeleteId", required: true

    define_shape_methods
  end

  class StartRemoteMoveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    # **Required.**
    # The absolute path of the file or directory to move or rename. You can
    # only specify one path per call to this operation.
    member source_path : ::String, "SourcePath", required: true

    # **Required.**
    # The absolute path for the target of the move/rename operation.
    member target_path : ::String, "TargetPath", required: true

    define_shape_methods
  end

  class StartRemoteMoveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a unique identifier for the move/rename operation.
    member move_id : ::String, "MoveId", required: true

    define_shape_methods
  end

  class StartServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that you start.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  # Describes the condition of a file transfer protocol-enabled server with
  # respect to its ability to perform file operations. There are six
  # possible states: `OFFLINE`, `ONLINE`, `STARTING`, `STOPPING`,
  # `START_FAILED`, and `STOP_FAILED`.
  #
  # `OFFLINE` indicates that the server exists, but that it is not available
  # for file operations. `ONLINE` indicates that the server is available to
  # perform file operations. `STARTING` indicates that the server's was
  # instantiated, but the server is not yet available to perform file
  # operations. Under normal conditions, it can take a couple of minutes for
  # the server to be completely operational. Both `START_FAILED` and
  # `STOP_FAILED` are error conditions.
  ::AWS::Core.define_aws_enum(::AWS::Transfer::State, State,
    {Offline, "OFFLINE", ""},
    {Online, "ONLINE", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {StartFailed, "START_FAILED", ""},
    {StopFailed, "STOP_FAILED", ""},
  )

  class StopServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that you stopped.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  # Creates a key-value pair for a specific resource. Tags are metadata that
  # you can use to search for and group a resource for various purposes. You
  # can apply tags to servers, users, and roles. A tag key can take more
  # than one value. For example, to group servers for accounting purposes,
  # you might create a tag called `Group` and assign the values `Research`
  # and `Accounting` to that group.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name assigned to the tag that you create.
    member key : ::String, "Key", required: true

    # **Required.**
    # Contains one or more values that you assigned to the key name you
    # create.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) for a specific Amazon Web Services
    # resource, such as a server, user, or role.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Key-value pairs assigned to ARNs that you can use to group and search
    # for resources by type. You can attach this metadata to resources
    # (servers, users, workflows, and so on) for any purpose.
    member tags : ::Array(AWS::Transfer::Tag), "Tags", required: true

    define_shape_methods
  end

  # Each step type has its own `StepDetails` structure.
  #
  # The key/value pairs used to tag a file during the execution of a
  # workflow step.
  class TagStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step, used as an identifier.
    member name : ::String, "Name"

    # Array that contains from 1 to 10 key/value pairs.
    member tags : ::Array(AWS::Transfer::S3Tag), "Tags"

    # Specifies which file to use as input to the workflow step: either the
    # output from the previous step, or the originally uploaded file for the
    # workflow.
    #
    # - To use the previous file as the input, enter `${previous.file}`. In
    #   this case, this workflow step uses the output file from the previous
    #   workflow step as input. This is the default value.
    # - To use the originally uploaded file location as input for this step,
    #   enter `${original.file}`.
    member source_file_location : ::String, "SourceFileLocation"

    define_shape_methods
  end

  class TestConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  class TestConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the identifier of the connector object that you are testing.
    member connector_id : ::String, "ConnectorId"

    # Returns `OK` for successful test, or `ERROR` if the test fails.
    member status : ::String, "Status"

    # Returns `Connection succeeded` if the test is successful. Or, returns
    # a descriptive error message if the test fails. The following list
    # provides troubleshooting details, depending on the error message that
    # you receive.
    #
    # - Verify that your secret name aligns with the one in Transfer Role
    #   permissions.
    # - Verify the server URL in the connector configuration , and verify
    #   that the login credentials work successfully outside of the
    #   connector.
    # - Verify that the secret exists and is formatted correctly.
    # - Verify that the trusted host key in the connector configuration
    #   matches the `ssh-keyscan` output.
    member status_message : ::String, "StatusMessage"

    # Structure that contains the SFTP connector host key.
    member sftp_connection_details : AWS::Transfer::SftpConnectorConnectionDetails, "SftpConnectionDetails"

    define_shape_methods
  end

  class TestIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned identifier for a specific server. That server's user
    # authentication method is tested with a user name and password.
    member server_id : ::String, "ServerId", required: true

    # The type of file transfer protocol to be tested.
    #
    # The available protocols are:
    #
    # - Secure Shell (SSH) File Transfer Protocol (SFTP)
    # - File Transfer Protocol Secure (FTPS)
    # - File Transfer Protocol (FTP)
    # - Applicability Statement 2 (AS2)
    member server_protocol : (AWS::Transfer::Protocol | ::String), "ServerProtocol", converter: AWS::Transfer::Converters::Protocol

    # The source IP address of the account to be tested.
    member source_ip : ::String, "SourceIp"

    # **Required.**
    # The name of the account to be tested.
    member user_name : ::String, "UserName", required: true

    # The password of the account to be tested.
    member user_password : ::String, "UserPassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " server_id="
      @server_id.inspect(io)
      io << ", server_protocol="
      @server_protocol.inspect(io)
      io << ", source_ip="
      @source_ip.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", user_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TestIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP status code that is the response from your API Gateway or
    # your Lambda function.
    member status_code : ::Int32, "StatusCode", default: 0, required: true

    # **Required.**
    # The endpoint of the service used to authenticate a user.
    member url : ::String, "Url", required: true

    # The response that is returned from your API Gateway or your Lambda
    # function.
    member response : ::String, "Response"

    # A message that indicates whether the test was successful or not.
    #
    # **Note:**
    #
    # If an empty string is returned, the most likely cause is that the
    # authentication failed due to an incorrect username or password.
    member message : ::String, "Message"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member retry_after_seconds : ::String, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::TlsSessionResumptionMode, TlsSessionResumptionMode,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {Enforced, "ENFORCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::TransferTableStatus, TransferTableStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the resource that will have the tag removed. An Amazon
    # Resource Name (ARN) is an identifier for a specific Amazon Web
    # Services resource, such as a server, user, or role.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # TagKeys are key-value pairs assigned to ARNs that can be used to group
    # and search for resources by type. This metadata can be attached to
    # resources for any purpose.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # The following is an `Entry` and `Target` pair example.
    #
    # `[ { "Entry": "/directory1", "Target": "/bucket_name/home/mydirectory"
    # } ]`
    #
    # In most cases, you can use this value instead of the session policy to
    # lock down your user to the designated home directory ("`chroot`"). To
    # do this, you can set `Entry` to `/` and set `Target` to the
    # `HomeDirectory` parameter value.
    #
    # The following is an `Entry` and `Target` pair example for `chroot`.
    #
    # `[ { "Entry": "/", "Target": "/bucket_name/home/mydirectory" } ]`
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    #
    # **Note:**
    #
    # This policy applies only when the domain of `ServerId` is Amazon S3.
    # Amazon EFS does not use session policies.
    #
    # For session policies, Transfer Family stores the policy as a JSON
    # blob, instead of the Amazon Resource Name (ARN) of the policy. You
    # save the policy as a JSON blob and pass it in the `Policy` argument.
    #
    # For an example of a session policy, see [Example session
    # policy](https://docs.aws.amazon.com/transfer/latest/userguide/session-policy.html).
    #
    # For more information, see
    # [AssumeRole](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
    # in the *Amazon Web ServicesSecurity Token Service API Reference*.
    member policy : ::String, "Policy"

    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role"

    # **Required.**
    # A system-assigned unique identifier for a server instance. This is the
    # specific server that you added your user to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique identifier that is required to identify specific groups
    # within your directory. The users of the group that you associate have
    # access to your Amazon S3 or Amazon EFS resources over the enabled
    # protocols using Transfer Family. If you know the group name, you can
    # view the SID values by running the following command using Windows
    # PowerShell.
    #
    # `Get-ADGroup -Filter {samAccountName -like "YourGroupName*"}
    # -Properties * | Select SamAccountName,ObjectSid`
    #
    # In that command, replace *YourGroupName* with the name of your Active
    # Directory group.
    #
    # The regular expression used to validate this parameter is a string of
    # characters consisting of uppercase and lowercase alphanumeric
    # characters with no spaces. You can also include underscores or any of
    # the following characters: =,.@:/-
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class UpdateAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that the user is attached to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The external identifier of the group whose users have access to your
    # Amazon S3 or Amazon EFS resources over the enabled protocols using
    # Amazon Web ServicesTransfer Family.
    member external_id : ::String, "ExternalId", required: true

    define_shape_methods
  end

  class UpdateAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId", required: true

    # **Required.**
    # A system-assigned unique identifier for a server instance. This is the
    # specific server that the agreement uses.
    member server_id : ::String, "ServerId", required: true

    # To replace the existing description, provide a short description for
    # the agreement.
    member description : ::String, "Description"

    # You can update the status for the agreement, either activating an
    # inactive agreement or the reverse.
    member status : (AWS::Transfer::AgreementStatusType | ::String), "Status", converter: AWS::Transfer::Converters::AgreementStatusType

    # A unique identifier for the AS2 local profile.
    #
    # To change the local profile identifier, provide a new value here.
    member local_profile_id : ::String, "LocalProfileId"

    # A unique identifier for the partner profile. To change the partner
    # profile identifier, provide a new value here.
    member partner_profile_id : ::String, "PartnerProfileId"

    # To change the landing directory (folder) for files that are
    # transferred, provide the bucket folder that you want to use; for
    # example, `/amzn-s3-demo-bucket/home/mydirectory`.
    member base_directory : ::String, "BaseDirectory"

    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole"

    # Determines whether or not Transfer Family appends a unique string of
    # characters to the end of the AS2 message payload filename when saving
    # it.
    #
    # - `ENABLED`: the filename provided by your trading parter is preserved
    #   when the file is saved.
    # - `DISABLED` (default value): when Transfer Family saves the file, the
    #   filename is adjusted, as described in [File names and
    #   locations](https://docs.aws.amazon.com/transfer/latest/userguide/send-as2-messages.html#file-names-as2).
    member preserve_filename : (AWS::Transfer::PreserveFilenameType | ::String), "PreserveFilename", converter: AWS::Transfer::Converters::PreserveFilenameType

    # Determines whether or not unsigned messages from your trading partners
    # will be accepted.
    #
    # - `ENABLED`: Transfer Family rejects unsigned messages from your
    #   trading partner.
    # - `DISABLED` (default value): Transfer Family accepts unsigned
    #   messages from your trading partner.
    member enforce_message_signing : (AWS::Transfer::EnforceMessageSigningType | ::String), "EnforceMessageSigning", converter: AWS::Transfer::Converters::EnforceMessageSigningType

    # A `CustomDirectoriesType` structure. This structure specifies custom
    # directories for storing various AS2 message files. You can specify
    # directories for the following types of files.
    #
    # - Failed files
    # - MDN files
    # - Payload files
    # - Status files
    # - Temporary files
    member custom_directories : AWS::Transfer::CustomDirectoriesType, "CustomDirectories"

    define_shape_methods
  end

  class UpdateAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the agreement. This identifier is returned
    # when you create an agreement.
    member agreement_id : ::String, "AgreementId", required: true

    define_shape_methods
  end

  class UpdateCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate object that you are updating.
    member certificate_id : ::String, "CertificateId", required: true

    # An optional date that specifies when the certificate becomes active.
    # If you do not specify a value, `ActiveDate` takes the same value as
    # `NotBeforeDate`, which is specified by the CA.
    member active_date : ::Time, "ActiveDate", converter: AWS::JSON::EpochSecondsConverter

    # An optional date that specifies when the certificate becomes inactive.
    # If you do not specify a value, `InactiveDate` takes the same value as
    # `NotAfterDate`, which is specified by the CA.
    member inactive_date : ::Time, "InactiveDate", converter: AWS::JSON::EpochSecondsConverter

    # A short description to help identify the certificate.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the identifier of the certificate object that you are
    # updating.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  # Structure for updating the egress configuration of an existing connector.
  # Allows modification of how traffic is routed from the connector to the
  # SFTP server, including VPC_LATTICE settings.
  module UpdateConnectorEgressConfig
    module Readers
      define_variant_readers(
        {as_vpc_lattice, Variants::VpcLattice, AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # VPC_LATTICE configuration updates for the connector. Use this to
      # modify the Resource Configuration ARN or port number for VPC-based
      # connectivity.
      class VpcLattice
        getter value : AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig

        def initialize(@value : AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig)
        end

        include Readers
        override_variant_reader(as_vpc_lattice, AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VpcLattice | Unknown

    define_variant_factories(
      {vpc_lattice, VpcLattice, AWS::Transfer::UpdateConnectorVpcLatticeEgressConfig},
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
                 when "VpcLattice" then Variants::VpcLattice.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateConnectorEgressConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateConnectorEgressConfig",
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
              in Variants::VpcLattice then "VpcLattice"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::UpdateConnectorEgressConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::UpdateConnectorEgressConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::UpdateConnectorEgressConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::UpdateConnectorEgressConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::UpdateConnectorEgressConfig.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the connector.
    member connector_id : ::String, "ConnectorId", required: true

    # The URL of the partner's AS2 or SFTP endpoint.
    #
    # When creating AS2 connectors or service-managed SFTP connectors
    # (connectors without egress configuration), you must provide a URL to
    # specify the remote server endpoint. For VPC Lattice type connectors,
    # the URL must be null.
    member url : ::String, "Url"

    # A structure that contains the parameters for an AS2 connector object.
    member as2_config : AWS::Transfer::As2ConnectorConfig, "As2Config"

    # Connectors are used to send files using either the AS2 or SFTP
    # protocol. For the access role, provide the Amazon Resource Name (ARN)
    # of the Identity and Access Management role to use.
    #
    # **For AS2 connectors**
    #
    # With AS2, you can send files by calling `StartFileTransfer` and
    # specifying the file paths in the request parameter, `SendFilePaths`.
    # We use the file’s parent directory (for example, for
    # `--send-file-paths /bucket/dir/file.txt`, parent directory is
    # `/bucket/dir/`) to temporarily store a processed AS2 message file,
    # store the MDN when we receive them from the partner, and write a final
    # JSON file containing relevant metadata of the transmission. So, the
    # `AccessRole` needs to provide read and write access to the parent
    # directory of the file location used in the `StartFileTransfer`
    # request. Additionally, you need to provide read and write access to
    # the parent directory of the files that you intend to send with
    # `StartFileTransfer`.
    #
    # If you are using Basic authentication for your AS2 connector, the
    # access role requires the `secretsmanager:GetSecretValue` permission
    # for the secret. If the secret is encrypted using a customer-managed
    # key instead of the Amazon Web Services managed key in Secrets Manager,
    # then the role also needs the `kms:Decrypt` permission for that key.
    #
    # **For SFTP connectors**
    #
    # Make sure that the access role provides read and write access to the
    # parent directory of the file location that's used in the
    # `StartFileTransfer` request. Additionally, make sure that the role
    # provides `secretsmanager:GetSecretValue` permission to Secrets
    # Manager.
    member access_role : ::String, "AccessRole"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a connector to turn on CloudWatch logging for
    # Amazon S3 events. When set, you can view connector activity in your
    # CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # A structure that contains the parameters for an SFTP connector object.
    member sftp_config : AWS::Transfer::SftpConnectorConfig, "SftpConfig"

    # Specifies the name of the security policy for the connector.
    member security_policy_name : ::String, "SecurityPolicyName"

    # Updates the egress configuration for the connector, allowing you to
    # modify how traffic is routed from the connector to the SFTP server.
    # Changes to VPC configuration may require connector restart.
    member egress_config : AWS::Transfer::UpdateConnectorEgressConfig::Type, "EgressConfig", converter: AWS::Transfer::UpdateConnectorEgressConfig

    # Specifies the IP address type for the connector's network connections.
    # When set to `IPV4`, the connector uses IPv4 addresses only. When set
    # to `DUALSTACK`, the connector supports both IPv4 and IPv6 addresses,
    # with IPv6 preferred when available.
    member ip_address_type : (AWS::Transfer::ConnectorsIpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::ConnectorsIpAddressType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_id="
      @connector_id.inspect(io)
      io << ", url="
      @url.inspect(io)
      io << ", as2_config="
      io << "[REDACTED]"
      io << ", access_role="
      @access_role.inspect(io)
      io << ", logging_role="
      @logging_role.inspect(io)
      io << ", sftp_config="
      @sftp_config.inspect(io)
      io << ", security_policy_name="
      @security_policy_name.inspect(io)
      io << ", egress_config="
      @egress_config.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ">"
    end
  end

  class UpdateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the identifier of the connector object that you are updating.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  # VPC_LATTICE egress configuration updates for modifying how the connector
  # routes traffic through customer VPCs. Changes to these settings may
  # require connector restart to take effect.
  class UpdateConnectorVpcLatticeEgressConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated ARN of the VPC_LATTICE Resource Configuration. Use this to
    # change the target SFTP server location or modify the network path
    # through the customer's VPC infrastructure.
    member resource_configuration_arn : ::String, "ResourceConfigurationArn"

    # Updated port number for SFTP connections through VPC_LATTICE. Change
    # this if the target SFTP server port has been modified or if connecting
    # to a different server endpoint.
    member port_number : ::Int32, "PortNumber"

    define_shape_methods
  end

  class UpdateHostKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the server that contains the host key that you are
    # updating.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The identifier of the host key that you are updating.
    member host_key_id : ::String, "HostKeyId", required: true

    # An updated description for the host key.
    member description : ::String, "Description"

    # Specifies whether the host key is stored by Transfer Family
    # (`SERVICE_MANAGED`) or in Secrets Manager (`SECRETS_MANAGER`). When
    # you specify `SECRETS_MANAGER`, Transfer Family stores the private host
    # key material in an Secrets Manager secret.
    member storage_type : (AWS::Transfer::HostKeyStorageType | ::String), "StorageType", converter: AWS::Transfer::Converters::HostKeyStorageType

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # Secrets Manager secret that stores the host key. If you specify a
    # customer managed key, its key policy must allow the
    # `AWSServiceRoleForTransfer` service-linked role to decrypt the secret.
    # If you don't specify a value, Transfer Family uses the Amazon Web
    # Services managed key for Secrets Manager.
    member kms_key : ::String, "KmsKey"

    define_shape_methods
  end

  class UpdateHostKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the server identifier for the server that contains the updated
    # host key.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # Returns the host key identifier for the updated host key.
    member host_key_id : ::String, "HostKeyId", required: true

    define_shape_methods
  end

  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the profile object that you are updating.
    member profile_id : ::String, "ProfileId", required: true

    # An array of identifiers for the imported certificates. You use this
    # identifier for working with profiles and partner profiles.
    member certificate_ids : ::Array(::String), "CertificateIds"

    define_shape_methods
  end

  class UpdateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the identifier for the profile that's being updated.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class UpdateServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Web ServicesCertificate
    # Manager (ACM) certificate. Required when `Protocols` is set to `FTPS`.
    #
    # To request a new public certificate, see [Request a public
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-public.html)
    # in the *Amazon Web ServicesCertificate Manager User Guide*.
    #
    # To import an existing certificate into ACM, see [Importing
    # certificates into
    # ACM](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Amazon Web ServicesCertificate Manager User Guide*.
    #
    # To request a private certificate to use FTPS through private IP
    # addresses, see [Request a private
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-private.html)
    # in the *Amazon Web ServicesCertificate Manager User Guide*.
    #
    # Certificates with the following cryptographic algorithms and key sizes
    # are supported:
    #
    # - 2048-bit RSA (RSA_2048)
    # - 4096-bit RSA (RSA_4096)
    # - Elliptic Prime Curve 256 bit (EC_prime256v1)
    # - Elliptic Prime Curve 384 bit (EC_secp384r1)
    # - Elliptic Prime Curve 521 bit (EC_secp521r1)
    #
    # **Note:**
    #
    # The certificate must be a valid SSL/TLS X.509 version 3 certificate
    # with FQDN or IP address specified and information about the issuer.
    member certificate : ::String, "Certificate"

    # The protocol settings that are configured for your server.
    #
    # **Note:**
    #
    # Avoid placing Network Load Balancers (NLBs) or NAT gateways in front
    # of Transfer Family servers, as this increases costs and can cause
    # performance issues, including reduced connection limits for FTPS. For
    # more details, see [Avoid placing NLBs and NATs in front of Transfer
    # Family](https://docs.aws.amazon.com/transfer/latest/userguide/infrastructure-security.html#nlb-considerations).
    #
    # - To indicate passive mode (for FTP and FTPS protocols), use the
    #   `PassiveIp` parameter. Enter a single dotted-quad IPv4 address, such
    #   as the external IP address of a firewall, router, or load balancer.
    # - To ignore the error that is generated when the client attempts to
    #   use the `SETSTAT` command on a file that you are uploading to an
    #   Amazon S3 bucket, use the `SetStatOption` parameter. To have the
    #   Transfer Family server ignore the `SETSTAT` command and upload files
    #   without needing to make any changes to your SFTP client, set the
    #   value to `ENABLE_NO_OP`. If you set the `SetStatOption` parameter to
    #   `ENABLE_NO_OP`, Transfer Family generates a log entry to Amazon
    #   CloudWatch Logs, so that you can determine when the client is making
    #   a `SETSTAT` call.
    # - To specify which ports your Transfer Family server listens to, use
    #   the `SftpPorts` parameter.
    # - To determine whether your Transfer Family server resumes recent,
    #   negotiated sessions through a unique session ID, use the
    #   `TlsSessionResumptionMode` parameter.
    # - `As2Transports` indicates the transport method for the AS2 messages.
    #   Currently, only HTTP is supported.
    member protocol_details : AWS::Transfer::ProtocolDetails, "ProtocolDetails"

    # The virtual private cloud (VPC) endpoint settings that are configured
    # for your server. When you host your endpoint within your VPC, you can
    # make your endpoint accessible only to resources within your VPC, or
    # you can attach Elastic IP addresses and make your endpoint accessible
    # to clients over the internet. Your VPC's default security groups are
    # automatically assigned to your endpoint.
    member endpoint_details : AWS::Transfer::EndpointDetails, "EndpointDetails"

    # The type of endpoint that you want your server to use. You can choose
    # to make your server's endpoint publicly accessible (PUBLIC) or host it
    # inside your VPC. With an endpoint that is hosted in a VPC, you can
    # restrict access to your server and resources only within your VPC or
    # choose to make it internet facing by attaching Elastic IP addresses
    # directly to it.
    #
    # **Note:**
    #
    # After May 19, 2021, you won't be able to create a server using
    # `EndpointType=VPC_ENDPOINT` in your Amazon Web Services account if
    # your account hasn't already done so before May 19, 2021. If you have
    # already created servers with `EndpointType=VPC_ENDPOINT` in your
    # Amazon Web Services account on or before May 19, 2021, you will not be
    # affected. After this date, use `EndpointType`=`VPC`.
    #
    # For more information, see
    # https://docs.aws.amazon.com/transfer/latest/userguide/create-server-in-vpc.html#deprecate-vpc-endpoint.
    #
    # It is recommended that you use `VPC` as the `EndpointType`. With this
    # endpoint type, you have the option to directly associate up to three
    # Elastic IPv4 addresses (BYO IP included) with your server's endpoint
    # and use VPC security groups to restrict traffic by the client's public
    # IP address. This is not possible with `EndpointType` set to
    # `VPC_ENDPOINT`.
    member endpoint_type : (AWS::Transfer::EndpointType | ::String), "EndpointType", converter: AWS::Transfer::Converters::EndpointType

    # The RSA, ECDSA, or ED25519 private key to use for your SFTP-enabled
    # server. You can add multiple host keys, in case you want to rotate
    # keys, or have a set of active keys that use different algorithms.
    #
    # Use the following command to generate an RSA 2048 bit key with no
    # passphrase:
    #
    # `ssh-keygen -t rsa -b 2048 -N "" -m PEM -f my-new-server-key`.
    #
    # Use a minimum value of 2048 for the `-b` option. You can create a
    # stronger key by using 3072 or 4096.
    #
    # Use the following command to generate an ECDSA 256 bit key with no
    # passphrase:
    #
    # `ssh-keygen -t ecdsa -b 256 -N "" -m PEM -f my-new-server-key`.
    #
    # Valid values for the `-b` option for ECDSA are 256, 384, and 521.
    #
    # Use the following command to generate an ED25519 key with no
    # passphrase:
    #
    # `ssh-keygen -t ed25519 -N "" -f my-new-server-key`.
    #
    # For all of these commands, you can replace *my-new-server-key* with a
    # string of your choice.
    #
    # **Important:**
    #
    # If you aren't planning to migrate existing users from an existing
    # SFTP-enabled server to a new server, don't update the host key.
    # Accidentally changing a server's host key can be disruptive.
    #
    # For more information, see [Manage host keys for your SFTP-enabled
    # server](https://docs.aws.amazon.com/transfer/latest/userguide/edit-server-config.html#configuring-servers-change-host-key)
    # in the *Transfer Family User Guide*.
    member host_key : ::String, "HostKey"

    # An array containing all of the information required to call a
    # customer's authentication API method.
    member identity_provider_details : AWS::Transfer::IdentityProviderDetails, "IdentityProviderDetails"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that allows a server to turn on Amazon CloudWatch logging
    # for Amazon S3 or Amazon EFS events. When set, you can view user
    # activity in your CloudWatch logs.
    member logging_role : ::String, "LoggingRole"

    # Specifies a string to display when users connect to a server. This
    # string is displayed after the user authenticates.
    #
    # **Note:**
    #
    # The SFTP protocol does not support post-authentication display
    # banners.
    member post_authentication_login_banner : ::String, "PostAuthenticationLoginBanner"

    # Specifies a string to display when users connect to a server. This
    # string is displayed before the user authenticates. For example, the
    # following banner displays details about using the system:
    #
    # `This system is for the use of authorized users only. Individuals
    # using this computer system without authority, or in excess of their
    # authority, are subject to having all of their activities on this
    # system monitored and recorded by system personnel.`
    member pre_authentication_login_banner : ::String, "PreAuthenticationLoginBanner"

    # Specifies the file transfer protocol or protocols over which your file
    # transfer protocol client can connect to your server's endpoint. The
    # available protocols are:
    #
    # - `SFTP` (Secure Shell (SSH) File Transfer Protocol): File transfer
    #   over SSH
    # - `FTPS` (File Transfer Protocol Secure): File transfer with TLS
    #   encryption
    # - `FTP` (File Transfer Protocol): Unencrypted file transfer
    # - `AS2` (Applicability Statement 2): used for transporting structured
    #   business-to-business data
    #
    # **Note:**
    #
    # - If you select `FTPS`, you must choose a certificate stored in
    #   Certificate Manager (ACM) which is used to identify your server when
    #   clients connect to it over FTPS.
    # - If `Protocol` includes either `FTP` or `FTPS`, then the
    #   `EndpointType` must be `VPC` and the `IdentityProviderType` must be
    #   either `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `FTP`, then `AddressAllocationIds` cannot be
    #   associated.
    # - If `Protocol` is set only to `SFTP`, the `EndpointType` can be set
    #   to `PUBLIC` and the `IdentityProviderType` can be set any of the
    #   supported identity types: `SERVICE_MANAGED`,
    #   `AWS_DIRECTORY_SERVICE`, `AWS_LAMBDA`, or `API_GATEWAY`.
    # - If `Protocol` includes `AS2`, then the `EndpointType` must be `VPC`,
    #   and domain must be Amazon S3.
    member protocols : ::Array((AWS::Transfer::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Transfer::Converters::Protocol)

    # Specifies the name of the security policy for the server.
    member security_policy_name : ::String, "SecurityPolicyName"

    # **Required.**
    # A system-assigned unique identifier for a server instance that the
    # Transfer Family user is assigned to.
    member server_id : ::String, "ServerId", required: true

    # Specifies the workflow ID for the workflow to assign and the execution
    # role that's used for executing the workflow.
    #
    # In addition to a workflow to execute when a file is uploaded
    # completely, `WorkflowDetails` can also contain a workflow ID (and
    # execution role) for a workflow to execute on partial upload. A partial
    # upload occurs when the server session disconnects while the file is
    # still being uploaded.
    #
    # To remove an associated workflow from a server, you can provide an
    # empty `OnUpload` object, as in the following example.
    #
    # `aws transfer update-server --server-id s-01234567890abcdef
    # --workflow-details '{"OnUpload":[]}'`
    member workflow_details : AWS::Transfer::WorkflowDetails, "WorkflowDetails"

    # Specifies the log groups to which your server logs are sent.
    #
    # To specify a log group, you must provide the ARN for an existing log
    # group. In this case, the format of the log group is as follows:
    #
    # `arn:partition:logs:region-name:amazon-account-id:log-group:log-group-name:*`
    #
    # For example,
    # `arn:aws:logs:us-east-1:111122223333:log-group:mytestgroup:*`
    #
    # If you have previously specified a log group for a server, you can
    # clear it, and in effect turn off structured logging, by providing an
    # empty value for this parameter in an `update-server` call. For
    # example:
    #
    # `update-server --server-id s-1234567890abcdef0
    # --structured-log-destinations`
    member structured_log_destinations : ::Array(::String), "StructuredLogDestinations"

    # Specifies whether or not performance for your Amazon S3 directories is
    # optimized.
    #
    # - If using the console, this is enabled by default.
    # - If using the API or CLI, this is disabled by default.
    #
    # By default, home directory mappings have a `TYPE` of `DIRECTORY`. If
    # you enable this option, you would then need to explicitly set the
    # `HomeDirectoryMapEntry` `Type` to `FILE` if you want a mapping to have
    # a file target.
    member s3_storage_options : AWS::Transfer::S3StorageOptions, "S3StorageOptions"

    # Specifies whether to use IPv4 only, or to use dual-stack (IPv4 and
    # IPv6) for your Transfer Family endpoint. The default value is `IPV4`.
    #
    # **Important:**
    #
    # The `IpAddressType` parameter has the following limitations:
    #
    # - It cannot be changed while the server is online. You must stop the
    #   server before modifying this parameter.
    # - It cannot be updated to `DUALSTACK` if the server has
    #   `AddressAllocationIds` specified.
    #
    # **Note:**
    #
    # When using `DUALSTACK` as the `IpAddressType`, you cannot set the
    # `AddressAllocationIds` parameter for the
    # [EndpointDetails](https://docs.aws.amazon.com/transfer/latest/APIReference/API_EndpointDetails.html)
    # for the server.
    member ip_address_type : (AWS::Transfer::IpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::IpAddressType

    # The mode of authentication for a server. The default value is
    # `SERVICE_MANAGED`, which allows you to store and access user
    # credentials within the Transfer Family service.
    #
    # Use `AWS_DIRECTORY_SERVICE` to provide access to Active Directory
    # groups in Directory Service for Microsoft Active Directory or
    # Microsoft Active Directory in your on-premises environment or in
    # Amazon Web Services using AD Connector. This option also requires you
    # to provide a Directory ID by using the `IdentityProviderDetails`
    # parameter.
    #
    # Use the `API_GATEWAY` value to integrate with an identity provider of
    # your choosing. The `API_GATEWAY` setting requires you to provide an
    # Amazon API Gateway endpoint URL to call for authentication by using
    # the `IdentityProviderDetails` parameter.
    #
    # Use the `AWS_LAMBDA` value to directly use an Lambda function as your
    # identity provider. If you choose this value, you must specify the ARN
    # for the Lambda function in the `Function` parameter for the
    # `IdentityProviderDetails` data type.
    member identity_provider_type : (AWS::Transfer::IdentityProviderType | ::String), "IdentityProviderType", converter: AWS::Transfer::Converters::IdentityProviderType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate="
      @certificate.inspect(io)
      io << ", protocol_details="
      @protocol_details.inspect(io)
      io << ", endpoint_details="
      @endpoint_details.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", host_key="
      io << "[REDACTED]"
      io << ", identity_provider_details="
      @identity_provider_details.inspect(io)
      io << ", logging_role="
      @logging_role.inspect(io)
      io << ", post_authentication_login_banner="
      @post_authentication_login_banner.inspect(io)
      io << ", pre_authentication_login_banner="
      @pre_authentication_login_banner.inspect(io)
      io << ", protocols="
      @protocols.inspect(io)
      io << ", security_policy_name="
      @security_policy_name.inspect(io)
      io << ", server_id="
      @server_id.inspect(io)
      io << ", workflow_details="
      @workflow_details.inspect(io)
      io << ", structured_log_destinations="
      @structured_log_destinations.inspect(io)
      io << ", s3_storage_options="
      @s3_storage_options.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ">"
    end
  end

  class UpdateServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a server that the Transfer
    # Family user is assigned to.
    member server_id : ::String, "ServerId", required: true

    define_shape_methods
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing directory (folder) for a user when they log in to the
    # server using the client.
    #
    # A `HomeDirectory` example is `/bucket_name/home/mydirectory`.
    #
    # **Note:**
    #
    # You can use the `HomeDirectory` parameter for `HomeDirectoryType` when
    # it is set to either `PATH` or `LOGICAL`.
    member home_directory : ::String, "HomeDirectory"

    # The type of landing directory (folder) that you want your users' home
    # directory to be when they log in to the server. If you set it to
    # `PATH`, the user will see the absolute Amazon S3 bucket or Amazon EFS
    # path as is in their file transfer protocol clients. If you set it to
    # `LOGICAL`, you need to provide mappings in the `HomeDirectoryMappings`
    # for how you want to make Amazon S3 or Amazon EFS paths visible to your
    # users.
    #
    # **Note:**
    #
    # If `HomeDirectoryType` is `LOGICAL`, you must provide mappings, using
    # the `HomeDirectoryMappings` parameter. If, on the other hand,
    # `HomeDirectoryType` is `PATH`, you provide an absolute path using the
    # `HomeDirectory` parameter. You cannot have both `HomeDirectory` and
    # `HomeDirectoryMappings` in your template.
    member home_directory_type : (AWS::Transfer::HomeDirectoryType | ::String), "HomeDirectoryType", converter: AWS::Transfer::Converters::HomeDirectoryType

    # Logical directory mappings that specify what Amazon S3 or Amazon EFS
    # paths and keys should be visible to your user and how you want to make
    # them visible. You must specify the `Entry` and `Target` pair, where
    # `Entry` shows how the path is made visible and `Target` is the actual
    # Amazon S3 or Amazon EFS path. If you only specify a target, it is
    # displayed as is. You also must ensure that your Identity and Access
    # Management (IAM) role provides access to paths in `Target`. This value
    # can be set only when `HomeDirectoryType` is set to *LOGICAL*.
    #
    # The following is an `Entry` and `Target` pair example.
    #
    # `[ { "Entry": "/directory1", "Target": "/bucket_name/home/mydirectory"
    # } ]`
    #
    # In most cases, you can use this value instead of the session policy to
    # lock down your user to the designated home directory ("`chroot`"). To
    # do this, you can set `Entry` to '/' and set `Target` to the
    # HomeDirectory parameter value.
    #
    # The following is an `Entry` and `Target` pair example for `chroot`.
    #
    # `[ { "Entry": "/", "Target": "/bucket_name/home/mydirectory" } ]`
    member home_directory_mappings : ::Array(AWS::Transfer::HomeDirectoryMapEntry), "HomeDirectoryMappings"

    # A session policy for your user so that you can use the same Identity
    # and Access Management (IAM) role across multiple users. This policy
    # scopes down a user's access to portions of their Amazon S3 bucket.
    # Variables that you can use inside this policy include
    # `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and
    # `${Transfer:HomeBucket}`.
    #
    # **Note:**
    #
    # This policy applies only when the domain of `ServerId` is Amazon S3.
    # Amazon EFS does not use session policies.
    #
    # For session policies, Transfer Family stores the policy as a JSON
    # blob, instead of the Amazon Resource Name (ARN) of the policy. You
    # save the policy as a JSON blob and pass it in the `Policy` argument.
    #
    # For an example of a session policy, see [Creating a session
    # policy](https://docs.aws.amazon.com/transfer/latest/userguide/session-policy).
    #
    # For more information, see
    # [AssumeRole](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
    # in the *Amazon Web Services Security Token Service API Reference*.
    member policy : ::String, "Policy"

    # Specifies the full POSIX identity, including user ID (`Uid`), group ID
    # (`Gid`), and any secondary groups IDs (`SecondaryGids`), that controls
    # your users' access to your Amazon Elastic File Systems (Amazon EFS).
    # The POSIX permissions that are set on files and directories in your
    # file system determines the level of access your users get when
    # transferring files into and out of your Amazon EFS file systems.
    member posix_profile : AWS::Transfer::PosixProfile, "PosixProfile"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role that controls your users' access to your Amazon S3 bucket
    # or Amazon EFS file system. The policies attached to this role
    # determine the level of access that you want to provide your users when
    # transferring files into and out of your Amazon S3 bucket or Amazon EFS
    # file system. The IAM role should also contain a trust relationship
    # that allows the server to access your resources when servicing your
    # users' transfer requests.
    member role : ::String, "Role"

    # **Required.**
    # A system-assigned unique identifier for a Transfer Family server
    # instance that the user is assigned to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # A unique string that identifies a user and is associated with a server
    # as specified by the `ServerId`. This user name must be a minimum of 3
    # and a maximum of 100 characters long. The following are valid
    # characters: a-z, A-Z, 0-9, underscore '_', hyphen '-', period '.', and
    # at sign '@'. The user name can't start with a hyphen, period, or at
    # sign.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  # `UpdateUserResponse` returns the user name and identifier for the
  # request to update a user's properties.
  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-assigned unique identifier for a Transfer Family server
    # instance that the account is assigned to.
    member server_id : ::String, "ServerId", required: true

    # **Required.**
    # The unique identifier for a user that is assigned to a server instance
    # that was specified in the request.
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class UpdateWebAppCustomizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the identifier of the web app that you are updating.
    member web_app_id : ::String, "WebAppId", required: true

    # Provide an updated title.
    member title : ::String, "Title"

    # Specify logo file data string (in base64 encoding).
    member logo_file : ::Bytes, "LogoFile", converter: AWS::JSON::Base64Converter

    # Specify an icon file data string (in base64 encoding).
    member favicon_file : ::Bytes, "FaviconFile", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " web_app_id="
      @web_app_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", logo_file="
      io << "[REDACTED]"
      io << ", favicon_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWebAppCustomizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique identifier for the web app being updated.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  # Contains the endpoint configuration details for updating a web app,
  # including VPC settings for endpoints hosted within a VPC.
  module UpdateWebAppEndpointDetails
    module Readers
      define_variant_readers(
        {as_vpc, Variants::Vpc, AWS::Transfer::UpdateWebAppVpcConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The VPC configuration details for updating a web app endpoint hosted
      # within a VPC. This includes the subnet IDs for endpoint deployment.
      class Vpc
        getter value : AWS::Transfer::UpdateWebAppVpcConfig

        def initialize(@value : AWS::Transfer::UpdateWebAppVpcConfig)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::Transfer::UpdateWebAppVpcConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::UpdateWebAppVpcConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vpc | Unknown

    define_variant_factories(
      {vpc, Vpc, AWS::Transfer::UpdateWebAppVpcConfig},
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
                 when "Vpc" then Variants::Vpc.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateWebAppEndpointDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateWebAppEndpointDetails",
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
              in Variants::Vpc then "Vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::UpdateWebAppEndpointDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::UpdateWebAppEndpointDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::UpdateWebAppEndpointDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::UpdateWebAppEndpointDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::UpdateWebAppEndpointDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that describes the values to use for the IAM Identity Center
  # settings when you update a web app.
  class UpdateWebAppIdentityCenterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM role used to access IAM Identity Center.
    member role : ::String, "Role"

    define_shape_methods
  end

  # A union that contains the `UpdateWebAppIdentityCenterConfig` object.
  module UpdateWebAppIdentityProviderDetails
    module Readers
      define_variant_readers(
        {as_identity_center_config, Variants::IdentityCenterConfig, AWS::Transfer::UpdateWebAppIdentityCenterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes the values to use for the IAM Identity
      # Center settings when you update a web app.
      class IdentityCenterConfig
        getter value : AWS::Transfer::UpdateWebAppIdentityCenterConfig

        def initialize(@value : AWS::Transfer::UpdateWebAppIdentityCenterConfig)
        end

        include Readers
        override_variant_reader(as_identity_center_config, AWS::Transfer::UpdateWebAppIdentityCenterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::UpdateWebAppIdentityCenterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityCenterConfig | Unknown

    define_variant_factories(
      {identity_center_config, IdentityCenterConfig, AWS::Transfer::UpdateWebAppIdentityCenterConfig},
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
                 when "IdentityCenterConfig" then Variants::IdentityCenterConfig.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateWebAppIdentityProviderDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateWebAppIdentityProviderDetails",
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
              in Variants::IdentityCenterConfig then "IdentityCenterConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::UpdateWebAppIdentityProviderDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::UpdateWebAppIdentityProviderDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::UpdateWebAppIdentityProviderDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::UpdateWebAppIdentityProviderDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::UpdateWebAppIdentityProviderDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateWebAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the identifier of the web app that you are updating.
    member web_app_id : ::String, "WebAppId", required: true

    # Provide updated identity provider values in a
    # `WebAppIdentityProviderDetails` object.
    member identity_provider_details : AWS::Transfer::UpdateWebAppIdentityProviderDetails::Type, "IdentityProviderDetails", converter: AWS::Transfer::UpdateWebAppIdentityProviderDetails

    # The `AccessEndpoint` is the URL that you provide to your users for
    # them to interact with the Transfer Family web app. You can specify a
    # custom URL or use the default value.
    member access_endpoint : ::String, "AccessEndpoint"

    # A union that contains the value for number of concurrent connections
    # or the user sessions on your web app.
    member web_app_units : AWS::Transfer::WebAppUnits::Type, "WebAppUnits", converter: AWS::Transfer::WebAppUnits

    # The updated endpoint configuration for the web app. You can modify the
    # endpoint type and VPC configuration settings.
    member endpoint_details : AWS::Transfer::UpdateWebAppEndpointDetails::Type, "EndpointDetails", converter: AWS::Transfer::UpdateWebAppEndpointDetails

    define_shape_methods
  end

  class UpdateWebAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique identifier for the web app being updated.
    member web_app_id : ::String, "WebAppId", required: true

    define_shape_methods
  end

  # Contains the VPC configuration settings for updating a web app endpoint,
  # including the subnet IDs where the endpoint should be deployed.
  class UpdateWebAppVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of subnet IDs within the VPC where the web app endpoint
    # should be deployed during the update operation.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IP address type for the web app's VPC endpoint. This determines
    # whether the endpoint is accessible over IPv4 only, or over both IPv4
    # and IPv6.
    member ip_address_type : (AWS::Transfer::WebAppVpcEndpointIpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::WebAppVpcEndpointIpAddressType

    define_shape_methods
  end

  # Specifies the user name, server ID, and session ID for a workflow.
  class UserDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies a Transfer Family user associated with
    # a server.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The system-assigned unique identifier for a Transfer server instance.
    member server_id : ::String, "ServerId", required: true

    # The system-assigned unique identifier for a session that corresponds
    # to the workflow.
    member session_id : ::String, "SessionId"

    define_shape_methods
  end

  # Contains the endpoint configuration for a web app, including VPC settings
  # when the endpoint is hosted within a VPC.
  module WebAppEndpointDetails
    module Readers
      define_variant_readers(
        {as_vpc, Variants::Vpc, AWS::Transfer::WebAppVpcConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The VPC configuration for hosting the web app endpoint within a VPC.
      class Vpc
        getter value : AWS::Transfer::WebAppVpcConfig

        def initialize(@value : AWS::Transfer::WebAppVpcConfig)
        end

        include Readers
        override_variant_reader(as_vpc, AWS::Transfer::WebAppVpcConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::WebAppVpcConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vpc | Unknown

    define_variant_factories(
      {vpc, Vpc, AWS::Transfer::WebAppVpcConfig},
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
                 when "Vpc" then Variants::Vpc.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WebAppEndpointDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WebAppEndpointDetails",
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
              in Variants::Vpc then "Vpc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::WebAppEndpointDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::WebAppEndpointDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::WebAppEndpointDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::WebAppEndpointDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::WebAppEndpointDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::WebAppEndpointPolicy, WebAppEndpointPolicy,
    {Fips, "FIPS", ""},
    {Standard, "STANDARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transfer::WebAppEndpointType, WebAppEndpointType,
    {Public, "PUBLIC", ""},
    {Vpc, "VPC", ""},
  )

  # A union that contains the `IdentityCenterConfig` object.
  module WebAppIdentityProviderDetails
    module Readers
      define_variant_readers(
        {as_identity_center_config, Variants::IdentityCenterConfig, AWS::Transfer::IdentityCenterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes the values to use for the IAM Identity
      # Center settings when you create a web app.
      class IdentityCenterConfig
        getter value : AWS::Transfer::IdentityCenterConfig

        def initialize(@value : AWS::Transfer::IdentityCenterConfig)
        end

        include Readers
        override_variant_reader(as_identity_center_config, AWS::Transfer::IdentityCenterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Transfer::IdentityCenterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityCenterConfig | Unknown

    define_variant_factories(
      {identity_center_config, IdentityCenterConfig, AWS::Transfer::IdentityCenterConfig},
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
                 when "IdentityCenterConfig" then Variants::IdentityCenterConfig.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WebAppIdentityProviderDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WebAppIdentityProviderDetails",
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
              in Variants::IdentityCenterConfig then "IdentityCenterConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::WebAppIdentityProviderDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::WebAppIdentityProviderDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::WebAppIdentityProviderDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::WebAppIdentityProviderDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::WebAppIdentityProviderDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains an integer value that represents the value for number of
  # concurrent connections or the user sessions on your web app.
  module WebAppUnits
    module Readers
      define_variant_readers(
        {as_provisioned, Variants::Provisioned, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An integer that represents the number of units for your desired number
      # of concurrent connections, or the number of user sessions on your web
      # app at the same time.
      #
      # Each increment allows an additional 250 concurrent sessions: a value
      # of `1` sets the number of concurrent sessions to 250; `2` sets a value
      # of 500, and so on.
      class Provisioned
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_provisioned, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Provisioned | Unknown

    define_variant_factories(
      {provisioned, Provisioned, ::Int32},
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
                 when "Provisioned" then Variants::Provisioned.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WebAppUnits",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WebAppUnits",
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
              in Variants::Provisioned then "Provisioned"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Transfer::WebAppUnits::Unknown"))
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
        pull.read_array { arr << ::AWS::Transfer::WebAppUnits.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Transfer::WebAppUnits.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Transfer::WebAppUnits.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Transfer::WebAppUnits.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the VPC configuration settings for hosting a web app endpoint,
  # including the VPC ID, subnet IDs, and security group IDs for access
  # control.
  class WebAppVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of subnet IDs within the VPC where the web app endpoint will
    # be deployed. These subnets must be in the same VPC specified in the
    # VpcId parameter.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The identifier of the VPC where the web app endpoint will be hosted.
    member vpc_id : ::String, "VpcId"

    # The list of security group IDs that control access to the web app
    # endpoint. These security groups determine which sources can access the
    # endpoint based on IP addresses and port configurations.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The IP address type for the web app's VPC endpoint. This determines
    # whether the endpoint is accessible over IPv4 only, or over both IPv4
    # and IPv6.
    member ip_address_type : (AWS::Transfer::WebAppVpcEndpointIpAddressType | ::String), "IpAddressType", converter: AWS::Transfer::Converters::WebAppVpcEndpointIpAddressType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::WebAppVpcEndpointIpAddressType, WebAppVpcEndpointIpAddressType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  # Specifies the workflow ID for the workflow to assign and the execution
  # role that's used for executing the workflow.
  #
  # In addition to a workflow to execute when a file is uploaded completely,
  # `WorkflowDetails` can also contain a workflow ID (and execution role)
  # for a workflow to execute on partial upload. A partial upload occurs
  # when the server session disconnects while the file is still being
  # uploaded.
  class WorkflowDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # Includes the necessary permissions for S3, EFS, and Lambda operations
    # that Transfer can assume, so that all workflow steps can operate on
    # the required resources
    member execution_role : ::String, "ExecutionRole", required: true

    define_shape_methods
  end

  # Container for the `WorkflowDetail` data type. It is used by actions that
  # trigger a workflow to begin execution.
  class WorkflowDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A trigger that starts a workflow: the workflow begins to execute after
    # a file is uploaded.
    #
    # To remove an associated workflow from a server, you can provide an
    # empty `OnUpload` object, as in the following example.
    #
    # `aws transfer update-server --server-id s-01234567890abcdef
    # --workflow-details '{"OnUpload":[]}'`
    #
    # **Note:**
    #
    # `OnUpload` can contain a maximum of one `WorkflowDetail` object.
    member on_upload : ::Array(AWS::Transfer::WorkflowDetail), "OnUpload"

    # A trigger that starts a workflow if a file is only partially uploaded.
    # You can attach a workflow to a server that executes whenever there is
    # a partial upload.
    #
    # A *partial upload* occurs when a file is open when the session
    # disconnects.
    #
    # **Note:**
    #
    # `OnPartialUpload` can contain a maximum of one `WorkflowDetail`
    # object.
    member on_partial_upload : ::Array(AWS::Transfer::WorkflowDetail), "OnPartialUpload"

    define_shape_methods
  end

  # The basic building block of a workflow.
  class WorkflowStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Currently, the following step types are supported.
    #
    # - **`COPY`** - Copy the file to another location.
    # - **`CUSTOM`** - Perform a custom step with an Lambda function target.
    # - **`DECRYPT`** - Decrypt a file that was encrypted before it was
    #   uploaded.
    # - **`DELETE`** - Delete the file.
    # - **`TAG`** - Add a tag to the file.
    member type_ : (AWS::Transfer::WorkflowStepType | ::String), "Type", converter: AWS::Transfer::Converters::WorkflowStepType

    # Details for a step that performs a file copy.
    #
    # Consists of the following values:
    #
    # - A description
    # - An Amazon S3 location for the destination of the file copy.
    # - A flag that indicates whether to overwrite an existing file of the
    #   same name. The default is `FALSE`.
    member copy_step_details : AWS::Transfer::CopyStepDetails, "CopyStepDetails"

    # Details for a step that invokes an Lambda function.
    #
    # Consists of the Lambda function's name, target, and timeout (in
    # seconds).
    member custom_step_details : AWS::Transfer::CustomStepDetails, "CustomStepDetails"

    # Details for a step that deletes the file.
    member delete_step_details : AWS::Transfer::DeleteStepDetails, "DeleteStepDetails"

    # Details for a step that creates one or more tags.
    #
    # You specify one or more tags. Each tag contains a key-value pair.
    member tag_step_details : AWS::Transfer::TagStepDetails, "TagStepDetails"

    # Details for a step that decrypts an encrypted file.
    #
    # Consists of the following values:
    #
    # - A descriptive name
    # - An Amazon S3 or Amazon Elastic File System (Amazon EFS) location for
    #   the source file to decrypt.
    # - An S3 or Amazon EFS location for the destination of the file
    #   decryption.
    # - A flag that indicates whether to overwrite an existing file of the
    #   same name. The default is `FALSE`.
    # - The type of encryption that's used. Currently, only PGP encryption
    #   is supported.
    member decrypt_step_details : AWS::Transfer::DecryptStepDetails, "DecryptStepDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transfer::WorkflowStepType, WorkflowStepType,
    {Copy, "COPY", ""},
    {Custom, "CUSTOM", ""},
    {Tag, "TAG", ""},
    {Delete, "DELETE", ""},
    {Decrypt, "DECRYPT", ""},
  )
end
