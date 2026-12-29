require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DirectoryService
  struct ADAssessmentLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # A directory assessment is automatically created when you create a hybrid
  # directory. There are two types of assessments: `CUSTOMER` and `SYSTEM`.
  # Your Amazon Web Services account has a limit of 100 `CUSTOMER` directory
  # assessments.
  #
  # If you attempt to create a hybrid directory; and you already have 100
  # `CUSTOMER` directory assessments;, you will encounter an error. Delete
  # assessments to free up capacity before trying again.
  #
  # You can request an increase to your `CUSTOMER` directory assessment
  # quota by contacting customer support or delete existing CUSTOMER
  # directory assessments; to free up capacity.
  class ADAssessmentLimitExceededException < ServiceError
    cbor_error ADAssessmentLimitExceededExceptionPayload, message: message
  end

  class AcceptSharedDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the shared directory in the directory consumer account.
    # This identifier is different for each directory owner account.
    member shared_directory_id : ::String, "SharedDirectoryId", required: true

    define_shape_methods
  end

  class AcceptSharedDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The shared directory in the directory consumer account.
    member shared_directory : AWS::DirectoryService::SharedDirectory, "SharedDirectory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " shared_directory="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  class AddIpRoutesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) of the directory to which to add the address block.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # IP address blocks, using CIDR format, of the traffic to route. This is
    # often the IP address block of the DNS server used for your
    # self-managed domain.
    member ip_routes : ::Array(AWS::DirectoryService::IpRoute), "IpRoutes", required: true

    # If set to true, updates the inbound and outbound rules of the security
    # group that has the description: "Amazon Web Services created security
    # group for *directory ID* directory controllers." Following are the new
    # rules:
    #
    # Inbound:
    #
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 88, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 123, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 138, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 389, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 464, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom UDP Rule, Protocol: UDP, Range: 445, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 88, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 135, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 445, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 464, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 636, Source: Managed
    #   Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 1024-65535, Source:
    #   Managed Microsoft AD VPC IPv4 CIDR
    # - Type: Custom TCP Rule, Protocol: TCP, Range: 3268-33269, Source:
    #   Managed Microsoft AD VPC IPv4 CIDR
    # - Type: DNS (UDP), Protocol: UDP, Range: 53, Source: Managed Microsoft
    #   AD VPC IPv4 CIDR
    # - Type: DNS (TCP), Protocol: TCP, Range: 53, Source: Managed Microsoft
    #   AD VPC IPv4 CIDR
    # - Type: LDAP, Protocol: TCP, Range: 389, Source: Managed Microsoft AD
    #   VPC IPv4 CIDR
    # - Type: All ICMP, Protocol: All, Range: N/A, Source: Managed Microsoft
    #   AD VPC IPv4 CIDR
    #
    # Outbound:
    #
    # - Type: All traffic, Protocol: All, Range: All, Destination: 0.0.0.0/0
    #
    # These security rules impact an internal network interface that is not
    # exposed publicly.
    member update_security_group_for_directory_controllers : ::Bool, "UpdateSecurityGroupForDirectoryControllers"

    define_shape_methods
  end

  class AddIpRoutesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AddRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory to which you want to add Region
    # replication.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The name of the Region where you want to add domain controllers for
    # replication. For example, `us-east-1`.
    member region_name : ::String, "RegionName", required: true

    # **Required.**
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettings, "VPCSettings", required: true

    define_shape_methods
  end

  class AddRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AddTagsToResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) for the directory to which to add the tag.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The tags to be assigned to the directory.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags", required: true

    define_shape_methods
  end

  class AddTagsToResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains detailed information about a directory assessment, including
  # configuration parameters, status, and validation results.
  class Assessment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the directory assessment.
    member assessment_id : ::String, "AssessmentId"

    # The identifier of the directory associated with this assessment.
    member directory_id : ::String, "DirectoryId"

    # The fully qualified domain name (FQDN) of the Active Directory domain
    # being assessed.
    member dns_name : ::String, "DnsName"

    # The date and time when the assessment was initiated.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the assessment status was last updated.
    member last_update_date_time : ::Time, "LastUpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the assessment. Valid values include `SUCCESS`,
    # `FAILED`, `PENDING`, and `IN_PROGRESS`.
    member status : ::String, "Status"

    # A detailed status code providing additional information about the
    # assessment state.
    member status_code : ::String, "StatusCode"

    # A human-readable description of the current assessment status,
    # including any error details or progress information.
    member status_reason : ::String, "StatusReason"

    # The IP addresses of the DNS servers or domain controllers in your
    # self-managed AD environment.
    member customer_dns_ips : ::Array(::String), "CustomerDnsIps"

    # Contains Amazon VPC information for the `StartADAssessment` operation.
    member vpc_id : ::String, "VpcId"

    # A list of subnet identifiers in the Amazon VPC in which the hybrid
    # directory is created.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The security groups identifiers attached to the network interfaces.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The identifiers of the self-managed AD instances used to perform the
    # assessment.
    member self_managed_instance_ids : ::Array(::String), "SelfManagedInstanceIds"

    # The type of assessment report generated. Valid values are `CUSTOMER`
    # and `SYSTEM`.
    member report_type : ::String, "ReportType"

    # The version of the assessment framework used to evaluate your
    # self-managed AD environment.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Contains configuration parameters required to perform a directory
  # assessment.
  class AssessmentConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of IP addresses for the DNS servers or domain controllers in
    # your self-managed AD that are tested during the assessment.
    member customer_dns_ips : ::Array(::String), "CustomerDnsIps", required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the self-managed AD domain
    # to assess.
    member dns_name : ::String, "DnsName", required: true

    # **Required.**
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettings, "VpcSettings", required: true

    # **Required.**
    # The identifiers of the self-managed instances with SSM that are used
    # to perform connectivity and validation tests.
    member instance_ids : ::Array(::String), "InstanceIds", required: true

    # By default, the service attaches a security group to allow network
    # access to the self-managed nodes in your Amazon VPC. You can
    # optionally supply your own security group that allows network traffic
    # to and from your self-managed domain controllers outside of your
    # Amazon VPC.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  # Contains the results of validation tests performed against a specific
  # domain controller during a directory assessment.
  class AssessmentReport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IP address of the domain controller that was tested during the
    # assessment.
    member domain_controller_ip : ::String, "DomainControllerIp"

    # A list of validation results for different test categories performed
    # against this domain controller.
    member validations : ::Array(AWS::DirectoryService::AssessmentValidation), "Validations"

    define_shape_methods
  end

  # Contains summary information about a directory assessment, providing a
  # high-level overview without detailed validation results.
  class AssessmentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the directory assessment.
    member assessment_id : ::String, "AssessmentId"

    # The identifier of the directory associated with this assessment.
    member directory_id : ::String, "DirectoryId"

    # The fully qualified domain name (FQDN) of the Active Directory domain
    # being assessed.
    member dns_name : ::String, "DnsName"

    # The date and time when the assessment was initiated.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the assessment status was last updated.
    member last_update_date_time : ::Time, "LastUpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the assessment. Valid values include `SUCCESS`,
    # `FAILED`, `PENDING`, and `IN_PROGRESS`.
    member status : ::String, "Status"

    # The IP addresses of the DNS servers or domain controllers in your
    # self-managed AD environment.
    member customer_dns_ips : ::Array(::String), "CustomerDnsIps"

    # The type of assessment report generated. Valid values include
    # `CUSTOMER` and `SYSTEM`.
    member report_type : ::String, "ReportType"

    define_shape_methods
  end

  # Contains information about a specific validation test performed during a
  # directory assessment.
  class AssessmentValidation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The category of the validation test.
    member category : ::String, "Category"

    # The name of the specific validation test performed within the
    # category.
    member name : ::String, "Name"

    # The result status of the validation test. Valid values include
    # `SUCCESS`, `FAILED`, `PENDING`, and `IN_PROGRESS`.
    member status : ::String, "Status"

    # A detailed status code providing additional information about the
    # validation result.
    member status_code : ::String, "StatusCode"

    # A human-readable description of the validation result, including any
    # error details or recommendations.
    member status_reason : ::String, "StatusReason"

    # The date and time when the validation test was started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the validation test was completed or last
    # updated.
    member last_update_date_time : ::Time, "LastUpdateDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a named directory attribute.
  class Attribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the attribute.
    member name : ::String, "Name"

    # The value of the attribute.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct AuthenticationFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The textual message for the exception.
    member message : ::String, "Message"

    # The identifier of the request that caused the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # An authentication error occurred.
  class AuthenticationFailedException < ServiceError
    cbor_error AuthenticationFailedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::CaEnrollmentPolicyStatus, CaEnrollmentPolicyStatus,
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
    {Disabling, "Disabling", ""},
    {Disabled, "Disabled", ""},
    {Impaired, "Impaired", ""},
  )

  class CancelSchemaExtensionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory whose schema extension will be
    # canceled.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The identifier of the schema extension that will be canceled.
    member schema_extension_id : ::String, "SchemaExtensionId", required: true

    define_shape_methods
  end

  class CancelSchemaExtensionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Information about the certificate.
  class Certificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the certificate.
    member certificate_id : ::String, "CertificateId"

    # The state of the certificate.
    member state : (AWS::DirectoryService::CertificateState | ::String), "State", converter: AWS::DirectoryService::Converters::CertificateState

    # Describes a state change for the certificate.
    member state_reason : ::String, "StateReason"

    # The common name for the certificate.
    member common_name : ::String, "CommonName"

    # The date and time that the certificate was registered.
    member registered_date_time : ::Time, "RegisteredDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the certificate will expire.
    member expiry_date_time : ::Time, "ExpiryDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The function that the registered certificate performs. Valid values
    # include `ClientLDAPS` or `ClientCertAuth`. The default value is
    # `ClientLDAPS`.
    member type_ : (AWS::DirectoryService::CertificateType | ::String), "Type", converter: AWS::DirectoryService::Converters::CertificateType

    # A `ClientCertAuthSettings` object that contains client certificate
    # authentication settings.
    member client_cert_auth_settings : AWS::DirectoryService::ClientCertAuthSettings, "ClientCertAuthSettings"

    define_shape_methods
  end

  struct CertificateAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The certificate has already been registered into the system.
  class CertificateAlreadyExistsException < ServiceError
    cbor_error CertificateAlreadyExistsExceptionPayload, message: message
  end

  struct CertificateDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The certificate is not present in the system for describe or deregister
  # activities.
  class CertificateDoesNotExistException < ServiceError
    cbor_error CertificateDoesNotExistExceptionPayload, message: message
  end

  struct CertificateInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The certificate is being used for the LDAP security connection and
  # cannot be removed without disabling LDAP security.
  class CertificateInUseException < ServiceError
    cbor_error CertificateInUseExceptionPayload, message: message
  end

  # Contains general information about a certificate.
  class CertificateInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the certificate.
    member certificate_id : ::String, "CertificateId"

    # The common name for the certificate.
    member common_name : ::String, "CommonName"

    # The state of the certificate.
    member state : (AWS::DirectoryService::CertificateState | ::String), "State", converter: AWS::DirectoryService::Converters::CertificateState

    # The date and time when the certificate will expire.
    member expiry_date_time : ::Time, "ExpiryDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The function that the registered certificate performs. Valid values
    # include `ClientLDAPS` or `ClientCertAuth`. The default value is
    # `ClientLDAPS`.
    member type_ : (AWS::DirectoryService::CertificateType | ::String), "Type", converter: AWS::DirectoryService::Converters::CertificateType

    define_shape_methods
  end

  struct CertificateLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The certificate could not be added because the certificate limit has
  # been reached.
  class CertificateLimitExceededException < ServiceError
    cbor_error CertificateLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::CertificateState, CertificateState,
    {Registering, "Registering", ""},
    {Registered, "Registered", ""},
    {RegisterFailed, "RegisterFailed", ""},
    {Deregistering, "Deregistering", ""},
    {Deregistered, "Deregistered", ""},
    {DeregisterFailed, "DeregisterFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::CertificateType, CertificateType,
    {ClientCertAuth, "ClientCertAuth", ""},
    {ClientLdaps, "ClientLDAPS", ""},
  )

  # Contains information about a client authentication method for a
  # directory.
  class ClientAuthenticationSettingInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of client authentication for the specified directory. If no
    # type is specified, a list of all client authentication types that are
    # supported for the directory is retrieved.
    member type_ : (AWS::DirectoryService::ClientAuthenticationType | ::String), "Type", converter: AWS::DirectoryService::Converters::ClientAuthenticationType

    # Whether the client authentication type is enabled or disabled for the
    # specified directory.
    member status : (AWS::DirectoryService::ClientAuthenticationStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::ClientAuthenticationStatus

    # The date and time when the status of the client authentication type
    # was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::ClientAuthenticationStatus, ClientAuthenticationStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::ClientAuthenticationType, ClientAuthenticationType,
    {SmartCard, "SmartCard", ""},
    {SmartCardOrPassword, "SmartCardOrPassword", ""},
  )

  # Contains information about the client certificate authentication
  # settings for the `RegisterCertificate` and `DescribeCertificate`
  # operations.
  class ClientCertAuthSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the URL of the default OCSP server used to check for
    # revocation status. A secondary value to any OCSP address found in the
    # AIA extension of the user certificate.
    member ocsp_url : ::String, "OCSPUrl"

    define_shape_methods
  end

  struct ClientExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # A client exception has occurred.
  class ClientException < ServiceError
    cbor_error ClientExceptionPayload, message: message
  end

  # Contains information about a computer account in a directory.
  class Computer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the computer.
    member computer_id : ::String, "ComputerId"

    # The computer name.
    member computer_name : ::String, "ComputerName"

    # An array of Attribute objects containing the LDAP attributes that
    # belong to the computer account.
    member computer_attributes : ::Array(AWS::DirectoryService::Attribute), "ComputerAttributes"

    define_shape_methods
  end

  # Points to a remote domain with which you are setting up a trust
  # relationship. Conditional forwarders are required in order to set up a
  # trust relationship with another domain.
  class ConditionalForwarder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fully qualified domain name (FQDN) of the remote domains pointed
    # to by the conditional forwarder.
    member remote_domain_name : ::String, "RemoteDomainName"

    # The IP addresses of the remote DNS server associated with
    # RemoteDomainName. This is the IP address of the DNS server that your
    # conditional forwarder points to.
    member dns_ip_addrs : ::Array(::String), "DnsIpAddrs"

    # The IPv6 addresses of the remote DNS server associated with
    # RemoteDomainName. This is the IPv6 address of the DNS server that your
    # conditional forwarder points to.
    member dns_ipv6_addrs : ::Array(::String), "DnsIpv6Addrs"

    # The replication scope of the conditional forwarder. The only allowed
    # value is `Domain`, which will replicate the conditional forwarder to
    # all of the domain controllers for your Amazon Web Services directory.
    member replication_scope : (AWS::DirectoryService::ReplicationScope | ::String), "ReplicationScope", converter: AWS::DirectoryService::Converters::ReplicationScope

    define_shape_methods
  end

  # Contains the inputs for the ConnectDirectory operation.
  class ConnectDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified name of your self-managed directory, such as
    # `corp.example.com`.
    member name : ::String, "Name", required: true

    # The NetBIOS name of your self-managed directory, such as `CORP`.
    member short_name : ::String, "ShortName"

    # **Required.**
    # The password for your self-managed user account.
    member password : ::String, "Password", required: true

    # A description for the directory.
    member description : ::String, "Description"

    # **Required.**
    # The size of the directory.
    member size : (AWS::DirectoryService::DirectorySize | ::String), "Size", converter: AWS::DirectoryService::Converters::DirectorySize, required: true

    # **Required.**
    # A DirectoryConnectSettings object that contains additional information
    # for the operation.
    member connect_settings : AWS::DirectoryService::DirectoryConnectSettings, "ConnectSettings", required: true

    # The tags to be assigned to AD Connector.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags"

    # The network type for your directory. The default value is `IPv4` or
    # `IPv6` based on the provided subnet capabilities.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", short_name="
      @short_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", connect_settings="
      @connect_settings.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # Contains the results of the ConnectDirectory operation.
  class ConnectDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the new directory.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  # Contains the inputs for the CreateAlias operation.
  class CreateAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to create the alias.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The requested alias.
    #
    # The alias must be unique amongst all aliases in Amazon Web Services.
    # This operation throws an `EntityAlreadyExistsException` error if the
    # alias already exists.
    member alias_ : ::String, "Alias", required: true

    define_shape_methods
  end

  # Contains the results of the CreateAlias operation.
  class CreateAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    # The alias for the directory.
    member alias_ : ::String, "Alias"

    define_shape_methods
  end

  # Contains the inputs for the CreateComputer operation.
  class CreateComputerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory in which to create the computer
    # account.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The name of the computer account.
    member computer_name : ::String, "ComputerName", required: true

    # **Required.**
    # A one-time password that is used to join the computer to the
    # directory. You should generate a random, strong password to use for
    # this parameter.
    member password : ::String, "Password", required: true

    # The fully-qualified distinguished name of the organizational unit to
    # place the computer account in.
    member organizational_unit_distinguished_name : ::String, "OrganizationalUnitDistinguishedName"

    # An array of Attribute objects that contain any LDAP attributes to
    # apply to the computer account.
    member computer_attributes : ::Array(AWS::DirectoryService::Attribute), "ComputerAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", computer_name="
      @computer_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", organizational_unit_distinguished_name="
      @organizational_unit_distinguished_name.inspect(io)
      io << ", computer_attributes="
      @computer_attributes.inspect(io)
      io << ">"
    end
  end

  # Contains the results for the CreateComputer operation.
  class CreateComputerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A Computer object that represents the computer account.
    member computer : AWS::DirectoryService::Computer, "Computer"

    define_shape_methods
  end

  # Initiates the creation of a conditional forwarder for your Directory
  # Service for Microsoft Active Directory. Conditional forwarders are
  # required in order to set up a trust relationship with another domain.
  class CreateConditionalForwarderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory ID of the Amazon Web Services directory for which you
    # are creating the conditional forwarder.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the remote domain with which
    # you will set up a trust relationship.
    member remote_domain_name : ::String, "RemoteDomainName", required: true

    # The IP addresses of the remote DNS server associated with
    # RemoteDomainName.
    member dns_ip_addrs : ::Array(::String), "DnsIpAddrs"

    # The IPv6 addresses of the remote DNS server associated with
    # RemoteDomainName.
    member dns_ipv6_addrs : ::Array(::String), "DnsIpv6Addrs"

    define_shape_methods
  end

  # The result of a CreateConditinalForwarder request.
  class CreateConditionalForwarderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the CreateDirectory operation.
  class CreateDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified name for the directory, such as
    # `corp.example.com`.
    member name : ::String, "Name", required: true

    # The NetBIOS name of the directory, such as `CORP`.
    member short_name : ::String, "ShortName"

    # **Required.**
    # The password for the directory administrator. The directory creation
    # process creates a directory administrator account with the user name
    # `Administrator` and this password.
    #
    # If you need to change the password for the administrator account, you
    # can use the ResetUserPassword API call.
    #
    # The regex pattern for this string is made up of the following
    # conditions:
    #
    # - Length (?=^.{8,64}$) – Must be between 8 and 64 characters
    #
    # AND any 3 of the following password complexity rules required by
    # Active Directory:
    #
    # - Numbers and upper case and lowercase (?=.*\d)(?=.*[A-Z])(?=.*[a-z])
    # - Numbers and special characters and lower case
    #   (?=.*\d)(?=.*[^A-Za-z0-9\s])(?=.*[a-z])
    # - Special characters and upper case and lower case
    #   (?=.*[^A-Za-z0-9\s])(?=.*[A-Z])(?=.*[a-z])
    # - Numbers and upper case and special characters
    #   (?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9\s])
    #
    # For additional information about how Active Directory passwords are
    # enforced, see [Password must meet complexity
    # requirements](https://docs.microsoft.com/en-us/windows/security/threat-protection/security-policy-settings/password-must-meet-complexity-requirements)
    # on the Microsoft website.
    member password : ::String, "Password", required: true

    # A description for the directory.
    member description : ::String, "Description"

    # **Required.**
    # The size of the directory.
    member size : (AWS::DirectoryService::DirectorySize | ::String), "Size", converter: AWS::DirectoryService::Converters::DirectorySize, required: true

    # A DirectoryVpcSettings object that contains additional information for
    # the operation.
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettings, "VpcSettings"

    # The tags to be assigned to the Simple AD directory.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags"

    # The network type for your directory. Simple AD supports IPv4 and
    # Dual-stack only.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", short_name="
      @short_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", vpc_settings="
      @vpc_settings.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # Contains the results of the CreateDirectory operation.
  class CreateDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory that was created.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  class CreateHybridADRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that contains the credentials for the service account
    # used to join hybrid domain controllers to your self-managed AD domain.
    # This secret is used once and not stored.
    #
    # The secret must contain key-value pairs with keys matching
    # `customerAdAdminDomainUsername` and `customerAdAdminDomainPassword`.
    # For example:
    # `{"customerAdAdminDomainUsername":"carlos_salazar","customerAdAdminDomainPassword":"ExamplePassword123!"}`.
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # The unique identifier of the successful directory assessment that
    # validates your self-managed AD environment. You must have a successful
    # directory assessment before you create a hybrid directory.
    member assessment_id : ::String, "AssessmentId", required: true

    # The tags to be assigned to the directory. Each tag consists of a key
    # and value pair. You can specify multiple tags as a list.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags"

    define_shape_methods
  end

  class CreateHybridADResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the newly created hybrid directory.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  class CreateLogSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory to which you want to subscribe and receive
    # real-time logs to your specified CloudWatch log group.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The name of the CloudWatch log group where the real-time domain
    # controller logs are forwarded.
    member log_group_name : ::String, "LogGroupName", required: true

    define_shape_methods
  end

  class CreateLogSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Creates an Managed Microsoft AD directory.
  class CreateMicrosoftADRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The fully qualified domain name for the Managed Microsoft AD
    # directory, such as `corp.example.com`. This name will resolve inside
    # your VPC only. It does not need to be publicly resolvable.
    member name : ::String, "Name", required: true

    # The NetBIOS name for your domain, such as `CORP`. If you don't specify
    # a NetBIOS name, it will default to the first part of your directory
    # DNS. For example, `CORP` for the directory DNS `corp.example.com`.
    member short_name : ::String, "ShortName"

    # **Required.**
    # The password for the default administrative user named `Admin`.
    #
    # If you need to change the password for the administrator account, you
    # can use the ResetUserPassword API call.
    member password : ::String, "Password", required: true

    # A description for the directory. This label will appear on the Amazon
    # Web Services console `Directory Details` page after the directory is
    # created.
    member description : ::String, "Description"

    # **Required.**
    # Contains VPC information for the CreateDirectory or CreateMicrosoftAD
    # operation.
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettings, "VpcSettings", required: true

    # Managed Microsoft AD is available in two editions: `Standard` and
    # `Enterprise`. `Enterprise` is the default.
    member edition : (AWS::DirectoryService::DirectoryEdition | ::String), "Edition", converter: AWS::DirectoryService::Converters::DirectoryEdition

    # The tags to be assigned to the Managed Microsoft AD directory.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags"

    # The network type for your domain. The default value is `IPv4` or
    # `IPv6` based on the provided subnet capabilities.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", short_name="
      @short_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", vpc_settings="
      @vpc_settings.inspect(io)
      io << ", edition="
      @edition.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  # Result of a CreateMicrosoftAD request.
  class CreateMicrosoftADResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory that was created.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  # Contains the inputs for the CreateSnapshot operation.
  class CreateSnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory of which to take a snapshot.
    member directory_id : ::String, "DirectoryId", required: true

    # The descriptive name to apply to the snapshot.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Contains the results of the CreateSnapshot operation.
  class CreateSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the snapshot that was created.
    member snapshot_id : ::String, "SnapshotId"

    define_shape_methods
  end

  # Directory Service for Microsoft Active Directory allows you to configure
  # trust relationships. For example, you can establish a trust between your
  # Managed Microsoft AD directory, and your existing self-managed Microsoft
  # Active Directory. This would allow you to provide users and groups
  # access to resources in either domain, with a single set of credentials.
  #
  # This action initiates the creation of the Amazon Web Services side of a
  # trust relationship between an Managed Microsoft AD directory and an
  # external domain.
  class CreateTrustRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Directory ID of the Managed Microsoft AD directory for which to
    # establish the trust relationship.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The Fully Qualified Domain Name (FQDN) of the external domain for
    # which to create the trust relationship.
    member remote_domain_name : ::String, "RemoteDomainName", required: true

    # **Required.**
    # The trust password. The trust password must be the same password that
    # was used when creating the trust relationship on the external domain.
    member trust_password : ::String, "TrustPassword", required: true

    # **Required.**
    # The direction of the trust relationship.
    member trust_direction : (AWS::DirectoryService::TrustDirection | ::String), "TrustDirection", converter: AWS::DirectoryService::Converters::TrustDirection, required: true

    # The trust relationship type. `Forest` is the default.
    member trust_type : (AWS::DirectoryService::TrustType | ::String), "TrustType", converter: AWS::DirectoryService::Converters::TrustType

    # The IP addresses of the remote DNS server associated with
    # RemoteDomainName.
    member conditional_forwarder_ip_addrs : ::Array(::String), "ConditionalForwarderIpAddrs"

    # The IPv6 addresses of the remote DNS server associated with
    # RemoteDomainName.
    member conditional_forwarder_ipv6_addrs : ::Array(::String), "ConditionalForwarderIpv6Addrs"

    # Optional parameter to enable selective authentication for the trust.
    member selective_auth : (AWS::DirectoryService::SelectiveAuth | ::String), "SelectiveAuth", converter: AWS::DirectoryService::Converters::SelectiveAuth

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", remote_domain_name="
      @remote_domain_name.inspect(io)
      io << ", trust_password="
      io << "[REDACTED]"
      io << ", trust_direction="
      @trust_direction.inspect(io)
      io << ", trust_type="
      @trust_type.inspect(io)
      io << ", conditional_forwarder_ip_addrs="
      @conditional_forwarder_ip_addrs.inspect(io)
      io << ", conditional_forwarder_ipv6_addrs="
      @conditional_forwarder_ipv6_addrs.inspect(io)
      io << ", selective_auth="
      @selective_auth.inspect(io)
      io << ">"
    end
  end

  # The result of a CreateTrust request.
  class CreateTrustResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the trust relationship that was created.
    member trust_id : ::String, "TrustId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DataAccessStatus, DataAccessStatus,
    {Disabled, "Disabled", ""},
    {Disabling, "Disabling", ""},
    {Enabled, "Enabled", ""},
    {Enabling, "Enabling", ""},
    {Failed, "Failed", ""},
  )

  class DeleteADAssessmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the directory assessment to delete.
    member assessment_id : ::String, "AssessmentId", required: true

    define_shape_methods
  end

  class DeleteADAssessmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the deleted directory assessment.
    member assessment_id : ::String, "AssessmentId"

    define_shape_methods
  end

  # Deletes a conditional forwarder.
  class DeleteConditionalForwarderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory ID for which you are deleting the conditional forwarder.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the remote domain with which
    # you are deleting the conditional forwarder.
    member remote_domain_name : ::String, "RemoteDomainName", required: true

    define_shape_methods
  end

  # The result of a DeleteConditionalForwarder request.
  class DeleteConditionalForwarderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the DeleteDirectory operation.
  class DeleteDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory to delete.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  # Contains the results of the DeleteDirectory operation.
  class DeleteDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The directory identifier.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  class DeleteLogSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory whose log subscription you want to delete.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class DeleteLogSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the DeleteSnapshot operation.
  class DeleteSnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory snapshot to be deleted.
    member snapshot_id : ::String, "SnapshotId", required: true

    define_shape_methods
  end

  # Contains the results of the DeleteSnapshot operation.
  class DeleteSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory snapshot that was deleted.
    member snapshot_id : ::String, "SnapshotId"

    define_shape_methods
  end

  # Deletes the local side of an existing trust relationship between the
  # Managed Microsoft AD directory and the external domain.
  class DeleteTrustRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Trust ID of the trust relationship to be deleted.
    member trust_id : ::String, "TrustId", required: true

    # Delete a conditional forwarder as part of a DeleteTrustRequest.
    member delete_associated_conditional_forwarder : ::Bool, "DeleteAssociatedConditionalForwarder"

    define_shape_methods
  end

  # The result of a DeleteTrust request.
  class DeleteTrustResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Trust ID of the trust relationship that was deleted.
    member trust_id : ::String, "TrustId"

    define_shape_methods
  end

  class DeregisterCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The identifier of the certificate.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  class DeregisterCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Removes the specified directory as a publisher to the specified Amazon
  # SNS topic.
  class DeregisterEventTopicRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Directory ID to remove as a publisher. This directory will no
    # longer send messages to the specified Amazon SNS topic.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The name of the Amazon SNS topic from which to remove the directory as
    # a publisher.
    member topic_name : ::String, "TopicName", required: true

    define_shape_methods
  end

  # The result of a DeregisterEventTopic request.
  class DeregisterEventTopicResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeADAssessmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory assessment to describe.
    member assessment_id : ::String, "AssessmentId", required: true

    define_shape_methods
  end

  class DescribeADAssessmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Detailed information about the self-managed instance settings (IDs and
    # DNS IPs).
    member assessment : AWS::DirectoryService::Assessment, "Assessment"

    # A list of assessment reports containing validation results for each
    # domain controller and test category. Each report includes specific
    # validation details and outcomes.
    member assessment_reports : ::Array(AWS::DirectoryService::AssessmentReport), "AssessmentReports"

    define_shape_methods
  end

  # Contains the inputs for the DescribeCAEnrollmentPolicy operation.
  class DescribeCAEnrollmentPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to retrieve the CA
    # enrollment policy information.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  # Contains the results of the DescribeCAEnrollmentPolicy operation.
  class DescribeCAEnrollmentPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory associated with this CA enrollment
    # policy.
    member directory_id : ::String, "DirectoryId"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Private
    # Certificate Authority (PCA) connector that is configured for automatic
    # certificate enrollment in this directory.
    member pca_connector_arn : ::String, "PcaConnectorArn"

    # The current status of the CA enrollment policy. This indicates if
    # automatic certificate enrollment is currently active, inactive, or in
    # a transitional state.
    #
    # Valid values:
    #
    # - `IN_PROGRESS` - The policy is being activated T
    # - `SUCCESS` - The policy is active and automatic certificate
    #   enrollment is operational
    # - `FAILED` - The policy activation or deactivation failed
    # - `DISABLING` - The policy is being deactivated
    # - `DISABLED` - The policy is inactive and automatic certificate
    #   enrollment is not available
    # - `IMPAIRED` - Network connectivity is impaired.
    member ca_enrollment_policy_status : (AWS::DirectoryService::CaEnrollmentPolicyStatus | ::String), "CaEnrollmentPolicyStatus", converter: AWS::DirectoryService::Converters::CaEnrollmentPolicyStatus

    # The date and time when the CA enrollment policy was last modified or
    # updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Additional information explaining the current status of the CA
    # enrollment policy, particularly useful when the policy is in an error
    # or transitional state.
    member ca_enrollment_policy_status_reason : ::String, "CaEnrollmentPolicyStatusReason"

    define_shape_methods
  end

  class DescribeCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The identifier of the certificate.
    member certificate_id : ::String, "CertificateId", required: true

    define_shape_methods
  end

  class DescribeCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the certificate, including registered date time,
    # certificate state, the reason for the state, expiration date time, and
    # certificate common name.
    member certificate : AWS::DirectoryService::Certificate, "Certificate"

    define_shape_methods
  end

  class DescribeClientAuthenticationSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to retrieve information.
    member directory_id : ::String, "DirectoryId", required: true

    # The type of client authentication for which to retrieve information.
    # If no type is specified, a list of all client authentication types
    # that are supported for the specified directory is retrieved.
    member type_ : (AWS::DirectoryService::ClientAuthenticationType | ::String), "Type", converter: AWS::DirectoryService::Converters::ClientAuthenticationType

    # The *DescribeClientAuthenticationSettingsResult.NextToken* value from
    # a previous call to DescribeClientAuthenticationSettings. Pass null if
    # this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return. If this value is zero, the
    # maximum number of items is specified by the limitations of the
    # operation.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeClientAuthenticationSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the type of client authentication for the specified
    # directory. The following information is retrieved: The date and time
    # when the status of the client authentication type was last updated,
    # whether the client authentication type is enabled or disabled, and the
    # type of client authentication.
    member client_authentication_settings_info : ::Array(AWS::DirectoryService::ClientAuthenticationSettingInfo), "ClientAuthenticationSettingsInfo"

    # The next token used to retrieve the client authentication settings if
    # the number of setting types exceeds page limit and there is another
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes a conditional forwarder.
  class DescribeConditionalForwardersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory ID for which to get the list of associated conditional
    # forwarders.
    member directory_id : ::String, "DirectoryId", required: true

    # The fully qualified domain names (FQDN) of the remote domains for
    # which to get the list of associated conditional forwarders. If this
    # member is null, all conditional forwarders are returned.
    member remote_domain_names : ::Array(::String), "RemoteDomainNames"

    define_shape_methods
  end

  # The result of a DescribeConditionalForwarder request.
  class DescribeConditionalForwardersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of conditional forwarders that have been created.
    member conditional_forwarders : ::Array(AWS::DirectoryService::ConditionalForwarder), "ConditionalForwarders"

    define_shape_methods
  end

  # Contains the inputs for the DescribeDirectories operation.
  class DescribeDirectoriesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of identifiers of the directories for which to obtain the
    # information. If this member is null, all directories that belong to
    # the current account are returned.
    #
    # An empty list results in an `InvalidParameterException` being thrown.
    member directory_ids : ::Array(::String), "DirectoryIds"

    # The `DescribeDirectoriesResult.NextToken` value from a previous call
    # to DescribeDirectories. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return. If this value is zero, the
    # maximum number of items is specified by the limitations of the
    # operation.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Contains the results of the DescribeDirectories operation.
  class DescribeDirectoriesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of available DirectoryDescription objects that were
    # retrieved.
    #
    # It is possible that this list contains less than the number of items
    # specified in the `Limit` member of the request. This occurs if there
    # are less than the requested number of items left to retrieve, or if
    # the limitations of the operation have been exceeded.
    member directory_descriptions : ::Array(AWS::DirectoryService::DirectoryDescription), "DirectoryDescriptions"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent call to DescribeDirectories to
    # retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_descriptions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeDirectoryDataAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class DescribeDirectoryDataAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current status of data access through the Directory Service Data
    # API.
    member data_access_status : (AWS::DirectoryService::DataAccessStatus | ::String), "DataAccessStatus", converter: AWS::DirectoryService::Converters::DataAccessStatus

    define_shape_methods
  end

  class DescribeDomainControllersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory for which to retrieve the domain
    # controller information.
    member directory_id : ::String, "DirectoryId", required: true

    # A list of identifiers for the domain controllers whose information
    # will be provided.
    member domain_controller_ids : ::Array(::String), "DomainControllerIds"

    # The *DescribeDomainControllers.NextToken* value from a previous call
    # to DescribeDomainControllers. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeDomainControllersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of the DomainController objects that were retrieved.
    member domain_controllers : ::Array(AWS::DirectoryService::DomainController), "DomainControllers"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent call to
    # DescribeDomainControllers retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes event topics.
  class DescribeEventTopicsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Directory ID for which to get the list of associated Amazon SNS
    # topics. If this member is null, associations for all Directory IDs are
    # returned.
    member directory_id : ::String, "DirectoryId"

    # A list of Amazon SNS topic names for which to obtain the information.
    # If this member is null, all associations for the specified Directory
    # ID are returned.
    #
    # An empty list results in an `InvalidParameterException` being thrown.
    member topic_names : ::Array(::String), "TopicNames"

    define_shape_methods
  end

  # The result of a DescribeEventTopic request.
  class DescribeEventTopicsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of Amazon SNS topic names that receive status messages from the
    # specified Directory ID.
    member event_topics : ::Array(AWS::DirectoryService::EventTopic), "EventTopics"

    define_shape_methods
  end

  class DescribeHybridADUpdateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the hybrid directory for which to retrieve update
    # information.
    member directory_id : ::String, "DirectoryId", required: true

    # The type of update activities to retrieve. Valid values include
    # `SelfManagedInstances` and `HybridAdministratorAccount`.
    member update_type : (AWS::DirectoryService::HybridUpdateType | ::String), "UpdateType", converter: AWS::DirectoryService::Converters::HybridUpdateType

    # The pagination token from a previous request to
    # DescribeHybridADUpdate. Pass null if this is the first request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeHybridADUpdateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about update activities for the hybrid directory,
    # organized by update type.
    member update_activities : AWS::DirectoryService::HybridUpdateActivities, "UpdateActivities"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent request to retrieve the next set
    # of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeLDAPSSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # The type of LDAP security to enable. Currently only the value `Client`
    # is supported.
    member type_ : (AWS::DirectoryService::LDAPSType | ::String), "Type", converter: AWS::DirectoryService::Converters::LDAPSType

    # The type of next token used for pagination.
    member next_token : ::String, "NextToken"

    # Specifies the number of items that should be displayed on one page.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeLDAPSSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about LDAP security for the specified directory, including
    # status of enablement, state last updated date time, and the reason for
    # the state.
    member ldaps_settings_info : ::Array(AWS::DirectoryService::LDAPSSettingInfo), "LDAPSSettingsInfo"

    # The next token used to retrieve the LDAPS settings if the number of
    # setting types exceeds page limit and there is another page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # The name of the Region. For example, `us-east-1`.
    member region_name : ::String, "RegionName"

    # The `DescribeRegionsResult.NextToken` value from a previous call to
    # DescribeRegions. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of Region information related to the directory for each
    # replicated Region.
    member regions_description : ::Array(AWS::DirectoryService::RegionDescription), "RegionsDescription"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent call to DescribeRegions to
    # retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to retrieve information.
    member directory_id : ::String, "DirectoryId", required: true

    # The status of the directory settings for which to retrieve
    # information.
    member status : (AWS::DirectoryService::DirectoryConfigurationStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::DirectoryConfigurationStatus

    # The `DescribeSettingsResult.NextToken` value from a previous call to
    # DescribeSettings. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    # The list of SettingEntry objects that were retrieved.
    #
    # It is possible that this list contains less than the number of items
    # specified in the `Limit` member of the request. This occurs if there
    # are less than the requested number of items left to retrieve, or if
    # the limitations of the operation have been exceeded.
    member setting_entries : ::Array(AWS::DirectoryService::SettingEntry), "SettingEntries"

    # If not null, token that indicates that more results are available.
    # Pass this value for the `NextToken` parameter in a subsequent call to
    # `DescribeSettings` to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSharedDirectoriesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Returns the identifier of the directory in the directory owner
    # account.
    member owner_directory_id : ::String, "OwnerDirectoryId", required: true

    # A list of identifiers of all shared directories in your account.
    member shared_directory_ids : ::Array(::String), "SharedDirectoryIds"

    # The `DescribeSharedDirectoriesResult.NextToken` value from a previous
    # call to DescribeSharedDirectories. Pass null if this is the first
    # call.
    member next_token : ::String, "NextToken"

    # The number of shared directories to return in the response object.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeSharedDirectoriesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of all shared directories in your account.
    member shared_directories : ::Array(AWS::DirectoryService::SharedDirectory), "SharedDirectories"

    # If not null, token that indicates that more results are available.
    # Pass this value for the `NextToken` parameter in a subsequent call to
    # DescribeSharedDirectories to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " shared_directories="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the inputs for the DescribeSnapshots operation.
  class DescribeSnapshotsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory for which to retrieve snapshot
    # information.
    member directory_id : ::String, "DirectoryId"

    # A list of identifiers of the snapshots to obtain the information for.
    # If this member is null or empty, all snapshots are returned using the
    # *Limit* and *NextToken* members.
    member snapshot_ids : ::Array(::String), "SnapshotIds"

    # The *DescribeSnapshotsResult.NextToken* value from a previous call to
    # DescribeSnapshots. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of objects to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Contains the results of the DescribeSnapshots operation.
  class DescribeSnapshotsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of Snapshot objects that were retrieved.
    #
    # It is possible that this list contains less than the number of items
    # specified in the *Limit* member of the request. This occurs if there
    # are less than the requested number of items left to retrieve, or if
    # the limitations of the operation have been exceeded.
    member snapshots : ::Array(AWS::DirectoryService::Snapshot), "Snapshots"

    # If not null, more results are available. Pass this value in the
    # *NextToken* member of a subsequent call to DescribeSnapshots.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes the trust relationships for a particular Managed Microsoft AD
  # directory. If no input parameters are provided, such as directory ID or
  # trust ID, this request describes all the trust relationships.
  class DescribeTrustsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Directory ID of the Amazon Web Services directory that is a part
    # of the requested trust relationship.
    member directory_id : ::String, "DirectoryId"

    # A list of identifiers of the trust relationships for which to obtain
    # the information. If this member is null, all trust relationships that
    # belong to the current account are returned.
    #
    # An empty list results in an `InvalidParameterException` being thrown.
    member trust_ids : ::Array(::String), "TrustIds"

    # The *DescribeTrustsResult.NextToken* value from a previous call to
    # DescribeTrusts. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of objects to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # The result of a DescribeTrust request.
  class DescribeTrustsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of Trust objects that were retrieved.
    #
    # It is possible that this list contains less than the number of items
    # specified in the *Limit* member of the request. This occurs if there
    # are less than the requested number of items left to retrieve, or if
    # the limitations of the operation have been exceeded.
    member trusts : ::Array(AWS::DirectoryService::Trust), "Trusts"

    # If not null, more results are available. Pass this value for the
    # *NextToken* parameter in a subsequent call to DescribeTrusts to
    # retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUpdateDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of updates you want to describe for the directory.
    member update_type : (AWS::DirectoryService::UpdateType | ::String), "UpdateType", converter: AWS::DirectoryService::Converters::UpdateType, required: true

    # The name of the Region.
    member region_name : ::String, "RegionName"

    # The `DescribeUpdateDirectoryResult`. NextToken value from a previous
    # call to DescribeUpdateDirectory. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUpdateDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of update activities on a directory for the requested update
    # type.
    member update_activities : ::Array(AWS::DirectoryService::UpdateInfoEntry), "UpdateActivities"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct DirectoryAlreadyInRegionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The Region you specified is the same Region where the Managed Microsoft
  # AD directory was created. Specify a different Region and try again.
  class DirectoryAlreadyInRegionException < ServiceError
    cbor_error DirectoryAlreadyInRegionExceptionPayload, message: message
  end

  struct DirectoryAlreadySharedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory has already been shared with this Amazon Web
  # Services account.
  class DirectoryAlreadySharedException < ServiceError
    cbor_error DirectoryAlreadySharedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DirectoryConfigurationStatus, DirectoryConfigurationStatus,
    {Requested, "Requested", ""},
    {Updating, "Updating", ""},
    {Updated, "Updated", ""},
    {Failed, "Failed", ""},
    {Default, "Default", ""},
  )

  # Contains connection settings for creating an AD Connector with the
  # ConnectDirectory action.
  class DirectoryConnectSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the VPC in which the AD Connector is created.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # A list of subnet identifiers in the VPC in which the AD Connector is
    # created.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The user name of an account in your self-managed directory that is
    # used to connect to the directory. This account must have the following
    # permissions:
    #
    # - Read users and groups
    # - Create computer objects
    # - Join computers to the domain
    member customer_user_name : ::String, "CustomerUserName", required: true

    # The IP addresses of DNS servers or domain controllers in your
    # self-managed directory.
    member customer_dns_ips : ::Array(::String), "CustomerDnsIps", default: ::Array(::String).new

    # The IPv6 addresses of DNS servers or domain controllers in your
    # self-managed directory.
    member customer_dns_ips_v6 : ::Array(::String), "CustomerDnsIpsV6"

    define_shape_methods
  end

  # Contains information about an AD Connector directory.
  class DirectoryConnectSettingsDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the VPC that the AD Connector is in.
    member vpc_id : ::String, "VpcId"

    # A list of subnet identifiers in the VPC that the AD Connector is in.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The user name of the service account in your self-managed directory.
    member customer_user_name : ::String, "CustomerUserName"

    # The security group identifier for the AD Connector directory.
    member security_group_id : ::String, "SecurityGroupId"

    # The Availability Zones that the directory is in.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The IP addresses of the AD Connector servers.
    member connect_ips : ::Array(::String), "ConnectIps"

    # The IPv6 addresses of the AD Connector servers.
    member connect_ips_v6 : ::Array(::String), "ConnectIpsV6"

    define_shape_methods
  end

  # Contains information about an Directory Service directory.
  class DirectoryDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The directory identifier.
    member directory_id : ::String, "DirectoryId"

    # The fully qualified name of the directory.
    member name : ::String, "Name"

    # The short name of the directory.
    member short_name : ::String, "ShortName"

    # The directory size.
    member size : (AWS::DirectoryService::DirectorySize | ::String), "Size", converter: AWS::DirectoryService::Converters::DirectorySize

    # The edition associated with this directory.
    member edition : (AWS::DirectoryService::DirectoryEdition | ::String), "Edition", converter: AWS::DirectoryService::Converters::DirectoryEdition

    # The alias for the directory. If no alias exists, the alias is the
    # directory identifier, such as `d-XXXXXXXXXX`.
    member alias_ : ::String, "Alias"

    # The access URL for the directory, such as `http://.awsapps.com`. If no
    # alias exists, is the directory identifier, such as `d-XXXXXXXXXX`.
    member access_url : ::String, "AccessUrl"

    # The description for the directory.
    member description : ::String, "Description"

    # The IP addresses of the DNS servers for the directory. For a Simple AD
    # or Microsoft AD directory, these are the IP addresses of the Simple AD
    # or Microsoft AD directory servers. For an AD Connector directory,
    # these are the IP addresses of self-managed directory to which the AD
    # Connector is connected.
    member dns_ip_addrs : ::Array(::String), "DnsIpAddrs"

    # The IPv6 addresses of the DNS servers for the directory. For a Simple
    # AD or Microsoft AD directory, these are the IPv6 addresses of the
    # Simple AD or Microsoft AD directory servers. For an AD Connector
    # directory, these are the IPv6 addresses of the DNS servers or domain
    # controllers in your self-managed directory to which the AD Connector
    # is connected.
    member dns_ipv6_addrs : ::Array(::String), "DnsIpv6Addrs"

    # The current stage of the directory.
    member stage : (AWS::DirectoryService::DirectoryStage | ::String), "Stage", converter: AWS::DirectoryService::Converters::DirectoryStage

    # Current directory status of the shared Managed Microsoft AD directory.
    member share_status : (AWS::DirectoryService::ShareStatus | ::String), "ShareStatus", converter: AWS::DirectoryService::Converters::ShareStatus

    # The method used when sharing a directory to determine whether the
    # directory should be shared within your Amazon Web Services
    # organization (`ORGANIZATIONS`) or with any Amazon Web Services account
    # by sending a shared directory request (`HANDSHAKE`).
    member share_method : (AWS::DirectoryService::ShareMethod | ::String), "ShareMethod", converter: AWS::DirectoryService::Converters::ShareMethod

    # A directory share request that is sent by the directory owner to the
    # directory consumer. The request includes a typed message to help the
    # directory consumer administrator determine whether to approve or
    # reject the share invitation.
    member share_notes : ::String, "ShareNotes"

    # The date and time when the directory was created.
    member launch_time : ::Time, "LaunchTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the stage was last updated.
    member stage_last_updated_date_time : ::Time, "StageLastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The directory type.
    member type_ : (AWS::DirectoryService::DirectoryType | ::String), "Type", converter: AWS::DirectoryService::Converters::DirectoryType

    # A DirectoryVpcSettingsDescription object that contains additional
    # information about a directory. Present only for Simple AD and Managed
    # Microsoft AD directories.
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettingsDescription, "VpcSettings"

    # DirectoryConnectSettingsDescription object that contains additional
    # information about an AD Connector directory. Present only for AD
    # Connector directories.
    member connect_settings : AWS::DirectoryService::DirectoryConnectSettingsDescription, "ConnectSettings"

    # Information about the RadiusSettings object configured for this
    # directory.
    member radius_settings : AWS::DirectoryService::RadiusSettings, "RadiusSettings"

    # The status of the RADIUS MFA server connection.
    member radius_status : (AWS::DirectoryService::RadiusStatus | ::String), "RadiusStatus", converter: AWS::DirectoryService::Converters::RadiusStatus

    # Additional information about the directory stage.
    member stage_reason : ::String, "StageReason"

    # Indicates whether single sign-on is enabled for the directory. For
    # more information, see EnableSso and DisableSso.
    member sso_enabled : ::Bool, "SsoEnabled", default: false

    # The desired number of domain controllers in the directory if the
    # directory is Microsoft AD.
    member desired_number_of_domain_controllers : ::Int32, "DesiredNumberOfDomainControllers"

    # Describes the Managed Microsoft AD directory in the directory owner
    # account.
    member owner_directory_description : AWS::DirectoryService::OwnerDirectoryDescription, "OwnerDirectoryDescription"

    # Lists the Regions where the directory has replicated.
    member regions_info : AWS::DirectoryService::RegionsInfo, "RegionsInfo"

    # The operating system (OS) version of the directory.
    member os_version : (AWS::DirectoryService::OSVersion | ::String), "OsVersion", converter: AWS::DirectoryService::Converters::OSVersion

    # Contains information about the hybrid directory configuration for the
    # directory, including Amazon Web Services System Manager managed node
    # identifiers and DNS IPs.
    member hybrid_settings : AWS::DirectoryService::HybridSettingsDescription, "HybridSettings"

    # The network type of the directory.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", short_name="
      @short_name.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", edition="
      @edition.inspect(io)
      io << ", alias_="
      @alias_.inspect(io)
      io << ", access_url="
      @access_url.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", dns_ip_addrs="
      @dns_ip_addrs.inspect(io)
      io << ", dns_ipv6_addrs="
      @dns_ipv6_addrs.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", share_status="
      @share_status.inspect(io)
      io << ", share_method="
      @share_method.inspect(io)
      io << ", share_notes="
      io << "[REDACTED]"
      io << ", launch_time="
      @launch_time.inspect(io)
      io << ", stage_last_updated_date_time="
      @stage_last_updated_date_time.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", vpc_settings="
      @vpc_settings.inspect(io)
      io << ", connect_settings="
      @connect_settings.inspect(io)
      io << ", radius_settings="
      io << "[REDACTED]"
      io << ", radius_status="
      @radius_status.inspect(io)
      io << ", stage_reason="
      @stage_reason.inspect(io)
      io << ", sso_enabled="
      @sso_enabled.inspect(io)
      io << ", desired_number_of_domain_controllers="
      @desired_number_of_domain_controllers.inspect(io)
      io << ", owner_directory_description="
      io << "[REDACTED]"
      io << ", regions_info="
      @regions_info.inspect(io)
      io << ", os_version="
      @os_version.inspect(io)
      io << ", hybrid_settings="
      @hybrid_settings.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  struct DirectoryDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory does not exist in the system.
  class DirectoryDoesNotExistException < ServiceError
    cbor_error DirectoryDoesNotExistExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DirectoryEdition, DirectoryEdition,
    {Enterprise, "Enterprise", ""},
    {Standard, "Standard", ""},
    {Hybrid, "Hybrid", ""},
  )

  struct DirectoryInDesiredStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The directory is already updated to desired update type settings.
  class DirectoryInDesiredStateException < ServiceError
    cbor_error DirectoryInDesiredStateExceptionPayload, message: message
  end

  struct DirectoryLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum number of directories in the region has been reached. You
  # can use the GetDirectoryLimits operation to determine your directory
  # limits in the region.
  class DirectoryLimitExceededException < ServiceError
    cbor_error DirectoryLimitExceededExceptionPayload, message: message
  end

  # Contains directory limit information for a Region.
  class DirectoryLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of cloud directories allowed in the Region.
    member cloud_only_directories_limit : ::Int32, "CloudOnlyDirectoriesLimit"

    # The current number of cloud directories in the Region.
    member cloud_only_directories_current_count : ::Int32, "CloudOnlyDirectoriesCurrentCount"

    # Indicates if the cloud directory limit has been reached.
    member cloud_only_directories_limit_reached : ::Bool, "CloudOnlyDirectoriesLimitReached", default: false

    # The maximum number of Managed Microsoft AD directories allowed in the
    # region.
    member cloud_only_microsoft_ad_limit : ::Int32, "CloudOnlyMicrosoftADLimit"

    # The current number of Managed Microsoft AD directories in the region.
    member cloud_only_microsoft_ad_current_count : ::Int32, "CloudOnlyMicrosoftADCurrentCount"

    # Indicates if the Managed Microsoft AD directory limit has been
    # reached.
    member cloud_only_microsoft_ad_limit_reached : ::Bool, "CloudOnlyMicrosoftADLimitReached", default: false

    # The maximum number of connected directories allowed in the Region.
    member connected_directories_limit : ::Int32, "ConnectedDirectoriesLimit"

    # The current number of connected directories in the Region.
    member connected_directories_current_count : ::Int32, "ConnectedDirectoriesCurrentCount"

    # Indicates if the connected directory limit has been reached.
    member connected_directories_limit_reached : ::Bool, "ConnectedDirectoriesLimitReached", default: false

    define_shape_methods
  end

  struct DirectoryNotSharedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory has not been shared with this Amazon Web
  # Services account.
  class DirectoryNotSharedException < ServiceError
    cbor_error DirectoryNotSharedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DirectorySize, DirectorySize,
    {Small, "Small", ""},
    {Large, "Large", ""},
  )

  # Contains the directory size configuration for update operations.
  class DirectorySizeUpdateSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The target directory size for the update operation.
    member directory_size : (AWS::DirectoryService::DirectorySize | ::String), "DirectorySize", converter: AWS::DirectoryService::Converters::DirectorySize

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DirectoryStage, DirectoryStage,
    {Requested, "Requested", ""},
    {Creating, "Creating", ""},
    {Created, "Created", ""},
    {Active, "Active", ""},
    {Inoperable, "Inoperable", ""},
    {Impaired, "Impaired", ""},
    {Restoring, "Restoring", ""},
    {Restorefailed, "RestoreFailed", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
    {Failed, "Failed", ""},
    {Updating, "Updating", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DirectoryType, DirectoryType,
    {SimpleAd, "SimpleAD", ""},
    {AdConnector, "ADConnector", ""},
    {MicrosoftAd, "MicrosoftAD", ""},
    {SharedMicrosoftAd, "SharedMicrosoftAD", ""},
  )

  struct DirectoryUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory is unavailable.
  class DirectoryUnavailableException < ServiceError
    cbor_error DirectoryUnavailableExceptionPayload, message: message
  end

  # Contains VPC information for the CreateDirectory, CreateMicrosoftAD, or
  # CreateHybridAD operation.
  class DirectoryVpcSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the VPC in which to create the directory.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The identifiers of the subnets for the directory servers. The two
    # subnets must be in different Availability Zones. Directory Service
    # creates a directory server and a DNS server in each of these subnets.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    define_shape_methods
  end

  # Contains information about the directory.
  class DirectoryVpcSettingsDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the VPC that the directory is in.
    member vpc_id : ::String, "VpcId"

    # The identifiers of the subnets for the directory servers.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The domain controller security group identifier for the directory.
    member security_group_id : ::String, "SecurityGroupId"

    # The list of Availability Zones that the directory is in.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    define_shape_methods
  end

  struct DisableAlreadyInProgressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # A disable operation for CA enrollment policy is already in progress for
  # this directory.
  class DisableAlreadyInProgressException < ServiceError
    cbor_error DisableAlreadyInProgressExceptionPayload, message: message
  end

  # Contains the inputs for the DisableCAEnrollmentPolicy operation.
  class DisableCAEnrollmentPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to disable the CA enrollment
    # policy.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  # Contains the results of the DisableCAEnrollmentPolicy operation.
  class DisableCAEnrollmentPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableClientAuthenticationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of client authentication to disable. Currently the only
    # parameter `"SmartCard"` is supported.
    member type_ : (AWS::DirectoryService::ClientAuthenticationType | ::String), "Type", converter: AWS::DirectoryService::Converters::ClientAuthenticationType, required: true

    define_shape_methods
  end

  class DisableClientAuthenticationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableDirectoryDataAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class DisableDirectoryDataAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableLDAPSRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of LDAP security to enable. Currently only the value `Client`
    # is supported.
    member type_ : (AWS::DirectoryService::LDAPSType | ::String), "Type", converter: AWS::DirectoryService::Converters::LDAPSType, required: true

    define_shape_methods
  end

  class DisableLDAPSResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the DisableRadius operation.
  class DisableRadiusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to disable MFA.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  # Contains the results of the DisableRadius operation.
  class DisableRadiusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the DisableSso operation.
  class DisableSsoRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to disable single-sign on.
    member directory_id : ::String, "DirectoryId", required: true

    # The username of an alternate account to use to disable single-sign on.
    # This is only used for AD Connector directories. This account must have
    # privileges to remove a service principal name.
    #
    # If the AD Connector service account does not have privileges to remove
    # a service principal name, you can specify an alternate account with
    # the *UserName* and *Password* parameters. These credentials are only
    # used to disable single sign-on and are not stored by the service. The
    # AD Connector service account is not changed.
    member user_name : ::String, "UserName"

    # The password of an alternate account to use to disable single-sign on.
    # This is only used for AD Connector directories. For more information,
    # see the *UserName* parameter.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the results of the DisableSso operation.
  class DisableSsoResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains information about the domain controllers for a specified
  # directory.
  class DomainController
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the directory where the domain controller resides.
    member directory_id : ::String, "DirectoryId"

    # Identifies a specific domain controller in the directory.
    member domain_controller_id : ::String, "DomainControllerId"

    # The IP address of the domain controller.
    member dns_ip_addr : ::String, "DnsIpAddr"

    # The IPv6 address of the domain controller.
    member dns_ipv6_addr : ::String, "DnsIpv6Addr"

    # The identifier of the VPC that contains the domain controller.
    member vpc_id : ::String, "VpcId"

    # Identifier of the subnet in the VPC that contains the domain
    # controller.
    member subnet_id : ::String, "SubnetId"

    # The Availability Zone where the domain controller is located.
    member availability_zone : ::String, "AvailabilityZone"

    # The status of the domain controller.
    member status : (AWS::DirectoryService::DomainControllerStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::DomainControllerStatus

    # A description of the domain controller state.
    member status_reason : ::String, "StatusReason"

    # Specifies when the domain controller was created.
    member launch_time : ::Time, "LaunchTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the status was last updated.
    member status_last_updated_date_time : ::Time, "StatusLastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct DomainControllerLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum allowed number of domain controllers per directory was
  # exceeded. The default limit per directory is 20 domain controllers.
  class DomainControllerLimitExceededException < ServiceError
    cbor_error DomainControllerLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::DomainControllerStatus, DomainControllerStatus,
    {Creating, "Creating", ""},
    {Active, "Active", ""},
    {Impaired, "Impaired", ""},
    {Restoring, "Restoring", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
    {Failed, "Failed", ""},
    {Updating, "Updating", ""},
  )

  struct EnableAlreadyInProgressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # An enable operation for CA enrollment policy is already in progress for
  # this directory.
  class EnableAlreadyInProgressException < ServiceError
    cbor_error EnableAlreadyInProgressExceptionPayload, message: message
  end

  # Contains the inputs for the EnableCAEnrollmentPolicy operation.
  class EnableCAEnrollmentPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to enable the CA enrollment
    # policy.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Private Certificate Authority
    # (PCA) connector to use for automatic certificate enrollment. This
    # connector must be properly configured and accessible from the
    # directory.
    #
    # The ARN format is:
    # `arn:aws:pca-connector-ad:region:account-id:connector/connector-id`
    member pca_connector_arn : ::String, "PcaConnectorArn", required: true

    define_shape_methods
  end

  # Contains the results of the EnableCAEnrollmentPolicy operation.
  class EnableCAEnrollmentPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableClientAuthenticationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the specified directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of client authentication to enable. Currently only the value
    # `SmartCard` is supported. Smart card authentication in AD Connector
    # requires that you enable Kerberos Constrained Delegation for the
    # Service User to the LDAP service in your self-managed AD.
    member type_ : (AWS::DirectoryService::ClientAuthenticationType | ::String), "Type", converter: AWS::DirectoryService::Converters::ClientAuthenticationType, required: true

    define_shape_methods
  end

  class EnableClientAuthenticationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableDirectoryDataAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class EnableDirectoryDataAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableLDAPSRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of LDAP security to enable. Currently only the value `Client`
    # is supported.
    member type_ : (AWS::DirectoryService::LDAPSType | ::String), "Type", converter: AWS::DirectoryService::Converters::LDAPSType, required: true

    define_shape_methods
  end

  class EnableLDAPSResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the EnableRadius operation.
  class EnableRadiusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to enable MFA.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # A RadiusSettings object that contains information about the RADIUS
    # server.
    member radius_settings : AWS::DirectoryService::RadiusSettings, "RadiusSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", radius_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the results of the EnableRadius operation.
  class EnableRadiusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the EnableSso operation.
  class EnableSsoRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to enable single-sign on.
    member directory_id : ::String, "DirectoryId", required: true

    # The username of an alternate account to use to enable single-sign on.
    # This is only used for AD Connector directories. This account must have
    # privileges to add a service principal name.
    #
    # If the AD Connector service account does not have privileges to add a
    # service principal name, you can specify an alternate account with the
    # *UserName* and *Password* parameters. These credentials are only used
    # to enable single sign-on and are not stored by the service. The AD
    # Connector service account is not changed.
    member user_name : ::String, "UserName"

    # The password of an alternate account to use to enable single-sign on.
    # This is only used for AD Connector directories. For more information,
    # see the *UserName* parameter.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the results of the EnableSso operation.
  class EnableSsoResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct EntityAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified entity already exists.
  class EntityAlreadyExistsException < ServiceError
    cbor_error EntityAlreadyExistsExceptionPayload, message: message
  end

  struct EntityDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified entity could not be found.
  class EntityDoesNotExistException < ServiceError
    cbor_error EntityDoesNotExistExceptionPayload, message: message
  end

  # Information about Amazon SNS topic and Directory Service directory
  # associations.
  class EventTopic
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Directory ID of an Directory Service directory that will publish
    # status messages to an Amazon SNS topic.
    member directory_id : ::String, "DirectoryId"

    # The name of an Amazon SNS topic the receives status messages from the
    # directory.
    member topic_name : ::String, "TopicName"

    # The Amazon SNS topic ARN (Amazon Resource Name).
    member topic_arn : ::String, "TopicArn"

    # The date and time of when you associated your directory with the
    # Amazon SNS topic.
    member created_date_time : ::Time, "CreatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The topic registration status.
    member status : (AWS::DirectoryService::TopicStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::TopicStatus

    define_shape_methods
  end

  # Contains the inputs for the GetDirectoryLimits operation.
  class GetDirectoryLimitsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the results of the GetDirectoryLimits operation.
  class GetDirectoryLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A DirectoryLimits object that contains the directory limits for the
    # current Region.
    member directory_limits : AWS::DirectoryService::DirectoryLimits, "DirectoryLimits"

    define_shape_methods
  end

  # Contains the inputs for the GetSnapshotLimits operation.
  class GetSnapshotLimitsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Contains the identifier of the directory to obtain the limits for.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  # Contains the results of the GetSnapshotLimits operation.
  class GetSnapshotLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A SnapshotLimits object that contains the manual snapshot limits for
    # the specified directory.
    member snapshot_limits : AWS::DirectoryService::SnapshotLimits, "SnapshotLimits"

    define_shape_methods
  end

  # Use to recover to the hybrid directory administrator account
  # credentials.
  class HybridAdministratorAccountUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that contains the credentials for the AD administrator
    # user, and enables hybrid domain controllers to join the managed AD
    # domain. For example:
    #
    # `{"customerAdAdminDomainUsername":"carlos_salazar","customerAdAdminDomainPassword":"ExamplePassword123!"}.`
    member secret_arn : ::String, "SecretArn", required: true

    define_shape_methods
  end

  # Contains configuration settings for self-managed instances with SSM used
  # in hybrid directory operations.
  class HybridCustomerInstancesSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP addresses of the DNS servers or domain controllers in your
    # self-managed AD environment.
    member customer_dns_ips : ::Array(::String), "CustomerDnsIps", required: true

    # **Required.**
    # The identifiers of the self-managed instances with SSM used in hybrid
    # directory.
    member instance_ids : ::Array(::String), "InstanceIds", required: true

    define_shape_methods
  end

  # Describes the current hybrid directory configuration settings for a
  # directory.
  class HybridSettingsDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IP addresses of the DNS servers in your self-managed AD
    # environment.
    member self_managed_dns_ip_addrs : ::Array(::String), "SelfManagedDnsIpAddrs"

    # The identifiers of the self-managed instances with SSM used for hybrid
    # directory operations.
    member self_managed_instance_ids : ::Array(::String), "SelfManagedInstanceIds"

    define_shape_methods
  end

  # Contains information about update activities for different components of
  # a hybrid directory.
  class HybridUpdateActivities
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of update activities related to the self-managed instances with
    # SSM in the self-managed instances with SSM hybrid directory
    # configuration.
    member self_managed_instances : ::Array(AWS::DirectoryService::HybridUpdateInfoEntry), "SelfManagedInstances"

    # A list of update activities related to hybrid directory administrator
    # account changes.
    member hybrid_administrator_account : ::Array(AWS::DirectoryService::HybridUpdateInfoEntry), "HybridAdministratorAccount"

    define_shape_methods
  end

  # Contains detailed information about a specific update activity for a
  # hybrid directory component.
  class HybridUpdateInfoEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current status of the update activity. Valid values include
    # `UPDATED`, `UPDATING`, and `UPDATE_FAILED`.
    member status : (AWS::DirectoryService::UpdateStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::UpdateStatus

    # A human-readable description of the update status, including any error
    # details or progress information.
    member status_reason : ::String, "StatusReason"

    # Specifies if the update was initiated by the customer or Amazon Web
    # Services.
    member initiated_by : ::String, "InitiatedBy"

    # The new configuration values being applied in this update.
    member new_value : AWS::DirectoryService::HybridUpdateValue, "NewValue"

    # The previous configuration values before this update was applied.
    member previous_value : AWS::DirectoryService::HybridUpdateValue, "PreviousValue"

    # The date and time when the update activity was initiated.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the update activity status was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the assessment performed to validate this update
    # configuration.
    member assessment_id : ::String, "AssessmentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::HybridUpdateType, HybridUpdateType,
    {SelfManagedInstances, "SelfManagedInstances", ""},
    {HybridAdministratorAccount, "HybridAdministratorAccount", ""},
  )

  # Contains the configuration values for a hybrid directory update,
  # including Amazon Web Services System Manager managed node and DNS
  # information.
  class HybridUpdateValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the self-managed instances with SSM in the hybrid
    # directory configuration.
    member instance_ids : ::Array(::String), "InstanceIds"

    # The IP addresses of the DNS servers or domain controllers in the
    # hybrid directory configuration.
    member dns_ips : ::Array(::String), "DnsIps"

    define_shape_methods
  end

  struct IncompatibleSettingsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory setting is not compatible with other settings.
  class IncompatibleSettingsException < ServiceError
    cbor_error IncompatibleSettingsExceptionPayload, message: message
  end

  struct InsufficientPermissionsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The account does not have sufficient permission to perform the
  # operation.
  class InsufficientPermissionsException < ServiceError
    cbor_error InsufficientPermissionsExceptionPayload, message: message
  end

  struct InvalidCertificateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The certificate PEM that was provided has incorrect encoding.
  class InvalidCertificateException < ServiceError
    cbor_error InvalidCertificateExceptionPayload, message: message
  end

  struct InvalidClientAuthStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # Client authentication is already enabled.
  class InvalidClientAuthStatusException < ServiceError
    cbor_error InvalidClientAuthStatusExceptionPayload, message: message
  end

  struct InvalidLDAPSStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The LDAP activities could not be performed because they are limited by
  # the LDAPS status.
  class InvalidLDAPSStatusException < ServiceError
    cbor_error InvalidLDAPSStatusExceptionPayload, message: message
  end

  struct InvalidNextTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The `NextToken` value is not valid.
  class InvalidNextTokenException < ServiceError
    cbor_error InvalidNextTokenExceptionPayload, message: message
  end

  struct InvalidParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # One or more parameters are not valid.
  class InvalidParameterException < ServiceError
    cbor_error InvalidParameterExceptionPayload, message: message
  end

  struct InvalidPasswordExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The new password provided by the user does not meet the password
  # complexity requirements defined in your directory.
  class InvalidPasswordException < ServiceError
    cbor_error InvalidPasswordExceptionPayload, message: message
  end

  struct InvalidTargetExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified shared target is not valid.
  class InvalidTargetException < ServiceError
    cbor_error InvalidTargetExceptionPayload, message: message
  end

  # Contains the IP address block. This is often the address block of the
  # DNS server used for your self-managed domain.
  class IpRoute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # IP address block in CIDR format, such as 10.0.0.0/24. This is often
    # the address block of the DNS server used for your self-managed domain.
    # For a single IP address, use a CIDR address block with /32. For
    # example, 10.0.0.0/32.
    member cidr_ip : ::String, "CidrIp"

    # IPv6 address block in CIDR format, such as 2001:db8::/32. This is
    # often the address block of the DNS server used for your self-managed
    # domain. For a single IPv6 address, use a CIDR address block with /128.
    # For example, 2001:db8::1/128.
    member cidr_ipv6 : ::String, "CidrIpv6"

    # Description of the address block.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about one or more IP address blocks.
  class IpRouteInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier (ID) of the directory associated with the IP addresses.
    member directory_id : ::String, "DirectoryId"

    # IP address block in the IpRoute.
    member cidr_ip : ::String, "CidrIp"

    # IPv6 address block in the IpRoute.
    member cidr_ipv6 : ::String, "CidrIpv6"

    # The status of the IP address block.
    member ip_route_status_msg : (AWS::DirectoryService::IpRouteStatusMsg | ::String), "IpRouteStatusMsg", converter: AWS::DirectoryService::Converters::IpRouteStatusMsg

    # The date and time the address block was added to the directory.
    member added_date_time : ::Time, "AddedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the IpRouteStatusMsg.
    member ip_route_status_reason : ::String, "IpRouteStatusReason"

    # Description of the IpRouteInfo.
    member description : ::String, "Description"

    define_shape_methods
  end

  struct IpRouteLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum allowed number of IP addresses was exceeded. The default
  # limit is 100 IP address blocks.
  class IpRouteLimitExceededException < ServiceError
    cbor_error IpRouteLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::IpRouteStatusMsg, IpRouteStatusMsg,
    {Adding, "Adding", ""},
    {Added, "Added", ""},
    {Removing, "Removing", ""},
    {Removed, "Removed", ""},
    {AddFailed, "AddFailed", ""},
    {RemoveFailed, "RemoveFailed", ""},
  )

  # Contains general information about the LDAPS settings.
  class LDAPSSettingInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the LDAPS settings.
    member ldaps_status : (AWS::DirectoryService::LDAPSStatus | ::String), "LDAPSStatus", converter: AWS::DirectoryService::Converters::LDAPSStatus

    # Describes a state change for LDAPS.
    member ldaps_status_reason : ::String, "LDAPSStatusReason"

    # The date and time when the LDAPS settings were last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::LDAPSStatus, LDAPSStatus,
    {Enabling, "Enabling", ""},
    {Enabled, "Enabled", ""},
    {EnableFailed, "EnableFailed", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::LDAPSType, LDAPSType,
    {Client, "Client", ""},
  )

  class ListADAssessmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory for which to list assessments. If not
    # specified, all assessments in your account are returned.
    member directory_id : ::String, "DirectoryId"

    # The pagination token from a previous request to ListADAssessments.
    # Pass null if this is the first request.
    member next_token : ::String, "NextToken"

    # The maximum number of assessment summaries to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListADAssessmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of assessment summaries containing basic information about each
    # directory assessment.
    member assessments : ::Array(AWS::DirectoryService::AssessmentSummary), "Assessments"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent request to retrieve the next set
    # of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCertificatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # A token for requesting another page of certificates if the `NextToken`
    # response element indicates that more certificates are available. Use
    # the value of the returned `NextToken` element in your request until
    # the token comes back as `null`. Pass `null` if this is the first call.
    member next_token : ::String, "NextToken"

    # The number of items that should show up on one page
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether another page of certificates is available when the
    # number of available certificates exceeds the page limit.
    member next_token : ::String, "NextToken"

    # A list of certificates with basic details including certificate ID,
    # certificate common name, certificate state.
    member certificates_info : ::Array(AWS::DirectoryService::CertificateInfo), "CertificatesInfo"

    define_shape_methods
  end

  class ListIpRoutesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) of the directory for which you want to retrieve the IP
    # addresses.
    member directory_id : ::String, "DirectoryId", required: true

    # The *ListIpRoutes.NextToken* value from a previous call to
    # ListIpRoutes. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # Maximum number of items to return. If this value is zero, the maximum
    # number of items is specified by the limitations of the operation.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListIpRoutesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of IpRoutes.
    member ip_routes_info : ::Array(AWS::DirectoryService::IpRouteInfo), "IpRoutesInfo"

    # If not null, more results are available. Pass this value for the
    # *NextToken* parameter in a subsequent call to ListIpRoutes to retrieve
    # the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLogSubscriptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If a *DirectoryID* is provided, lists only the log subscription
    # associated with that directory. If no *DirectoryId* is provided, lists
    # all log subscriptions associated with your Amazon Web Services
    # account. If there are no log subscriptions for the Amazon Web Services
    # account or the directory, an empty list will be returned.
    member directory_id : ::String, "DirectoryId"

    # The token for the next set of items to return.
    member next_token : ::String, "NextToken"

    # The maximum number of items returned.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListLogSubscriptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of active LogSubscription objects for calling the Amazon Web
    # Services account.
    member log_subscriptions : ::Array(AWS::DirectoryService::LogSubscription), "LogSubscriptions"

    # The token for the next set of items to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSchemaExtensionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory from which to retrieve the schema
    # extension information.
    member directory_id : ::String, "DirectoryId", required: true

    # The `ListSchemaExtensions.NextToken` value from a previous call to
    # `ListSchemaExtensions`. Pass null if this is the first call.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListSchemaExtensionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the schema extensions applied to the directory.
    member schema_extensions_info : ::Array(AWS::DirectoryService::SchemaExtensionInfo), "SchemaExtensionsInfo"

    # If not null, more results are available. Pass this value for the
    # `NextToken` parameter in a subsequent call to `ListSchemaExtensions`
    # to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) of the directory for which you want to retrieve tags.
    member resource_id : ::String, "ResourceId", required: true

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    # Reserved for future use.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of tags returned by the ListTagsForResource operation.
    member tags : ::Array(AWS::DirectoryService::Tag), "Tags"

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a log subscription, which tracks real-time data from a chosen
  # log group to a specified destination.
  class LogSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier (ID) of the directory that you want to associate with the
    # log subscription.
    member directory_id : ::String, "DirectoryId"

    # The name of the log group.
    member log_group_name : ::String, "LogGroupName"

    # The date and time that the log subscription was created.
    member subscription_created_date_time : ::Time, "SubscriptionCreatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::NetworkType, NetworkType,
    {DualStack, "Dual-stack", ""},
    {Ipv4Only, "IPv4", ""},
    {Ipv6Only, "IPv6", ""},
  )

  # Contains the network configuration for directory update operations.
  class NetworkUpdateSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The target network type for the directory update.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    # IPv6 addresses of DNS servers or domain controllers in the
    # self-managed directory. Required only when updating an AD Connector
    # directory.
    member customer_dns_ips_v6 : ::Array(::String), "CustomerDnsIpsV6"

    define_shape_methods
  end

  struct NoAvailableCertificateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # Client authentication setup could not be completed because at least one
  # valid certificate must be registered in the system.
  class NoAvailableCertificateException < ServiceError
    cbor_error NoAvailableCertificateExceptionPayload, message: message
  end

  # OS version that the directory needs to be updated to.
  class OSUpdateSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # OS version that the directory needs to be updated to.
    member os_version : (AWS::DirectoryService::OSVersion | ::String), "OSVersion", converter: AWS::DirectoryService::Converters::OSVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::OSVersion, OSVersion,
    {Version2012, "SERVER_2012", ""},
    {Version2019, "SERVER_2019", ""},
  )

  struct OrganizationsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # Exception encountered while trying to access your Amazon Web Services
  # organization.
  class OrganizationsException < ServiceError
    cbor_error OrganizationsExceptionPayload, message: message
  end

  # Contains the directory owner account details shared with the directory
  # consumer account.
  class OwnerDirectoryDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the Managed Microsoft AD directory in the directory
    # owner account.
    member directory_id : ::String, "DirectoryId"

    # Identifier of the directory owner account.
    member account_id : ::String, "AccountId"

    # IP address of the directory’s domain controllers.
    member dns_ip_addrs : ::Array(::String), "DnsIpAddrs"

    # IPv6 addresses of the directory’s domain controllers.
    member dns_ipv6_addrs : ::Array(::String), "DnsIpv6Addrs"

    # Information about the VPC settings for the directory.
    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettingsDescription, "VpcSettings"

    # Information about the RadiusSettings object server configuration.
    member radius_settings : AWS::DirectoryService::RadiusSettings, "RadiusSettings"

    # The status of the RADIUS server.
    member radius_status : (AWS::DirectoryService::RadiusStatus | ::String), "RadiusStatus", converter: AWS::DirectoryService::Converters::RadiusStatus

    # Network type of the directory in the directory owner account.
    member network_type : (AWS::DirectoryService::NetworkType | ::String), "NetworkType", converter: AWS::DirectoryService::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", dns_ip_addrs="
      @dns_ip_addrs.inspect(io)
      io << ", dns_ipv6_addrs="
      @dns_ipv6_addrs.inspect(io)
      io << ", vpc_settings="
      @vpc_settings.inspect(io)
      io << ", radius_settings="
      io << "[REDACTED]"
      io << ", radius_status="
      @radius_status.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::RadiusAuthenticationProtocol, RadiusAuthenticationProtocol,
    {Pap, "PAP", ""},
    {Chap, "CHAP", ""},
    {Mschapv1, "MS-CHAPv1", ""},
    {Mschapv2, "MS-CHAPv2", ""},
  )

  # Contains information about a Remote Authentication Dial In User Service
  # (RADIUS) server.
  class RadiusSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fully qualified domain name (FQDN) or IP addresses of the RADIUS
    # server endpoints, or the FQDN or IP addresses of your RADIUS server
    # load balancer.
    member radius_servers : ::Array(::String), "RadiusServers"

    # The IPv6 addresses of the RADIUS server endpoints or RADIUS server
    # load balancer.
    member radius_servers_ipv6 : ::Array(::String), "RadiusServersIpv6"

    # The port that your RADIUS server is using for communications. Your
    # self-managed network must allow inbound traffic over this port from
    # the Directory Service servers.
    member radius_port : ::Int32, "RadiusPort"

    # The amount of time, in seconds, to wait for the RADIUS server to
    # respond.
    member radius_timeout : ::Int32, "RadiusTimeout"

    # The maximum number of times that communication with the RADIUS server
    # is retried after the initial attempt.
    member radius_retries : ::Int32, "RadiusRetries", default: 0

    # Required for enabling RADIUS on the directory.
    member shared_secret : ::String, "SharedSecret"

    # The protocol specified for your RADIUS endpoints.
    member authentication_protocol : (AWS::DirectoryService::RadiusAuthenticationProtocol | ::String), "AuthenticationProtocol", converter: AWS::DirectoryService::Converters::RadiusAuthenticationProtocol

    # Not currently used.
    member display_label : ::String, "DisplayLabel"

    # Not currently used.
    member use_same_username : ::Bool, "UseSameUsername", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " radius_servers="
      @radius_servers.inspect(io)
      io << ", radius_servers_ipv6="
      @radius_servers_ipv6.inspect(io)
      io << ", radius_port="
      @radius_port.inspect(io)
      io << ", radius_timeout="
      @radius_timeout.inspect(io)
      io << ", radius_retries="
      @radius_retries.inspect(io)
      io << ", shared_secret="
      io << "[REDACTED]"
      io << ", authentication_protocol="
      @authentication_protocol.inspect(io)
      io << ", display_label="
      @display_label.inspect(io)
      io << ", use_same_username="
      @use_same_username.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::RadiusStatus, RadiusStatus,
    {Creating, "Creating", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # The replicated Region information for a directory.
  class RegionDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    # The name of the Region. For example, `us-east-1`.
    member region_name : ::String, "RegionName"

    # Specifies whether the Region is the primary Region or an additional
    # Region.
    member region_type : (AWS::DirectoryService::RegionType | ::String), "RegionType", converter: AWS::DirectoryService::Converters::RegionType

    # The status of the replication process for the specified Region.
    member status : (AWS::DirectoryService::DirectoryStage | ::String), "Status", converter: AWS::DirectoryService::Converters::DirectoryStage

    member vpc_settings : AWS::DirectoryService::DirectoryVpcSettings, "VpcSettings"

    # The desired number of domain controllers in the specified Region for
    # the specified directory.
    member desired_number_of_domain_controllers : ::Int32, "DesiredNumberOfDomainControllers"

    # Specifies when the Region replication began.
    member launch_time : ::Time, "LaunchTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Region status was last updated.
    member status_last_updated_date_time : ::Time, "StatusLastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Region description was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct RegionLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # You have reached the limit for maximum number of simultaneous Region
  # replications per directory.
  class RegionLimitExceededException < ServiceError
    cbor_error RegionLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::RegionType, RegionType,
    {Primary, "Primary", ""},
    {Additional, "Additional", ""},
  )

  # Provides information about the Regions that are configured for
  # multi-Region replication.
  class RegionsInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Region where the Managed Microsoft AD directory was originally
    # created.
    member primary_region : ::String, "PrimaryRegion"

    # Lists the Regions where the directory has been replicated, excluding
    # the primary Region.
    member additional_regions : ::Array(::String), "AdditionalRegions"

    define_shape_methods
  end

  class RegisterCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The certificate PEM string that needs to be registered.
    member certificate_data : ::String, "CertificateData", required: true

    # The function that the registered certificate performs. Valid values
    # include `ClientLDAPS` or `ClientCertAuth`. The default value is
    # `ClientLDAPS`.
    member type_ : (AWS::DirectoryService::CertificateType | ::String), "Type", converter: AWS::DirectoryService::Converters::CertificateType

    # A `ClientCertAuthSettings` object that contains client certificate
    # authentication settings.
    member client_cert_auth_settings : AWS::DirectoryService::ClientCertAuthSettings, "ClientCertAuthSettings"

    define_shape_methods
  end

  class RegisterCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the certificate.
    member certificate_id : ::String, "CertificateId"

    define_shape_methods
  end

  # Registers a new event topic.
  class RegisterEventTopicRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Directory ID that will publish status messages to the Amazon SNS
    # topic.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The Amazon SNS topic name to which the directory will publish status
    # messages. This Amazon SNS topic must be in the same region as the
    # specified Directory ID.
    member topic_name : ::String, "TopicName", required: true

    define_shape_methods
  end

  # The result of a RegisterEventTopic request.
  class RegisterEventTopicResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class RejectSharedDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the shared directory in the directory consumer account.
    # This identifier is different for each directory owner account.
    member shared_directory_id : ::String, "SharedDirectoryId", required: true

    define_shape_methods
  end

  class RejectSharedDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the shared directory in the directory consumer account.
    member shared_directory_id : ::String, "SharedDirectoryId"

    define_shape_methods
  end

  class RemoveIpRoutesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) of the directory from which you want to remove the IP
    # addresses.
    member directory_id : ::String, "DirectoryId", required: true

    # IP address blocks that you want to remove.
    member cidr_ips : ::Array(::String), "CidrIps"

    # IPv6 address blocks that you want to remove.
    member cidr_ipv6s : ::Array(::String), "CidrIpv6s"

    define_shape_methods
  end

  class RemoveIpRoutesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class RemoveRegionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which you want to remove Region
    # replication.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class RemoveRegionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class RemoveTagsFromResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier (ID) of the directory from which to remove the tag.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The tag key (name) of the tag to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class RemoveTagsFromResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::ReplicationScope, ReplicationScope,
    {Domain, "Domain", ""},
  )

  class ResetUserPasswordRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the Managed Microsoft AD or Simple AD directory in which
    # the user resides.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The user name of the user whose password will be reset.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The new password that will be reset.
    member new_password : ::String, "NewPassword", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", new_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ResetUserPasswordResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # An object representing the inputs for the RestoreFromSnapshot operation.
  class RestoreFromSnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the snapshot to restore from.
    member snapshot_id : ::String, "SnapshotId", required: true

    define_shape_methods
  end

  # Contains the results of the RestoreFromSnapshot operation.
  class RestoreFromSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Information about a schema extension.
  class SchemaExtensionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory to which the schema extension is
    # applied.
    member directory_id : ::String, "DirectoryId"

    # The identifier of the schema extension.
    member schema_extension_id : ::String, "SchemaExtensionId"

    # A description of the schema extension.
    member description : ::String, "Description"

    # The current status of the schema extension.
    member schema_extension_status : (AWS::DirectoryService::SchemaExtensionStatus | ::String), "SchemaExtensionStatus", converter: AWS::DirectoryService::Converters::SchemaExtensionStatus

    # The reason for the `SchemaExtensionStatus`.
    member schema_extension_status_reason : ::String, "SchemaExtensionStatusReason"

    # The date and time that the schema extension started being applied to
    # the directory.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the schema extension was completed.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::SchemaExtensionStatus, SchemaExtensionStatus,
    {Initializing, "Initializing", ""},
    {CreatingSnapshot, "CreatingSnapshot", ""},
    {UpdatingSchema, "UpdatingSchema", ""},
    {Replicating, "Replicating", ""},
    {CancelInProgress, "CancelInProgress", ""},
    {RollbackInProgress, "RollbackInProgress", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
    {Completed, "Completed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::SelectiveAuth, SelectiveAuth,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  struct ServiceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # An exception has occurred in Directory Service.
  class ServiceException < ServiceError
    cbor_error ServiceExceptionPayload, message: message
  end

  # Contains information about the configurable settings for a directory.
  class Setting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the directory setting. For example:
    #
    # `TLS_1_0`
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the directory setting for which to retrieve information.
    # For example, for `TLS_1_0`, the valid values are: `Enable` and
    # `Disable`.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Contains information about the specified configurable setting for a
  # directory.
  class SettingEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type, or category, of a directory setting. Similar settings have
    # the same type. For example, `Protocol`, `Cipher`, or
    # `Certificate-Based Authentication`.
    member type_ : ::String, "Type"

    # The name of the directory setting. For example:
    #
    # `TLS_1_0`
    member name : ::String, "Name"

    # The valid range of values for the directory setting. These values
    # depend on the `DataType` of your directory.
    member allowed_values : ::String, "AllowedValues"

    # The value of the directory setting that is applied to the directory.
    member applied_value : ::String, "AppliedValue"

    # The value that was last requested for the directory setting.
    member requested_value : ::String, "RequestedValue"

    # The overall status of the request to update the directory setting
    # request. If the directory setting is deployed in more than one region,
    # and the request fails in any region, the overall status is `Failed`.
    member request_status : (AWS::DirectoryService::DirectoryConfigurationStatus | ::String), "RequestStatus", converter: AWS::DirectoryService::Converters::DirectoryConfigurationStatus

    # Details about the status of the request to update the directory
    # setting. If the directory setting is deployed in more than one region,
    # status is returned for the request in each region where the setting is
    # deployed.
    member request_detailed_status : ::Hash(::String, (AWS::DirectoryService::DirectoryConfigurationStatus | ::String)), "RequestDetailedStatus", converter: ::JSON::HashValueConverter(AWS::DirectoryService::Converters::DirectoryConfigurationStatus)

    # The last status message for the directory status request.
    member request_status_message : ::String, "RequestStatusMessage"

    # The date and time when the directory setting was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the request to update a directory setting was
    # last submitted.
    member last_requested_date_time : ::Time, "LastRequestedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The data type of a directory setting. This is used to define the
    # `AllowedValues` of a setting. For example a data type can be
    # `Boolean`, `DurationInSeconds`, or `Enum`.
    member data_type : ::String, "DataType"

    define_shape_methods
  end

  class ShareDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the Managed Microsoft AD directory that you want to
    # share with other Amazon Web Services accounts.
    member directory_id : ::String, "DirectoryId", required: true

    # A directory share request that is sent by the directory owner to the
    # directory consumer. The request includes a typed message to help the
    # directory consumer administrator determine whether to approve or
    # reject the share invitation.
    member share_notes : ::String, "ShareNotes"

    # **Required.**
    # Identifier for the directory consumer account with whom the directory
    # is to be shared.
    member share_target : AWS::DirectoryService::ShareTarget, "ShareTarget", required: true

    # **Required.**
    # The method used when sharing a directory to determine whether the
    # directory should be shared within your Amazon Web Services
    # organization (`ORGANIZATIONS`) or with any Amazon Web Services account
    # by sending a directory sharing request (`HANDSHAKE`).
    member share_method : (AWS::DirectoryService::ShareMethod | ::String), "ShareMethod", converter: AWS::DirectoryService::Converters::ShareMethod, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", share_notes="
      io << "[REDACTED]"
      io << ", share_target="
      @share_target.inspect(io)
      io << ", share_method="
      @share_method.inspect(io)
      io << ">"
    end
  end

  class ShareDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the directory that is stored in the directory consumer
    # account that is shared from the specified directory (`DirectoryId`).
    member shared_directory_id : ::String, "SharedDirectoryId"

    define_shape_methods
  end

  struct ShareLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum number of Amazon Web Services accounts that you can share
  # with this directory has been reached.
  class ShareLimitExceededException < ServiceError
    cbor_error ShareLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::ShareMethod, ShareMethod,
    {Organizations, "ORGANIZATIONS", ""},
    {Handshake, "HANDSHAKE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::ShareStatus, ShareStatus,
    {Shared, "Shared", ""},
    {PendingAcceptance, "PendingAcceptance", ""},
    {Rejected, "Rejected", ""},
    {Rejecting, "Rejecting", ""},
    {RejectFailed, "RejectFailed", ""},
    {Sharing, "Sharing", ""},
    {ShareFailed, "ShareFailed", ""},
    {Deleted, "Deleted", ""},
    {Deleting, "Deleting", ""},
  )

  # Identifier that contains details about the directory consumer account.
  class ShareTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory consumer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # Type of identifier to be used in the `Id` field.
    member type_ : (AWS::DirectoryService::TargetType | ::String), "Type", converter: AWS::DirectoryService::Converters::TargetType, required: true

    define_shape_methods
  end

  # Details about the shared directory in the directory owner account for
  # which the share request in the directory consumer account has been
  # accepted.
  class SharedDirectory
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the directory owner account, which contains the
    # directory that has been shared to the consumer account.
    member owner_account_id : ::String, "OwnerAccountId"

    # Identifier of the directory in the directory owner account.
    member owner_directory_id : ::String, "OwnerDirectoryId"

    # The method used when sharing a directory to determine whether the
    # directory should be shared within your Amazon Web Services
    # organization (`ORGANIZATIONS`) or with any Amazon Web Services account
    # by sending a shared directory request (`HANDSHAKE`).
    member share_method : (AWS::DirectoryService::ShareMethod | ::String), "ShareMethod", converter: AWS::DirectoryService::Converters::ShareMethod

    # Identifier of the directory consumer account that has access to the
    # shared directory (`OwnerDirectoryId`) in the directory owner account.
    member shared_account_id : ::String, "SharedAccountId"

    # Identifier of the shared directory in the directory consumer account.
    # This identifier is different for each directory owner account.
    member shared_directory_id : ::String, "SharedDirectoryId"

    # Current directory status of the shared Managed Microsoft AD directory.
    member share_status : (AWS::DirectoryService::ShareStatus | ::String), "ShareStatus", converter: AWS::DirectoryService::Converters::ShareStatus

    # A directory share request that is sent by the directory owner to the
    # directory consumer. The request includes a typed message to help the
    # directory consumer administrator determine whether to approve or
    # reject the share invitation.
    member share_notes : ::String, "ShareNotes"

    # The date and time that the shared directory was created.
    member created_date_time : ::Time, "CreatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the shared directory was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " owner_account_id="
      @owner_account_id.inspect(io)
      io << ", owner_directory_id="
      @owner_directory_id.inspect(io)
      io << ", share_method="
      @share_method.inspect(io)
      io << ", shared_account_id="
      @shared_account_id.inspect(io)
      io << ", shared_directory_id="
      @shared_directory_id.inspect(io)
      io << ", share_status="
      @share_status.inspect(io)
      io << ", share_notes="
      io << "[REDACTED]"
      io << ", created_date_time="
      @created_date_time.inspect(io)
      io << ", last_updated_date_time="
      @last_updated_date_time.inspect(io)
      io << ">"
    end
  end

  # Describes a directory snapshot.
  class Snapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The directory identifier.
    member directory_id : ::String, "DirectoryId"

    # The snapshot identifier.
    member snapshot_id : ::String, "SnapshotId"

    # The snapshot type.
    member type_ : (AWS::DirectoryService::SnapshotType | ::String), "Type", converter: AWS::DirectoryService::Converters::SnapshotType

    # The descriptive name of the snapshot.
    member name : ::String, "Name"

    # The snapshot status.
    member status : (AWS::DirectoryService::SnapshotStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::SnapshotStatus

    # The date and time that the snapshot was taken.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct SnapshotLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum number of manual snapshots for the directory has been
  # reached. You can use the GetSnapshotLimits operation to determine the
  # snapshot limits for a directory.
  class SnapshotLimitExceededException < ServiceError
    cbor_error SnapshotLimitExceededExceptionPayload, message: message
  end

  # Contains manual snapshot limit information for a directory.
  class SnapshotLimits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of manual snapshots allowed.
    member manual_snapshots_limit : ::Int32, "ManualSnapshotsLimit"

    # The current number of manual snapshots of the directory.
    member manual_snapshots_current_count : ::Int32, "ManualSnapshotsCurrentCount"

    # Indicates if the manual snapshot limit has been reached.
    member manual_snapshots_limit_reached : ::Bool, "ManualSnapshotsLimitReached", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::SnapshotStatus, SnapshotStatus,
    {Creating, "Creating", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::SnapshotType, SnapshotType,
    {Auto, "Auto", ""},
    {Manual, "Manual", ""},
  )

  class StartADAssessmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configuration parameters for the directory assessment, including DNS
    # server information, domain name, Amazon VPC subnet, and Amazon Web
    # Services System Manager managed node details.
    member assessment_configuration : AWS::DirectoryService::AssessmentConfiguration, "AssessmentConfiguration"

    # The identifier of the directory for which to perform the assessment.
    # This should be an existing directory. If the assessment is not for an
    # existing directory, this parameter should be omitted.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  class StartADAssessmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the newly started directory assessment. Use
    # this identifier to monitor assessment progress and retrieve results.
    member assessment_id : ::String, "AssessmentId"

    define_shape_methods
  end

  class StartSchemaExtensionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which the schema extension will be
    # applied to.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # If true, creates a snapshot of the directory before applying the
    # schema extension.
    member create_snapshot_before_schema_extension : ::Bool, "CreateSnapshotBeforeSchemaExtension", required: true

    # **Required.**
    # The LDIF file represented as a string. To construct the LdifContent
    # string, precede each line as it would be formatted in an ldif file
    # with \n. See the example request below for more details. The file size
    # can be no larger than 1MB.
    member ldif_content : ::String, "LdifContent", required: true

    # **Required.**
    # A description of the schema extension.
    member description : ::String, "Description", required: true

    define_shape_methods
  end

  class StartSchemaExtensionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the schema extension that will be applied.
    member schema_extension_id : ::String, "SchemaExtensionId"

    define_shape_methods
  end

  # Metadata assigned to a directory consisting of a key-value pair.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Required name of the tag. The string value can be Unicode characters
    # and cannot be prefixed with "aws:". The string can contain only the
    # set of Unicode letters, digits, white-space, '_', '.', '/', '=', '+',
    # '-', ':', '@'(Java regex: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member key : ::String, "Key", required: true

    # **Required.**
    # The optional value of the tag. The string value can be Unicode
    # characters. The string can contain only the set of Unicode letters,
    # digits, white-space, '_', '.', '/', '=', '+', '-', ':', '@' (Java
    # regex: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct TagLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The maximum allowed number of tags was exceeded.
  class TagLimitExceededException < ServiceError
    cbor_error TagLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::TargetType, TargetType,
    {Account, "ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::TopicStatus, TopicStatus,
    {Registered, "Registered", ""},
    {TopicNotFound, "Topic not found", ""},
    {Failed, "Failed", ""},
    {Deleted, "Deleted", ""},
  )

  # Describes a trust relationship between an Managed Microsoft AD directory
  # and an external domain.
  class Trust
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Directory ID of the Amazon Web Services directory involved in the
    # trust relationship.
    member directory_id : ::String, "DirectoryId"

    # The unique ID of the trust relationship.
    member trust_id : ::String, "TrustId"

    # The Fully Qualified Domain Name (FQDN) of the external domain involved
    # in the trust relationship.
    member remote_domain_name : ::String, "RemoteDomainName"

    # The trust relationship type. `Forest` is the default.
    member trust_type : (AWS::DirectoryService::TrustType | ::String), "TrustType", converter: AWS::DirectoryService::Converters::TrustType

    # The trust relationship direction.
    member trust_direction : (AWS::DirectoryService::TrustDirection | ::String), "TrustDirection", converter: AWS::DirectoryService::Converters::TrustDirection

    # The trust relationship state.
    member trust_state : (AWS::DirectoryService::TrustState | ::String), "TrustState", converter: AWS::DirectoryService::Converters::TrustState

    # The date and time that the trust relationship was created.
    member created_date_time : ::Time, "CreatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the trust relationship was last updated.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the TrustState was last updated.
    member state_last_updated_date_time : ::Time, "StateLastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the TrustState.
    member trust_state_reason : ::String, "TrustStateReason"

    # Current state of selective authentication for the trust.
    member selective_auth : (AWS::DirectoryService::SelectiveAuth | ::String), "SelectiveAuth", converter: AWS::DirectoryService::Converters::SelectiveAuth

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::TrustDirection, TrustDirection,
    {OneWayOutgoing, "One-Way: Outgoing", ""},
    {OneWayIncoming, "One-Way: Incoming", ""},
    {TwoWay, "Two-Way", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::TrustState, TrustState,
    {Creating, "Creating", ""},
    {Created, "Created", ""},
    {Verifying, "Verifying", ""},
    {VerifyFailed, "VerifyFailed", ""},
    {Verified, "Verified", ""},
    {Updating, "Updating", ""},
    {UpdateFailed, "UpdateFailed", ""},
    {Updated, "Updated", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::TrustType, TrustType,
    {Forest, "Forest", ""},
    {External, "External", ""},
  )

  class UnshareDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Managed Microsoft AD directory that you want to
    # stop sharing.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # Identifier for the directory consumer account with whom the directory
    # has to be unshared.
    member unshare_target : AWS::DirectoryService::UnshareTarget, "UnshareTarget", required: true

    define_shape_methods
  end

  class UnshareDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the directory stored in the directory consumer account
    # that is to be unshared from the specified directory (`DirectoryId`).
    member shared_directory_id : ::String, "SharedDirectoryId"

    define_shape_methods
  end

  # Identifier that contains details about the directory consumer account
  # with whom the directory is being unshared.
  class UnshareTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory consumer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # Type of identifier to be used in the *Id* field.
    member type_ : (AWS::DirectoryService::TargetType | ::String), "Type", converter: AWS::DirectoryService::Converters::TargetType, required: true

    define_shape_methods
  end

  struct UnsupportedOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The operation is not supported.
  class UnsupportedOperationException < ServiceError
    cbor_error UnsupportedOperationExceptionPayload, message: message
  end

  struct UnsupportedSettingsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The specified directory setting is not supported.
  class UnsupportedSettingsException < ServiceError
    cbor_error UnsupportedSettingsExceptionPayload, message: message
  end

  # Updates a conditional forwarder.
  class UpdateConditionalForwarderRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory ID of the Amazon Web Services directory for which to
    # update the conditional forwarder.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the remote domain with which
    # you will set up a trust relationship.
    member remote_domain_name : ::String, "RemoteDomainName", required: true

    # The updated IP addresses of the remote DNS server associated with the
    # conditional forwarder.
    member dns_ip_addrs : ::Array(::String), "DnsIpAddrs"

    # The updated IPv6 addresses of the remote DNS server associated with
    # the conditional forwarder.
    member dns_ipv6_addrs : ::Array(::String), "DnsIpv6Addrs"

    define_shape_methods
  end

  # The result of an UpdateConditionalForwarder request.
  class UpdateConditionalForwarderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateDirectorySetupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory to update.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The type of update to perform on the directory.
    member update_type : (AWS::DirectoryService::UpdateType | ::String), "UpdateType", converter: AWS::DirectoryService::Converters::UpdateType, required: true

    # Operating system configuration to apply during the directory update
    # operation.
    member os_update_settings : AWS::DirectoryService::OSUpdateSettings, "OSUpdateSettings"

    # Directory size configuration to apply during the update operation.
    member directory_size_update_settings : AWS::DirectoryService::DirectorySizeUpdateSettings, "DirectorySizeUpdateSettings"

    # Network configuration to apply during the directory update operation.
    member network_update_settings : AWS::DirectoryService::NetworkUpdateSettings, "NetworkUpdateSettings"

    # Specifies whether to create a directory snapshot before performing the
    # update.
    member create_snapshot_before_update : ::Bool, "CreateSnapshotBeforeUpdate"

    define_shape_methods
  end

  class UpdateDirectorySetupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateHybridADRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the hybrid directory to update.
    member directory_id : ::String, "DirectoryId", required: true

    # We create a hybrid directory administrator account when we create a
    # hybrid directory. Use `HybridAdministratorAccountUpdate` to recover
    # the hybrid directory administrator account if you have deleted it.
    #
    # To recover your hybrid directory administrator account, we need
    # temporary access to a user in your self-managed AD with administrator
    # permissions in the form of a secret from Amazon Web Services Secrets
    # Manager. We use these credentials once during recovery and don't store
    # them.
    #
    # If your hybrid directory administrator account exists, then you
    # don’t need to use `HybridAdministratorAccountUpdate`, even if you
    # have updated your self-managed AD administrator user.
    member hybrid_administrator_account_update : AWS::DirectoryService::HybridAdministratorAccountUpdate, "HybridAdministratorAccountUpdate"

    # Updates to the self-managed AD configuration, including DNS server IP
    # addresses and Amazon Web Services System Manager managed node
    # identifiers.
    member self_managed_instances_settings : AWS::DirectoryService::HybridCustomerInstancesSettings, "SelfManagedInstancesSettings"

    define_shape_methods
  end

  class UpdateHybridADResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the updated hybrid directory.
    member directory_id : ::String, "DirectoryId"

    # The identifier of the assessment performed to validate the update
    # configuration. This assessment ensures the updated settings are
    # compatible with your environment.
    member assessment_id : ::String, "AssessmentId"

    define_shape_methods
  end

  # An entry of update information related to a requested update type.
  class UpdateInfoEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Region.
    member region : ::String, "Region"

    # The status of the update performed on the directory.
    member status : (AWS::DirectoryService::UpdateStatus | ::String), "Status", converter: AWS::DirectoryService::Converters::UpdateStatus

    # The reason for the current status of the update type activity.
    member status_reason : ::String, "StatusReason"

    # This specifies if the update was initiated by the customer or by the
    # service team.
    member initiated_by : ::String, "InitiatedBy"

    # The new value of the target setting.
    member new_value : AWS::DirectoryService::UpdateValue, "NewValue"

    # The old value of the target setting.
    member previous_value : AWS::DirectoryService::UpdateValue, "PreviousValue"

    # The start time of the `UpdateDirectorySetup` for the particular type.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The last updated date and time of a particular directory setting.
    member last_updated_date_time : ::Time, "LastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateNumberOfDomainControllersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the directory to which the domain controllers will be
    # added or removed.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The number of domain controllers desired in the directory.
    member desired_number : ::Int32, "DesiredNumber", required: true

    define_shape_methods
  end

  class UpdateNumberOfDomainControllersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Contains the inputs for the UpdateRadius operation.
  class UpdateRadiusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to update the RADIUS server
    # information.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # A RadiusSettings object that contains information about the RADIUS
    # server.
    member radius_settings : AWS::DirectoryService::RadiusSettings, "RadiusSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", radius_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the results of the UpdateRadius operation.
  class UpdateRadiusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory for which to update settings.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The list of Setting objects.
    member settings : ::Array(AWS::DirectoryService::Setting), "Settings", required: true

    define_shape_methods
  end

  class UpdateSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::UpdateStatus, UpdateStatus,
    {Updated, "Updated", ""},
    {Updating, "Updating", ""},
    {UpdateFailed, "UpdateFailed", ""},
  )

  class UpdateTrustRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifier of the trust relationship.
    member trust_id : ::String, "TrustId", required: true

    # Updates selective authentication for the trust.
    member selective_auth : (AWS::DirectoryService::SelectiveAuth | ::String), "SelectiveAuth", converter: AWS::DirectoryService::Converters::SelectiveAuth

    define_shape_methods
  end

  class UpdateTrustResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member request_id : ::String, "RequestId"

    # Identifier of the trust relationship.
    member trust_id : ::String, "TrustId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryService::UpdateType, UpdateType,
    {Os, "OS", ""},
    {Network, "NETWORK", ""},
    {Size, "SIZE", ""},
  )

  # The value for a given type of `UpdateSettings`.
  class UpdateValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The OS update related settings.
    member os_update_settings : AWS::DirectoryService::OSUpdateSettings, "OSUpdateSettings"

    define_shape_methods
  end

  struct UserDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The user provided a username that does not exist in your directory.
  class UserDoesNotExistException < ServiceError
    cbor_error UserDoesNotExistExceptionPayload, message: message
  end

  # Initiates the verification of an existing trust relationship between an
  # Managed Microsoft AD directory and an external domain.
  class VerifyTrustRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique Trust ID of the trust relationship to verify.
    member trust_id : ::String, "TrustId", required: true

    define_shape_methods
  end

  # Result of a VerifyTrust request.
  class VerifyTrustResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique Trust ID of the trust relationship that was verified.
    member trust_id : ::String, "TrustId"

    define_shape_methods
  end
end
