require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RTBFabric
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "rtbfabric", sdk_id: "RTBFabric")
    end

    private RETRYABLE_ERRORS_GETAVAILABLEMODULE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETAVAILABLEMODULEVERSION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAVAILABLEMODULES        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAVAILABLEMODULEVERSIONS = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREQUESTERGATEWAYS       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTRESPONDERGATEWAYS       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELINK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLINK                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELINK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLINKS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTLINK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTLINKFLOWS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTLINK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELINK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELINKMODULEFLOW        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELINKROUTINGRULE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLINKROUTINGRULE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELINKROUTINGRULE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELINKROUTINGRULE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLINKROUTINGRULES        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETUPDATE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUPDATES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREQUESTERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETREQUESTERGATEWAY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREQUESTERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEREQUESTERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEOUTBOUNDEXTERNALLINK  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEOUTBOUNDEXTERNALLINK  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETOUTBOUNDEXTERNALLINK     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERESPONDERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESPONDERGATEWAY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESPONDERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECERTIFICATE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECERTIFICATE     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCERTIFICATEASSOCIATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCERTIFICATEASSOCIATIONS = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESPONDERGATEWAY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINBOUNDEXTERNALLINK   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINBOUNDEXTERNALLINK   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETINBOUNDEXTERNALLINK      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns a module that you can attach. If you can't attach the module,
    # the operation returns ResourceNotFoundException, the same as for a
    # missing one.
    rest_operation get_available_module, "GetAvailableModule", ::AWS::RTBFabric::GetAvailableModuleRequest, ::AWS::RTBFabric::GetAvailableModuleResponse, "GET", "/available-modules/{moduleId}", path_shape: "GetAvailableModuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAVAILABLEMODULE}

    # Returns an ACTIVE or DEPRECATED version of a module that you can
    # attach. If you can't attach the module, or the version is in another
    # status, the operation returns ResourceNotFoundException, the same as
    # for a missing one.
    rest_operation get_available_module_version, "GetAvailableModuleVersion", ::AWS::RTBFabric::GetAvailableModuleVersionRequest, ::AWS::RTBFabric::GetAvailableModuleVersionResponse, "GET", "/available-modules/{moduleId}/versions/{version}", path_shape: "GetAvailableModuleVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAVAILABLEMODULEVERSION}

    # Lists the modules that you can attach, newest first by `createdAt`.
    # Results are paginated. Use `nextToken` to get the next page.
    rest_operation list_available_modules, "ListAvailableModules", ::AWS::RTBFabric::ListAvailableModulesRequest, ::AWS::RTBFabric::ListAvailableModulesResponse, "GET", "/available-modules",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAVAILABLEMODULES}

    # Lists the ACTIVE and DEPRECATED versions of a module that you can
    # attach, highest version first (numerically by MAJOR, then MINOR, then
    # PATCH). If you can't attach the module, the operation returns
    # ResourceNotFoundException, the same as for a missing one. If the
    # module has no ACTIVE or DEPRECATED versions, the operation returns an
    # empty list. The operation lists DEPRECATED versions so that you can
    # inspect one that you've attached, but you can't attach them. Results
    # are paginated. Use `nextToken` to get the next page.
    rest_operation list_available_module_versions, "ListAvailableModuleVersions", ::AWS::RTBFabric::ListAvailableModuleVersionsRequest, ::AWS::RTBFabric::ListAvailableModuleVersionsResponse, "GET", "/available-modules/{moduleId}/versions", path_shape: "ListAvailableModuleVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAVAILABLEMODULEVERSIONS}

    # Lists requester gateways.
    rest_operation list_requester_gateways, "ListRequesterGateways", ::AWS::RTBFabric::ListRequesterGatewaysRequest, ::AWS::RTBFabric::ListRequesterGatewaysResponse, "GET", "/requester-gateways",
      errors: [InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREQUESTERGATEWAYS}

    # Lists reponder gateways.
    rest_operation list_responder_gateways, "ListResponderGateways", ::AWS::RTBFabric::ListResponderGatewaysRequest, ::AWS::RTBFabric::ListResponderGatewaysResponse, "GET", "/responder-gateways",
      errors: [InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESPONDERGATEWAYS}

    # Lists tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::RTBFabric::ListTagsForResourceRequest, ::AWS::RTBFabric::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Assigns one or more tags (key-value pairs) to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::RTBFabric::TagResourceRequest, ::AWS::RTBFabric::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes a tag or tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::RTBFabric::UntagResourceRequest, ::AWS::RTBFabric::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a new link between gateways.
    #
    # Establishes a connection that allows gateways to communicate and
    # exchange bid requests and responses.
    rest_operation create_link, "CreateLink", ::AWS::RTBFabric::CreateLinkRequest, ::AWS::RTBFabric::CreateLinkResponse, "POST", "/gateway/{gatewayId}/create-link", path_shape: "CreateLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELINK}

    # Retrieves information about a link between gateways.
    #
    # Returns detailed information about the link configuration, status, and
    # associated gateways.
    rest_operation get_link, "GetLink", ::AWS::RTBFabric::GetLinkRequest, ::AWS::RTBFabric::GetLinkResponse, "GET", "/gateway/{gatewayId}/link/{linkId}", path_shape: "GetLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLINK}

    # Deletes a link between gateways.
    #
    # Permanently removes the connection between gateways. This action
    # cannot be undone.
    rest_operation delete_link, "DeleteLink", ::AWS::RTBFabric::DeleteLinkRequest, ::AWS::RTBFabric::DeleteLinkResponse, "DELETE", "/gateway/{gatewayId}/link/{linkId}", path_shape: "DeleteLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELINK}

    # Lists links associated with gateways.
    #
    # Returns a list of all links for the specified gateways, including
    # their status and configuration details.
    rest_operation list_links, "ListLinks", ::AWS::RTBFabric::ListLinksRequest, ::AWS::RTBFabric::ListLinksResponse, "GET", "/gateway/{gatewayId}/links/", path_shape: "ListLinksRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINKS}

    # Accepts a link request between gateways.
    #
    # When a requester gateway requests to link with a responder gateway,
    # the responder can use this operation to accept the link request and
    # establish the connection.
    rest_operation accept_link, "AcceptLink", ::AWS::RTBFabric::AcceptLinkRequest, ::AWS::RTBFabric::AcceptLinkResponse, "POST", "/gateway/{gatewayId}/link/{linkId}/accept", path_shape: "AcceptLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTLINK}

    # Replaces a link's flow configuration. The change applies
    # asynchronously. The call returns once the change is accepted, and the
    # link serves its prior flows until the update commits atomically. RTB
    # Fabric validates the request before accepting it, and a request that
    # fails validation changes nothing. After the call, use GetLink. Once
    # the change completes, the link's status is ACTIVE again and its flows
    # show the change.
    rest_operation put_link_flows, "PutLinkFlows", ::AWS::RTBFabric::PutLinkFlowsRequest, ::AWS::RTBFabric::PutLinkFlowsResponse, "PUT", "/gateway/{gatewayId}/link/{linkId}/flows", path_shape: "PutLinkFlowsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTLINKFLOWS},
      idempotency_token: true

    # Rejects a link request between gateways.
    #
    # When a requester gateway requests to link with a responder gateway,
    # the responder can use this operation to decline the link request.
    rest_operation reject_link, "RejectLink", ::AWS::RTBFabric::RejectLinkRequest, ::AWS::RTBFabric::RejectLinkResponse, "POST", "/gateway/{gatewayId}/link/{linkId}/reject", path_shape: "RejectLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTLINK}

    # Updates the configuration of a link between gateways.
    #
    # Allows you to modify settings and parameters for an existing link.
    rest_operation update_link, "UpdateLink", ::AWS::RTBFabric::UpdateLinkRequest, ::AWS::RTBFabric::UpdateLinkResponse, "PATCH", "/gateway/{gatewayId}/link/{linkId}", path_shape: "UpdateLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELINK},
      idempotency_token: true

    # Updates a link module flow.
    rest_operation update_link_module_flow, "UpdateLinkModuleFlow", ::AWS::RTBFabric::UpdateLinkModuleFlowRequest, ::AWS::RTBFabric::UpdateLinkModuleFlowResponse, "POST", "/gateway/{gatewayId}/link/{linkId}/module-flow", path_shape: "UpdateLinkModuleFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELINKMODULEFLOW},
      idempotency_token: true

    # Creates a routing rule for a link.
    #
    # Routing rules use priority-based evaluation where lower priority
    # numbers are evaluated first. Each rule specifies conditions that must
    # all match for the rule to apply.
    rest_operation create_link_routing_rule, "CreateLinkRoutingRule", ::AWS::RTBFabric::CreateLinkRoutingRuleRequest, ::AWS::RTBFabric::CreateLinkRoutingRuleResponse, "POST", "/responder-gateway/{gatewayId}/link/{linkId}/routing-rule", path_shape: "CreateLinkRoutingRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELINKROUTINGRULE},
      idempotency_token: true

    # Retrieves the details of a routing rule for a link.
    rest_operation get_link_routing_rule, "GetLinkRoutingRule", ::AWS::RTBFabric::GetLinkRoutingRuleRequest, ::AWS::RTBFabric::GetLinkRoutingRuleResponse, "GET", "/responder-gateway/{gatewayId}/link/{linkId}/routing-rule/{ruleId}", path_shape: "GetLinkRoutingRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLINKROUTINGRULE}

    # Updates a routing rule for a link.
    rest_operation update_link_routing_rule, "UpdateLinkRoutingRule", ::AWS::RTBFabric::UpdateLinkRoutingRuleRequest, ::AWS::RTBFabric::UpdateLinkRoutingRuleResponse, "PUT", "/responder-gateway/{gatewayId}/link/{linkId}/routing-rule/{ruleId}", path_shape: "UpdateLinkRoutingRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELINKROUTINGRULE},
      idempotency_token: true

    # Deletes a routing rule from a link.
    rest_operation delete_link_routing_rule, "DeleteLinkRoutingRule", ::AWS::RTBFabric::DeleteLinkRoutingRuleRequest, ::AWS::RTBFabric::DeleteLinkRoutingRuleResponse, "DELETE", "/responder-gateway/{gatewayId}/link/{linkId}/routing-rule/{ruleId}", path_shape: "DeleteLinkRoutingRuleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELINKROUTINGRULE}

    # Lists the routing rules for a link.
    rest_operation list_link_routing_rules, "ListLinkRoutingRules", ::AWS::RTBFabric::ListLinkRoutingRulesRequest, ::AWS::RTBFabric::ListLinkRoutingRulesResponse, "GET", "/responder-gateway/{gatewayId}/link/{linkId}/routing-rules", path_shape: "ListLinkRoutingRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINKROUTINGRULES}

    # Returns ResourceNotFoundException for an updateId past the 90-day
    # retention window, indistinguishable in the response from an id that
    # never existed.
    rest_operation get_update, "GetUpdate", ::AWS::RTBFabric::GetUpdateRequest, ::AWS::RTBFabric::GetUpdateResponse, "GET", "/gateway/{gatewayId}/updates/{updateId}", path_shape: "GetUpdateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETUPDATE}

    # Lists the updates on a gateway. Results are paginated. Use `nextToken`
    # to get the next page.
    rest_operation list_updates, "ListUpdates", ::AWS::RTBFabric::ListUpdatesRequest, ::AWS::RTBFabric::ListUpdatesResponse, "GET", "/gateway/{gatewayId}/updates", path_shape: "ListUpdatesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTUPDATES}

    # Creates a requester gateway.
    rest_operation create_requester_gateway, "CreateRequesterGateway", ::AWS::RTBFabric::CreateRequesterGatewayRequest, ::AWS::RTBFabric::CreateRequesterGatewayResponse, "POST", "/requester-gateway",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREQUESTERGATEWAY},
      idempotency_token: true

    # Retrieves information about a requester gateway.
    rest_operation get_requester_gateway, "GetRequesterGateway", ::AWS::RTBFabric::GetRequesterGatewayRequest, ::AWS::RTBFabric::GetRequesterGatewayResponse, "GET", "/requester-gateway/{gatewayId}", path_shape: "GetRequesterGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREQUESTERGATEWAY}

    # Deletes a requester gateway.
    rest_operation delete_requester_gateway, "DeleteRequesterGateway", ::AWS::RTBFabric::DeleteRequesterGatewayRequest, ::AWS::RTBFabric::DeleteRequesterGatewayResponse, "DELETE", "/requester-gateway/{gatewayId}", path_shape: "DeleteRequesterGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREQUESTERGATEWAY}

    # Updates a requester gateway.
    rest_operation update_requester_gateway, "UpdateRequesterGateway", ::AWS::RTBFabric::UpdateRequesterGatewayRequest, ::AWS::RTBFabric::UpdateRequesterGatewayResponse, "POST", "/requester-gateway/{gatewayId}/update", path_shape: "UpdateRequesterGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEREQUESTERGATEWAY},
      idempotency_token: true

    # Creates an outbound external link.
    rest_operation create_outbound_external_link, "CreateOutboundExternalLink", ::AWS::RTBFabric::CreateOutboundExternalLinkRequest, ::AWS::RTBFabric::CreateOutboundExternalLinkResponse, "POST", "/requester-gateway/{gatewayId}/outbound-external-link", path_shape: "CreateOutboundExternalLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEOUTBOUNDEXTERNALLINK},
      idempotency_token: true

    # Deletes an outbound external link.
    rest_operation delete_outbound_external_link, "DeleteOutboundExternalLink", ::AWS::RTBFabric::DeleteOutboundExternalLinkRequest, ::AWS::RTBFabric::DeleteOutboundExternalLinkResponse, "DELETE", "/requester-gateway/{gatewayId}/outbound-external-link/{linkId}", path_shape: "DeleteOutboundExternalLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEOUTBOUNDEXTERNALLINK}

    # Retrieves information about an outbound external link.
    rest_operation get_outbound_external_link, "GetOutboundExternalLink", ::AWS::RTBFabric::GetOutboundExternalLinkRequest, ::AWS::RTBFabric::GetOutboundExternalLinkResponse, "GET", "/requester-gateway/{gatewayId}/outbound-external-link/{linkId}", path_shape: "GetOutboundExternalLinkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOUTBOUNDEXTERNALLINK}

    # Creates a responder gateway.
    #
    # **Important:**
    #
    # A domain name or managed endpoint is required.
    rest_operation create_responder_gateway, "CreateResponderGateway", ::AWS::RTBFabric::CreateResponderGatewayRequest, ::AWS::RTBFabric::CreateResponderGatewayResponse, "POST", "/responder-gateway",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERESPONDERGATEWAY},
      idempotency_token: true

    # Retrieves information about a responder gateway.
    rest_operation get_responder_gateway, "GetResponderGateway", ::AWS::RTBFabric::GetResponderGatewayRequest, ::AWS::RTBFabric::GetResponderGatewayResponse, "GET", "/responder-gateway/{gatewayId}", path_shape: "GetResponderGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRESPONDERGATEWAY}

    # Deletes a responder gateway.
    rest_operation delete_responder_gateway, "DeleteResponderGateway", ::AWS::RTBFabric::DeleteResponderGatewayRequest, ::AWS::RTBFabric::DeleteResponderGatewayResponse, "DELETE", "/responder-gateway/{gatewayId}", path_shape: "DeleteResponderGatewayRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESPONDERGATEWAY}

    # Associates an ACM certificate with a responder gateway.
    rest_operation associate_certificate, "AssociateCertificate", ::AWS::RTBFabric::AssociateCertificateRequest, ::AWS::RTBFabric::AssociateCertificateResponse, "POST", "/responder-gateway/{gatewayId}/certificate", path_shape: "AssociateCertificateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECERTIFICATE},
      idempotency_token: true

    # Removes a certificate association from a responder gateway.
    rest_operation disassociate_certificate, "DisassociateCertificate", ::AWS::RTBFabric::DisassociateCertificateRequest, ::AWS::RTBFabric::DisassociateCertificateResponse, "DELETE", "/responder-gateway/{gatewayId}/certificate", path_shape: "DisassociateCertificateRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECERTIFICATE}

    # Retrieves the details of a certificate association with a responder
    # gateway.
    rest_operation get_certificate_association, "GetCertificateAssociation", ::AWS::RTBFabric::GetCertificateAssociationRequest, ::AWS::RTBFabric::GetCertificateAssociationResponse, "GET", "/responder-gateway/{gatewayId}/certificate", path_shape: "GetCertificateAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCERTIFICATEASSOCIATION}

    # Lists the certificate associations for a responder gateway.
    rest_operation list_certificate_associations, "ListCertificateAssociations", ::AWS::RTBFabric::ListCertificateAssociationsRequest, ::AWS::RTBFabric::ListCertificateAssociationsResponse, "GET", "/responder-gateway/{gatewayId}/certificates", path_shape: "ListCertificateAssociationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCERTIFICATEASSOCIATIONS}

    # Updates the description, Auto Scaling group managed endpoint
    # configuration, trust store configuration, and client routing policy of
    # a responder gateway. This operation also updates the `protocols` list
    # in the listener configuration.
    #
    # You cannot change the `domainName`, `port`, and `protocol` values that
    # you set when you create a responder gateway. To change any of them,
    # delete the gateway and create a new one.
    rest_operation update_responder_gateway, "UpdateResponderGateway", ::AWS::RTBFabric::UpdateResponderGatewayRequest, ::AWS::RTBFabric::UpdateResponderGatewayResponse, "POST", "/responder-gateway/{gatewayId}/update", path_shape: "UpdateResponderGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESPONDERGATEWAY},
      idempotency_token: true

    # Creates an inbound external link.
    rest_operation create_inbound_external_link, "CreateInboundExternalLink", ::AWS::RTBFabric::CreateInboundExternalLinkRequest, ::AWS::RTBFabric::CreateInboundExternalLinkResponse, "POST", "/responder-gateway/{gatewayId}/inbound-external-link", path_shape: "CreateInboundExternalLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINBOUNDEXTERNALLINK},
      idempotency_token: true

    # Deletes an inbound external link.
    rest_operation delete_inbound_external_link, "DeleteInboundExternalLink", ::AWS::RTBFabric::DeleteInboundExternalLinkRequest, ::AWS::RTBFabric::DeleteInboundExternalLinkResponse, "DELETE", "/responder-gateway/{gatewayId}/inbound-external-link/{linkId}", path_shape: "DeleteInboundExternalLinkRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINBOUNDEXTERNALLINK}

    # Retrieves information about an inbound external link.
    rest_operation get_inbound_external_link, "GetInboundExternalLink", ::AWS::RTBFabric::GetInboundExternalLinkRequest, ::AWS::RTBFabric::GetInboundExternalLinkResponse, "GET", "/responder-gateway/{gatewayId}/inbound-external-link/{linkId}", path_shape: "GetInboundExternalLinkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINBOUNDEXTERNALLINK}

    def list_available_modules_pages(input : ListAvailableModulesRequest) : ::Iterator(ListAvailableModulesResponse)
      Paginators::ListAvailableModules.new(self, input)
    end

    define_kwargs_overload(:list_available_modules_pages, ListAvailableModulesRequest, ::Iterator(ListAvailableModulesResponse))

    def list_available_modules_each_item(input : ListAvailableModulesRequest) : ::Iterator(AvailableModuleSummary)
      list_available_modules_pages(input).flat_map do |page|
        page.modules || ::Array(AvailableModuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_modules_each_item, ListAvailableModulesRequest, ::Iterator(AvailableModuleSummary))

    def list_available_module_versions_pages(input : ListAvailableModuleVersionsRequest) : ::Iterator(ListAvailableModuleVersionsResponse)
      Paginators::ListAvailableModuleVersions.new(self, input)
    end

    define_kwargs_overload(:list_available_module_versions_pages, ListAvailableModuleVersionsRequest, ::Iterator(ListAvailableModuleVersionsResponse))

    def list_available_module_versions_each_item(input : ListAvailableModuleVersionsRequest) : ::Iterator(AvailableModuleVersionSummary)
      list_available_module_versions_pages(input).flat_map do |page|
        page.versions || ::Array(AvailableModuleVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_module_versions_each_item, ListAvailableModuleVersionsRequest, ::Iterator(AvailableModuleVersionSummary))

    def list_requester_gateways_pages(input : ListRequesterGatewaysRequest) : ::Iterator(ListRequesterGatewaysResponse)
      Paginators::ListRequesterGateways.new(self, input)
    end

    define_kwargs_overload(:list_requester_gateways_pages, ListRequesterGatewaysRequest, ::Iterator(ListRequesterGatewaysResponse))

    def list_requester_gateways_each_item(input : ListRequesterGatewaysRequest) : ::Iterator(::String)
      list_requester_gateways_pages(input).flat_map do |page|
        page.gateway_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_requester_gateways_each_item, ListRequesterGatewaysRequest, ::Iterator(::String))

    def list_responder_gateways_pages(input : ListResponderGatewaysRequest) : ::Iterator(ListResponderGatewaysResponse)
      Paginators::ListResponderGateways.new(self, input)
    end

    define_kwargs_overload(:list_responder_gateways_pages, ListResponderGatewaysRequest, ::Iterator(ListResponderGatewaysResponse))

    def list_responder_gateways_each_item(input : ListResponderGatewaysRequest) : ::Iterator(::String)
      list_responder_gateways_pages(input).flat_map do |page|
        page.gateway_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_responder_gateways_each_item, ListResponderGatewaysRequest, ::Iterator(::String))

    def list_links_pages(input : ListLinksRequest) : ::Iterator(ListLinksResponse)
      Paginators::ListLinks.new(self, input)
    end

    define_kwargs_overload(:list_links_pages, ListLinksRequest, ::Iterator(ListLinksResponse))

    def list_links_each_item(input : ListLinksRequest) : ::Iterator(ListLinksResponseStructure)
      list_links_pages(input).flat_map do |page|
        page.links || ::Array(ListLinksResponseStructure?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_links_each_item, ListLinksRequest, ::Iterator(ListLinksResponseStructure))

    def list_link_routing_rules_pages(input : ListLinkRoutingRulesRequest) : ::Iterator(ListLinkRoutingRulesResponse)
      Paginators::ListLinkRoutingRules.new(self, input)
    end

    define_kwargs_overload(:list_link_routing_rules_pages, ListLinkRoutingRulesRequest, ::Iterator(ListLinkRoutingRulesResponse))

    def list_link_routing_rules_each_item(input : ListLinkRoutingRulesRequest) : ::Iterator(LinkRoutingRuleSummary)
      list_link_routing_rules_pages(input).flat_map do |page|
        page.rules || ::Array(LinkRoutingRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_link_routing_rules_each_item, ListLinkRoutingRulesRequest, ::Iterator(LinkRoutingRuleSummary))

    def list_updates_pages(input : ListUpdatesRequest) : ::Iterator(ListUpdatesResponse)
      Paginators::ListUpdates.new(self, input)
    end

    define_kwargs_overload(:list_updates_pages, ListUpdatesRequest, ::Iterator(ListUpdatesResponse))

    def list_updates_each_item(input : ListUpdatesRequest) : ::Iterator(UpdateSummary)
      list_updates_pages(input).flat_map do |page|
        page.updates || ::Array(UpdateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_updates_each_item, ListUpdatesRequest, ::Iterator(UpdateSummary))

    def list_certificate_associations_pages(input : ListCertificateAssociationsRequest) : ::Iterator(ListCertificateAssociationsResponse)
      Paginators::ListCertificateAssociations.new(self, input)
    end

    define_kwargs_overload(:list_certificate_associations_pages, ListCertificateAssociationsRequest, ::Iterator(ListCertificateAssociationsResponse))

    def list_certificate_associations_each_item(input : ListCertificateAssociationsRequest) : ::Iterator(CertificateAssociationSummary)
      list_certificate_associations_pages(input).flat_map do |page|
        page.certificate_associations || ::Array(CertificateAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_associations_each_item, ListCertificateAssociationsRequest, ::Iterator(CertificateAssociationSummary))

    def wait_until_link_accepted(input : GetLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLinkResponse
      AWS::Waiters.poll(
        waiter_name: "LinkAccepted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACCEPTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_link_accepted, GetLinkRequest, GetLinkResponse)

    def wait_until_link_active(input : GetLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLinkResponse
      AWS::Waiters.poll(
        waiter_name: "LinkActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_link_active, GetLinkRequest, GetLinkResponse)

    def wait_until_link_deleted(input : GetLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLinkResponse
      AWS::Waiters.poll(
        waiter_name: "LinkDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_link_deleted, GetLinkRequest, GetLinkResponse)

    def wait_until_link_routing_rule_active(input : GetLinkRoutingRuleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLinkRoutingRuleResponse
      AWS::Waiters.poll(
        waiter_name: "LinkRoutingRuleActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLinkRoutingRuleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_link_routing_rule(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetLinkRoutingRuleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_link_routing_rule_active, GetLinkRoutingRuleRequest, GetLinkRoutingRuleResponse)

    def wait_until_link_routing_rule_deleted(input : GetLinkRoutingRuleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLinkRoutingRuleResponse?
      AWS::Waiters.poll(
        waiter_name: "LinkRoutingRuleDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetLinkRoutingRuleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_link_routing_rule(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetLinkRoutingRuleResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_link_routing_rule_deleted, GetLinkRoutingRuleRequest, GetLinkRoutingRuleResponse?)

    def wait_until_requester_gateway_active(input : GetRequesterGatewayRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRequesterGatewayResponse
      AWS::Waiters.poll(
        waiter_name: "RequesterGatewayActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRequesterGatewayResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_requester_gateway(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRequesterGatewayResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_requester_gateway_active, GetRequesterGatewayRequest, GetRequesterGatewayResponse)

    def wait_until_requester_gateway_deleted(input : GetRequesterGatewayRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRequesterGatewayResponse?
      AWS::Waiters.poll(
        waiter_name: "RequesterGatewayDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRequesterGatewayResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_requester_gateway(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRequesterGatewayResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_requester_gateway_deleted, GetRequesterGatewayRequest, GetRequesterGatewayResponse?)

    def wait_until_outbound_external_link_active(input : GetOutboundExternalLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetOutboundExternalLinkResponse
      AWS::Waiters.poll(
        waiter_name: "OutboundExternalLinkActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetOutboundExternalLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_outbound_external_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ISOLATED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetOutboundExternalLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_outbound_external_link_active, GetOutboundExternalLinkRequest, GetOutboundExternalLinkResponse)

    def wait_until_outbound_external_link_deleted(input : GetOutboundExternalLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetOutboundExternalLinkResponse
      AWS::Waiters.poll(
        waiter_name: "OutboundExternalLinkDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetOutboundExternalLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_outbound_external_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetOutboundExternalLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_outbound_external_link_deleted, GetOutboundExternalLinkRequest, GetOutboundExternalLinkResponse)

    def wait_until_responder_gateway_active(input : GetResponderGatewayRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetResponderGatewayResponse
      AWS::Waiters.poll(
        waiter_name: "ResponderGatewayActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetResponderGatewayResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_responder_gateway(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetResponderGatewayResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_responder_gateway_active, GetResponderGatewayRequest, GetResponderGatewayResponse)

    def wait_until_responder_gateway_deleted(input : GetResponderGatewayRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetResponderGatewayResponse?
      AWS::Waiters.poll(
        waiter_name: "ResponderGatewayDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetResponderGatewayResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_responder_gateway(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetResponderGatewayResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_responder_gateway_deleted, GetResponderGatewayRequest, GetResponderGatewayResponse?)

    def wait_until_certificate_associated(input : GetCertificateAssociationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCertificateAssociationResponse
      AWS::Waiters.poll(
        waiter_name: "CertificateAssociated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCertificateAssociationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_certificate_association(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ASSOCIATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DISASSOCIATED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING_DISASSOCIATION" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetCertificateAssociationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_associated, GetCertificateAssociationRequest, GetCertificateAssociationResponse)

    def wait_until_certificate_disassociated(input : GetCertificateAssociationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCertificateAssociationResponse?
      AWS::Waiters.poll(
        waiter_name: "CertificateDisassociated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCertificateAssociationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_certificate_association(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DISASSOCIATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING_ASSOCIATION" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetCertificateAssociationResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_disassociated, GetCertificateAssociationRequest, GetCertificateAssociationResponse?)

    def wait_until_inbound_external_link_active(input : GetInboundExternalLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetInboundExternalLinkResponse
      AWS::Waiters.poll(
        waiter_name: "InboundExternalLinkActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetInboundExternalLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_inbound_external_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ISOLATED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetInboundExternalLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_inbound_external_link_active, GetInboundExternalLinkRequest, GetInboundExternalLinkResponse)

    def wait_until_inbound_external_link_deleted(input : GetInboundExternalLinkRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetInboundExternalLinkResponse
      AWS::Waiters.poll(
        waiter_name: "InboundExternalLinkDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetInboundExternalLinkResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_inbound_external_link(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetInboundExternalLinkResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_inbound_external_link_deleted, GetInboundExternalLinkRequest, GetInboundExternalLinkResponse)
    OPERATIONS = {
      {name: :get_available_module, input: GetAvailableModuleRequest, output: GetAvailableModuleResponse, kind: :request},
      {name: :get_available_module_version, input: GetAvailableModuleVersionRequest, output: GetAvailableModuleVersionResponse, kind: :request},
      {name: :list_available_modules, input: ListAvailableModulesRequest, output: ListAvailableModulesResponse, kind: :request},
      {name: :list_available_module_versions, input: ListAvailableModuleVersionsRequest, output: ListAvailableModuleVersionsResponse, kind: :request},
      {name: :list_requester_gateways, input: ListRequesterGatewaysRequest, output: ListRequesterGatewaysResponse, kind: :request},
      {name: :list_responder_gateways, input: ListResponderGatewaysRequest, output: ListResponderGatewaysResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_link, input: CreateLinkRequest, output: CreateLinkResponse, kind: :request},
      {name: :get_link, input: GetLinkRequest, output: GetLinkResponse, kind: :request},
      {name: :delete_link, input: DeleteLinkRequest, output: DeleteLinkResponse, kind: :request},
      {name: :list_links, input: ListLinksRequest, output: ListLinksResponse, kind: :request},
      {name: :accept_link, input: AcceptLinkRequest, output: AcceptLinkResponse, kind: :request},
      {name: :put_link_flows, input: PutLinkFlowsRequest, output: PutLinkFlowsResponse, kind: :request},
      {name: :reject_link, input: RejectLinkRequest, output: RejectLinkResponse, kind: :request},
      {name: :update_link, input: UpdateLinkRequest, output: UpdateLinkResponse, kind: :request},
      {name: :update_link_module_flow, input: UpdateLinkModuleFlowRequest, output: UpdateLinkModuleFlowResponse, kind: :request},
      {name: :create_link_routing_rule, input: CreateLinkRoutingRuleRequest, output: CreateLinkRoutingRuleResponse, kind: :request},
      {name: :get_link_routing_rule, input: GetLinkRoutingRuleRequest, output: GetLinkRoutingRuleResponse, kind: :request},
      {name: :update_link_routing_rule, input: UpdateLinkRoutingRuleRequest, output: UpdateLinkRoutingRuleResponse, kind: :request},
      {name: :delete_link_routing_rule, input: DeleteLinkRoutingRuleRequest, output: DeleteLinkRoutingRuleResponse, kind: :request},
      {name: :list_link_routing_rules, input: ListLinkRoutingRulesRequest, output: ListLinkRoutingRulesResponse, kind: :request},
      {name: :get_update, input: GetUpdateRequest, output: GetUpdateResponse, kind: :request},
      {name: :list_updates, input: ListUpdatesRequest, output: ListUpdatesResponse, kind: :request},
      {name: :create_requester_gateway, input: CreateRequesterGatewayRequest, output: CreateRequesterGatewayResponse, kind: :request},
      {name: :get_requester_gateway, input: GetRequesterGatewayRequest, output: GetRequesterGatewayResponse, kind: :request},
      {name: :delete_requester_gateway, input: DeleteRequesterGatewayRequest, output: DeleteRequesterGatewayResponse, kind: :request},
      {name: :update_requester_gateway, input: UpdateRequesterGatewayRequest, output: UpdateRequesterGatewayResponse, kind: :request},
      {name: :create_outbound_external_link, input: CreateOutboundExternalLinkRequest, output: CreateOutboundExternalLinkResponse, kind: :request},
      {name: :delete_outbound_external_link, input: DeleteOutboundExternalLinkRequest, output: DeleteOutboundExternalLinkResponse, kind: :request},
      {name: :get_outbound_external_link, input: GetOutboundExternalLinkRequest, output: GetOutboundExternalLinkResponse, kind: :request},
      {name: :create_responder_gateway, input: CreateResponderGatewayRequest, output: CreateResponderGatewayResponse, kind: :request},
      {name: :get_responder_gateway, input: GetResponderGatewayRequest, output: GetResponderGatewayResponse, kind: :request},
      {name: :delete_responder_gateway, input: DeleteResponderGatewayRequest, output: DeleteResponderGatewayResponse, kind: :request},
      {name: :associate_certificate, input: AssociateCertificateRequest, output: AssociateCertificateResponse, kind: :request},
      {name: :disassociate_certificate, input: DisassociateCertificateRequest, output: DisassociateCertificateResponse, kind: :request},
      {name: :get_certificate_association, input: GetCertificateAssociationRequest, output: GetCertificateAssociationResponse, kind: :request},
      {name: :list_certificate_associations, input: ListCertificateAssociationsRequest, output: ListCertificateAssociationsResponse, kind: :request},
      {name: :update_responder_gateway, input: UpdateResponderGatewayRequest, output: UpdateResponderGatewayResponse, kind: :request},
      {name: :create_inbound_external_link, input: CreateInboundExternalLinkRequest, output: CreateInboundExternalLinkResponse, kind: :request},
      {name: :delete_inbound_external_link, input: DeleteInboundExternalLinkRequest, output: DeleteInboundExternalLinkResponse, kind: :request},
      {name: :get_inbound_external_link, input: GetInboundExternalLinkRequest, output: GetInboundExternalLinkResponse, kind: :request},
    }
  end
end
