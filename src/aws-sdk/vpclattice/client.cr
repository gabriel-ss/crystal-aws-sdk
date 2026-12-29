require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::VPCLattice
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "vpc-lattice", sdk_id: "VPC Lattice")
    end

    private RETRYABLE_ERRORS_BATCHUPDATERULE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATERULE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAUTHPOLICY                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAUTHPOLICY                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAUTHPOLICY                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAUTHPOLICY                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICENETWORKVPCENDPOINTASSOCIATIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICENETWORKVPCENDPOINTASSOCIATIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTAUTHPOLICY                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTAUTHPOLICY                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEACCESSLOGSUBSCRIPTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSLOGSUBSCRIPTION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSLOGSUBSCRIPTION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSLOGSUBSCRIPTION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSLOGSUBSCRIPTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSLOGSUBSCRIPTION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSLOGSUBSCRIPTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSLOGSUBSCRIPTION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSLOGSUBSCRIPTIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSLOGSUBSCRIPTIONS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTDOMAINVERIFICATION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTDOMAINVERIFICATION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINVERIFICATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAINVERIFICATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAINVERIFICATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDOMAINVERIFICATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINVERIFICATIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINVERIFICATIONS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELISTENER                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELISTENER                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLISTENER                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLISTENER                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELISTENER                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELISTENER                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELISTENER                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELISTENER                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLISTENERS                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLISTENERS                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERESOURCECONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERESOURCECONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCECONFIGURATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCECONFIGURATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESOURCECONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERESOURCECONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCECONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCECONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCECONFIGURATIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCECONFIGURATIONS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEENDPOINTASSOCIATION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEENDPOINTASSOCIATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCEENDPOINTASSOCIATIONS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCEENDPOINTASSOCIATIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERESOURCEGATEWAY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERESOURCEGATEWAY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEGATEWAY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEGATEWAY                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESOURCEGATEWAY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERESOURCEGATEWAY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEGATEWAY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEGATEWAY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCEGATEWAYS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCEGATEWAYS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERULE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERULE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRULE                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRULE                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERULE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERULE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERULE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERULE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRULES                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRULES                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICE                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICE                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICE                                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICE                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICE                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICES                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICES                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICENETWORK                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICENETWORK                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICENETWORK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICENETWORK                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICENETWORK                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICENETWORK                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICENETWORK                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICENETWORK                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICENETWORKS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICENETWORKS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICENETWORKRESOURCEASSOCIATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICENETWORKRESOURCEASSOCIATION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICENETWORKRESOURCEASSOCIATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICENETWORKRESOURCEASSOCIATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICENETWORKRESOURCEASSOCIATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICENETWORKRESOURCEASSOCIATION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICENETWORKRESOURCEASSOCIATIONS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICENETWORKRESOURCEASSOCIATIONS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICENETWORKSERVICEASSOCIATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICENETWORKSERVICEASSOCIATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICENETWORKSERVICEASSOCIATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICENETWORKSERVICEASSOCIATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICENETWORKSERVICEASSOCIATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICENETWORKSERVICEASSOCIATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICENETWORKSERVICEASSOCIATIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICENETWORKSERVICEASSOCIATIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICENETWORKVPCASSOCIATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICENETWORKVPCASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICENETWORKVPCASSOCIATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICENETWORKVPCASSOCIATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICENETWORKVPCASSOCIATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICENETWORKVPCASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICENETWORKVPCASSOCIATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICENETWORKVPCASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICENETWORKVPCASSOCIATIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICENETWORKVPCASSOCIATIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETARGETGROUP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETARGETGROUP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTARGETGROUP                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTARGETGROUP                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETARGETGROUP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETARGETGROUP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETARGETGROUP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETARGETGROUP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTARGETGROUPS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTARGETGROUPS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEREGISTERTARGETS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DEREGISTERTARGETS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTARGETS                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTARGETS                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERTARGETS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REGISTERTARGETS                           = ::Set(::String){"ThrottlingException"}
    # Updates the listener rules in a batch. You can use this operation to
    # change the priority of listener rules. This can be useful when bulk
    # updating or swapping rule priority.
    #
    # **Required permissions:** `vpc-lattice:UpdateRule`
    #
    # For more information, see [How Amazon VPC Lattice works with
    # IAM](https://docs.aws.amazon.com/vpc-lattice/latest/ug/security_iam_service-with-iam.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation batch_update_rule, "BatchUpdateRule", ::AWS::VPCLattice::BatchUpdateRuleRequest, ::AWS::VPCLattice::BatchUpdateRuleResponse, "PATCH", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules", path_shape: "BatchUpdateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATERULE, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATERULE}

    # Deletes the specified auth policy. If an auth is set to `AWS_IAM` and
    # the auth policy is deleted, all requests are denied. If you are trying
    # to remove the auth policy completely, you must set the auth type to
    # `NONE`. If auth is enabled on the resource, but no auth policy is set,
    # all requests are denied.
    rest_operation delete_auth_policy, "DeleteAuthPolicy", ::AWS::VPCLattice::DeleteAuthPolicyRequest, ::AWS::VPCLattice::DeleteAuthPolicyResponse, "DELETE", "/authpolicy/{resourceIdentifier}", path_shape: "DeleteAuthPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAUTHPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETEAUTHPOLICY}

    # Deletes the specified resource policy.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::VPCLattice::DeleteResourcePolicyRequest, ::AWS::VPCLattice::DeleteResourcePolicyResponse, "DELETE", "/resourcepolicy/{resourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY}

    # Retrieves information about the auth policy for the specified service
    # or service network.
    rest_operation get_auth_policy, "GetAuthPolicy", ::AWS::VPCLattice::GetAuthPolicyRequest, ::AWS::VPCLattice::GetAuthPolicyResponse, "GET", "/authpolicy/{resourceIdentifier}", path_shape: "GetAuthPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAUTHPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETAUTHPOLICY}

    # Retrieves information about the specified resource policy. The
    # resource policy is an IAM policy created on behalf of the resource
    # owner when they share a resource.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::VPCLattice::GetResourcePolicyRequest, ::AWS::VPCLattice::GetResourcePolicyResponse, "GET", "/resourcepolicy/{resourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Lists the associations between a service network and a VPC endpoint.
    rest_operation list_service_network_vpc_endpoint_associations, "ListServiceNetworkVpcEndpointAssociations", ::AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsRequest, ::AWS::VPCLattice::ListServiceNetworkVpcEndpointAssociationsResponse, "GET", "/servicenetworkvpcendpointassociations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICENETWORKVPCENDPOINTASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICENETWORKVPCENDPOINTASSOCIATIONS}

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::VPCLattice::ListTagsForResourceRequest, ::AWS::VPCLattice::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Creates or updates the auth policy. The policy string in JSON must not
    # contain newlines or blank lines.
    #
    # For more information, see [Auth
    # policies](https://docs.aws.amazon.com/vpc-lattice/latest/ug/auth-policies.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation put_auth_policy, "PutAuthPolicy", ::AWS::VPCLattice::PutAuthPolicyRequest, ::AWS::VPCLattice::PutAuthPolicyResponse, "PUT", "/authpolicy/{resourceIdentifier}", path_shape: "PutAuthPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTAUTHPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTAUTHPOLICY}

    # Attaches a resource-based permission policy to a service or service
    # network. The policy must contain the same actions and condition
    # statements as the Amazon Web Services Resource Access Manager
    # permission for sharing services and service networks.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::VPCLattice::PutResourcePolicyRequest, ::AWS::VPCLattice::PutResourcePolicyResponse, "PUT", "/resourcepolicy/{resourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::VPCLattice::TagResourceRequest, ::AWS::VPCLattice::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::VPCLattice::UntagResourceRequest, ::AWS::VPCLattice::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Enables access logs to be sent to Amazon CloudWatch, Amazon S3, and
    # Amazon Kinesis Data Firehose. The service network owner can use the
    # access logs to audit the services in the network. The service network
    # owner can only see access logs from clients and services that are
    # associated with their service network. Access log entries represent
    # traffic originated from VPCs associated with that network. For more
    # information, see [Access
    # logs](https://docs.aws.amazon.com/vpc-lattice/latest/ug/monitoring-access-logs.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_access_log_subscription, "CreateAccessLogSubscription", ::AWS::VPCLattice::CreateAccessLogSubscriptionRequest, ::AWS::VPCLattice::CreateAccessLogSubscriptionResponse, "POST", "/accesslogsubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSLOGSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSLOGSUBSCRIPTION},
      idempotency_token: true

    # Retrieves information about the specified access log subscription.
    rest_operation get_access_log_subscription, "GetAccessLogSubscription", ::AWS::VPCLattice::GetAccessLogSubscriptionRequest, ::AWS::VPCLattice::GetAccessLogSubscriptionResponse, "GET", "/accesslogsubscriptions/{accessLogSubscriptionIdentifier}", path_shape: "GetAccessLogSubscriptionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSLOGSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_GETACCESSLOGSUBSCRIPTION}

    # Updates the specified access log subscription.
    rest_operation update_access_log_subscription, "UpdateAccessLogSubscription", ::AWS::VPCLattice::UpdateAccessLogSubscriptionRequest, ::AWS::VPCLattice::UpdateAccessLogSubscriptionResponse, "PATCH", "/accesslogsubscriptions/{accessLogSubscriptionIdentifier}", path_shape: "UpdateAccessLogSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSLOGSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSLOGSUBSCRIPTION}

    # Deletes the specified access log subscription.
    rest_operation delete_access_log_subscription, "DeleteAccessLogSubscription", ::AWS::VPCLattice::DeleteAccessLogSubscriptionRequest, ::AWS::VPCLattice::DeleteAccessLogSubscriptionResponse, "DELETE", "/accesslogsubscriptions/{accessLogSubscriptionIdentifier}", path_shape: "DeleteAccessLogSubscriptionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSLOGSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSLOGSUBSCRIPTION}

    # Lists the access log subscriptions for the specified service network
    # or service.
    rest_operation list_access_log_subscriptions, "ListAccessLogSubscriptions", ::AWS::VPCLattice::ListAccessLogSubscriptionsRequest, ::AWS::VPCLattice::ListAccessLogSubscriptionsResponse, "GET", "/accesslogsubscriptions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSLOGSUBSCRIPTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSLOGSUBSCRIPTIONS}

    # Starts the domain verification process for a custom domain name.
    rest_operation start_domain_verification, "StartDomainVerification", ::AWS::VPCLattice::StartDomainVerificationRequest, ::AWS::VPCLattice::StartDomainVerificationResponse, "POST", "/domainverifications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTDOMAINVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_STARTDOMAINVERIFICATION},
      idempotency_token: true

    # Retrieves information about a domain verification.ß
    rest_operation get_domain_verification, "GetDomainVerification", ::AWS::VPCLattice::GetDomainVerificationRequest, ::AWS::VPCLattice::GetDomainVerificationResponse, "GET", "/domainverifications/{domainVerificationIdentifier}", path_shape: "GetDomainVerificationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_GETDOMAINVERIFICATION}

    # Deletes the specified domain verification.
    rest_operation delete_domain_verification, "DeleteDomainVerification", ::AWS::VPCLattice::DeleteDomainVerificationRequest, ::AWS::VPCLattice::DeleteDomainVerificationResponse, "DELETE", "/domainverifications/{domainVerificationIdentifier}", path_shape: "DeleteDomainVerificationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAINVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDOMAINVERIFICATION}

    # Lists the domain verifications.
    rest_operation list_domain_verifications, "ListDomainVerifications", ::AWS::VPCLattice::ListDomainVerificationsRequest, ::AWS::VPCLattice::ListDomainVerificationsResponse, "GET", "/domainverifications",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINVERIFICATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINVERIFICATIONS}

    # Creates a listener for a service. Before you start using your Amazon
    # VPC Lattice service, you must add one or more listeners. A listener is
    # a process that checks for connection requests to your services. For
    # more information, see
    # [Listeners](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_listener, "CreateListener", ::AWS::VPCLattice::CreateListenerRequest, ::AWS::VPCLattice::CreateListenerResponse, "POST", "/services/{serviceIdentifier}/listeners", path_shape: "CreateListenerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELISTENER, throttling_error_codes: THROTTLING_ERRORS_CREATELISTENER},
      idempotency_token: true

    # Retrieves information about the specified listener for the specified
    # service.
    rest_operation get_listener, "GetListener", ::AWS::VPCLattice::GetListenerRequest, ::AWS::VPCLattice::GetListenerResponse, "GET", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}", path_shape: "GetListenerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLISTENER, throttling_error_codes: THROTTLING_ERRORS_GETLISTENER}

    # Updates the specified listener for the specified service.
    rest_operation update_listener, "UpdateListener", ::AWS::VPCLattice::UpdateListenerRequest, ::AWS::VPCLattice::UpdateListenerResponse, "PATCH", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}", path_shape: "UpdateListenerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELISTENER, throttling_error_codes: THROTTLING_ERRORS_UPDATELISTENER}

    # Deletes the specified listener.
    rest_operation delete_listener, "DeleteListener", ::AWS::VPCLattice::DeleteListenerRequest, ::AWS::VPCLattice::DeleteListenerResponse, "DELETE", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}", path_shape: "DeleteListenerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELISTENER, throttling_error_codes: THROTTLING_ERRORS_DELETELISTENER}

    # Lists the listeners for the specified service.
    rest_operation list_listeners, "ListListeners", ::AWS::VPCLattice::ListListenersRequest, ::AWS::VPCLattice::ListListenersResponse, "GET", "/services/{serviceIdentifier}/listeners", path_shape: "ListListenersRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLISTENERS, throttling_error_codes: THROTTLING_ERRORS_LISTLISTENERS}

    # Creates a resource configuration. A resource configuration defines a
    # specific resource. You can associate a resource configuration with a
    # service network or a VPC endpoint.
    rest_operation create_resource_configuration, "CreateResourceConfiguration", ::AWS::VPCLattice::CreateResourceConfigurationRequest, ::AWS::VPCLattice::CreateResourceConfigurationResponse, "POST", "/resourceconfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERESOURCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATERESOURCECONFIGURATION},
      idempotency_token: true

    # Retrieves information about the specified resource configuration.
    rest_operation get_resource_configuration, "GetResourceConfiguration", ::AWS::VPCLattice::GetResourceConfigurationRequest, ::AWS::VPCLattice::GetResourceConfigurationResponse, "GET", "/resourceconfigurations/{resourceConfigurationIdentifier}", path_shape: "GetResourceConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCECONFIGURATION}

    # Updates the specified resource configuration.
    rest_operation update_resource_configuration, "UpdateResourceConfiguration", ::AWS::VPCLattice::UpdateResourceConfigurationRequest, ::AWS::VPCLattice::UpdateResourceConfigurationResponse, "PATCH", "/resourceconfigurations/{resourceConfigurationIdentifier}", path_shape: "UpdateResourceConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESOURCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATERESOURCECONFIGURATION}

    # Deletes the specified resource configuration.
    rest_operation delete_resource_configuration, "DeleteResourceConfiguration", ::AWS::VPCLattice::DeleteResourceConfigurationRequest, ::AWS::VPCLattice::DeleteResourceConfigurationResponse, "DELETE", "/resourceconfigurations/{resourceConfigurationIdentifier}", path_shape: "DeleteResourceConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCECONFIGURATION}

    # Lists the resource configurations owned by or shared with this
    # account.
    rest_operation list_resource_configurations, "ListResourceConfigurations", ::AWS::VPCLattice::ListResourceConfigurationsRequest, ::AWS::VPCLattice::ListResourceConfigurationsResponse, "GET", "/resourceconfigurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCECONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCECONFIGURATIONS}

    # Disassociates the resource configuration from the resource VPC
    # endpoint.
    rest_operation delete_resource_endpoint_association, "DeleteResourceEndpointAssociation", ::AWS::VPCLattice::DeleteResourceEndpointAssociationRequest, ::AWS::VPCLattice::DeleteResourceEndpointAssociationResponse, "DELETE", "/resourceendpointassociations/{resourceEndpointAssociationIdentifier}", path_shape: "DeleteResourceEndpointAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEENDPOINTASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEENDPOINTASSOCIATION}

    # Lists the associations for the specified VPC endpoint.
    rest_operation list_resource_endpoint_associations, "ListResourceEndpointAssociations", ::AWS::VPCLattice::ListResourceEndpointAssociationsRequest, ::AWS::VPCLattice::ListResourceEndpointAssociationsResponse, "GET", "/resourceendpointassociations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEENDPOINTASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCEENDPOINTASSOCIATIONS}

    # A resource gateway is a point of ingress into the VPC where a resource
    # resides. It spans multiple Availability Zones. For your resource to be
    # accessible from all Availability Zones, you should create your
    # resource gateways to span as many Availability Zones as possible. A
    # VPC can have multiple resource gateways.
    rest_operation create_resource_gateway, "CreateResourceGateway", ::AWS::VPCLattice::CreateResourceGatewayRequest, ::AWS::VPCLattice::CreateResourceGatewayResponse, "POST", "/resourcegateways",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERESOURCEGATEWAY, throttling_error_codes: THROTTLING_ERRORS_CREATERESOURCEGATEWAY},
      idempotency_token: true

    # Retrieves information about the specified resource gateway.
    rest_operation get_resource_gateway, "GetResourceGateway", ::AWS::VPCLattice::GetResourceGatewayRequest, ::AWS::VPCLattice::GetResourceGatewayResponse, "GET", "/resourcegateways/{resourceGatewayIdentifier}", path_shape: "GetResourceGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEGATEWAY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEGATEWAY}

    # Updates the specified resource gateway.
    rest_operation update_resource_gateway, "UpdateResourceGateway", ::AWS::VPCLattice::UpdateResourceGatewayRequest, ::AWS::VPCLattice::UpdateResourceGatewayResponse, "PATCH", "/resourcegateways/{resourceGatewayIdentifier}", path_shape: "UpdateResourceGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESOURCEGATEWAY, throttling_error_codes: THROTTLING_ERRORS_UPDATERESOURCEGATEWAY}

    # Deletes the specified resource gateway.
    rest_operation delete_resource_gateway, "DeleteResourceGateway", ::AWS::VPCLattice::DeleteResourceGatewayRequest, ::AWS::VPCLattice::DeleteResourceGatewayResponse, "DELETE", "/resourcegateways/{resourceGatewayIdentifier}", path_shape: "DeleteResourceGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEGATEWAY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEGATEWAY}

    # Lists the resource gateways that you own or that were shared with you.
    rest_operation list_resource_gateways, "ListResourceGateways", ::AWS::VPCLattice::ListResourceGatewaysRequest, ::AWS::VPCLattice::ListResourceGatewaysResponse, "GET", "/resourcegateways",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEGATEWAYS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCEGATEWAYS}

    # Creates a listener rule. Each listener has a default rule for checking
    # connection requests, but you can define additional rules. Each rule
    # consists of a priority, one or more actions, and one or more
    # conditions. For more information, see [Listener
    # rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_rule, "CreateRule", ::AWS::VPCLattice::CreateRuleRequest, ::AWS::VPCLattice::CreateRuleResponse, "POST", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules", path_shape: "CreateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERULE, throttling_error_codes: THROTTLING_ERRORS_CREATERULE},
      idempotency_token: true

    # Retrieves information about the specified listener rules. You can also
    # retrieve information about the default listener rule. For more
    # information, see [Listener
    # rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation get_rule, "GetRule", ::AWS::VPCLattice::GetRuleRequest, ::AWS::VPCLattice::GetRuleResponse, "GET", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules/{ruleIdentifier}", path_shape: "GetRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRULE, throttling_error_codes: THROTTLING_ERRORS_GETRULE}

    # Updates a specified rule for the listener. You can't modify a default
    # listener rule. To modify a default listener rule, use
    # `UpdateListener`.
    rest_operation update_rule, "UpdateRule", ::AWS::VPCLattice::UpdateRuleRequest, ::AWS::VPCLattice::UpdateRuleResponse, "PATCH", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules/{ruleIdentifier}", path_shape: "UpdateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERULE, throttling_error_codes: THROTTLING_ERRORS_UPDATERULE}

    # Deletes a listener rule. Each listener has a default rule for checking
    # connection requests, but you can define additional rules. Each rule
    # consists of a priority, one or more actions, and one or more
    # conditions. You can delete additional listener rules, but you cannot
    # delete the default rule.
    #
    # For more information, see [Listener
    # rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation delete_rule, "DeleteRule", ::AWS::VPCLattice::DeleteRuleRequest, ::AWS::VPCLattice::DeleteRuleResponse, "DELETE", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules/{ruleIdentifier}", path_shape: "DeleteRuleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERULE, throttling_error_codes: THROTTLING_ERRORS_DELETERULE}

    # Lists the rules for the specified listener.
    rest_operation list_rules, "ListRules", ::AWS::VPCLattice::ListRulesRequest, ::AWS::VPCLattice::ListRulesResponse, "GET", "/services/{serviceIdentifier}/listeners/{listenerIdentifier}/rules", path_shape: "ListRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRULES, throttling_error_codes: THROTTLING_ERRORS_LISTRULES}

    # Creates a service. A service is any software application that can run
    # on instances containers, or serverless functions within an account or
    # virtual private cloud (VPC).
    #
    # For more information, see
    # [Services](https://docs.aws.amazon.com/vpc-lattice/latest/ug/services.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_service, "CreateService", ::AWS::VPCLattice::CreateServiceRequest, ::AWS::VPCLattice::CreateServiceResponse, "POST", "/services",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICE, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICE},
      idempotency_token: true

    # Retrieves information about the specified service.
    rest_operation get_service, "GetService", ::AWS::VPCLattice::GetServiceRequest, ::AWS::VPCLattice::GetServiceResponse, "GET", "/services/{serviceIdentifier}", path_shape: "GetServiceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICE, throttling_error_codes: THROTTLING_ERRORS_GETSERVICE}

    # Updates the specified service.
    rest_operation update_service, "UpdateService", ::AWS::VPCLattice::UpdateServiceRequest, ::AWS::VPCLattice::UpdateServiceResponse, "PATCH", "/services/{serviceIdentifier}", path_shape: "UpdateServiceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICE, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICE}

    # Deletes a service. A service can't be deleted if it's associated with
    # a service network. If you delete a service, all resources related to
    # the service, such as the resource policy, auth policy, listeners,
    # listener rules, and access log subscriptions, are also deleted. For
    # more information, see [Delete a
    # service](https://docs.aws.amazon.com/vpc-lattice/latest/ug/services.html#delete-service)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation delete_service, "DeleteService", ::AWS::VPCLattice::DeleteServiceRequest, ::AWS::VPCLattice::DeleteServiceResponse, "DELETE", "/services/{serviceIdentifier}", path_shape: "DeleteServiceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICE, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICE}

    # Lists the services owned by the caller account or shared with the
    # caller account.
    rest_operation list_services, "ListServices", ::AWS::VPCLattice::ListServicesRequest, ::AWS::VPCLattice::ListServicesResponse, "GET", "/services",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICES}

    # Creates a service network. A service network is a logical boundary for
    # a collection of services. You can associate services and VPCs with a
    # service network.
    #
    # For more information, see [Service
    # networks](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_service_network, "CreateServiceNetwork", ::AWS::VPCLattice::CreateServiceNetworkRequest, ::AWS::VPCLattice::CreateServiceNetworkResponse, "POST", "/servicenetworks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICENETWORK, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICENETWORK},
      idempotency_token: true

    # Retrieves information about the specified service network.
    rest_operation get_service_network, "GetServiceNetwork", ::AWS::VPCLattice::GetServiceNetworkRequest, ::AWS::VPCLattice::GetServiceNetworkResponse, "GET", "/servicenetworks/{serviceNetworkIdentifier}", path_shape: "GetServiceNetworkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICENETWORK, throttling_error_codes: THROTTLING_ERRORS_GETSERVICENETWORK}

    # Updates the specified service network.
    rest_operation update_service_network, "UpdateServiceNetwork", ::AWS::VPCLattice::UpdateServiceNetworkRequest, ::AWS::VPCLattice::UpdateServiceNetworkResponse, "PATCH", "/servicenetworks/{serviceNetworkIdentifier}", path_shape: "UpdateServiceNetworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICENETWORK, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICENETWORK}

    # Deletes a service network. You can only delete the service network if
    # there are no services, VPCs, resource configurations, or service
    # network endpoints associated with it. Only the owner of a service
    # network endpoint can remove it from the service network, by deleting
    # the endpoint. If you delete a service network, all resources related
    # to the service network, such as the resource policy, auth policy, and
    # access log subscriptions, are also deleted. For more information, see
    # [Delete a service
    # network](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html#delete-service-network)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation delete_service_network, "DeleteServiceNetwork", ::AWS::VPCLattice::DeleteServiceNetworkRequest, ::AWS::VPCLattice::DeleteServiceNetworkResponse, "DELETE", "/servicenetworks/{serviceNetworkIdentifier}", path_shape: "DeleteServiceNetworkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICENETWORK, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICENETWORK}

    # Lists the service networks owned by or shared with this account. The
    # account ID in the ARN shows which account owns the service network.
    rest_operation list_service_networks, "ListServiceNetworks", ::AWS::VPCLattice::ListServiceNetworksRequest, ::AWS::VPCLattice::ListServiceNetworksResponse, "GET", "/servicenetworks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICENETWORKS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICENETWORKS}

    # Associates the specified service network with the specified resource
    # configuration. This allows the resource configuration to receive
    # connections through the service network, including through a service
    # network VPC endpoint.
    rest_operation create_service_network_resource_association, "CreateServiceNetworkResourceAssociation", ::AWS::VPCLattice::CreateServiceNetworkResourceAssociationRequest, ::AWS::VPCLattice::CreateServiceNetworkResourceAssociationResponse, "POST", "/servicenetworkresourceassociations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICENETWORKRESOURCEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICENETWORKRESOURCEASSOCIATION},
      idempotency_token: true

    # Retrieves information about the specified association between a
    # service network and a resource configuration.
    rest_operation get_service_network_resource_association, "GetServiceNetworkResourceAssociation", ::AWS::VPCLattice::GetServiceNetworkResourceAssociationRequest, ::AWS::VPCLattice::GetServiceNetworkResourceAssociationResponse, "GET", "/servicenetworkresourceassociations/{serviceNetworkResourceAssociationIdentifier}", path_shape: "GetServiceNetworkResourceAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICENETWORKRESOURCEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETSERVICENETWORKRESOURCEASSOCIATION}

    # Deletes the association between a service network and a resource
    # configuration.
    rest_operation delete_service_network_resource_association, "DeleteServiceNetworkResourceAssociation", ::AWS::VPCLattice::DeleteServiceNetworkResourceAssociationRequest, ::AWS::VPCLattice::DeleteServiceNetworkResourceAssociationResponse, "DELETE", "/servicenetworkresourceassociations/{serviceNetworkResourceAssociationIdentifier}", path_shape: "DeleteServiceNetworkResourceAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICENETWORKRESOURCEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICENETWORKRESOURCEASSOCIATION}

    # Lists the associations between a service network and a resource
    # configuration.
    rest_operation list_service_network_resource_associations, "ListServiceNetworkResourceAssociations", ::AWS::VPCLattice::ListServiceNetworkResourceAssociationsRequest, ::AWS::VPCLattice::ListServiceNetworkResourceAssociationsResponse, "GET", "/servicenetworkresourceassociations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICENETWORKRESOURCEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICENETWORKRESOURCEASSOCIATIONS}

    # Associates the specified service with the specified service network.
    # For more information, see [Manage service
    # associations](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-network-associations.html#service-network-service-associations)
    # in the *Amazon VPC Lattice User Guide*.
    #
    # You can't use this operation if the service and service network are
    # already associated or if there is a disassociation or deletion in
    # progress. If the association fails, you can retry the operation by
    # deleting the association and recreating it.
    #
    # You cannot associate a service and service network that are shared
    # with a caller. The caller must own either the service or the service
    # network.
    #
    # As a result of this operation, the association is created in the
    # service network account and the association owner account.
    rest_operation create_service_network_service_association, "CreateServiceNetworkServiceAssociation", ::AWS::VPCLattice::CreateServiceNetworkServiceAssociationRequest, ::AWS::VPCLattice::CreateServiceNetworkServiceAssociationResponse, "POST", "/servicenetworkserviceassociations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICENETWORKSERVICEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICENETWORKSERVICEASSOCIATION},
      idempotency_token: true

    # Retrieves information about the specified association between a
    # service network and a service.
    rest_operation get_service_network_service_association, "GetServiceNetworkServiceAssociation", ::AWS::VPCLattice::GetServiceNetworkServiceAssociationRequest, ::AWS::VPCLattice::GetServiceNetworkServiceAssociationResponse, "GET", "/servicenetworkserviceassociations/{serviceNetworkServiceAssociationIdentifier}", path_shape: "GetServiceNetworkServiceAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICENETWORKSERVICEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETSERVICENETWORKSERVICEASSOCIATION}

    # Deletes the association between a service and a service network. This
    # operation fails if an association is still in progress.
    rest_operation delete_service_network_service_association, "DeleteServiceNetworkServiceAssociation", ::AWS::VPCLattice::DeleteServiceNetworkServiceAssociationRequest, ::AWS::VPCLattice::DeleteServiceNetworkServiceAssociationResponse, "DELETE", "/servicenetworkserviceassociations/{serviceNetworkServiceAssociationIdentifier}", path_shape: "DeleteServiceNetworkServiceAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICENETWORKSERVICEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICENETWORKSERVICEASSOCIATION}

    # Lists the associations between a service network and a service. You
    # can filter the list either by service or service network. You must
    # provide either the service network identifier or the service
    # identifier.
    #
    # Every association in Amazon VPC Lattice has a unique Amazon Resource
    # Name (ARN), such as when a service network is associated with a VPC or
    # when a service is associated with a service network. If the
    # association is for a resource is shared with another account, the
    # association includes the local account ID as the prefix in the ARN.
    rest_operation list_service_network_service_associations, "ListServiceNetworkServiceAssociations", ::AWS::VPCLattice::ListServiceNetworkServiceAssociationsRequest, ::AWS::VPCLattice::ListServiceNetworkServiceAssociationsResponse, "GET", "/servicenetworkserviceassociations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICENETWORKSERVICEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICENETWORKSERVICEASSOCIATIONS}

    # Associates a VPC with a service network. When you associate a VPC with
    # the service network, it enables all the resources within that VPC to
    # be clients and communicate with other services in the service network.
    # For more information, see [Manage VPC
    # associations](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-network-associations.html#service-network-vpc-associations)
    # in the *Amazon VPC Lattice User Guide*.
    #
    # You can't use this operation if there is a disassociation in progress.
    # If the association fails, retry by deleting the association and
    # recreating it.
    #
    # As a result of this operation, the association gets created in the
    # service network account and the VPC owner account.
    #
    # If you add a security group to the service network and VPC
    # association, the association must continue to always have at least one
    # security group. You can add or edit security groups at any time.
    # However, to remove all security groups, you must first delete the
    # association and recreate it without security groups.
    rest_operation create_service_network_vpc_association, "CreateServiceNetworkVpcAssociation", ::AWS::VPCLattice::CreateServiceNetworkVpcAssociationRequest, ::AWS::VPCLattice::CreateServiceNetworkVpcAssociationResponse, "POST", "/servicenetworkvpcassociations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICENETWORKVPCASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICENETWORKVPCASSOCIATION},
      idempotency_token: true

    # Retrieves information about the specified association between a
    # service network and a VPC.
    rest_operation get_service_network_vpc_association, "GetServiceNetworkVpcAssociation", ::AWS::VPCLattice::GetServiceNetworkVpcAssociationRequest, ::AWS::VPCLattice::GetServiceNetworkVpcAssociationResponse, "GET", "/servicenetworkvpcassociations/{serviceNetworkVpcAssociationIdentifier}", path_shape: "GetServiceNetworkVpcAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICENETWORKVPCASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETSERVICENETWORKVPCASSOCIATION}

    # Updates the service network and VPC association. If you add a security
    # group to the service network and VPC association, the association must
    # continue to have at least one security group. You can add or edit
    # security groups at any time. However, to remove all security groups,
    # you must first delete the association and then recreate it without
    # security groups.
    rest_operation update_service_network_vpc_association, "UpdateServiceNetworkVpcAssociation", ::AWS::VPCLattice::UpdateServiceNetworkVpcAssociationRequest, ::AWS::VPCLattice::UpdateServiceNetworkVpcAssociationResponse, "PATCH", "/servicenetworkvpcassociations/{serviceNetworkVpcAssociationIdentifier}", path_shape: "UpdateServiceNetworkVpcAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICENETWORKVPCASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICENETWORKVPCASSOCIATION}

    # Disassociates the VPC from the service network. You can't disassociate
    # the VPC if there is a create or update association in progress.
    rest_operation delete_service_network_vpc_association, "DeleteServiceNetworkVpcAssociation", ::AWS::VPCLattice::DeleteServiceNetworkVpcAssociationRequest, ::AWS::VPCLattice::DeleteServiceNetworkVpcAssociationResponse, "DELETE", "/servicenetworkvpcassociations/{serviceNetworkVpcAssociationIdentifier}", path_shape: "DeleteServiceNetworkVpcAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICENETWORKVPCASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICENETWORKVPCASSOCIATION}

    # Lists the associations between a service network and a VPC. You can
    # filter the list either by VPC or service network. You must provide
    # either the ID of the service network identifier or the ID of the VPC.
    rest_operation list_service_network_vpc_associations, "ListServiceNetworkVpcAssociations", ::AWS::VPCLattice::ListServiceNetworkVpcAssociationsRequest, ::AWS::VPCLattice::ListServiceNetworkVpcAssociationsResponse, "GET", "/servicenetworkvpcassociations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICENETWORKVPCASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICENETWORKVPCASSOCIATIONS}

    # Creates a target group. A target group is a collection of targets, or
    # compute resources, that run your application or service. A target
    # group can only be used by a single service.
    #
    # For more information, see [Target
    # groups](https://docs.aws.amazon.com/vpc-lattice/latest/ug/target-groups.html)
    # in the *Amazon VPC Lattice User Guide*.
    rest_operation create_target_group, "CreateTargetGroup", ::AWS::VPCLattice::CreateTargetGroupRequest, ::AWS::VPCLattice::CreateTargetGroupResponse, "POST", "/targetgroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETARGETGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATETARGETGROUP},
      idempotency_token: true

    # Retrieves information about the specified target group.
    rest_operation get_target_group, "GetTargetGroup", ::AWS::VPCLattice::GetTargetGroupRequest, ::AWS::VPCLattice::GetTargetGroupResponse, "GET", "/targetgroups/{targetGroupIdentifier}", path_shape: "GetTargetGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTARGETGROUP, throttling_error_codes: THROTTLING_ERRORS_GETTARGETGROUP}

    # Updates the specified target group.
    rest_operation update_target_group, "UpdateTargetGroup", ::AWS::VPCLattice::UpdateTargetGroupRequest, ::AWS::VPCLattice::UpdateTargetGroupResponse, "PATCH", "/targetgroups/{targetGroupIdentifier}", path_shape: "UpdateTargetGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETARGETGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATETARGETGROUP}

    # Deletes a target group. You can't delete a target group if it is used
    # in a listener rule or if the target group creation is in progress.
    rest_operation delete_target_group, "DeleteTargetGroup", ::AWS::VPCLattice::DeleteTargetGroupRequest, ::AWS::VPCLattice::DeleteTargetGroupResponse, "DELETE", "/targetgroups/{targetGroupIdentifier}", path_shape: "DeleteTargetGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETARGETGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETETARGETGROUP}

    # Lists your target groups. You can narrow your search by using the
    # filters below in your request.
    rest_operation list_target_groups, "ListTargetGroups", ::AWS::VPCLattice::ListTargetGroupsRequest, ::AWS::VPCLattice::ListTargetGroupsResponse, "GET", "/targetgroups",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTARGETGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTTARGETGROUPS}

    # Deregisters the specified targets from the specified target group.
    rest_operation deregister_targets, "DeregisterTargets", ::AWS::VPCLattice::DeregisterTargetsRequest, ::AWS::VPCLattice::DeregisterTargetsResponse, "POST", "/targetgroups/{targetGroupIdentifier}/deregistertargets", path_shape: "DeregisterTargetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERTARGETS, throttling_error_codes: THROTTLING_ERRORS_DEREGISTERTARGETS}

    # Lists the targets for the target group. By default, all targets are
    # included. You can use this API to check the health status of targets.
    # You can also ﬁlter the results by target.
    rest_operation list_targets, "ListTargets", ::AWS::VPCLattice::ListTargetsRequest, ::AWS::VPCLattice::ListTargetsResponse, "POST", "/targetgroups/{targetGroupIdentifier}/listtargets", path_shape: "ListTargetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTARGETS, throttling_error_codes: THROTTLING_ERRORS_LISTTARGETS}

    # Registers the targets with the target group. If it's a Lambda target,
    # you can only have one target in a target group.
    rest_operation register_targets, "RegisterTargets", ::AWS::VPCLattice::RegisterTargetsRequest, ::AWS::VPCLattice::RegisterTargetsResponse, "POST", "/targetgroups/{targetGroupIdentifier}/registertargets", path_shape: "RegisterTargetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERTARGETS, throttling_error_codes: THROTTLING_ERRORS_REGISTERTARGETS}

    def list_service_network_vpc_endpoint_associations_pages(input : ListServiceNetworkVpcEndpointAssociationsRequest) : ::Iterator(ListServiceNetworkVpcEndpointAssociationsResponse)
      Paginators::ListServiceNetworkVpcEndpointAssociations.new(self, input)
    end

    define_kwargs_overload(:list_service_network_vpc_endpoint_associations_pages, ListServiceNetworkVpcEndpointAssociationsRequest, ::Iterator(ListServiceNetworkVpcEndpointAssociationsResponse))

    def list_service_network_vpc_endpoint_associations_each_item(input : ListServiceNetworkVpcEndpointAssociationsRequest) : ::Iterator(ServiceNetworkEndpointAssociation)
      list_service_network_vpc_endpoint_associations_pages(input).flat_map do |page|
        page.items || ::Array(ServiceNetworkEndpointAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_network_vpc_endpoint_associations_each_item, ListServiceNetworkVpcEndpointAssociationsRequest, ::Iterator(ServiceNetworkEndpointAssociation))

    def list_access_log_subscriptions_pages(input : ListAccessLogSubscriptionsRequest) : ::Iterator(ListAccessLogSubscriptionsResponse)
      Paginators::ListAccessLogSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_access_log_subscriptions_pages, ListAccessLogSubscriptionsRequest, ::Iterator(ListAccessLogSubscriptionsResponse))

    def list_access_log_subscriptions_each_item(input : ListAccessLogSubscriptionsRequest) : ::Iterator(AccessLogSubscriptionSummary)
      list_access_log_subscriptions_pages(input).flat_map do |page|
        page.items || ::Array(AccessLogSubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_log_subscriptions_each_item, ListAccessLogSubscriptionsRequest, ::Iterator(AccessLogSubscriptionSummary))

    def list_domain_verifications_pages(input : ListDomainVerificationsRequest) : ::Iterator(ListDomainVerificationsResponse)
      Paginators::ListDomainVerifications.new(self, input)
    end

    define_kwargs_overload(:list_domain_verifications_pages, ListDomainVerificationsRequest, ::Iterator(ListDomainVerificationsResponse))

    def list_domain_verifications_each_item(input : ListDomainVerificationsRequest) : ::Iterator(DomainVerificationSummary)
      list_domain_verifications_pages(input).flat_map do |page|
        page.items || ::Array(DomainVerificationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_verifications_each_item, ListDomainVerificationsRequest, ::Iterator(DomainVerificationSummary))

    def list_listeners_pages(input : ListListenersRequest) : ::Iterator(ListListenersResponse)
      Paginators::ListListeners.new(self, input)
    end

    define_kwargs_overload(:list_listeners_pages, ListListenersRequest, ::Iterator(ListListenersResponse))

    def list_listeners_each_item(input : ListListenersRequest) : ::Iterator(ListenerSummary)
      list_listeners_pages(input).flat_map do |page|
        page.items || ::Array(ListenerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_listeners_each_item, ListListenersRequest, ::Iterator(ListenerSummary))

    def list_resource_configurations_pages(input : ListResourceConfigurationsRequest) : ::Iterator(ListResourceConfigurationsResponse)
      Paginators::ListResourceConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_resource_configurations_pages, ListResourceConfigurationsRequest, ::Iterator(ListResourceConfigurationsResponse))

    def list_resource_configurations_each_item(input : ListResourceConfigurationsRequest) : ::Iterator(ResourceConfigurationSummary)
      list_resource_configurations_pages(input).flat_map do |page|
        page.items || ::Array(ResourceConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_configurations_each_item, ListResourceConfigurationsRequest, ::Iterator(ResourceConfigurationSummary))

    def list_resource_endpoint_associations_pages(input : ListResourceEndpointAssociationsRequest) : ::Iterator(ListResourceEndpointAssociationsResponse)
      Paginators::ListResourceEndpointAssociations.new(self, input)
    end

    define_kwargs_overload(:list_resource_endpoint_associations_pages, ListResourceEndpointAssociationsRequest, ::Iterator(ListResourceEndpointAssociationsResponse))

    def list_resource_endpoint_associations_each_item(input : ListResourceEndpointAssociationsRequest) : ::Iterator(ResourceEndpointAssociationSummary)
      list_resource_endpoint_associations_pages(input).flat_map do |page|
        page.items || ::Array(ResourceEndpointAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_endpoint_associations_each_item, ListResourceEndpointAssociationsRequest, ::Iterator(ResourceEndpointAssociationSummary))

    def list_resource_gateways_pages(input : ListResourceGatewaysRequest) : ::Iterator(ListResourceGatewaysResponse)
      Paginators::ListResourceGateways.new(self, input)
    end

    define_kwargs_overload(:list_resource_gateways_pages, ListResourceGatewaysRequest, ::Iterator(ListResourceGatewaysResponse))

    def list_resource_gateways_each_item(input : ListResourceGatewaysRequest) : ::Iterator(ResourceGatewaySummary)
      list_resource_gateways_pages(input).flat_map do |page|
        page.items || ::Array(ResourceGatewaySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_gateways_each_item, ListResourceGatewaysRequest, ::Iterator(ResourceGatewaySummary))

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(RuleSummary)
      list_rules_pages(input).flat_map do |page|
        page.items || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(RuleSummary))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.items || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))

    def list_service_networks_pages(input : ListServiceNetworksRequest) : ::Iterator(ListServiceNetworksResponse)
      Paginators::ListServiceNetworks.new(self, input)
    end

    define_kwargs_overload(:list_service_networks_pages, ListServiceNetworksRequest, ::Iterator(ListServiceNetworksResponse))

    def list_service_networks_each_item(input : ListServiceNetworksRequest) : ::Iterator(ServiceNetworkSummary)
      list_service_networks_pages(input).flat_map do |page|
        page.items || ::Array(ServiceNetworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_networks_each_item, ListServiceNetworksRequest, ::Iterator(ServiceNetworkSummary))

    def list_service_network_resource_associations_pages(input : ListServiceNetworkResourceAssociationsRequest) : ::Iterator(ListServiceNetworkResourceAssociationsResponse)
      Paginators::ListServiceNetworkResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_service_network_resource_associations_pages, ListServiceNetworkResourceAssociationsRequest, ::Iterator(ListServiceNetworkResourceAssociationsResponse))

    def list_service_network_resource_associations_each_item(input : ListServiceNetworkResourceAssociationsRequest) : ::Iterator(ServiceNetworkResourceAssociationSummary)
      list_service_network_resource_associations_pages(input).flat_map do |page|
        page.items || ::Array(ServiceNetworkResourceAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_network_resource_associations_each_item, ListServiceNetworkResourceAssociationsRequest, ::Iterator(ServiceNetworkResourceAssociationSummary))

    def list_service_network_service_associations_pages(input : ListServiceNetworkServiceAssociationsRequest) : ::Iterator(ListServiceNetworkServiceAssociationsResponse)
      Paginators::ListServiceNetworkServiceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_service_network_service_associations_pages, ListServiceNetworkServiceAssociationsRequest, ::Iterator(ListServiceNetworkServiceAssociationsResponse))

    def list_service_network_service_associations_each_item(input : ListServiceNetworkServiceAssociationsRequest) : ::Iterator(ServiceNetworkServiceAssociationSummary)
      list_service_network_service_associations_pages(input).flat_map do |page|
        page.items || ::Array(ServiceNetworkServiceAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_network_service_associations_each_item, ListServiceNetworkServiceAssociationsRequest, ::Iterator(ServiceNetworkServiceAssociationSummary))

    def list_service_network_vpc_associations_pages(input : ListServiceNetworkVpcAssociationsRequest) : ::Iterator(ListServiceNetworkVpcAssociationsResponse)
      Paginators::ListServiceNetworkVpcAssociations.new(self, input)
    end

    define_kwargs_overload(:list_service_network_vpc_associations_pages, ListServiceNetworkVpcAssociationsRequest, ::Iterator(ListServiceNetworkVpcAssociationsResponse))

    def list_service_network_vpc_associations_each_item(input : ListServiceNetworkVpcAssociationsRequest) : ::Iterator(ServiceNetworkVpcAssociationSummary)
      list_service_network_vpc_associations_pages(input).flat_map do |page|
        page.items || ::Array(ServiceNetworkVpcAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_network_vpc_associations_each_item, ListServiceNetworkVpcAssociationsRequest, ::Iterator(ServiceNetworkVpcAssociationSummary))

    def list_target_groups_pages(input : ListTargetGroupsRequest) : ::Iterator(ListTargetGroupsResponse)
      Paginators::ListTargetGroups.new(self, input)
    end

    define_kwargs_overload(:list_target_groups_pages, ListTargetGroupsRequest, ::Iterator(ListTargetGroupsResponse))

    def list_target_groups_each_item(input : ListTargetGroupsRequest) : ::Iterator(TargetGroupSummary)
      list_target_groups_pages(input).flat_map do |page|
        page.items || ::Array(TargetGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_target_groups_each_item, ListTargetGroupsRequest, ::Iterator(TargetGroupSummary))

    def list_targets_pages(input : ListTargetsRequest) : ::Iterator(ListTargetsResponse)
      Paginators::ListTargets.new(self, input)
    end

    define_kwargs_overload(:list_targets_pages, ListTargetsRequest, ::Iterator(ListTargetsResponse))

    def list_targets_each_item(input : ListTargetsRequest) : ::Iterator(TargetSummary)
      list_targets_pages(input).flat_map do |page|
        page.items || ::Array(TargetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targets_each_item, ListTargetsRequest, ::Iterator(TargetSummary))
    OPERATIONS = {
      {name: :batch_update_rule, input: BatchUpdateRuleRequest, output: BatchUpdateRuleResponse, kind: :request},
      {name: :delete_auth_policy, input: DeleteAuthPolicyRequest, output: DeleteAuthPolicyResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :get_auth_policy, input: GetAuthPolicyRequest, output: GetAuthPolicyResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_service_network_vpc_endpoint_associations, input: ListServiceNetworkVpcEndpointAssociationsRequest, output: ListServiceNetworkVpcEndpointAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_auth_policy, input: PutAuthPolicyRequest, output: PutAuthPolicyResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_access_log_subscription, input: CreateAccessLogSubscriptionRequest, output: CreateAccessLogSubscriptionResponse, kind: :request},
      {name: :get_access_log_subscription, input: GetAccessLogSubscriptionRequest, output: GetAccessLogSubscriptionResponse, kind: :request},
      {name: :update_access_log_subscription, input: UpdateAccessLogSubscriptionRequest, output: UpdateAccessLogSubscriptionResponse, kind: :request},
      {name: :delete_access_log_subscription, input: DeleteAccessLogSubscriptionRequest, output: DeleteAccessLogSubscriptionResponse, kind: :request},
      {name: :list_access_log_subscriptions, input: ListAccessLogSubscriptionsRequest, output: ListAccessLogSubscriptionsResponse, kind: :request},
      {name: :start_domain_verification, input: StartDomainVerificationRequest, output: StartDomainVerificationResponse, kind: :request},
      {name: :get_domain_verification, input: GetDomainVerificationRequest, output: GetDomainVerificationResponse, kind: :request},
      {name: :delete_domain_verification, input: DeleteDomainVerificationRequest, output: DeleteDomainVerificationResponse, kind: :request},
      {name: :list_domain_verifications, input: ListDomainVerificationsRequest, output: ListDomainVerificationsResponse, kind: :request},
      {name: :create_listener, input: CreateListenerRequest, output: CreateListenerResponse, kind: :request},
      {name: :get_listener, input: GetListenerRequest, output: GetListenerResponse, kind: :request},
      {name: :update_listener, input: UpdateListenerRequest, output: UpdateListenerResponse, kind: :request},
      {name: :delete_listener, input: DeleteListenerRequest, output: DeleteListenerResponse, kind: :request},
      {name: :list_listeners, input: ListListenersRequest, output: ListListenersResponse, kind: :request},
      {name: :create_resource_configuration, input: CreateResourceConfigurationRequest, output: CreateResourceConfigurationResponse, kind: :request},
      {name: :get_resource_configuration, input: GetResourceConfigurationRequest, output: GetResourceConfigurationResponse, kind: :request},
      {name: :update_resource_configuration, input: UpdateResourceConfigurationRequest, output: UpdateResourceConfigurationResponse, kind: :request},
      {name: :delete_resource_configuration, input: DeleteResourceConfigurationRequest, output: DeleteResourceConfigurationResponse, kind: :request},
      {name: :list_resource_configurations, input: ListResourceConfigurationsRequest, output: ListResourceConfigurationsResponse, kind: :request},
      {name: :delete_resource_endpoint_association, input: DeleteResourceEndpointAssociationRequest, output: DeleteResourceEndpointAssociationResponse, kind: :request},
      {name: :list_resource_endpoint_associations, input: ListResourceEndpointAssociationsRequest, output: ListResourceEndpointAssociationsResponse, kind: :request},
      {name: :create_resource_gateway, input: CreateResourceGatewayRequest, output: CreateResourceGatewayResponse, kind: :request},
      {name: :get_resource_gateway, input: GetResourceGatewayRequest, output: GetResourceGatewayResponse, kind: :request},
      {name: :update_resource_gateway, input: UpdateResourceGatewayRequest, output: UpdateResourceGatewayResponse, kind: :request},
      {name: :delete_resource_gateway, input: DeleteResourceGatewayRequest, output: DeleteResourceGatewayResponse, kind: :request},
      {name: :list_resource_gateways, input: ListResourceGatewaysRequest, output: ListResourceGatewaysResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :get_rule, input: GetRuleRequest, output: GetRuleResponse, kind: :request},
      {name: :update_rule, input: UpdateRuleRequest, output: UpdateRuleResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: DeleteRuleResponse, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :create_service_network, input: CreateServiceNetworkRequest, output: CreateServiceNetworkResponse, kind: :request},
      {name: :get_service_network, input: GetServiceNetworkRequest, output: GetServiceNetworkResponse, kind: :request},
      {name: :update_service_network, input: UpdateServiceNetworkRequest, output: UpdateServiceNetworkResponse, kind: :request},
      {name: :delete_service_network, input: DeleteServiceNetworkRequest, output: DeleteServiceNetworkResponse, kind: :request},
      {name: :list_service_networks, input: ListServiceNetworksRequest, output: ListServiceNetworksResponse, kind: :request},
      {name: :create_service_network_resource_association, input: CreateServiceNetworkResourceAssociationRequest, output: CreateServiceNetworkResourceAssociationResponse, kind: :request},
      {name: :get_service_network_resource_association, input: GetServiceNetworkResourceAssociationRequest, output: GetServiceNetworkResourceAssociationResponse, kind: :request},
      {name: :delete_service_network_resource_association, input: DeleteServiceNetworkResourceAssociationRequest, output: DeleteServiceNetworkResourceAssociationResponse, kind: :request},
      {name: :list_service_network_resource_associations, input: ListServiceNetworkResourceAssociationsRequest, output: ListServiceNetworkResourceAssociationsResponse, kind: :request},
      {name: :create_service_network_service_association, input: CreateServiceNetworkServiceAssociationRequest, output: CreateServiceNetworkServiceAssociationResponse, kind: :request},
      {name: :get_service_network_service_association, input: GetServiceNetworkServiceAssociationRequest, output: GetServiceNetworkServiceAssociationResponse, kind: :request},
      {name: :delete_service_network_service_association, input: DeleteServiceNetworkServiceAssociationRequest, output: DeleteServiceNetworkServiceAssociationResponse, kind: :request},
      {name: :list_service_network_service_associations, input: ListServiceNetworkServiceAssociationsRequest, output: ListServiceNetworkServiceAssociationsResponse, kind: :request},
      {name: :create_service_network_vpc_association, input: CreateServiceNetworkVpcAssociationRequest, output: CreateServiceNetworkVpcAssociationResponse, kind: :request},
      {name: :get_service_network_vpc_association, input: GetServiceNetworkVpcAssociationRequest, output: GetServiceNetworkVpcAssociationResponse, kind: :request},
      {name: :update_service_network_vpc_association, input: UpdateServiceNetworkVpcAssociationRequest, output: UpdateServiceNetworkVpcAssociationResponse, kind: :request},
      {name: :delete_service_network_vpc_association, input: DeleteServiceNetworkVpcAssociationRequest, output: DeleteServiceNetworkVpcAssociationResponse, kind: :request},
      {name: :list_service_network_vpc_associations, input: ListServiceNetworkVpcAssociationsRequest, output: ListServiceNetworkVpcAssociationsResponse, kind: :request},
      {name: :create_target_group, input: CreateTargetGroupRequest, output: CreateTargetGroupResponse, kind: :request},
      {name: :get_target_group, input: GetTargetGroupRequest, output: GetTargetGroupResponse, kind: :request},
      {name: :update_target_group, input: UpdateTargetGroupRequest, output: UpdateTargetGroupResponse, kind: :request},
      {name: :delete_target_group, input: DeleteTargetGroupRequest, output: DeleteTargetGroupResponse, kind: :request},
      {name: :list_target_groups, input: ListTargetGroupsRequest, output: ListTargetGroupsResponse, kind: :request},
      {name: :deregister_targets, input: DeregisterTargetsRequest, output: DeregisterTargetsResponse, kind: :request},
      {name: :list_targets, input: ListTargetsRequest, output: ListTargetsResponse, kind: :request},
      {name: :register_targets, input: RegisterTargetsRequest, output: RegisterTargetsResponse, kind: :request},
    }
  end
end
