require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::S3Outposts
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access was denied for this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was a conflict with this action, and it could not be completed.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Outposts.
    member outpost_id : ::String, "OutpostId", required: true

    # **Required.**
    # The ID of the subnet in the selected VPC. The endpoint subnet must
    # belong to the Outpost that has Amazon S3 on Outposts provisioned.
    member subnet_id : ::String, "SubnetId", required: true

    # **Required.**
    # The ID of the security group to use with the endpoint.
    member security_group_id : ::String, "SecurityGroupId", required: true

    # The type of access for the network connectivity for the Amazon S3 on
    # Outposts endpoint. To use the Amazon Web Services VPC, choose
    # `Private`. To use the endpoint with an on-premises network, choose
    # `CustomerOwnedIp`. If you choose `CustomerOwnedIp`, you must also
    # provide the customer-owned IP address pool (CoIP pool).
    #
    # **Note:**
    #
    # `Private` is the default access type value.
    member access_type : (AWS::S3Outposts::EndpointAccessType | ::String), "AccessType", converter: AWS::S3Outposts::Converters::EndpointAccessType

    # The ID of the customer-owned IPv4 address pool (CoIP pool) for the
    # endpoint. IP addresses are allocated from this pool for the endpoint.
    member customer_owned_ipv4_pool : ::String, "CustomerOwnedIpv4Pool"

    define_shape_methods
  end

  class CreateEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    define_shape_methods
  end

  class DeleteEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the endpoint.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :query, wire: "endpointId"}

    # **Required.**
    # The ID of the Outposts.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :query, wire: "outpostId"}

    define_shape_methods
  end

  # Amazon S3 on Outposts Access Points simplify managing data access at
  # scale for shared datasets in S3 on Outposts. S3 on Outposts uses
  # endpoints to connect to Outposts buckets so that you can perform actions
  # within your virtual private cloud (VPC). For more information, see
  # [Accessing S3 on Outposts using VPC-only access
  # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WorkingWithS3Outposts.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    # The ID of the Outposts.
    member outposts_id : ::String, "OutpostsId"

    # The VPC CIDR committed by this endpoint.
    member cidr_block : ::String, "CidrBlock"

    # The status of the endpoint.
    member status : (AWS::S3Outposts::EndpointStatus | ::String), "Status", converter: AWS::S3Outposts::Converters::EndpointStatus

    # The time the endpoint was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The network interface of the endpoint.
    member network_interfaces : ::Array(AWS::S3Outposts::NetworkInterface), "NetworkInterfaces"

    # The ID of the VPC used for the endpoint.
    member vpc_id : ::String, "VpcId"

    # The ID of the subnet used for the endpoint.
    member subnet_id : ::String, "SubnetId"

    # The ID of the security group used for the endpoint.
    member security_group_id : ::String, "SecurityGroupId"

    # The type of connectivity used to access the Amazon S3 on Outposts
    # endpoint.
    member access_type : (AWS::S3Outposts::EndpointAccessType | ::String), "AccessType", converter: AWS::S3Outposts::Converters::EndpointAccessType

    # The ID of the customer-owned IPv4 address pool used for the endpoint.
    member customer_owned_ipv4_pool : ::String, "CustomerOwnedIpv4Pool"

    # The failure reason, if any, for a create or delete endpoint operation.
    member failed_reason : AWS::S3Outposts::FailedReason, "FailedReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Outposts::EndpointAccessType, EndpointAccessType,
    {Private, "Private", ""},
    {CustomerOwnedIp, "CustomerOwnedIp", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::S3Outposts::EndpointStatus, EndpointStatus,
    {Pending, "Pending", ""},
    {Available, "Available", ""},
    {Deleting, "Deleting", ""},
    {CreateFailed, "Create_Failed", ""},
    {DeleteFailed, "Delete_Failed", ""},
  )

  # The failure reason, if any, for a create or delete endpoint operation.
  class FailedReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The failure code, if any, for a create or delete endpoint operation.
    member error_code : ::String, "ErrorCode"

    # Additional error details describing the endpoint failure and
    # recommended action.
    member message : ::String, "Message"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an exception with the internal server.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If a previous response from this operation included a `NextToken`
    # value, provide that value here to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of endpoints that will be returned in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of endpoints associated with the specified Outpost.
    member endpoints : ::Array(AWS::S3Outposts::Endpoint), "Endpoints"

    # If the number of endpoints associated with the specified Outpost
    # exceeds `MaxResults`, you can include this value in subsequent calls
    # to this operation to retrieve more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOutpostsWithS3Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When you can get additional results from the `ListOutpostsWithS3`
    # call, a `NextToken` parameter is returned in the output. You can then
    # pass in a subsequent command to the `NextToken` parameter to continue
    # listing additional Outposts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of Outposts to return. The limit is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListOutpostsWithS3Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the list of Outposts that have the following characteristics:
    #
    # - outposts that have S3 provisioned
    # - outposts that are `Active` (not pending any provisioning nor
    #   decommissioned)
    # - outposts to which the the calling Amazon Web Services account has
    #   access
    member outposts : ::Array(AWS::S3Outposts::Outpost), "Outposts"

    # Returns a token that you can use to call `ListOutpostsWithS3` again
    # and receive additional results, if there are any.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSharedEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If a previous response from this operation included a `NextToken`
    # value, you can provide that value here to retrieve the next page of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of endpoints that will be returned in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The ID of the Amazon Web Services Outpost.
    member outpost_id : ::String, "OutpostId", ignore_serialize: true, required: true, http: {location: :query, wire: "outpostId"}

    define_shape_methods
  end

  class ListSharedEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of endpoints associated with the specified Outpost that have
    # been shared by Amazon Web Services Resource Access Manager (RAM).
    member endpoints : ::Array(AWS::S3Outposts::Endpoint), "Endpoints"

    # If the number of endpoints associated with the specified Outpost
    # exceeds `MaxResults`, you can include this value in subsequent calls
    # to this operation to retrieve more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The container for the network interface.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the network interface.
    member network_interface_id : ::String, "NetworkInterfaceId"

    define_shape_methods
  end

  # Contains the details for the Outpost object.
  class Outpost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique Amazon Resource Name (ARN) for the outpost.
    member outpost_arn : ::String, "OutpostArn"

    # Specifies the unique S3 on Outposts ARN for use with Resource Access
    # Manager (RAM).
    member s3_outpost_arn : ::String, "S3OutpostArn"

    # Specifies the unique identifier for the outpost.
    member outpost_id : ::String, "OutpostId"

    # Returns the Amazon Web Services account ID of the outpost owner.
    # Useful for comparing owned versus shared outposts.
    member owner_id : ::String, "OwnerId"

    # The Amazon S3 capacity of the outpost in bytes.
    member capacity_in_bytes : ::Int64, "CapacityInBytes", default: 0_i64

    define_shape_methods
  end

  struct OutpostOfflineExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service link connection to your Outposts home Region is down. Check
  # your connection and try again.
  class OutpostOfflineException < ServiceError
    json_error OutpostOfflineExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an exception validating this data.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
