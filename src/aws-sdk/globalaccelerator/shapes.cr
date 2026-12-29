require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GlobalAccelerator
  # An accelerator is a complex type that includes one or more listeners
  # that process inbound connections and then direct 			traffic to one or
  # more endpoint groups, each of which includes endpoints, such as load
  # balancers.
  class Accelerator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the accelerator.
    member accelerator_arn : ::String, "AcceleratorArn"

    # The name of the accelerator. The name must contain only alphanumeric
    # characters or 			hyphens (-), and must not begin or end with a hyphen.
    member name : ::String, "Name"

    # The IP address type that an accelerator supports. For a standard
    # accelerator, the value can be IPV4 or DUAL_STACK.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # Indicates whether the accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, the accelerator cannot be deleted. If set
    # to false, accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    # The static IP addresses that Global Accelerator associates with the
    # accelerator.
    member ip_sets : ::Array(AWS::GlobalAccelerator::IpSet), "IpSets"

    # The Domain Name System (DNS) name that Global Accelerator creates that
    # points to an accelerator's static IPv4 addresses.
    #
    # The naming convention for the DNS name for an accelerator is the
    # following: A lowercase letter a, 			followed by a 16-character random
    # hexadecimal string, followed by .awsglobalaccelerator.com. For
    # example: 			a1234567890abcdef.awsglobalaccelerator.com.
    #
    # If you have a dual-stack accelerator, you also have a second DNS name,
    # `DualStackDnsName`, that points to both 			the A record and the AAAA
    # record for all four static addresses for the accelerator: two IPv4
    # addresses and two IPv6 addresses.
    #
    # For more information about the default DNS name, see [Support for DNS
    # addressing in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/dns-addressing-custom-domains.dns-addressing.html)
    # in the *Global Accelerator Developer Guide*.
    member dns_name : ::String, "DnsName"

    # Describes the deployment status of the accelerator.
    member status : (AWS::GlobalAccelerator::AcceleratorStatus | ::String), "Status", converter: AWS::GlobalAccelerator::Converters::AcceleratorStatus

    # The date and time that the accelerator was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the accelerator was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Domain Name System (DNS) name that Global Accelerator creates that
    # points to a dual-stack accelerator's four static IP addresses: 			two
    # IPv4 addresses and two IPv6 addresses.
    #
    # The naming convention for the dual-stack DNS name is the following: A
    # lowercase letter a, 			followed by a 16-character random hexadecimal
    # string, followed by .dualstack.awsglobalaccelerator.com. For example:
    # 			a1234567890abcdef.dualstack.awsglobalaccelerator.com.
    #
    # Note: Global Accelerator also assigns a default DNS name, `DnsName`,
    # to your accelerator that points just to the static IPv4 addresses.
    #
    # For more information, see [Support for DNS addressing in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-accelerators.html#about-accelerators.dns-addressing)
    # in the *Global Accelerator Developer Guide*.
    member dual_stack_dns_name : ::String, "DualStackDnsName"

    # A history of changes that you make to an accelerator in Global
    # Accelerator.
    member events : ::Array(AWS::GlobalAccelerator::AcceleratorEvent), "Events"

    define_shape_methods
  end

  # Attributes of an accelerator.
  class AcceleratorAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether flow logs are enabled. The default value is false.
    # If the value is true, 				`FlowLogsS3Bucket` and `FlowLogsS3Prefix`
    # must be specified.
    #
    # For more information, see [Flow
    # logs](https://docs.aws.amazon.com/global-accelerator/latest/dg/monitoring-global-accelerator.flow-logs.html)
    # in 		 the *Global Accelerator Developer Guide*.
    member flow_logs_enabled : ::Bool, "FlowLogsEnabled"

    # The name of the Amazon S3 bucket for the flow logs. Attribute is
    # required if `FlowLogsEnabled` is 		 `true`. The bucket must exist and
    # have a bucket policy that grants Global Accelerator permission to
    # write to the 			bucket.
    member flow_logs_s3_bucket : ::String, "FlowLogsS3Bucket"

    # The prefix for the location in the Amazon S3 bucket for the flow logs.
    # Attribute is required if 				`FlowLogsEnabled` is `true`.
    #
    # If you specify slash (/) for the S3 bucket prefix, the log file bucket
    # folder structure will include a double slash (//), like the following:
    #
    # s3-bucket_name//AWSLogs/aws_account_id
    member flow_logs_s3_prefix : ::String, "FlowLogsS3Prefix"

    define_shape_methods
  end

  # A complex type that contains a `Timestamp` value and `Message` for
  # changes 			that you make to an accelerator in Global Accelerator.
  # Messages stored here provide progress or error information when 			you
  # update an accelerator from IPv4 to dual-stack, or from dual-stack to
  # IPv4. Global Accelerator stores a maximum 			of ten event messages.
  class AcceleratorEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that contains an `Event` message describing changes or errors
    # 			when you update an accelerator in Global Accelerator from IPv4 to
    # dual-stack, or dual-stack to IPv4.
    member message : ::String, "Message"

    # A timestamp for when you update an accelerator in Global Accelerator
    # from IPv4 to dual-stack, or dual-stack to IPv4.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct AcceleratorNotDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The accelerator that you specified could not be disabled.
  class AcceleratorNotDisabledException < ServiceError
    json_error AcceleratorNotDisabledExceptionPayload, message: message, message_key: "Message"
  end

  struct AcceleratorNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The accelerator that you specified doesn't exist.
  class AcceleratorNotFoundException < ServiceError
    json_error AcceleratorNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::AcceleratorStatus, AcceleratorStatus,
    {Deployed, "DEPLOYED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have access permission.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AddCustomRoutingEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of endpoint objects to add to a custom routing accelerator.
    member endpoint_configurations : ::Array(AWS::GlobalAccelerator::CustomRoutingEndpointConfiguration), "EndpointConfigurations", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group for the custom
    # routing endpoint.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class AddCustomRoutingEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint objects added to the custom routing accelerator.
    member endpoint_descriptions : ::Array(AWS::GlobalAccelerator::CustomRoutingEndpointDescription), "EndpointDescriptions"

    # The Amazon Resource Name (ARN) of the endpoint group for the custom
    # routing endpoint.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    define_shape_methods
  end

  class AddEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of endpoint objects.
    member endpoint_configurations : ::Array(AWS::GlobalAccelerator::EndpointConfiguration), "EndpointConfigurations", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class AddEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of endpoint objects.
    member endpoint_descriptions : ::Array(AWS::GlobalAccelerator::EndpointDescription), "EndpointDescriptions"

    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    define_shape_methods
  end

  class AdvertiseByoipCidrRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The address range, in CIDR notation. This must be the exact range that
    # you provisioned. 			You can't advertise only a portion of the
    # provisioned range.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr", required: true

    define_shape_methods
  end

  class AdvertiseByoipCidrResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the address range.
    member byoip_cidr : AWS::GlobalAccelerator::ByoipCidr, "ByoipCidr"

    define_shape_methods
  end

  class AllowCustomRoutingTrafficRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    # **Required.**
    # An ID for the endpoint. For custom routing accelerators, this is the
    # virtual private cloud (VPC) subnet ID.
    member endpoint_id : ::String, "EndpointId", required: true

    # A list of specific Amazon EC2 instance IP addresses (destination
    # addresses) in a subnet that you want to allow to receive 			traffic.
    # The IP addresses must be a subset of the IP addresses that you
    # specified for the endpoint group.
    #
    # `DestinationAddresses` is required if `AllowAllTrafficToEndpoint` is
    # `FALSE` or is 		not specified.
    member destination_addresses : ::Array(::String), "DestinationAddresses"

    # A list of specific Amazon EC2 instance ports (destination ports) that
    # you want to allow to receive traffic.
    member destination_ports : ::Array(::Int32), "DestinationPorts"

    # Indicates whether all destination IP addresses and ports for a
    # specified VPC subnet endpoint can receive traffic 			from a custom
    # routing accelerator. The value is TRUE or FALSE.
    #
    # When set to TRUE, *all* destinations in the custom routing VPC subnet
    # can receive traffic. Note 			that you cannot specify destination IP
    # addresses and ports when the value is set to TRUE.
    #
    # When set to FALSE (or not specified), you *must* specify a list of
    # destination IP addresses that are allowed 			to receive traffic. A
    # list of ports is optional. If you don't specify a list of ports, the
    # ports that can accept traffic is 			the same as the ports configured
    # for the endpoint group.
    #
    # The default value is FALSE.
    member allow_all_traffic_to_endpoint : ::Bool, "AllowAllTrafficToEndpoint"

    define_shape_methods
  end

  struct AssociatedEndpointGroupFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The listener that you specified has an endpoint group associated with
  # it. You must remove all dependent resources 			from a listener before
  # you can delete it.
  class AssociatedEndpointGroupFoundException < ServiceError
    json_error AssociatedEndpointGroupFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct AssociatedListenerFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The accelerator that you specified has a listener associated with it.
  # You must remove all dependent resources from an 			accelerator before
  # you can delete it.
  class AssociatedListenerFoundException < ServiceError
    json_error AssociatedListenerFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A cross-account attachment in Global Accelerator. A cross-account
  # attachment 			specifies the *principals* who have permission to work
  # with *resources* 			in your account, which you also list in the
  # attachment.
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cross-account attachment.
    member attachment_arn : ::String, "AttachmentArn"

    # The name of the cross-account attachment.
    member name : ::String, "Name"

    # The principals included in the cross-account attachment.
    member principals : ::Array(::String), "Principals"

    # The resources included in the cross-account attachment.
    member resources : ::Array(AWS::GlobalAccelerator::Resource), "Resources"

    # The date and time that the cross-account attachment was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the cross-account attachment was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct AttachmentNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No cross-account attachment was found.
  class AttachmentNotFoundException < ServiceError
    json_error AttachmentNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Information about an IP address range that is provisioned for use with
  # your Amazon Web Services resources through 			bring your own IP address
  # (BYOIP).
  #
  # The following describes each BYOIP `State` that your IP address range
  # can be in.
  #
  # - **PENDING_PROVISIONING** — You’ve submitted a request to provision
  #   an IP address range but it is not yet provisioned with Global
  #   Accelerator.
  # - **READY** — The address range is provisioned with Global Accelerator
  #   and can be advertised.
  # - **PENDING_ADVERTISING** — You’ve submitted a request for Global
  #   Accelerator to advertise an address range but it is not yet being
  #   advertised.
  # - **ADVERTISING** — The address range is being advertised by Global
  #   Accelerator.
  # - **PENDING_WITHDRAWING** — You’ve submitted a request to withdraw
  #   an address range from being advertised but it is still being
  #   advertised by Global Accelerator.
  # - **PENDING_DEPROVISIONING** — You’ve submitted a request to
  #   deprovision an address range from Global Accelerator but it is still
  #   provisioned.
  # - **DEPROVISIONED** — The address range is deprovisioned from Global
  #   Accelerator.
  # - **FAILED_PROVISION** — The request to provision the address range
  #   from Global Accelerator was not successful. Please make sure that you
  #   provide all of the correct information, and try again. If the request
  #   fails a second time, contact Amazon Web Services support.
  # - **FAILED_ADVERTISING** — The request for Global Accelerator to
  #   advertise the address range was not successful. Please make sure that
  #   you provide all of the correct information, and try again. If the
  #   request fails a second time, contact Amazon Web Services support.
  # - **FAILED_WITHDRAW** — The request to withdraw the address range from
  #   advertising by Global Accelerator was not successful. Please make sure
  #   that you provide all of the correct information, and try again. If the
  #   request fails a second time, contact Amazon Web Services support.
  # - **FAILED_DEPROVISION** — The request to deprovision the address
  #   range from Global Accelerator was not successful. Please make sure
  #   that you provide all of the correct information, and try again. If the
  #   request fails a second time, contact Amazon Web Services support.
  class ByoipCidr
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The address range, in CIDR notation.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr"

    # The state of the address pool.
    member state : (AWS::GlobalAccelerator::ByoipCidrState | ::String), "State", converter: AWS::GlobalAccelerator::Converters::ByoipCidrState

    # A history of status changes for an IP address range that you bring to
    # Global Accelerator 			through bring your own IP address (BYOIP).
    member events : ::Array(AWS::GlobalAccelerator::ByoipCidrEvent), "Events"

    define_shape_methods
  end

  # A complex type that contains a `Message` and a `Timestamp` value for
  # changes 			that you make in the status of an IP address range that you
  # bring to Global Accelerator through bring your own IP 			address
  # (BYOIP).
  class ByoipCidrEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that contains an `Event` message describing changes that you
    # make in the status 			of an IP address range that you bring to Global
    # Accelerator through bring your own IP address (BYOIP).
    member message : ::String, "Message"

    # A timestamp for when you make a status change for an IP address range
    # that you bring to Global Accelerator through 			bring your own IP
    # address (BYOIP).
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ByoipCidrNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The CIDR that you specified was not found or is incorrect.
  class ByoipCidrNotFoundException < ServiceError
    json_error ByoipCidrNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::ByoipCidrState, ByoipCidrState,
    {PendingProvisioning, "PENDING_PROVISIONING", ""},
    {Ready, "READY", ""},
    {PendingAdvertising, "PENDING_ADVERTISING", ""},
    {Advertising, "ADVERTISING", ""},
    {PendingWithdrawing, "PENDING_WITHDRAWING", ""},
    {PendingDeprovisioning, "PENDING_DEPROVISIONING", ""},
    {Deprovisioned, "DEPROVISIONED", ""},
    {FailedProvision, "FAILED_PROVISION", ""},
    {FailedAdvertising, "FAILED_ADVERTISING", ""},
    {FailedWithdraw, "FAILED_WITHDRAW", ""},
    {FailedDeprovision, "FAILED_DEPROVISION", ""},
  )

  # Provides authorization for Amazon to bring a specific IP address range
  # to a specific Amazon Web Services 			account using bring your own IP
  # addresses (BYOIP).
  #
  # For more information, see [Bring your own 		 IP addresses
  # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
  # in the *Global Accelerator Developer Guide*.
  class CidrAuthorizationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The plain-text authorization message for the prefix and account.
    member message : ::String, "Message", required: true

    # **Required.**
    # The signed authorization message for the prefix and account.
    member signature : ::String, "Signature", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::ClientAffinity, ClientAffinity,
    {None, "NONE", ""},
    {SourceIp, "SOURCE_IP", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't use both of those options.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the accelerator. The name can have a maximum of 64
    # characters, must contain only alphanumeric characters, 			periods (.),
    # or hyphens (-), and must not begin or end with a hyphen or period.
    member name : ::String, "Name", required: true

    # The IP address type that an accelerator supports. For a standard
    # accelerator, the value can be IPV4 or DUAL_STACK.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # Optionally, if you've added your own IP address pool to Global
    # Accelerator (BYOIP), you can choose an IPv4 address 			from your own
    # pool to use for the accelerator's static IPv4 address when you create
    # an accelerator.
    #
    # After you bring an address range to Amazon Web Services, it appears in
    # your account as an address pool. 	 	When you create an accelerator,
    # you can assign one IPv4 address from your range to it. Global
    # Accelerator assigns 	 	you a second static IPv4 address from an Amazon
    # IP address range. If you bring two IPv4 address ranges 	 	to Amazon
    # Web Services, you can assign one IPv4 address from each range to your
    # accelerator. This restriction is 			because Global Accelerator assigns
    # each address range to a different network zone, for high availability.
    #
    # You can specify one or two addresses, separated by a space. Do not
    # include the /32 suffix.
    #
    # If you create an accelerator with only IP addresses provided by Global
    # Accelerator, you can't update it later to 			use BYOIP addresses. If
    # you create an accelerator with at least one BYOIP address, you can
    # update its IP addresses later. 			For more information, see [Update
    # 			an accelerator to change your IP
    # addresses](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.update-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    #
    # For more information, see [Bring 		 your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # Indicates whether an accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, an accelerator cannot be deleted. If set
    # to false, the accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 			uniqueness—of an accelerator.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # Create tags for an accelerator.
    #
    # For more information, see [Tagging 		 in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    member tags : ::Array(AWS::GlobalAccelerator::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The accelerator that is created by specifying a listener and the
    # supported IP address types.
    member accelerator : AWS::GlobalAccelerator::Accelerator, "Accelerator"

    define_shape_methods
  end

  class CreateCrossAccountAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the cross-account attachment.
    member name : ::String, "Name", required: true

    # The principals to include in the cross-account attachment. A principal
    # can be an Amazon Web Services account 			number or the Amazon Resource
    # Name (ARN) for an accelerator.
    member principals : ::Array(::String), "Principals"

    # The Amazon Resource Names (ARNs) for the resources to include in the
    # cross-account attachment. A resource can 			be any supported Amazon
    # Web Services resource type for Global Accelerator or a CIDR range for
    # a 			bring your own IP address (BYOIP) address pool.
    member resources : ::Array(AWS::GlobalAccelerator::Resource), "Resources"

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 			uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # Add tags for a cross-account attachment.
    #
    # For more information, see [Tagging 			in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    member tags : ::Array(AWS::GlobalAccelerator::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCrossAccountAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the cross-account attachment.
    member cross_account_attachment : AWS::GlobalAccelerator::Attachment, "CrossAccountAttachment"

    define_shape_methods
  end

  class CreateCustomRoutingAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a custom routing accelerator. The name can have a maximum
    # of 64 characters, must contain 		only alphanumeric characters or
    # hyphens (-), and must not begin or end with a hyphen.
    member name : ::String, "Name", required: true

    # The IP address type that an accelerator supports. For a custom routing
    # accelerator, the value must be IPV4.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # Optionally, if you've added your own IP address pool to Global
    # Accelerator (BYOIP), you can choose an IPv4 address 			from your own
    # pool to use for the accelerator's static IPv4 address when you create
    # an accelerator.
    #
    # After you bring an address range to Amazon Web Services, it appears in
    # your account as an address pool. 			When you create an accelerator,
    # you can assign one IPv4 address from your range to it. Global
    # Accelerator assigns 			you a second static IPv4 address from an Amazon
    # IP address range. If you bring two IPv4 address ranges 			to Amazon
    # Web Services, you can assign one IPv4 address from each range to your
    # accelerator. This restriction is 			because Global Accelerator assigns
    # each address range to a different network zone, for high availability.
    #
    # You can specify one or two addresses, separated by a space. Do not
    # include the /32 suffix.
    #
    # If you create an accelerator with only IP addresses provided by Global
    # Accelerator, you can't update it later to 			use BYOIP addresses. If
    # you create an accelerator with at least one BYOIP address, you can
    # update its IP addresses later. 			For more information, see [Update
    # 			an accelerator to change your IP
    # addresses](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.update-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    #
    # For more information, see [Bring 			your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in the *Global Accelerator Developer Guide*.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # Indicates whether an accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, an accelerator cannot be deleted. If set
    # to false, the accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that 			is, the uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # Create tags for an accelerator.
    #
    # For more information, see [Tagging 	 in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/tagging-in-global-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    member tags : ::Array(AWS::GlobalAccelerator::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomRoutingAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The accelerator that is created.
    member accelerator : AWS::GlobalAccelerator::CustomRoutingAccelerator, "Accelerator"

    define_shape_methods
  end

  class CreateCustomRoutingEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener for a custom routing
    # endpoint.
    member listener_arn : ::String, "ListenerArn", required: true

    # **Required.**
    # The Amazon Web Services Region where the endpoint group is located. A
    # listener can have only one endpoint group in a 		specific Region.
    member endpoint_group_region : ::String, "EndpointGroupRegion", required: true

    # **Required.**
    # Sets the port range and protocol for all endpoints (virtual private
    # cloud subnets) in a custom routing endpoint group to accept 		client
    # traffic on.
    member destination_configurations : ::Array(AWS::GlobalAccelerator::CustomRoutingDestinationConfiguration), "DestinationConfigurations", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 		uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomRoutingEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about the endpoint group created for a custom routing
    # accelerator.
    member endpoint_group : AWS::GlobalAccelerator::CustomRoutingEndpointGroup, "EndpointGroup"

    define_shape_methods
  end

  class CreateCustomRoutingListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator for a custom routing
    # listener.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # **Required.**
    # The port range to support for connections from clients to your
    # accelerator.
    #
    # Separately, you set port ranges for endpoints. For more information,
    # see [About 		endpoints for custom routing
    # accelerators](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-custom-routing-endpoints.html).
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 		uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomRoutingListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The listener that you've created for a custom routing accelerator.
    member listener : AWS::GlobalAccelerator::CustomRoutingListener, "Listener"

    define_shape_methods
  end

  class CreateEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true

    # **Required.**
    # The Amazon Web Services Region where the endpoint group is located. A
    # listener can have only one endpoint group in a 			specific Region.
    member endpoint_group_region : ::String, "EndpointGroupRegion", required: true

    # The list of endpoint objects.
    member endpoint_configurations : ::Array(AWS::GlobalAccelerator::EndpointConfiguration), "EndpointConfigurations"

    # The percentage of traffic to send to an Amazon Web Services Region.
    # Additional traffic is distributed to other endpoint groups for 			this
    # listener.
    #
    # Use this action to increase (dial up) or decrease (dial down) traffic
    # to a specific Region. The percentage is 			applied to the traffic that
    # would otherwise have been routed to the Region based on optimal
    # routing.
    #
    # The default value is 100.
    member traffic_dial_percentage : ::Float32, "TrafficDialPercentage", converter: AWS::JSON::Float32Converter

    # The port that Global Accelerator uses to check the health of endpoints
    # that are part of this endpoint group. The default port 	 is the
    # listener port that this endpoint group is associated with. If listener
    # port is a list of ports, Global Accelerator uses the 			first port in
    # the list.
    member health_check_port : ::Int32, "HealthCheckPort"

    # The protocol that Global Accelerator uses to check the health of
    # endpoints that are part of this endpoint group. The default 			value
    # is TCP.
    member health_check_protocol : (AWS::GlobalAccelerator::HealthCheckProtocol | ::String), "HealthCheckProtocol", converter: AWS::GlobalAccelerator::Converters::HealthCheckProtocol

    # If the protocol is HTTP/S, then this specifies the path that is the
    # destination for health check targets. The 			default value is slash
    # (/).
    member health_check_path : ::String, "HealthCheckPath"

    # The time—10 seconds or 30 seconds—between each health check for an
    # endpoint. The default value is 30.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds"

    # The number of consecutive health checks required to set the state of a
    # healthy endpoint to unhealthy, or to set an 			unhealthy endpoint to
    # healthy. The default value is 3.
    member threshold_count : ::Int32, "ThresholdCount"

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 			uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # Override specific listener ports used to route traffic to endpoints
    # that are part of this endpoint group. 			For example, you can create a
    # port override in which the listener 			receives user traffic on ports
    # 80 and 443, but your accelerator routes that traffic to ports 1080
    # 			and 1443, respectively, on the endpoints.
    #
    # For more information, see [Overriding listener
    # ports](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoint-groups-port-override.html)
    # in the *Global Accelerator Developer Guide*.
    member port_overrides : ::Array(AWS::GlobalAccelerator::PortOverride), "PortOverrides"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about the endpoint group that was created.
    member endpoint_group : AWS::GlobalAccelerator::EndpointGroup, "EndpointGroup"

    define_shape_methods
  end

  class CreateListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of your accelerator.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # **Required.**
    # The list of port ranges to support for connections from clients to
    # your accelerator.
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges", required: true

    # **Required.**
    # The protocol for connections from clients to your accelerator.
    member protocol : (AWS::GlobalAccelerator::Protocol | ::String), "Protocol", converter: AWS::GlobalAccelerator::Converters::Protocol, required: true

    # Client affinity lets you direct all requests from a user to the same
    # endpoint, if you have stateful applications, 			regardless of the port
    # and protocol of the client request. Client affinity gives you control
    # over whether to always 			route each client to the same specific
    # endpoint.
    #
    # Global Accelerator uses a consistent-flow hashing algorithm to choose
    # the optimal endpoint for a connection. If client 	 affinity is `NONE`,
    # Global Accelerator uses the "five-tuple" (5-tuple) properties—source
    # IP address, source port, 			destination IP address, destination port,
    # and protocol—to select the hash value, and then chooses the best
    # 			endpoint. However, with this setting, if someone uses different
    # ports to connect to Global Accelerator, their connections might not
    # 			be always routed to the same endpoint because the hash value
    # changes.
    #
    # If you want a given client to always be routed to the same endpoint,
    # set client affinity to `SOURCE_IP` 		 instead. When you use the
    # `SOURCE_IP` setting, Global Accelerator uses the "two-tuple" (2-tuple)
    # properties— 			source (client) IP address and destination IP
    # address—to select the hash value.
    #
    # The default value is `NONE`.
    member client_affinity : (AWS::GlobalAccelerator::ClientAffinity | ::String), "ClientAffinity", converter: AWS::GlobalAccelerator::Converters::ClientAffinity

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency—that is, the 			uniqueness—of the request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The listener that you've created.
    member listener : AWS::GlobalAccelerator::Listener, "Listener"

    define_shape_methods
  end

  # An endpoint (Amazon Web Services resource) or an IP address range, in
  # CIDR format, that is 			listed in a cross-account attachment. A
  # cross-account resource can be added to an accelerator by 			specified
  # principals, which are also listed in the attachment.
  #
  # For more information, see [Working with cross-account attachments and
  # resources in Global
  # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/cross-account-resources.html)
  # in the *Global Accelerator Developer Guide*.
  class CrossAccountResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint ID for the endpoint that is listed in a cross-account
    # attachment and 			can be added to an accelerator by specified
    # principals.
    member endpoint_id : ::String, "EndpointId"

    # An IP address range, in CIDR format, that is specified as an Amazon
    # Web Services resource. The address must 			be provisioned and
    # advertised in Global Accelerator by following the bring your own IP
    # address (BYOIP) process 			for Global Accelerator.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr"

    # The Amazon Resource Name (ARN) of the cross-account attachment that
    # specifies the resources (endpoints or 			CIDR range) that can be added
    # to accelerators and principals that have permission to add them.
    member attachment_arn : ::String, "AttachmentArn"

    define_shape_methods
  end

  # Attributes of a custom routing accelerator.
  class CustomRoutingAccelerator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom routing accelerator.
    member accelerator_arn : ::String, "AcceleratorArn"

    # The name of the accelerator. The name must contain only alphanumeric
    # characters or 			hyphens (-), and must not begin or end with a hyphen.
    member name : ::String, "Name"

    # The IP address type that an accelerator supports. For a custom routing
    # accelerator, the value must be IPV4.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # Indicates whether the accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, the accelerator cannot be deleted. If set
    # to false, accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    # The static IP addresses that Global Accelerator associates with the
    # accelerator.
    member ip_sets : ::Array(AWS::GlobalAccelerator::IpSet), "IpSets"

    # The Domain Name System (DNS) name that Global Accelerator creates that
    # points to an accelerator's static IPv4 addresses.
    #
    # The naming convention for the DNS name is the following: A lowercase
    # letter a, 			followed by a 16-character random hexadecimal string,
    # followed by .awsglobalaccelerator.com. For example:
    # 			a1234567890abcdef.awsglobalaccelerator.com.
    #
    # If you have a dual-stack accelerator, you also have a second DNS name,
    # `DualStackDnsName`, that points to both the A record 			and the AAAA
    # record for all four static addresses for the accelerator: two IPv4
    # addresses and two IPv6 addresses.
    #
    # For more information about the default DNS name, see [Support for DNS
    # addressing in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/dns-addressing-custom-domains.dns-addressing.html)
    # in the *Global Accelerator Developer Guide*.
    member dns_name : ::String, "DnsName"

    # Describes the deployment status of the accelerator.
    member status : (AWS::GlobalAccelerator::CustomRoutingAcceleratorStatus | ::String), "Status", converter: AWS::GlobalAccelerator::Converters::CustomRoutingAcceleratorStatus

    # The date and time that the accelerator was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the accelerator was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Attributes of a custom routing accelerator.
  class CustomRoutingAcceleratorAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether flow logs are enabled. The default value is false.
    # If the value is true, 			`FlowLogsS3Bucket` and `FlowLogsS3Prefix`
    # must be specified.
    #
    # For more information, see [Flow
    # logs](https://docs.aws.amazon.com/global-accelerator/latest/dg/monitoring-global-accelerator.flow-logs.html)
    # in 		 the *Global Accelerator Developer Guide*.
    member flow_logs_enabled : ::Bool, "FlowLogsEnabled"

    # The name of the Amazon S3 bucket for the flow logs. Attribute is
    # required if `FlowLogsEnabled` is 		 `true`. The bucket must exist and
    # have a bucket policy that grants Global Accelerator permission to
    # write to the 			bucket.
    member flow_logs_s3_bucket : ::String, "FlowLogsS3Bucket"

    # The prefix for the location in the Amazon S3 bucket for the flow logs.
    # Attribute is required if 			`FlowLogsEnabled` is `true`.
    #
    # If you specify slash (/) for the S3 bucket prefix, the log file bucket
    # folder structure will include a double slash (//), like the following:
    #
    # DOC-EXAMPLE-BUCKET//AWSLogs/aws_account_id
    member flow_logs_s3_prefix : ::String, "FlowLogsS3Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::CustomRoutingAcceleratorStatus, CustomRoutingAcceleratorStatus,
    {Deployed, "DEPLOYED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  # For a custom routing accelerator, sets the port range and protocol for
  # all endpoints (virtual 			private cloud subnets) in an endpoint group to
  # accept client traffic on.
  class CustomRoutingDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first port, inclusive, in the range of ports for the endpoint
    # group that is associated with a custom routing accelerator.
    member from_port : ::Int32, "FromPort", required: true

    # **Required.**
    # The last port, inclusive, in the range of ports for the endpoint group
    # that is associated with a custom routing accelerator.
    member to_port : ::Int32, "ToPort", required: true

    # **Required.**
    # The protocol for the endpoint group that is associated with a custom
    # routing accelerator. The protocol can be either TCP or UDP.
    member protocols : ::Array((AWS::GlobalAccelerator::CustomRoutingProtocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::GlobalAccelerator::Converters::CustomRoutingProtocol), required: true

    define_shape_methods
  end

  # For a custom routing accelerator, describes the port range and protocol
  # for all endpoints 			(virtual private cloud subnets) in an endpoint
  # group to accept client traffic on.
  class CustomRoutingDestinationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first port, inclusive, in the range of ports for the endpoint
    # group that is associated with a custom routing accelerator.
    member from_port : ::Int32, "FromPort"

    # The last port, inclusive, in the range of ports for the endpoint group
    # that is associated with a custom routing accelerator.
    member to_port : ::Int32, "ToPort"

    # The protocol for the endpoint group that is associated with a custom
    # routing accelerator. The protocol can be either TCP or UDP.
    member protocols : ::Array((AWS::GlobalAccelerator::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::GlobalAccelerator::Converters::Protocol)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::CustomRoutingDestinationTrafficState, CustomRoutingDestinationTrafficState,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # The list of endpoint objects. For custom routing, this is a list of
  # virtual private cloud (VPC) subnet IDs.
  class CustomRoutingEndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID for the endpoint. For custom routing accelerators, this is the
    # virtual private cloud (VPC) 			subnet ID.
    member endpoint_id : ::String, "EndpointId"

    # The Amazon Resource Name (ARN) of the cross-account attachment that
    # specifies the endpoints (resources) 			that can be added to
    # accelerators and principals that have permission to add the endpoints.
    member attachment_arn : ::String, "AttachmentArn"

    define_shape_methods
  end

  # A complex type for an endpoint for a custom routing accelerator. Each
  # endpoint group can include one or more endpoints, 			which are virtual
  # private cloud (VPC) subnets.
  class CustomRoutingEndpointDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID for the endpoint. For custom routing accelerators, this is the
    # virtual private cloud (VPC) 			subnet ID.
    member endpoint_id : ::String, "EndpointId"

    define_shape_methods
  end

  # A complex type for the endpoint group for a custom routing accelerator.
  # An Amazon Web Services Region can have only one endpoint group for a
  # specific listener.
  class CustomRoutingEndpointGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    # The Amazon Web Services Region where the endpoint group is located.
    member endpoint_group_region : ::String, "EndpointGroupRegion"

    # For a custom routing accelerator, describes the port range and
    # protocol for all endpoints 			(virtual private cloud subnets) in an
    # endpoint group to accept client traffic on.
    member destination_descriptions : ::Array(AWS::GlobalAccelerator::CustomRoutingDestinationDescription), "DestinationDescriptions"

    # For a custom routing accelerator, describes the endpoints (virtual
    # private cloud subnets) in an 			endpoint group to accept client
    # traffic on.
    member endpoint_descriptions : ::Array(AWS::GlobalAccelerator::CustomRoutingEndpointDescription), "EndpointDescriptions"

    define_shape_methods
  end

  # A complex type for a listener for a custom routing accelerator.
  class CustomRoutingListener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn"

    # The port range to support for connections from clients to your
    # accelerator.
    #
    # Separately, you set port ranges for endpoints. For more information,
    # see [About 				endpoints for custom routing
    # accelerators](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-custom-routing-endpoints.html).
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::CustomRoutingProtocol, CustomRoutingProtocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  class DeleteAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an accelerator.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DeleteCrossAccountAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the cross-account attachment to
    # delete.
    member attachment_arn : ::String, "AttachmentArn", required: true

    define_shape_methods
  end

  class DeleteCustomRoutingAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom routing accelerator to
    # delete.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DeleteCustomRoutingEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group to delete.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class DeleteCustomRoutingListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to delete.
    member listener_arn : ::String, "ListenerArn", required: true

    define_shape_methods
  end

  class DeleteEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group to delete.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class DeleteListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true

    define_shape_methods
  end

  class DenyCustomRoutingTrafficRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    # **Required.**
    # An ID for the endpoint. For custom routing accelerators, this is the
    # virtual private cloud (VPC) subnet ID.
    member endpoint_id : ::String, "EndpointId", required: true

    # A list of specific Amazon EC2 instance IP addresses (destination
    # addresses) in a subnet that you want to prevent from receiving
    # 			traffic. The IP addresses must be a subset of the IP addresses
    # allowed for the VPC subnet associated with the 			endpoint group.
    member destination_addresses : ::Array(::String), "DestinationAddresses"

    # A list of specific Amazon EC2 instance ports (destination ports) in a
    # subnet endpoint that you want to prevent from 			receiving traffic.
    member destination_ports : ::Array(::Int32), "DestinationPorts"

    # Indicates whether all destination IP addresses and ports for a
    # specified VPC subnet endpoint *cannot* 			receive traffic from a
    # custom routing accelerator. The value is TRUE or FALSE.
    #
    # When set to TRUE, *no* destinations in the custom routing VPC subnet
    # can receive traffic. Note 			that you cannot specify destination IP
    # addresses and ports when the value is set to TRUE.
    #
    # When set to FALSE (or not specified), you *must* specify a list of
    # destination IP addresses that cannot receive 			traffic. A list of
    # ports is optional. If you don't specify a list of ports, the ports
    # that can accept traffic is 			the same as the ports configured for the
    # endpoint group.
    #
    # The default value is FALSE.
    member deny_all_traffic_to_endpoint : ::Bool, "DenyAllTrafficToEndpoint"

    define_shape_methods
  end

  class DeprovisionByoipCidrRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The address range, in CIDR notation. The prefix must be the same
    # prefix that you specified 			when you provisioned the address range.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr", required: true

    define_shape_methods
  end

  class DeprovisionByoipCidrResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the address range.
    member byoip_cidr : AWS::GlobalAccelerator::ByoipCidr, "ByoipCidr"

    define_shape_methods
  end

  class DescribeAcceleratorAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator with the attributes
    # that you want to describe.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DescribeAcceleratorAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes of the accelerator.
    member accelerator_attributes : AWS::GlobalAccelerator::AcceleratorAttributes, "AcceleratorAttributes"

    define_shape_methods
  end

  class DescribeAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to describe.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DescribeAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the accelerator.
    member accelerator : AWS::GlobalAccelerator::Accelerator, "Accelerator"

    define_shape_methods
  end

  class DescribeCrossAccountAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the cross-account attachment to
    # describe.
    member attachment_arn : ::String, "AttachmentArn", required: true

    define_shape_methods
  end

  class DescribeCrossAccountAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the cross-account attachment.
    member cross_account_attachment : AWS::GlobalAccelerator::Attachment, "CrossAccountAttachment"

    define_shape_methods
  end

  class DescribeCustomRoutingAcceleratorAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom routing accelerator to
    # describe the attributes for.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DescribeCustomRoutingAcceleratorAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes of the custom routing accelerator.
    member accelerator_attributes : AWS::GlobalAccelerator::CustomRoutingAcceleratorAttributes, "AcceleratorAttributes"

    define_shape_methods
  end

  class DescribeCustomRoutingAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to describe.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    define_shape_methods
  end

  class DescribeCustomRoutingAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the custom routing accelerator.
    member accelerator : AWS::GlobalAccelerator::CustomRoutingAccelerator, "Accelerator"

    define_shape_methods
  end

  class DescribeCustomRoutingEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group to describe.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class DescribeCustomRoutingEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of an endpoint group for a custom routing accelerator.
    member endpoint_group : AWS::GlobalAccelerator::CustomRoutingEndpointGroup, "EndpointGroup"

    define_shape_methods
  end

  class DescribeCustomRoutingListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to describe.
    member listener_arn : ::String, "ListenerArn", required: true

    define_shape_methods
  end

  class DescribeCustomRoutingListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a listener for a custom routing accelerator.
    member listener : AWS::GlobalAccelerator::CustomRoutingListener, "Listener"

    define_shape_methods
  end

  class DescribeEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group to describe.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class DescribeEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of an endpoint group.
    member endpoint_group : AWS::GlobalAccelerator::EndpointGroup, "EndpointGroup"

    define_shape_methods
  end

  class DescribeListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to describe.
    member listener_arn : ::String, "ListenerArn", required: true

    define_shape_methods
  end

  class DescribeListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a listener.
    member listener : AWS::GlobalAccelerator::Listener, "Listener"

    define_shape_methods
  end

  # The port mappings for a specified endpoint IP address (destination).
  class DestinationPortMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom routing accelerator
    # 			that you have port mappings for.
    member accelerator_arn : ::String, "AcceleratorArn"

    # The IP address/port combinations (sockets) that map to a given
    # destination socket 			address.
    member accelerator_socket_addresses : ::Array(AWS::GlobalAccelerator::SocketAddress), "AcceleratorSocketAddresses"

    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    # The ID for the virtual private cloud (VPC) subnet.
    member endpoint_id : ::String, "EndpointId"

    # The Amazon Web Services Region for the endpoint group.
    member endpoint_group_region : ::String, "EndpointGroupRegion"

    # The endpoint IP address/port combination for traffic received on the
    # accelerator socket address.
    member destination_socket_address : AWS::GlobalAccelerator::SocketAddress, "DestinationSocketAddress"

    # The IP address type that an accelerator supports. For a custom routing
    # accelerator, the value must be IPV4.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # Indicates whether or not a port mapping destination can receive
    # traffic. The value is either ALLOW, if 			traffic is allowed to the
    # destination, or DENY, if traffic is not allowed to the destination.
    member destination_traffic_state : (AWS::GlobalAccelerator::CustomRoutingDestinationTrafficState | ::String), "DestinationTrafficState", converter: AWS::GlobalAccelerator::Converters::CustomRoutingDestinationTrafficState

    define_shape_methods
  end

  struct EndpointAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The endpoint that you specified already exists.
  class EndpointAlreadyExistsException < ServiceError
    json_error EndpointAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  # A complex type for endpoints. A resource must be valid and active when
  # you add it as an endpoint.
  class EndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID for the endpoint. If the endpoint is a Network Load Balancer or
    # Application Load Balancer, this is the Amazon 			Resource Name (ARN)
    # of the resource. If the endpoint is an Elastic IP address, this is the
    # Elastic IP address 			allocation ID. For Amazon EC2 instances, this is
    # the EC2 instance ID. A resource must be valid and active 			when you
    # add it as an endpoint.
    #
    # For cross-account endpoints, this must be the ARN of the resource.
    member endpoint_id : ::String, "EndpointId"

    # The weight associated with the endpoint. When you add weights to
    # endpoints, you configure Global Accelerator to route traffic 			based
    # on proportions that you specify. For example, you might specify
    # endpoint weights of 4, 5, 5, and 6 (sum=20). The 			result is that
    # 4/20 of your traffic, on average, is routed to the first endpoint,
    # 5/20 is routed both to the second 			and third endpoints, and 6/20 is
    # routed to the last endpoint. For more information, see [Endpoint
    # weights](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoints-endpoint-weights.html)
    # in the 	 *Global Accelerator Developer Guide*.
    member weight : ::Int32, "Weight"

    # Indicates whether client IP address preservation is enabled for an
    # endpoint. 			The value is true or false. The default value is true for
    # Application Load Balancer endpoints.
    #
    # If the value is set to true, the client's IP address is preserved in
    # packets that arrive at the endpoint. 			For Amazon EC2 instance and
    # Network Load Balancer endpoints, the client IP address is the source
    # address in the IP header of the packet. 			For Application Load
    # Balancer endpoints, because the Application Load Balancer terminates
    # the incoming TCP connection, the client IP address is available 			in
    # the `X-Forwarded-For` request header.
    #
    # Client IP address preservation is supported in all Amazon Web Services
    # Regions where Global Accelerator is supported, 			for endpoints that
    # are Application Load Balancers, Amazon EC2 instances, and Network Load
    # Balancers with security groups. 			This includes Network Load
    # Balancers that have TLS listeners.
    #
    # For more information, see [Preserve client IP addresses in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/preserve-client-ip-address.html)
    # in the *Global Accelerator Developer Guide*.
    member client_ip_preservation_enabled : ::Bool, "ClientIPPreservationEnabled"

    # The Amazon Resource Name (ARN) of the cross-account attachment that
    # specifies the endpoints (resources) 			that can be added to
    # accelerators and principals that have permission to add the endpoints.
    member attachment_arn : ::String, "AttachmentArn"

    define_shape_methods
  end

  # A complex type for an endpoint. Each endpoint group can include one or
  # more endpoints, such as load 			balancers.
  class EndpointDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID for the endpoint. If the endpoint is a Network Load Balancer or
    # Application Load Balancer, this is the Amazon 			Resource Name (ARN)
    # of the resource. If the endpoint is an Elastic IP address, this is the
    # Elastic IP address 			allocation ID. For Amazon EC2 instances, this is
    # the EC2 instance ID.
    #
    # An Application Load Balancer can be either internal or
    # internet-facing.
    member endpoint_id : ::String, "EndpointId"

    # The weight associated with the endpoint. When you add weights to
    # endpoints, you configure Global Accelerator to route traffic 			based
    # on proportions that you specify. For example, you might specify
    # endpoint weights of 4, 5, 5, and 6 (sum=20). The 			result is that
    # 4/20 of your traffic, on average, is routed to the first endpoint,
    # 5/20 is routed both to the second 			and third endpoints, and 6/20 is
    # routed to the last endpoint. For more information, see [Endpoint
    # weights](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoints-endpoint-weights.html)
    # in the 	 *Global Accelerator Developer Guide*.
    member weight : ::Int32, "Weight"

    # The health status of the endpoint.
    member health_state : (AWS::GlobalAccelerator::HealthState | ::String), "HealthState", converter: AWS::GlobalAccelerator::Converters::HealthState

    # Returns a null result.
    member health_reason : ::String, "HealthReason"

    # Indicates whether client IP address preservation is enabled for an
    # endpoint. 			The value is true or false. The default value is true for
    # Application Load Balancers endpoints.
    #
    # If the value is set to true, the client's IP address is preserved in
    # packets that arrive at the endpoint. 			For Amazon EC2 instance and
    # Network Load Balancer endpoints, the client IP address is the source
    # address in the IP header of the packet. 			For Application Load
    # Balancer endpoints, because the Application Load Balancer terminates
    # the incoming TCP connection, the client IP address is available 			in
    # the `X-Forwarded-For` request header.
    #
    # Client IP address preservation is supported in all Amazon Web Services
    # Regions where Global Accelerator is supported, 			for endpoints that
    # are Application Load Balancers, Amazon EC2 instances, and Network Load
    # Balancers with security groups. 			This includes Network Load
    # Balancers that have TLS listeners.
    #
    # For more information, see [Preserve client IP addresses in Global
    # Accelerator](https://docs.aws.amazon.com/global-accelerator/latest/dg/preserve-client-ip-address.html)
    # in the *Global Accelerator Developer Guide*.
    member client_ip_preservation_enabled : ::Bool, "ClientIPPreservationEnabled"

    define_shape_methods
  end

  # A complex type for the endpoint group. An Amazon Web Services Region can
  # have only one endpoint group for a specific listener.
  class EndpointGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    # The Amazon Web Services Region where the endpoint group is located.
    member endpoint_group_region : ::String, "EndpointGroupRegion"

    # The list of endpoint objects.
    member endpoint_descriptions : ::Array(AWS::GlobalAccelerator::EndpointDescription), "EndpointDescriptions"

    # The percentage of traffic to send to an Amazon Web Services Region.
    # Additional traffic is distributed to other endpoint groups for 			this
    # listener.
    #
    # Use this action to increase (dial up) or decrease (dial down) traffic
    # to a specific Region. The percentage is 			applied to the traffic that
    # would otherwise have been routed to the Region based on optimal
    # routing.
    #
    # The default value is 100.
    member traffic_dial_percentage : ::Float32, "TrafficDialPercentage", converter: AWS::JSON::Float32Converter

    # The port that Global Accelerator uses to perform health checks on
    # endpoints that are part of this endpoint group.
    #
    # The default port is the port for the listener that this endpoint group
    # is associated with. If the listener port is a 		 list, Global
    # Accelerator uses the first specified port in the list of ports.
    member health_check_port : ::Int32, "HealthCheckPort"

    # The protocol that Global Accelerator uses to perform health checks on
    # endpoints that are part of this endpoint group. The default 			value
    # is TCP.
    member health_check_protocol : (AWS::GlobalAccelerator::HealthCheckProtocol | ::String), "HealthCheckProtocol", converter: AWS::GlobalAccelerator::Converters::HealthCheckProtocol

    # If the protocol is HTTP/S, then this value provides the ping path that
    # Global Accelerator uses for the destination on the 			endpoints for
    # health checks. The default is slash (/).
    member health_check_path : ::String, "HealthCheckPath"

    # The time—10 seconds or 30 seconds—between health checks for each
    # endpoint. The default value is 30.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds"

    # The number of consecutive health checks required to set the state of a
    # healthy endpoint to unhealthy, or to set an 			unhealthy endpoint to
    # healthy. The default value is 3.
    member threshold_count : ::Int32, "ThresholdCount"

    # Allows you to override the destination ports used to route traffic to
    # an endpoint. 			Using a port override lets you map a list of external
    # destination ports (that your 			users send traffic to) to a list of
    # internal destination ports that you want an application 			endpoint to
    # receive traffic on.
    member port_overrides : ::Array(AWS::GlobalAccelerator::PortOverride), "PortOverrides"

    define_shape_methods
  end

  struct EndpointGroupAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The endpoint group that you specified already exists.
  class EndpointGroupAlreadyExistsException < ServiceError
    json_error EndpointGroupAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct EndpointGroupNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The endpoint group that you specified doesn't exist.
  class EndpointGroupNotFoundException < ServiceError
    json_error EndpointGroupNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A complex type for an endpoint. Specifies information about the endpoint
  # to remove from the endpoint group.
  class EndpointIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ID for the endpoint. If the endpoint is a Network Load Balancer or
    # Application Load Balancer, this is the Amazon 			Resource Name (ARN)
    # of the resource. If the endpoint is an Elastic IP address, this is the
    # Elastic IP address 			allocation ID. For Amazon EC2 instances, this is
    # the EC2 instance ID.
    #
    # An Application Load Balancer can be either internal or
    # internet-facing.
    member endpoint_id : ::String, "EndpointId", required: true

    # Indicates whether client IP address preservation is enabled for an
    # endpoint. The value is true or false.
    #
    # If the value is set to true, the client's IP address is preserved in
    # packets that arrive at the endpoint. 			For Amazon EC2 instance and
    # Network Load Balancer endpoints, the client IP address is the source
    # address in the IP header of the packet. 			For Application Load
    # Balancer endpoints, because the Application Load Balancer terminates
    # the incoming TCP connection, the client IP address is available 			in
    # the `X-Forwarded-For` request header.
    member client_ip_preservation_enabled : ::Bool, "ClientIPPreservationEnabled"

    define_shape_methods
  end

  struct EndpointNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The endpoint that you specified doesn't exist.
  class EndpointNotFoundException < ServiceError
    json_error EndpointNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::HealthCheckProtocol, HealthCheckProtocol,
    {Tcp, "TCP", ""},
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::HealthState, HealthState,
    {Initial, "INITIAL", ""},
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  struct IncorrectCidrStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The CIDR that you specified is not valid for this action. For example,
  # the state of the CIDR might be 		incorrect for this action.
  class IncorrectCidrStateException < ServiceError
    json_error IncorrectCidrStateExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an internal error for Global Accelerator.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An argument that you specified is invalid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There isn't another item to return.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPortRangeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The port numbers that you specified are not valid numbers or are not
  # unique for this accelerator.
  class InvalidPortRangeException < ServiceError
    json_error InvalidPortRangeExceptionPayload, message: message, message_key: "Message"
  end

  # Detailed information for the IP addresses assigned to the Global
  # Accelerator.
  class IpAddressDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The static IP address.
    member ip_address : ::String, "IpAddress"

    # The network zone that the specified IP address is located on.
    member network_zone : ::String, "NetworkZone"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::IpAddressFamily, IpAddressFamily,
    {IPv4, "IPv4", ""},
    {IPv6, "IPv6", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  # A complex type for the set of IP addresses for an accelerator.
  class IpSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** IpFamily has been replaced by IpAddressFamily
    #
    # IpFamily is deprecated and has been replaced by IpAddressFamily.
    member ip_family : ::String, "IpFamily"

    # The array of IP addresses in the IP address set. An IP address set can
    # have a maximum of two IP addresses.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # The types of IP addresses included in this IP set.
    member ip_address_family : (AWS::GlobalAccelerator::IpAddressFamily | ::String), "IpAddressFamily", converter: AWS::GlobalAccelerator::Converters::IpAddressFamily

    # The array of IP addresses in the IP address set, with detailed
    # information about the IP addresses. 		An IP address set can have a
    # maximum of two IP addresses.
    member ip_address_details : ::Array(AWS::GlobalAccelerator::IpAddressDetail), "IpAddressDetails"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Processing your request would cause you to exceed an Global Accelerator
  # limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListAcceleratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Global Accelerator objects that you want to return with
    # this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAcceleratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of accelerators for a customer account.
    member accelerators : ::Array(AWS::GlobalAccelerator::Accelerator), "Accelerators"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListByoipCidrsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make 			another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListByoipCidrsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about your address ranges.
    member byoip_cidrs : ::Array(AWS::GlobalAccelerator::ByoipCidr), "ByoipCidrs"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCrossAccountAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of cross-account attachment objects that you want to return
    # with this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCrossAccountAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the cross-account attachments.
    member cross_account_attachments : ::Array(AWS::GlobalAccelerator::Attachment), "CrossAccountAttachments"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCrossAccountResourceAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ListCrossAccountResourceAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account IDs of principals (resource owners) in a cross-account
    # attachment who can work 			with resources listed in the same
    # attachment.
    member resource_owner_aws_account_ids : ::Array(::String), "ResourceOwnerAwsAccountIds"

    define_shape_methods
  end

  class ListCrossAccountResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an accelerator in a cross-account
    # attachment.
    member accelerator_arn : ::String, "AcceleratorArn"

    # **Required.**
    # The account ID of a resource owner in a cross-account attachment.
    member resource_owner_aws_account_id : ::String, "ResourceOwnerAwsAccountId", required: true

    # The number of cross-account resource objects that you want to return
    # with this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCrossAccountResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cross-account resources used with an accelerator.
    member cross_account_resources : ::Array(AWS::GlobalAccelerator::CrossAccountResource), "CrossAccountResources"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingAcceleratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of custom routing Global Accelerator objects that you want
    # to return with this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingAcceleratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of custom routing accelerators for a customer account.
    member accelerators : ::Array(AWS::GlobalAccelerator::CustomRoutingAccelerator), "Accelerators"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingEndpointGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to list endpoint groups
    # for.
    member listener_arn : ::String, "ListenerArn", required: true

    # The number of endpoint group objects that you want to return with this
    # call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingEndpointGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of the endpoint groups associated with a listener for a
    # custom routing accelerator.
    member endpoint_groups : ::Array(AWS::GlobalAccelerator::CustomRoutingEndpointGroup), "EndpointGroups"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingListenersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to list listeners
    # for.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # The number of listener objects that you want to return with this call.
    # The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingListenersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of listeners for a custom routing accelerator.
    member listeners : ::Array(AWS::GlobalAccelerator::CustomRoutingListener), "Listeners"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingPortMappingsByDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the virtual private cloud (VPC) subnet.
    member endpoint_id : ::String, "EndpointId", required: true

    # **Required.**
    # The endpoint IP address in a virtual private cloud (VPC) subnet for
    # which you want to receive back port 		mappings.
    member destination_address : ::String, "DestinationAddress", required: true

    # The number of destination port mappings that you want to return with
    # this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingPortMappingsByDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port mappings for the endpoint IP address that you specified in
    # the request.
    member destination_port_mappings : ::Array(AWS::GlobalAccelerator::DestinationPortMapping), "DestinationPortMappings"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingPortMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to list the custom
    # routing port mappings for.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # The Amazon Resource Name (ARN) of the endpoint group to list the
    # custom routing port mappings for.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    # The number of destination port mappings that you want to return with
    # this call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomRoutingPortMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port mappings for a custom routing accelerator.
    member port_mappings : ::Array(AWS::GlobalAccelerator::PortMapping), "PortMappings"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEndpointGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true

    # The number of endpoint group objects that you want to return with this
    # call. The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEndpointGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of the endpoint groups associated with a listener.
    member endpoint_groups : ::Array(AWS::GlobalAccelerator::EndpointGroup), "EndpointGroups"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListListenersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator for which you want
    # to list listener objects.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # The number of listener objects that you want to return with this call.
    # The default value is 10.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListListenersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of listeners for an accelerator.
    member listeners : ::Array(AWS::GlobalAccelerator::Listener), "Listeners"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to list tags for. An
    # ARN uniquely identifies an accelerator.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Root level tag for the Tags parameters.
    member tags : ::Array(AWS::GlobalAccelerator::Tag), "Tags"

    define_shape_methods
  end

  # A complex type for a listener.
  class Listener
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn"

    # The list of port ranges for the connections from clients to the
    # accelerator.
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges"

    # The protocol for the connections from clients to the accelerator.
    member protocol : (AWS::GlobalAccelerator::Protocol | ::String), "Protocol", converter: AWS::GlobalAccelerator::Converters::Protocol

    # Client affinity lets you direct all requests from a user to the same
    # endpoint, if you have stateful applications, 			regardless of the port
    # and protocol of the client request. Client affinity gives you control
    # over whether to always 			route each client to the same specific
    # endpoint.
    #
    # Global Accelerator uses a consistent-flow hashing algorithm to choose
    # the optimal endpoint for a connection. If client 	 affinity is `NONE`,
    # Global Accelerator uses the "five-tuple" (5-tuple) properties—source
    # IP address, source port, 			destination IP address, destination port,
    # and protocol—to select the hash value, and then chooses the best
    # 			endpoint. However, with this setting, if someone uses different
    # ports to connect to Global Accelerator, their connections might not
    # 			be always routed to the same endpoint because the hash value
    # changes.
    #
    # If you want a given client to always be routed to the same endpoint,
    # set client affinity to `SOURCE_IP` 		 instead. When you use the
    # `SOURCE_IP` setting, Global Accelerator uses the "two-tuple" (2-tuple)
    # properties— 			source (client) IP address and destination IP
    # address—to select the hash value.
    #
    # The default value is `NONE`.
    member client_affinity : (AWS::GlobalAccelerator::ClientAffinity | ::String), "ClientAffinity", converter: AWS::GlobalAccelerator::Converters::ClientAffinity

    define_shape_methods
  end

  struct ListenerNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The listener that you specified doesn't exist.
  class ListenerNotFoundException < ServiceError
    json_error ListenerNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Returns the ports and associated IP addresses and ports of Amazon EC2
  # instances in your virtual 		 private cloud (VPC) subnets. Custom routing
  # is a port mapping protocol in Global Accelerator that 		 statically
  # associates port ranges with VPC subnets, which allows Global Accelerator
  # to route to 			specific instances and ports within one or more subnets.
  class PortMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The accelerator port.
    member accelerator_port : ::Int32, "AcceleratorPort"

    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn"

    # The ID of the virtual private cloud (VPC) subnet.
    member endpoint_id : ::String, "EndpointId"

    # The EC2 instance IP address and port number in the virtual private
    # cloud (VPC) subnet.
    member destination_socket_address : AWS::GlobalAccelerator::SocketAddress, "DestinationSocketAddress"

    # The protocols supported by the endpoint group.
    member protocols : ::Array((AWS::GlobalAccelerator::CustomRoutingProtocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::GlobalAccelerator::Converters::CustomRoutingProtocol)

    # Indicates whether or not a port mapping destination can receive
    # traffic. The value is either ALLOW, if 			traffic is allowed to the
    # destination, or DENY, if traffic is not allowed to the destination.
    member destination_traffic_state : (AWS::GlobalAccelerator::CustomRoutingDestinationTrafficState | ::String), "DestinationTrafficState", converter: AWS::GlobalAccelerator::Converters::CustomRoutingDestinationTrafficState

    define_shape_methods
  end

  # Override specific listener ports used to route traffic to endpoints that
  # are part of an endpoint group. 			For example, you can create a port
  # override in which the listener 			receives user traffic on ports 80 and
  # 443, but your accelerator routes that traffic to ports 1080 			and 1443,
  # respectively, on the endpoints.
  #
  # For more information, see [Overriding listener
  # ports](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoint-groups-port-override.html)
  # in the *Global Accelerator Developer Guide*.
  class PortOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The listener port that you want to map to a specific endpoint port.
    # This is the port that user traffic 		 arrives to the Global
    # Accelerator on.
    member listener_port : ::Int32, "ListenerPort"

    # The endpoint port that you want a listener port to be mapped to. This
    # is the port on the endpoint, 		 such as the Application Load Balancer
    # or Amazon EC2 instance.
    member endpoint_port : ::Int32, "EndpointPort"

    define_shape_methods
  end

  # A complex type for a range of ports for a listener.
  class PortRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first port in the range of ports, inclusive.
    member from_port : ::Int32, "FromPort"

    # The last port in the range of ports, inclusive.
    member to_port : ::Int32, "ToPort"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GlobalAccelerator::Protocol, Protocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  class ProvisionByoipCidrRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The public IPv4 address range, in CIDR notation. The most specific IP
    # prefix that you can 			specify is /24. The address range cannot
    # overlap with another address range that you've brought 			to this
    # Amazon Web Services Region or another Region.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr", required: true

    # **Required.**
    # A signed document that proves that you are authorized to bring the
    # specified IP address range to 			Amazon using BYOIP.
    member cidr_authorization_context : AWS::GlobalAccelerator::CidrAuthorizationContext, "CidrAuthorizationContext", required: true

    define_shape_methods
  end

  class ProvisionByoipCidrResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the address range.
    member byoip_cidr : AWS::GlobalAccelerator::ByoipCidr, "ByoipCidr"

    define_shape_methods
  end

  class RemoveCustomRoutingEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs for the endpoints. For custom routing accelerators, endpoint
    # IDs are the virtual private cloud (VPC) 		subnet IDs.
    member endpoint_ids : ::Array(::String), "EndpointIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group to remove
    # endpoints from.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  class RemoveEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifiers of the endpoints that you want to remove.
    member endpoint_identifiers : ::Array(AWS::GlobalAccelerator::EndpointIdentifier), "EndpointIdentifiers", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    define_shape_methods
  end

  # A resource is one of the following: the ARN for an Amazon Web Services
  # resource that is supported by 			Global Accelerator to be added as an
  # endpoint, or a CIDR range that specifies a bring your own IP (BYOIP)
  # address pool.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint ID for the endpoint that is specified as a Amazon Web
    # Services resource.
    #
    # An endpoint ID for the cross-account feature is the ARN of an Amazon
    # Web Services resource, such as a 			Network Load Balancer, that Global
    # Accelerator supports as an endpoint for an accelerator.
    member endpoint_id : ::String, "EndpointId", default: ""

    # An IP address range, in CIDR format, that is specified as a resource.
    # The address must 			be provisioned and advertised in Global
    # Accelerator by following the bring your own IP address (BYOIP) process
    # 			for Global Accelerator
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr"

    # The Amazon Web Services Region where a shared endpoint resource is
    # located.
    member region : ::String, "Region"

    define_shape_methods
  end

  # An IP address/port combination.
  class SocketAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address for the socket address.
    member ip_address : ::String, "IpAddress"

    # The port for the socket address.
    member port : ::Int32, "Port"

    define_shape_methods
  end

  # A complex type that contains a `Tag` key and `Tag` value.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that contains a `Tag` key.
    member key : ::String, "Key", required: true

    # **Required.**
    # A string that contains a `Tag` value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Global Accelerator resource to
    # add tags to. An ARN uniquely identifies a resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add to a resource. A tag consists of a key and a value
    # that you define.
    member tags : ::Array(AWS::GlobalAccelerator::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TransactionInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There's already a transaction in progress. Another transaction can't be
  # processed.
  class TransactionInProgressException < ServiceError
    json_error TransactionInProgressExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Global Accelerator resource to
    # remove tags from. An ARN uniquely identifies a resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag key pairs that you want to remove from the specified
    # resources.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAcceleratorAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator that you want to
    # update.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # Update whether flow logs are enabled. The default value is false. If
    # the value is true, 				`FlowLogsS3Bucket` and `FlowLogsS3Prefix` must
    # be specified.
    #
    # For more information, see [Flow
    # Logs](https://docs.aws.amazon.com/global-accelerator/latest/dg/monitoring-global-accelerator.flow-logs.html)
    # in 		 the *Global Accelerator Developer Guide*.
    member flow_logs_enabled : ::Bool, "FlowLogsEnabled"

    # The name of the Amazon S3 bucket for the flow logs. Attribute is
    # required if `FlowLogsEnabled` is 		 `true`. The bucket must exist and
    # have a bucket policy that grants Global Accelerator permission to
    # write to the 			bucket.
    member flow_logs_s3_bucket : ::String, "FlowLogsS3Bucket"

    # Update the prefix for the location in the Amazon S3 bucket for the
    # flow logs. Attribute is required if 				`FlowLogsEnabled` is `true`.
    #
    # If you specify slash (/) for the S3 bucket prefix, the log file bucket
    # folder structure will include a double slash (//), 			like the
    # following:
    #
    # s3-bucket_name//AWSLogs/aws_account_id
    member flow_logs_s3_prefix : ::String, "FlowLogsS3Prefix"

    define_shape_methods
  end

  class UpdateAcceleratorAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated attributes for the accelerator.
    member accelerator_attributes : AWS::GlobalAccelerator::AcceleratorAttributes, "AcceleratorAttributes"

    define_shape_methods
  end

  class UpdateAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to update.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # The name of the accelerator. The name can have a maximum of 64
    # characters, must contain only alphanumeric characters, 			periods (.),
    # or hyphens (-), and must not begin or end with a hyphen or period.
    member name : ::String, "Name"

    # The IP address type that an accelerator supports. For a standard
    # accelerator, the value can be IPV4 or DUAL_STACK.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # The IP addresses for an accelerator. Specify one or two IPv4
    # addresses. Do not include the /32 suffix.
    #
    # You can update IP addresses only for an accelerator that you created
    # with at least one BYOIP address. You can't 			update an accelerator
    # that has only IP addresses provided by Global Accelerator to use BYOIP
    # addresses. Instead, create 			a new accelerator with your BYOIP
    # addresses.
    #
    # For more information, see [Update 			an accelerator to change your IP
    # addresses](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.update-accelerator.html)
    # in the *Global Accelerator Developer Guide*.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # Indicates whether an accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, the accelerator cannot be deleted. If set
    # to false, the accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  class UpdateAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated accelerator.
    member accelerator : AWS::GlobalAccelerator::Accelerator, "Accelerator"

    define_shape_methods
  end

  class UpdateCrossAccountAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the cross-account attachment to
    # update.
    member attachment_arn : ::String, "AttachmentArn", required: true

    # The name of the cross-account attachment.
    member name : ::String, "Name"

    # The principals to add to the cross-account attachment. A principal is
    # an account or the Amazon Resource Name (ARN) 			of an accelerator that
    # the attachment gives permission to work with resources from another
    # account. The resources 			are also listed in the attachment.
    #
    # To add more than one principal, separate the account numbers or
    # accelerator ARNs, or both, with commas.
    member add_principals : ::Array(::String), "AddPrincipals"

    # The principals to remove from the cross-account attachment. A
    # principal is an account or the Amazon Resource Name (ARN) 			of an
    # accelerator that the attachment gives permission to work with
    # resources from another account. The resources 			are also listed in
    # the attachment.
    #
    # To remove more than one principal, separate the account numbers or
    # accelerator ARNs, or both, with commas.
    member remove_principals : ::Array(::String), "RemovePrincipals"

    # The resources to add to the cross-account attachment. A resource
    # listed in a cross-account attachment can be used 			with an
    # accelerator by the principals that are listed in the attachment.
    #
    # To add more than one resource, separate the resource ARNs with commas.
    member add_resources : ::Array(AWS::GlobalAccelerator::Resource), "AddResources"

    # The resources to remove from the cross-account attachment. A resource
    # listed in a cross-account attachment can be used 			with an
    # accelerator by the principals that are listed in the attachment.
    #
    # To remove more than one resource, separate the resource ARNs with
    # commas.
    member remove_resources : ::Array(AWS::GlobalAccelerator::Resource), "RemoveResources"

    define_shape_methods
  end

  class UpdateCrossAccountAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated cross-account attachment.
    member cross_account_attachment : AWS::GlobalAccelerator::Attachment, "CrossAccountAttachment"

    define_shape_methods
  end

  class UpdateCustomRoutingAcceleratorAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom routing accelerator to
    # update attributes for.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # Update whether flow logs are enabled. The default value is false. If
    # the value is true, 		`FlowLogsS3Bucket` and `FlowLogsS3Prefix` must be
    # specified.
    #
    # For more information, see [Flow
    # logs](https://docs.aws.amazon.com/global-accelerator/latest/dg/monitoring-global-accelerator.flow-logs.html)
    # in 	 the *Global Accelerator Developer Guide*.
    member flow_logs_enabled : ::Bool, "FlowLogsEnabled"

    # The name of the Amazon S3 bucket for the flow logs. Attribute is
    # required if `FlowLogsEnabled` is 	 `true`. The bucket must exist and
    # have a bucket policy that grants Global Accelerator permission to
    # write to the 		bucket.
    member flow_logs_s3_bucket : ::String, "FlowLogsS3Bucket"

    # Update the prefix for the location in the Amazon S3 bucket for the
    # flow logs. Attribute is required if 		`FlowLogsEnabled` is `true`.
    #
    # If you specify slash (/) for the S3 bucket prefix, the log file bucket
    # folder structure will include a double slash (//), like the following:
    #
    # DOC-EXAMPLE-BUCKET//AWSLogs/aws_account_id
    member flow_logs_s3_prefix : ::String, "FlowLogsS3Prefix"

    define_shape_methods
  end

  class UpdateCustomRoutingAcceleratorAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updated custom routing accelerator.
    member accelerator_attributes : AWS::GlobalAccelerator::CustomRoutingAcceleratorAttributes, "AcceleratorAttributes"

    define_shape_methods
  end

  class UpdateCustomRoutingAcceleratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the accelerator to update.
    member accelerator_arn : ::String, "AcceleratorArn", required: true

    # The name of the accelerator. The name can have a maximum of 64
    # characters, must contain only alphanumeric characters, 		periods (.),
    # or hyphens (-), and must not begin or end with a hyphen or period.
    member name : ::String, "Name"

    # The IP address type that an accelerator supports. For a custom routing
    # accelerator, the value must be IPV4.
    member ip_address_type : (AWS::GlobalAccelerator::IpAddressType | ::String), "IpAddressType", converter: AWS::GlobalAccelerator::Converters::IpAddressType

    # The IP addresses for an accelerator.
    member ip_addresses : ::Array(::String), "IpAddresses"

    # Indicates whether an accelerator is enabled. The value is true or
    # false. The default value is true.
    #
    # If the value is set to true, the accelerator cannot be deleted. If set
    # to false, the accelerator can be deleted.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  class UpdateCustomRoutingAcceleratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated custom routing accelerator.
    member accelerator : AWS::GlobalAccelerator::CustomRoutingAccelerator, "Accelerator"

    define_shape_methods
  end

  class UpdateCustomRoutingListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to update.
    member listener_arn : ::String, "ListenerArn", required: true

    # **Required.**
    # The updated port range to support for connections from clients to your
    # accelerator. If you remove ports that are 	currently being used by a
    # subnet endpoint, the call fails.
    #
    # Separately, you set port ranges for endpoints. For more information,
    # see [About 		endpoints for custom routing
    # accelerators](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-custom-routing-endpoints.html).
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges", required: true

    define_shape_methods
  end

  class UpdateCustomRoutingListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information for the updated listener for a custom routing accelerator.
    member listener : AWS::GlobalAccelerator::CustomRoutingListener, "Listener"

    define_shape_methods
  end

  class UpdateEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint group.
    member endpoint_group_arn : ::String, "EndpointGroupArn", required: true

    # The list of endpoint objects. A resource must be valid and active when
    # you add it as an endpoint.
    member endpoint_configurations : ::Array(AWS::GlobalAccelerator::EndpointConfiguration), "EndpointConfigurations"

    # The percentage of traffic to send to an Amazon Web Services Region.
    # Additional traffic is distributed to other endpoint groups for 			this
    # listener.
    #
    # Use this action to increase (dial up) or decrease (dial down) traffic
    # to a specific Region. The percentage is 			applied to the traffic that
    # would otherwise have been routed to the Region based on optimal
    # routing.
    #
    # The default value is 100.
    member traffic_dial_percentage : ::Float32, "TrafficDialPercentage", converter: AWS::JSON::Float32Converter

    # The port that Global Accelerator uses to check the health of endpoints
    # that are part of this endpoint group. The default port 	 is the
    # listener port that this endpoint group is associated with. If the
    # listener port is a list of ports, Global Accelerator uses 			the first
    # port in the list.
    member health_check_port : ::Int32, "HealthCheckPort"

    # The protocol that Global Accelerator uses to check the health of
    # endpoints that are part of this endpoint group. The default 			value
    # is TCP.
    member health_check_protocol : (AWS::GlobalAccelerator::HealthCheckProtocol | ::String), "HealthCheckProtocol", converter: AWS::GlobalAccelerator::Converters::HealthCheckProtocol

    # If the protocol is HTTP/S, then this specifies the path that is the
    # destination for health check targets. The 			default value is slash
    # (/).
    member health_check_path : ::String, "HealthCheckPath"

    # The time—10 seconds or 30 seconds—between each health check for an
    # endpoint. The default value is 30.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds"

    # The number of consecutive health checks required to set the state of a
    # healthy endpoint to unhealthy, or to set an 			unhealthy endpoint to
    # healthy. The default value is 3.
    member threshold_count : ::Int32, "ThresholdCount"

    # Override specific listener ports used to route traffic to endpoints
    # that are part of this endpoint group. 			For example, you can create a
    # port override in which the listener 			receives user traffic on ports
    # 80 and 443, but your accelerator routes that traffic to ports 1080
    # 			and 1443, respectively, on the endpoints.
    #
    # For more information, see [Overriding listener
    # ports](https://docs.aws.amazon.com/global-accelerator/latest/dg/about-endpoint-groups-port-override.html)
    # in the *Global Accelerator Developer Guide*.
    member port_overrides : ::Array(AWS::GlobalAccelerator::PortOverride), "PortOverrides"

    define_shape_methods
  end

  class UpdateEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about the endpoint group that was updated.
    member endpoint_group : AWS::GlobalAccelerator::EndpointGroup, "EndpointGroup"

    define_shape_methods
  end

  class UpdateListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener to update.
    member listener_arn : ::String, "ListenerArn", required: true

    # The updated list of port ranges for the connections from clients to
    # the accelerator.
    member port_ranges : ::Array(AWS::GlobalAccelerator::PortRange), "PortRanges"

    # The updated protocol for the connections from clients to the
    # accelerator.
    member protocol : (AWS::GlobalAccelerator::Protocol | ::String), "Protocol", converter: AWS::GlobalAccelerator::Converters::Protocol

    # Client affinity lets you direct all requests from a user to the same
    # endpoint, if you have stateful applications, 			regardless of the port
    # and protocol of the client request. Client affinity gives you control
    # over whether to always 			route each client to the same specific
    # endpoint.
    #
    # Global Accelerator uses a consistent-flow hashing algorithm to choose
    # the optimal endpoint for a connection. If client 	 affinity is `NONE`,
    # Global Accelerator uses the "five-tuple" (5-tuple) properties—source
    # IP address, source port, 			destination IP address, destination port,
    # and protocol—to select the hash value, and then chooses the best
    # 			endpoint. However, with this setting, if someone uses different
    # ports to connect to Global Accelerator, their connections might not
    # 			be always routed to the same endpoint because the hash value
    # changes.
    #
    # If you want a given client to always be routed to the same endpoint,
    # set client affinity to `SOURCE_IP` 		 instead. When you use the
    # `SOURCE_IP` setting, Global Accelerator uses the "two-tuple" (2-tuple)
    # properties— 			source (client) IP address and destination IP
    # address—to select the hash value.
    #
    # The default value is `NONE`.
    member client_affinity : (AWS::GlobalAccelerator::ClientAffinity | ::String), "ClientAffinity", converter: AWS::GlobalAccelerator::Converters::ClientAffinity

    define_shape_methods
  end

  class UpdateListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information for the updated listener.
    member listener : AWS::GlobalAccelerator::Listener, "Listener"

    define_shape_methods
  end

  class WithdrawByoipCidrRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The address range, in CIDR notation.
    #
    # For more information, see 			[Bring your own IP addresses
    # (BYOIP)](https://docs.aws.amazon.com/global-accelerator/latest/dg/using-byoip.html)
    # in 			the Global Accelerator Developer Guide.
    member cidr : ::String, "Cidr", required: true

    define_shape_methods
  end

  class WithdrawByoipCidrResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the BYOIP address pool.
    member byoip_cidr : AWS::GlobalAccelerator::ByoipCidr, "ByoipCidr"

    define_shape_methods
  end
end
