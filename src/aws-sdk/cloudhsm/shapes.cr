require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudHSM
  class AddTagsToResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS CloudHSM resource to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # One or more tags.
    member tag_list : ::Array(AWS::CloudHSM::Tag), "TagList", required: true

    define_shape_methods
  end

  class AddTagsToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the operation.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSM::ClientVersion, ClientVersion,
    {FiveOne, "5.1", ""},
    {FiveThree, "5.3", ""},
  )

  struct CloudHsmInternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the error.
    member message : ::String, "message"

    # Indicates if the action can be retried.
    member retryable : ::Bool, "retryable"

    define_shape_methods
  end

  # Indicates that an internal error occurred.
  class CloudHsmInternalException < ServiceError
    json_error CloudHsmInternalExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSM::CloudHsmObjectState, CloudHsmObjectState,
    {Ready, "READY", ""},
    {Updating, "UPDATING", ""},
    {Degraded, "DEGRADED", ""},
  )

  struct CloudHsmServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the error.
    member message : ::String, "message"

    # Indicates if the action can be retried.
    member retryable : ::Bool, "retryable"

    define_shape_methods
  end

  # Indicates that an exception occurred in the AWS CloudHSM service.
  class CloudHsmServiceException < ServiceError
    json_error CloudHsmServiceExceptionPayload, message: message, message_key: "message"
  end

  # Contains the inputs for the CreateHapgRequest action.
  class CreateHapgRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The label of the new high-availability partition group.
    member label : ::String, "Label", required: true

    define_shape_methods
  end

  # Contains the output of the CreateHAPartitionGroup action.
  class CreateHapgResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the high-availability partition group.
    member hapg_arn : ::String, "HapgArn"

    define_shape_methods
  end

  # Contains the inputs for the `CreateHsm` operation.
  class CreateHsmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the subnet in your VPC in which to place the HSM.
    member subnet_id : ::String, "SubnetId", required: true

    # **Required.**
    # The SSH public key to install on the HSM.
    member ssh_key : ::String, "SshKey", required: true

    # The IP address to assign to the HSM's ENI.
    #
    # If an IP address is not specified, an IP address will be randomly
    # chosen from the CIDR range of the subnet.
    member eni_ip : ::String, "EniIp"

    # **Required.**
    # The ARN of an IAM role to enable the AWS CloudHSM service to allocate
    # an ENI on your behalf.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # The external ID from `IamRoleArn`, if present.
    member external_id : ::String, "ExternalId"

    # **Required.**
    member subscription_type : (AWS::CloudHSM::SubscriptionType | ::String), "SubscriptionType", converter: AWS::CloudHSM::Converters::SubscriptionType, required: true

    # A user-defined token to ensure idempotence. Subsequent calls to this
    # operation with the same token will be ignored.
    member client_token : ::String, "ClientToken"

    # The IP address for the syslog monitoring server. The AWS CloudHSM
    # service only supports one syslog monitoring server.
    member syslog_ip : ::String, "SyslogIp"

    define_shape_methods
  end

  # Contains the output of the `CreateHsm` operation.
  class CreateHsmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the HSM.
    member hsm_arn : ::String, "HsmArn"

    define_shape_methods
  end

  # Contains the inputs for the CreateLunaClient action.
  class CreateLunaClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label for the client.
    member label : ::String, "Label"

    # **Required.**
    # The contents of a Base64-Encoded X.509 v3 certificate to be installed
    # on the HSMs used by this client.
    member certificate : ::String, "Certificate", required: true

    define_shape_methods
  end

  # Contains the output of the CreateLunaClient action.
  class CreateLunaClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the client.
    member client_arn : ::String, "ClientArn"

    define_shape_methods
  end

  # Contains the inputs for the DeleteHapg action.
  class DeleteHapgRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the high-availability partition group to delete.
    member hapg_arn : ::String, "HapgArn", required: true

    define_shape_methods
  end

  # Contains the output of the DeleteHapg action.
  class DeleteHapgResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  # Contains the inputs for the DeleteHsm operation.
  class DeleteHsmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the HSM to delete.
    member hsm_arn : ::String, "HsmArn", required: true

    define_shape_methods
  end

  # Contains the output of the DeleteHsm operation.
  class DeleteHsmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the operation.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  class DeleteLunaClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the client to delete.
    member client_arn : ::String, "ClientArn", required: true

    define_shape_methods
  end

  class DeleteLunaClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  # Contains the inputs for the DescribeHapg action.
  class DescribeHapgRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the high-availability partition group to describe.
    member hapg_arn : ::String, "HapgArn", required: true

    define_shape_methods
  end

  # Contains the output of the DescribeHapg action.
  class DescribeHapgResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the high-availability partition group.
    member hapg_arn : ::String, "HapgArn"

    # The serial number of the high-availability partition group.
    member hapg_serial : ::String, "HapgSerial"

    member hsms_last_action_failed : ::Array(::String), "HsmsLastActionFailed"

    member hsms_pending_deletion : ::Array(::String), "HsmsPendingDeletion"

    member hsms_pending_registration : ::Array(::String), "HsmsPendingRegistration"

    # The label for the high-availability partition group.
    member label : ::String, "Label"

    # The date and time the high-availability partition group was last
    # modified.
    member last_modified_timestamp : ::String, "LastModifiedTimestamp"

    # The list of partition serial numbers that belong to the
    # high-availability partition group.
    member partition_serial_list : ::Array(::String), "PartitionSerialList"

    # The state of the high-availability partition group.
    member state : (AWS::CloudHSM::CloudHsmObjectState | ::String), "State", converter: AWS::CloudHSM::Converters::CloudHsmObjectState

    define_shape_methods
  end

  # Contains the inputs for the DescribeHsm operation.
  class DescribeHsmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the HSM. Either the `HsmArn` or the `SerialNumber`
    # parameter must be specified.
    member hsm_arn : ::String, "HsmArn"

    # The serial number of the HSM. Either the `HsmArn` or the
    # `HsmSerialNumber` parameter must be specified.
    member hsm_serial_number : ::String, "HsmSerialNumber"

    define_shape_methods
  end

  # Contains the output of the DescribeHsm operation.
  class DescribeHsmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the HSM.
    member hsm_arn : ::String, "HsmArn"

    # The status of the HSM.
    member status : (AWS::CloudHSM::HsmStatus | ::String), "Status", converter: AWS::CloudHSM::Converters::HsmStatus

    # Contains additional information about the status of the HSM.
    member status_details : ::String, "StatusDetails"

    # The Availability Zone that the HSM is in.
    member availability_zone : ::String, "AvailabilityZone"

    # The identifier of the elastic network interface (ENI) attached to the
    # HSM.
    member eni_id : ::String, "EniId"

    # The IP address assigned to the HSM's ENI.
    member eni_ip : ::String, "EniIp"

    member subscription_type : (AWS::CloudHSM::SubscriptionType | ::String), "SubscriptionType", converter: AWS::CloudHSM::Converters::SubscriptionType

    # The subscription start date.
    member subscription_start_date : ::String, "SubscriptionStartDate"

    # The subscription end date.
    member subscription_end_date : ::String, "SubscriptionEndDate"

    # The identifier of the VPC that the HSM is in.
    member vpc_id : ::String, "VpcId"

    # The identifier of the subnet that the HSM is in.
    member subnet_id : ::String, "SubnetId"

    # The ARN of the IAM role assigned to the HSM.
    member iam_role_arn : ::String, "IamRoleArn"

    # The serial number of the HSM.
    member serial_number : ::String, "SerialNumber"

    # The name of the HSM vendor.
    member vendor_name : ::String, "VendorName"

    # The HSM model type.
    member hsm_type : ::String, "HsmType"

    # The HSM software version.
    member software_version : ::String, "SoftwareVersion"

    # The public SSH key.
    member ssh_public_key : ::String, "SshPublicKey"

    # The date and time that the SSH key was last updated.
    member ssh_key_last_updated : ::String, "SshKeyLastUpdated"

    # The URI of the certificate server.
    member server_cert_uri : ::String, "ServerCertUri"

    # The date and time that the server certificate was last updated.
    member server_cert_last_updated : ::String, "ServerCertLastUpdated"

    # The list of partitions on the HSM.
    member partitions : ::Array(::String), "Partitions"

    define_shape_methods
  end

  class DescribeLunaClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the client.
    member client_arn : ::String, "ClientArn"

    # The certificate fingerprint.
    member certificate_fingerprint : ::String, "CertificateFingerprint"

    define_shape_methods
  end

  class DescribeLunaClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the client.
    member client_arn : ::String, "ClientArn"

    # The certificate installed on the HSMs used by this client.
    member certificate : ::String, "Certificate"

    # The certificate fingerprint.
    member certificate_fingerprint : ::String, "CertificateFingerprint"

    # The date and time the client was last modified.
    member last_modified_timestamp : ::String, "LastModifiedTimestamp"

    # The label of the client.
    member label : ::String, "Label"

    define_shape_methods
  end

  class GetConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the client.
    member client_arn : ::String, "ClientArn", required: true

    # **Required.**
    # The client version.
    member client_version : (AWS::CloudHSM::ClientVersion | ::String), "ClientVersion", converter: AWS::CloudHSM::Converters::ClientVersion, required: true

    # **Required.**
    # A list of ARNs that identify the high-availability partition groups
    # that are associated with the client.
    member hapg_list : ::Array(::String), "HapgList", required: true

    define_shape_methods
  end

  class GetConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of credentials.
    member config_type : ::String, "ConfigType"

    # The chrystoki.conf configuration file.
    member config_file : ::String, "ConfigFile"

    # The certificate file containing the server.pem files of the HSMs.
    member config_cred : ::String, "ConfigCred"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudHSM::HsmStatus, HsmStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Updating, "UPDATING", ""},
    {Suspended, "SUSPENDED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Degraded, "DEGRADED", ""},
  )

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the error.
    member message : ::String, "message"

    # Indicates if the action can be retried.
    member retryable : ::Bool, "retryable"

    define_shape_methods
  end

  # Indicates that one or more of the request parameters are not valid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  # Contains the inputs for the ListAvailableZones action.
  class ListAvailableZonesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ListAvailableZonesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Availability Zones that have available AWS CloudHSM
    # capacity.
    member az_list : ::Array(::String), "AZList"

    define_shape_methods
  end

  class ListHapgsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `NextToken` value from a previous call to `ListHapgs`. Pass null
    # if this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHapgsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of high-availability partition groups.
    member hapg_list : ::Array(::String), "HapgList", required: true

    # If not null, more results are available. Pass this value to
    # `ListHapgs` to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHsmsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `NextToken` value from a previous call to `ListHsms`. Pass null if
    # this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the output of the `ListHsms` operation.
  class ListHsmsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ARNs that identify the HSMs.
    member hsm_list : ::Array(::String), "HsmList"

    # If not null, more results are available. Pass this value to `ListHsms`
    # to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLunaClientsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `NextToken` value from a previous call to `ListLunaClients`. Pass
    # null if this is the first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLunaClientsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of clients.
    member client_list : ::Array(::String), "ClientList", required: true

    # If not null, more results are available. Pass this to
    # `ListLunaClients` to retrieve the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS CloudHSM resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more tags.
    member tag_list : ::Array(AWS::CloudHSM::Tag), "TagList", required: true

    define_shape_methods
  end

  class ModifyHapgRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the high-availability partition group to modify.
    member hapg_arn : ::String, "HapgArn", required: true

    # The new label for the high-availability partition group.
    member label : ::String, "Label"

    # The list of partition serial numbers to make members of the
    # high-availability partition group.
    member partition_serial_list : ::Array(::String), "PartitionSerialList"

    define_shape_methods
  end

  class ModifyHapgResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the high-availability partition group.
    member hapg_arn : ::String, "HapgArn"

    define_shape_methods
  end

  # Contains the inputs for the ModifyHsm operation.
  class ModifyHsmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the HSM to modify.
    member hsm_arn : ::String, "HsmArn", required: true

    # The new identifier of the subnet that the HSM is in. The new subnet
    # must be in the same Availability Zone as the current subnet.
    member subnet_id : ::String, "SubnetId"

    # The new IP address for the elastic network interface (ENI) attached to
    # the HSM.
    #
    # If the HSM is moved to a different subnet, and an IP address is not
    # specified, an IP address will be randomly chosen from the CIDR range
    # of the new subnet.
    member eni_ip : ::String, "EniIp"

    # The new IAM role ARN.
    member iam_role_arn : ::String, "IamRoleArn"

    # The new external ID.
    member external_id : ::String, "ExternalId"

    # The new IP address for the syslog monitoring server. The AWS CloudHSM
    # service only supports one syslog monitoring server.
    member syslog_ip : ::String, "SyslogIp"

    define_shape_methods
  end

  # Contains the output of the ModifyHsm operation.
  class ModifyHsmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the HSM.
    member hsm_arn : ::String, "HsmArn"

    define_shape_methods
  end

  class ModifyLunaClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the client.
    member client_arn : ::String, "ClientArn", required: true

    # **Required.**
    # The new certificate for the client.
    member certificate : ::String, "Certificate", required: true

    define_shape_methods
  end

  class ModifyLunaClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the client.
    member client_arn : ::String, "ClientArn"

    define_shape_methods
  end

  class RemoveTagsFromResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS CloudHSM resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag key or keys to remove.
    #
    # Specify only the tag key to remove (not the value). To overwrite the
    # value for an existing tag, use AddTagsToResource.
    member tag_key_list : ::Array(::String), "TagKeyList", required: true

    define_shape_methods
  end

  class RemoveTagsFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the operation.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  # Specifies the type of subscription for the HSM.
  #
  # - **PRODUCTION** - The HSM is being used in a production environment.
  # - **TRIAL** - The HSM is being used in a product trial.
  ::AWS::Core.define_aws_enum(::AWS::CloudHSM::SubscriptionType, SubscriptionType,
    {Production, "PRODUCTION", ""},
  )

  # A key-value pair that identifies or specifies metadata about an AWS
  # CloudHSM resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end
end
