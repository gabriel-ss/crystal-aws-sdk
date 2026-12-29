require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaConnect
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "mediaconnect", sdk_id: "MediaConnect")
    end

    private RETRYABLE_ERRORS_LISTENTITLEMENTS               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTTAGSFORGLOBALRESOURCE      = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_TAGGLOBALRESOURCE              = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                    = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_UNTAGGLOBALRESOURCE            = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"InternalServerErrorException"}
    private RETRYABLE_ERRORS_CREATEBRIDGE                   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEBRIDGE                 = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEBRIDGE                   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEBRIDGE                   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTBRIDGES                    = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDBRIDGEOUTPUTS               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDBRIDGESOURCES               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEBRIDGEOUTPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEBRIDGESOURCE             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEBRIDGEOUTPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEBRIDGESOURCE             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEBRIDGESTATE              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REGISTERDESTINATIONENDPOINT    = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETDESTINATIONENDPOINT         = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEDESTINATIONENDPOINT      = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DEREGISTERDESTINATIONENDPOINT  = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTDESTINATIONENDPOINTS       = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CONNECTENDPOINTS               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DISCONNECTENDPOINTS            = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_BATCHGETDESTINATIONENDPOINT    = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEFLOW                     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEFLOW                   = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEFLOW                     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEFLOW                     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTFLOWS                      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDFLOWMEDIASTREAMS            = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDFLOWOUTPUTS                 = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDFLOWSOURCES                 = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_ADDFLOWVPCINTERFACES           = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEFLOWSOURCEMETADATA     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEFLOWSOURCETHUMBNAIL    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GRANTFLOWENTITLEMENTS          = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEFLOWMEDIASTREAM          = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEFLOWOUTPUT               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEFLOWSOURCE               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REMOVEFLOWVPCINTERFACE         = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REVOKEFLOWENTITLEMENT          = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTFLOW                      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STOPFLOW                       = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEFLOWENTITLEMENT          = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEFLOWMEDIASTREAM          = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEFLOWOUTPUT               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEFLOWSOURCE               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEGATEWAYINSTANCE        = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEGATEWAYINSTANCE          = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DEREGISTERGATEWAYINSTANCE      = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTGATEWAYINSTANCES           = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEGATEWAY                  = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEGATEWAY                = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEGATEWAY                  = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTGATEWAYS                   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEOFFERING               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTOFFERINGS                  = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_PURCHASEOFFERING               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBERESERVATION            = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTRESERVATIONS               = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEROUTERINPUT              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETROUTERINPUT                 = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEROUTERINPUT              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEROUTERINPUT              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTROUTERINPUTS               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETROUTERINPUTSOURCEMETADATA   = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETROUTERINPUTTHUMBNAIL        = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_RESTARTROUTERINPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTROUTERINPUT               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STOPROUTERINPUT                = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_BATCHGETROUTERINPUT            = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEROUTERNETWORKINTERFACE   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETROUTERNETWORKINTERFACE      = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEROUTERNETWORKINTERFACE   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEROUTERNETWORKINTERFACE   = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTROUTERNETWORKINTERFACES    = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_BATCHGETROUTERNETWORKINTERFACE = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEROUTEROUTPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETROUTEROUTPUT                = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEROUTEROUTPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEROUTEROUTPUT             = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTROUTEROUTPUTS              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_RESTARTROUTEROUTPUT            = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTROUTEROUTPUT              = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STOPROUTEROUTPUT               = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_TAKEROUTERINPUT                = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_BATCHGETROUTEROUTPUT           = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_REGISTERSOURCEENDPOINT         = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETSOURCEENDPOINT              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATESOURCEENDPOINT           = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DEREGISTERSOURCEENDPOINT       = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTSOURCEENDPOINTS            = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_BATCHGETSOURCEENDPOINT         = ::Set(::String){"ConflictException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    # Displays a list of all entitlements that have been granted to this
    # account. This request returns 20 results per page.
    rest_operation list_entitlements, "ListEntitlements", ::AWS::MediaConnect::ListEntitlementsRequest, ::AWS::MediaConnect::ListEntitlementsResponse, "GET", "/v1/entitlements",
      errors: [BadRequestException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENTITLEMENTS}

    # Lists the tags associated with a global resource in AWS Elemental
    # MediaConnect. The API supports the following global resources: router
    # inputs, router outputs and router network interfaces.
    rest_operation list_tags_for_global_resource, "ListTagsForGlobalResource", ::AWS::MediaConnect::ListTagsForGlobalResourceRequest, ::AWS::MediaConnect::ListTagsForGlobalResourceResponse, "GET", "/tags/global/{ResourceArn}", path_shape: "ListTagsForGlobalResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORGLOBALRESOURCE}

    # List all tags on a MediaConnect resource in the current region.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaConnect::ListTagsForResourceRequest, ::AWS::MediaConnect::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Adds tags to a global resource in AWS Elemental MediaConnect. The API
    # supports the following global resources: router inputs, router outputs
    # and router network interfaces.
    rest_operation tag_global_resource, "TagGlobalResource", ::AWS::MediaConnect::TagGlobalResourceRequest, nil, "POST", "/tags/global/{ResourceArn}", return_type: Nil, path_shape: "TagGlobalResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGGLOBALRESOURCE}

    # Associates the specified tags to a resource with the specified
    # `resourceArn` in the current region. If existing tags on a resource
    # are not specified in the request parameters, they are not changed.
    # When a resource is deleted, the tags associated with that resource are
    # deleted as well.
    rest_operation tag_resource, "TagResource", ::AWS::MediaConnect::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes tags from a global resource in AWS Elemental MediaConnect. The
    # API supports the following global resources: router inputs, router
    # outputs and router network interfaces.
    rest_operation untag_global_resource, "UntagGlobalResource", ::AWS::MediaConnect::UntagGlobalResourceRequest, nil, "DELETE", "/tags/global/{ResourceArn}", return_type: Nil, path_shape: "UntagGlobalResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGGLOBALRESOURCE}

    # Deletes specified tags from a resource in the current region.
    rest_operation untag_resource, "UntagResource", ::AWS::MediaConnect::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a new bridge. The request must include one source.
    rest_operation create_bridge, "CreateBridge", ::AWS::MediaConnect::CreateBridgeRequest, ::AWS::MediaConnect::CreateBridgeResponse, "POST", "/v1/bridges",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, CreateBridge420Exception, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBRIDGE}

    # Displays the details of a bridge.
    rest_operation describe_bridge, "DescribeBridge", ::AWS::MediaConnect::DescribeBridgeRequest, ::AWS::MediaConnect::DescribeBridgeResponse, "GET", "/v1/bridges/{BridgeArn}", path_shape: "DescribeBridgeRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEBRIDGE}

    # Updates the bridge.
    rest_operation update_bridge, "UpdateBridge", ::AWS::MediaConnect::UpdateBridgeRequest, ::AWS::MediaConnect::UpdateBridgeResponse, "PUT", "/v1/bridges/{BridgeArn}", path_shape: "UpdateBridgeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRIDGE}

    # Deletes a bridge. Before you can delete a bridge, you must stop the
    # bridge.
    rest_operation delete_bridge, "DeleteBridge", ::AWS::MediaConnect::DeleteBridgeRequest, ::AWS::MediaConnect::DeleteBridgeResponse, "DELETE", "/v1/bridges/{BridgeArn}", path_shape: "DeleteBridgeRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBRIDGE}

    # Displays a list of bridges that are associated with this account and
    # an optionally specified Amazon Resource Name (ARN). This request
    # returns a paginated result.
    rest_operation list_bridges, "ListBridges", ::AWS::MediaConnect::ListBridgesRequest, ::AWS::MediaConnect::ListBridgesResponse, "GET", "/v1/bridges",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBRIDGES}

    # Adds outputs to an existing bridge.
    rest_operation add_bridge_outputs, "AddBridgeOutputs", ::AWS::MediaConnect::AddBridgeOutputsRequest, ::AWS::MediaConnect::AddBridgeOutputsResponse, "POST", "/v1/bridges/{BridgeArn}/outputs", path_shape: "AddBridgeOutputsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDBRIDGEOUTPUTS}

    # Adds sources to an existing bridge.
    rest_operation add_bridge_sources, "AddBridgeSources", ::AWS::MediaConnect::AddBridgeSourcesRequest, ::AWS::MediaConnect::AddBridgeSourcesResponse, "POST", "/v1/bridges/{BridgeArn}/sources", path_shape: "AddBridgeSourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDBRIDGESOURCES}

    # Removes an output from a bridge.
    rest_operation remove_bridge_output, "RemoveBridgeOutput", ::AWS::MediaConnect::RemoveBridgeOutputRequest, ::AWS::MediaConnect::RemoveBridgeOutputResponse, "DELETE", "/v1/bridges/{BridgeArn}/outputs/{OutputName}", path_shape: "RemoveBridgeOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEBRIDGEOUTPUT}

    # Removes a source from a bridge.
    rest_operation remove_bridge_source, "RemoveBridgeSource", ::AWS::MediaConnect::RemoveBridgeSourceRequest, ::AWS::MediaConnect::RemoveBridgeSourceResponse, "DELETE", "/v1/bridges/{BridgeArn}/sources/{SourceName}", path_shape: "RemoveBridgeSourceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEBRIDGESOURCE}

    # Updates an existing bridge output.
    rest_operation update_bridge_output, "UpdateBridgeOutput", ::AWS::MediaConnect::UpdateBridgeOutputRequest, ::AWS::MediaConnect::UpdateBridgeOutputResponse, "PUT", "/v1/bridges/{BridgeArn}/outputs/{OutputName}", path_shape: "UpdateBridgeOutputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRIDGEOUTPUT}

    # Updates an existing bridge source.
    rest_operation update_bridge_source, "UpdateBridgeSource", ::AWS::MediaConnect::UpdateBridgeSourceRequest, ::AWS::MediaConnect::UpdateBridgeSourceResponse, "PUT", "/v1/bridges/{BridgeArn}/sources/{SourceName}", path_shape: "UpdateBridgeSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRIDGESOURCE}

    # Updates the bridge state.
    rest_operation update_bridge_state, "UpdateBridgeState", ::AWS::MediaConnect::UpdateBridgeStateRequest, ::AWS::MediaConnect::UpdateBridgeStateResponse, "PUT", "/v1/bridges/{BridgeArn}/state", path_shape: "UpdateBridgeStateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRIDGESTATE}

    # Registers a new destination endpoint in MediaConnect.
    rest_operation register_destination_endpoint, "RegisterDestinationEndpoint", ::AWS::MediaConnect::RegisterDestinationEndpointRequest, ::AWS::MediaConnect::RegisterDestinationEndpointResponse, "POST", "/v1/destinationEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, DestinationEndpointServiceQuotaExceededException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERDESTINATIONENDPOINT},
      idempotency_token: true

    # Retrieves information about a destination endpoint.
    rest_operation get_destination_endpoint, "GetDestinationEndpoint", ::AWS::MediaConnect::GetDestinationEndpointRequest, ::AWS::MediaConnect::GetDestinationEndpointResponse, "GET", "/v1/destinationEndpoint/{Arn}", path_shape: "GetDestinationEndpointRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDESTINATIONENDPOINT}

    # Updates the configuration of a destination endpoint.
    rest_operation update_destination_endpoint, "UpdateDestinationEndpoint", ::AWS::MediaConnect::UpdateDestinationEndpointRequest, ::AWS::MediaConnect::UpdateDestinationEndpointResponse, "PUT", "/v1/destinationEndpoint/{Arn}", path_shape: "UpdateDestinationEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDESTINATIONENDPOINT}

    # Deregisters a destination endpoint from MediaConnect.
    rest_operation deregister_destination_endpoint, "DeregisterDestinationEndpoint", ::AWS::MediaConnect::DeregisterDestinationEndpointRequest, ::AWS::MediaConnect::DeregisterDestinationEndpointResponse, "DELETE", "/v1/destinationEndpoint/{Arn}", path_shape: "DeregisterDestinationEndpointRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERDESTINATIONENDPOINT}

    # Retrieves a list of the destination endpoints in your account. The
    # results are paginated. Use the NextToken value that's returned to
    # retrieve additional results.
    rest_operation list_destination_endpoints, "ListDestinationEndpoints", ::AWS::MediaConnect::ListDestinationEndpointsRequest, ::AWS::MediaConnect::ListDestinationEndpointsResponse, "POST", "/v1/destinationEndpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDESTINATIONENDPOINTS}

    # Connects a source endpoint to a destination endpoint.
    rest_operation connect_endpoints, "ConnectEndpoints", ::AWS::MediaConnect::ConnectEndpointsRequest, ::AWS::MediaConnect::ConnectEndpointsResponse, "PUT", "/v1/connectEndpoints/{DestinationEndpointArn}", path_shape: "ConnectEndpointsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CONNECTENDPOINTS}

    # Disconnects a source endpoint from a destination endpoint.
    rest_operation disconnect_endpoints, "DisconnectEndpoints", ::AWS::MediaConnect::DisconnectEndpointsRequest, ::AWS::MediaConnect::DisconnectEndpointsResponse, "PUT", "/v1/disconnectEndpoints/{DestinationEndpointArn}", path_shape: "DisconnectEndpointsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISCONNECTENDPOINTS}

    # Retrieves information about multiple destination endpoints in a single
    # request.
    rest_operation batch_get_destination_endpoint, "BatchGetDestinationEndpoint", ::AWS::MediaConnect::BatchGetDestinationEndpointRequest, ::AWS::MediaConnect::BatchGetDestinationEndpointResponse, "GET", "/v1/destinationEndpoints",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETDESTINATIONENDPOINT}

    # Creates a new flow. The request must include one source. The request
    # optionally can include outputs (up to 50) and entitlements (up to 50).
    rest_operation create_flow, "CreateFlow", ::AWS::MediaConnect::CreateFlowRequest, ::AWS::MediaConnect::CreateFlowResponse, "POST", "/v1/flows",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CreateFlow420Exception, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFLOW}

    # Displays the details of a flow. The response includes the flow Amazon
    # Resource Name (ARN), name, and Availability Zone, as well as details
    # about the source, outputs, and entitlements.
    rest_operation describe_flow, "DescribeFlow", ::AWS::MediaConnect::DescribeFlowRequest, ::AWS::MediaConnect::DescribeFlowResponse, "GET", "/v1/flows/{FlowArn}", path_shape: "DescribeFlowRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEFLOW}

    # Updates an existing flow.
    #
    # **Note:**
    #
    # Because `UpdateFlowSources` and `UpdateFlow` are separate operations,
    # you can't change both the source type AND the flow size in a single
    # request.
    #
    # - If you have a `MEDIUM` flow and you want to change the flow source
    #   to NDI®: First, use the `UpdateFlow` operation to upgrade the flow
    #   size to `LARGE`.
    # - After that, you can then use the `UpdateFlowSource` operation to
    #   configure the NDI source.
    #
    # If you're switching from an NDI source to a transport stream (TS)
    # source and want to downgrade the flow size:
    #
    # - First, use the `UpdateFlowSource` operation to change the flow
    #   source type.
    # - After that, you can then use the `UpdateFlow` operation to downgrade
    #   the flow size to `MEDIUM`.
    rest_operation update_flow, "UpdateFlow", ::AWS::MediaConnect::UpdateFlowRequest, ::AWS::MediaConnect::UpdateFlowResponse, "PUT", "/v1/flows/{FlowArn}", path_shape: "UpdateFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLOW}

    # Deletes a flow. Before you can delete a flow, you must stop the flow.
    rest_operation delete_flow, "DeleteFlow", ::AWS::MediaConnect::DeleteFlowRequest, ::AWS::MediaConnect::DeleteFlowResponse, "DELETE", "/v1/flows/{FlowArn}", path_shape: "DeleteFlowRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFLOW}

    # Displays a list of flows that are associated with this account. This
    # request returns a paginated result.
    rest_operation list_flows, "ListFlows", ::AWS::MediaConnect::ListFlowsRequest, ::AWS::MediaConnect::ListFlowsResponse, "GET", "/v1/flows",
      errors: [BadRequestException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFLOWS}

    # Adds media streams to an existing flow. After you add a media stream
    # to a flow, you can associate it with a source and/or an output that
    # uses the ST 2110 JPEG XS or CDI protocol.
    rest_operation add_flow_media_streams, "AddFlowMediaStreams", ::AWS::MediaConnect::AddFlowMediaStreamsRequest, ::AWS::MediaConnect::AddFlowMediaStreamsResponse, "POST", "/v1/flows/{FlowArn}/mediaStreams", path_shape: "AddFlowMediaStreamsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDFLOWMEDIASTREAMS}

    # Adds outputs to an existing flow. You can create up to 50 outputs per
    # flow.
    rest_operation add_flow_outputs, "AddFlowOutputs", ::AWS::MediaConnect::AddFlowOutputsRequest, ::AWS::MediaConnect::AddFlowOutputsResponse, "POST", "/v1/flows/{FlowArn}/outputs", path_shape: "AddFlowOutputsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AddFlowOutputs420Exception, BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDFLOWOUTPUTS}

    # Adds sources to a flow.
    rest_operation add_flow_sources, "AddFlowSources", ::AWS::MediaConnect::AddFlowSourcesRequest, ::AWS::MediaConnect::AddFlowSourcesResponse, "POST", "/v1/flows/{FlowArn}/source", path_shape: "AddFlowSourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDFLOWSOURCES}

    # Adds VPC interfaces to a flow.
    rest_operation add_flow_vpc_interfaces, "AddFlowVpcInterfaces", ::AWS::MediaConnect::AddFlowVpcInterfacesRequest, ::AWS::MediaConnect::AddFlowVpcInterfacesResponse, "POST", "/v1/flows/{FlowArn}/vpcInterfaces", path_shape: "AddFlowVpcInterfacesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDFLOWVPCINTERFACES}

    # The `DescribeFlowSourceMetadata` API is used to view information about
    # the flow's source transport stream and programs. This API displays
    # status messages about the flow's source as well as details about the
    # program's video, audio, and other data.
    rest_operation describe_flow_source_metadata, "DescribeFlowSourceMetadata", ::AWS::MediaConnect::DescribeFlowSourceMetadataRequest, ::AWS::MediaConnect::DescribeFlowSourceMetadataResponse, "GET", "/v1/flows/{FlowArn}/source-metadata", path_shape: "DescribeFlowSourceMetadataRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEFLOWSOURCEMETADATA}

    # Describes the thumbnail for the flow source.
    rest_operation describe_flow_source_thumbnail, "DescribeFlowSourceThumbnail", ::AWS::MediaConnect::DescribeFlowSourceThumbnailRequest, ::AWS::MediaConnect::DescribeFlowSourceThumbnailResponse, "GET", "/v1/flows/{FlowArn}/source-thumbnail", path_shape: "DescribeFlowSourceThumbnailRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEFLOWSOURCETHUMBNAIL}

    # Grants entitlements to an existing flow.
    rest_operation grant_flow_entitlements, "GrantFlowEntitlements", ::AWS::MediaConnect::GrantFlowEntitlementsRequest, ::AWS::MediaConnect::GrantFlowEntitlementsResponse, "POST", "/v1/flows/{FlowArn}/entitlements", path_shape: "GrantFlowEntitlementsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, GrantFlowEntitlements420Exception, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GRANTFLOWENTITLEMENTS}

    # Removes a media stream from a flow. This action is only available if
    # the media stream is not associated with a source or output.
    rest_operation remove_flow_media_stream, "RemoveFlowMediaStream", ::AWS::MediaConnect::RemoveFlowMediaStreamRequest, ::AWS::MediaConnect::RemoveFlowMediaStreamResponse, "DELETE", "/v1/flows/{FlowArn}/mediaStreams/{MediaStreamName}", path_shape: "RemoveFlowMediaStreamRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEFLOWMEDIASTREAM}

    # Removes an output from an existing flow. This request can be made only
    # on an output that does not have an entitlement associated with it. If
    # the output has an entitlement, you must revoke the entitlement
    # instead. When an entitlement is revoked from a flow, the service
    # automatically removes the associated output.
    rest_operation remove_flow_output, "RemoveFlowOutput", ::AWS::MediaConnect::RemoveFlowOutputRequest, ::AWS::MediaConnect::RemoveFlowOutputResponse, "DELETE", "/v1/flows/{FlowArn}/outputs/{OutputArn}", path_shape: "RemoveFlowOutputRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEFLOWOUTPUT}

    # Removes a source from an existing flow. This request can be made only
    # if there is more than one source on the flow.
    rest_operation remove_flow_source, "RemoveFlowSource", ::AWS::MediaConnect::RemoveFlowSourceRequest, ::AWS::MediaConnect::RemoveFlowSourceResponse, "DELETE", "/v1/flows/{FlowArn}/source/{SourceArn}", path_shape: "RemoveFlowSourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEFLOWSOURCE}

    # Removes a VPC Interface from an existing flow. This request can be
    # made only on a VPC interface that does not have a Source or Output
    # associated with it. If the VPC interface is referenced by a Source or
    # Output, you must first delete or update the Source or Output to no
    # longer reference the VPC interface.
    rest_operation remove_flow_vpc_interface, "RemoveFlowVpcInterface", ::AWS::MediaConnect::RemoveFlowVpcInterfaceRequest, ::AWS::MediaConnect::RemoveFlowVpcInterfaceResponse, "DELETE", "/v1/flows/{FlowArn}/vpcInterfaces/{VpcInterfaceName}", path_shape: "RemoveFlowVpcInterfaceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEFLOWVPCINTERFACE}

    # Revokes an entitlement from a flow. Once an entitlement is revoked,
    # the content becomes unavailable to the subscriber and the associated
    # output is removed.
    rest_operation revoke_flow_entitlement, "RevokeFlowEntitlement", ::AWS::MediaConnect::RevokeFlowEntitlementRequest, ::AWS::MediaConnect::RevokeFlowEntitlementResponse, "DELETE", "/v1/flows/{FlowArn}/entitlements/{EntitlementArn}", path_shape: "RevokeFlowEntitlementRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEFLOWENTITLEMENT}

    # Starts a flow.
    rest_operation start_flow, "StartFlow", ::AWS::MediaConnect::StartFlowRequest, ::AWS::MediaConnect::StartFlowResponse, "POST", "/v1/flows/start/{FlowArn}", path_shape: "StartFlowRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTFLOW}

    # Stops a flow.
    rest_operation stop_flow, "StopFlow", ::AWS::MediaConnect::StopFlowRequest, ::AWS::MediaConnect::StopFlowResponse, "POST", "/v1/flows/stop/{FlowArn}", path_shape: "StopFlowRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPFLOW}

    # Updates an entitlement. You can change an entitlement's description,
    # subscribers, and encryption. If you change the subscribers, the
    # service will remove the outputs that are are used by the subscribers
    # that are removed.
    rest_operation update_flow_entitlement, "UpdateFlowEntitlement", ::AWS::MediaConnect::UpdateFlowEntitlementRequest, ::AWS::MediaConnect::UpdateFlowEntitlementResponse, "PUT", "/v1/flows/{FlowArn}/entitlements/{EntitlementArn}", path_shape: "UpdateFlowEntitlementRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLOWENTITLEMENT}

    # Updates an existing media stream.
    rest_operation update_flow_media_stream, "UpdateFlowMediaStream", ::AWS::MediaConnect::UpdateFlowMediaStreamRequest, ::AWS::MediaConnect::UpdateFlowMediaStreamResponse, "PUT", "/v1/flows/{FlowArn}/mediaStreams/{MediaStreamName}", path_shape: "UpdateFlowMediaStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLOWMEDIASTREAM}

    # Updates an existing flow output.
    rest_operation update_flow_output, "UpdateFlowOutput", ::AWS::MediaConnect::UpdateFlowOutputRequest, ::AWS::MediaConnect::UpdateFlowOutputResponse, "PUT", "/v1/flows/{FlowArn}/outputs/{OutputArn}", path_shape: "UpdateFlowOutputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLOWOUTPUT}

    # Updates the source of a flow.
    #
    # **Note:**
    #
    # Because `UpdateFlowSources` and `UpdateFlow` are separate operations,
    # you can't change both the source type AND the flow size in a single
    # request.
    #
    # - If you have a `MEDIUM` flow and you want to change the flow source
    #   to NDI®: First, use the `UpdateFlow` operation to upgrade the flow
    #   size to `LARGE`.
    # - After that, you can then use the `UpdateFlowSource` operation to
    #   configure the NDI source.
    #
    # If you're switching from an NDI source to a transport stream (TS)
    # source and want to downgrade the flow size:
    #
    # - First, use the `UpdateFlowSource` operation to change the flow
    #   source type.
    # - After that, you can then use the `UpdateFlow` operation to downgrade
    #   the flow size to `MEDIUM`.
    rest_operation update_flow_source, "UpdateFlowSource", ::AWS::MediaConnect::UpdateFlowSourceRequest, ::AWS::MediaConnect::UpdateFlowSourceResponse, "PUT", "/v1/flows/{FlowArn}/source/{SourceArn}", path_shape: "UpdateFlowSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLOWSOURCE}

    # Displays the details of an instance.
    rest_operation describe_gateway_instance, "DescribeGatewayInstance", ::AWS::MediaConnect::DescribeGatewayInstanceRequest, ::AWS::MediaConnect::DescribeGatewayInstanceResponse, "GET", "/v1/gateway-instances/{GatewayInstanceArn}", path_shape: "DescribeGatewayInstanceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGATEWAYINSTANCE}

    # Updates an existing gateway instance.
    rest_operation update_gateway_instance, "UpdateGatewayInstance", ::AWS::MediaConnect::UpdateGatewayInstanceRequest, ::AWS::MediaConnect::UpdateGatewayInstanceResponse, "PUT", "/v1/gateway-instances/{GatewayInstanceArn}", path_shape: "UpdateGatewayInstanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGATEWAYINSTANCE}

    # Deregisters an instance. Before you deregister an instance, all
    # bridges running on the instance must be stopped. If you want to
    # deregister an instance without stopping the bridges, you must use the
    # --force option.
    rest_operation deregister_gateway_instance, "DeregisterGatewayInstance", ::AWS::MediaConnect::DeregisterGatewayInstanceRequest, ::AWS::MediaConnect::DeregisterGatewayInstanceResponse, "DELETE", "/v1/gateway-instances/{GatewayInstanceArn}", path_shape: "DeregisterGatewayInstanceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERGATEWAYINSTANCE}

    # Displays a list of instances associated with the Amazon Web Services
    # account. This request returns a paginated result. You can use the
    # filterArn property to display only the instances associated with the
    # selected Gateway Amazon Resource Name (ARN).
    rest_operation list_gateway_instances, "ListGatewayInstances", ::AWS::MediaConnect::ListGatewayInstancesRequest, ::AWS::MediaConnect::ListGatewayInstancesResponse, "GET", "/v1/gateway-instances",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGATEWAYINSTANCES}

    # Creates a new gateway. The request must include at least one network
    # (up to four).
    rest_operation create_gateway, "CreateGateway", ::AWS::MediaConnect::CreateGatewayRequest, ::AWS::MediaConnect::CreateGatewayResponse, "POST", "/v1/gateways",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, CreateGateway420Exception, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGATEWAY}

    # Displays the details of a gateway. The response includes the gateway
    # Amazon Resource Name (ARN), name, and CIDR blocks, as well as details
    # about the networks.
    rest_operation describe_gateway, "DescribeGateway", ::AWS::MediaConnect::DescribeGatewayRequest, ::AWS::MediaConnect::DescribeGatewayResponse, "GET", "/v1/gateways/{GatewayArn}", path_shape: "DescribeGatewayRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGATEWAY}

    # Deletes a gateway. Before you can delete a gateway, you must
    # deregister its instances and delete its bridges.
    rest_operation delete_gateway, "DeleteGateway", ::AWS::MediaConnect::DeleteGatewayRequest, ::AWS::MediaConnect::DeleteGatewayResponse, "DELETE", "/v1/gateways/{GatewayArn}", path_shape: "DeleteGatewayRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGATEWAY}

    # Displays a list of gateways that are associated with this account.
    # This request returns a paginated result.
    rest_operation list_gateways, "ListGateways", ::AWS::MediaConnect::ListGatewaysRequest, ::AWS::MediaConnect::ListGatewaysResponse, "GET", "/v1/gateways",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGATEWAYS}

    # Displays the details of an offering. The response includes the
    # offering description, duration, outbound bandwidth, price, and Amazon
    # Resource Name (ARN).
    rest_operation describe_offering, "DescribeOffering", ::AWS::MediaConnect::DescribeOfferingRequest, ::AWS::MediaConnect::DescribeOfferingResponse, "GET", "/v1/offerings/{OfferingArn}", path_shape: "DescribeOfferingRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEOFFERING}

    # Displays a list of all offerings that are available to this account in
    # the current Amazon Web Services Region. If you have an active
    # reservation (which means you've purchased an offering that has already
    # started and hasn't expired yet), your account isn't eligible for other
    # offerings.
    rest_operation list_offerings, "ListOfferings", ::AWS::MediaConnect::ListOfferingsRequest, ::AWS::MediaConnect::ListOfferingsResponse, "GET", "/v1/offerings",
      errors: [BadRequestException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTOFFERINGS}

    # Submits a request to purchase an offering. If you already have an
    # active reservation, you can't purchase another offering.
    rest_operation purchase_offering, "PurchaseOffering", ::AWS::MediaConnect::PurchaseOfferingRequest, ::AWS::MediaConnect::PurchaseOfferingResponse, "POST", "/v1/offerings/{OfferingArn}", path_shape: "PurchaseOfferingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PURCHASEOFFERING}

    # Displays the details of a reservation. The response includes the
    # reservation name, state, start date and time, and the details of the
    # offering that make up the rest of the reservation (such as price,
    # duration, and outbound bandwidth).
    rest_operation describe_reservation, "DescribeReservation", ::AWS::MediaConnect::DescribeReservationRequest, ::AWS::MediaConnect::DescribeReservationResponse, "GET", "/v1/reservations/{ReservationArn}", path_shape: "DescribeReservationRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBERESERVATION}

    # Displays a list of all reservations that have been purchased by this
    # account in the current Amazon Web Services Region. This list includes
    # all reservations in all states (such as active and expired).
    rest_operation list_reservations, "ListReservations", ::AWS::MediaConnect::ListReservationsRequest, ::AWS::MediaConnect::ListReservationsResponse, "GET", "/v1/reservations",
      errors: [BadRequestException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESERVATIONS}

    # Creates a new router input in AWS Elemental MediaConnect.
    rest_operation create_router_input, "CreateRouterInput", ::AWS::MediaConnect::CreateRouterInputRequest, ::AWS::MediaConnect::CreateRouterInputResponse, "POST", "/v1/routerInput",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, RouterInputServiceQuotaExceededException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEROUTERINPUT},
      idempotency_token: true

    # Retrieves information about a specific router input in AWS Elemental
    # MediaConnect.
    rest_operation get_router_input, "GetRouterInput", ::AWS::MediaConnect::GetRouterInputRequest, ::AWS::MediaConnect::GetRouterInputResponse, "GET", "/v1/routerInput/{Arn}", path_shape: "GetRouterInputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETROUTERINPUT}

    # Updates the configuration of an existing router input in AWS Elemental
    # MediaConnect.
    rest_operation update_router_input, "UpdateRouterInput", ::AWS::MediaConnect::UpdateRouterInputRequest, ::AWS::MediaConnect::UpdateRouterInputResponse, "PUT", "/v1/routerInput/{Arn}", path_shape: "UpdateRouterInputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEROUTERINPUT}

    # Deletes a router input from AWS Elemental MediaConnect.
    rest_operation delete_router_input, "DeleteRouterInput", ::AWS::MediaConnect::DeleteRouterInputRequest, ::AWS::MediaConnect::DeleteRouterInputResponse, "DELETE", "/v1/routerInput/{Arn}", path_shape: "DeleteRouterInputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROUTERINPUT}

    # Retrieves a list of router inputs in AWS Elemental MediaConnect.
    rest_operation list_router_inputs, "ListRouterInputs", ::AWS::MediaConnect::ListRouterInputsRequest, ::AWS::MediaConnect::ListRouterInputsResponse, "POST", "/v1/routerInputs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTROUTERINPUTS}

    # Retrieves detailed metadata information about a specific router input
    # source, including stream details and connection state.
    rest_operation get_router_input_source_metadata, "GetRouterInputSourceMetadata", ::AWS::MediaConnect::GetRouterInputSourceMetadataRequest, ::AWS::MediaConnect::GetRouterInputSourceMetadataResponse, "GET", "/v1/routerInput/{Arn}/source-metadata", path_shape: "GetRouterInputSourceMetadataRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETROUTERINPUTSOURCEMETADATA}

    # Retrieves the thumbnail for a router input in AWS Elemental
    # MediaConnect.
    rest_operation get_router_input_thumbnail, "GetRouterInputThumbnail", ::AWS::MediaConnect::GetRouterInputThumbnailRequest, ::AWS::MediaConnect::GetRouterInputThumbnailResponse, "GET", "/v1/routerInput/{Arn}/thumbnail", path_shape: "GetRouterInputThumbnailRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETROUTERINPUTTHUMBNAIL}

    # Restarts a router input. This operation can be used to recover from
    # errors or refresh the input state.
    rest_operation restart_router_input, "RestartRouterInput", ::AWS::MediaConnect::RestartRouterInputRequest, ::AWS::MediaConnect::RestartRouterInputResponse, "POST", "/v1/routerInput/restart/{Arn}", path_shape: "RestartRouterInputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTARTROUTERINPUT}

    # Starts a router input in AWS Elemental MediaConnect.
    rest_operation start_router_input, "StartRouterInput", ::AWS::MediaConnect::StartRouterInputRequest, ::AWS::MediaConnect::StartRouterInputResponse, "POST", "/v1/routerInput/start/{Arn}", path_shape: "StartRouterInputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTROUTERINPUT}

    # Stops a router input in AWS Elemental MediaConnect.
    rest_operation stop_router_input, "StopRouterInput", ::AWS::MediaConnect::StopRouterInputRequest, ::AWS::MediaConnect::StopRouterInputResponse, "POST", "/v1/routerInput/stop/{Arn}", path_shape: "StopRouterInputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPROUTERINPUT}

    # Retrieves information about multiple router inputs in AWS Elemental
    # MediaConnect.
    rest_operation batch_get_router_input, "BatchGetRouterInput", ::AWS::MediaConnect::BatchGetRouterInputRequest, ::AWS::MediaConnect::BatchGetRouterInputResponse, "GET", "/v1/routerInputs",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETROUTERINPUT}

    # Creates a new router network interface in AWS Elemental MediaConnect.
    rest_operation create_router_network_interface, "CreateRouterNetworkInterface", ::AWS::MediaConnect::CreateRouterNetworkInterfaceRequest, ::AWS::MediaConnect::CreateRouterNetworkInterfaceResponse, "POST", "/v1/routerNetworkInterface",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, RouterNetworkInterfaceServiceQuotaExceededException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEROUTERNETWORKINTERFACE},
      idempotency_token: true

    # Retrieves information about a specific router network interface in AWS
    # Elemental MediaConnect.
    rest_operation get_router_network_interface, "GetRouterNetworkInterface", ::AWS::MediaConnect::GetRouterNetworkInterfaceRequest, ::AWS::MediaConnect::GetRouterNetworkInterfaceResponse, "GET", "/v1/routerNetworkInterface/{Arn}", path_shape: "GetRouterNetworkInterfaceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETROUTERNETWORKINTERFACE}

    # Updates the configuration of an existing router network interface in
    # AWS Elemental MediaConnect.
    rest_operation update_router_network_interface, "UpdateRouterNetworkInterface", ::AWS::MediaConnect::UpdateRouterNetworkInterfaceRequest, ::AWS::MediaConnect::UpdateRouterNetworkInterfaceResponse, "PUT", "/v1/routerNetworkInterface/{Arn}", path_shape: "UpdateRouterNetworkInterfaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEROUTERNETWORKINTERFACE}

    # Deletes a router network interface from AWS Elemental MediaConnect.
    rest_operation delete_router_network_interface, "DeleteRouterNetworkInterface", ::AWS::MediaConnect::DeleteRouterNetworkInterfaceRequest, ::AWS::MediaConnect::DeleteRouterNetworkInterfaceResponse, "DELETE", "/v1/routerNetworkInterface/{Arn}", path_shape: "DeleteRouterNetworkInterfaceRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROUTERNETWORKINTERFACE}

    # Retrieves a list of router network interfaces in AWS Elemental
    # MediaConnect.
    rest_operation list_router_network_interfaces, "ListRouterNetworkInterfaces", ::AWS::MediaConnect::ListRouterNetworkInterfacesRequest, ::AWS::MediaConnect::ListRouterNetworkInterfacesResponse, "POST", "/v1/routerNetworkInterfaces",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTROUTERNETWORKINTERFACES}

    # Retrieves information about multiple router network interfaces in AWS
    # Elemental MediaConnect.
    rest_operation batch_get_router_network_interface, "BatchGetRouterNetworkInterface", ::AWS::MediaConnect::BatchGetRouterNetworkInterfaceRequest, ::AWS::MediaConnect::BatchGetRouterNetworkInterfaceResponse, "GET", "/v1/routerNetworkInterfaces",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETROUTERNETWORKINTERFACE}

    # Creates a new router output in AWS Elemental MediaConnect.
    rest_operation create_router_output, "CreateRouterOutput", ::AWS::MediaConnect::CreateRouterOutputRequest, ::AWS::MediaConnect::CreateRouterOutputResponse, "POST", "/v1/routerOutput",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, RouterOutputServiceQuotaExceededException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEROUTEROUTPUT},
      idempotency_token: true

    # Retrieves information about a specific router output in AWS Elemental
    # MediaConnect.
    rest_operation get_router_output, "GetRouterOutput", ::AWS::MediaConnect::GetRouterOutputRequest, ::AWS::MediaConnect::GetRouterOutputResponse, "GET", "/v1/routerOutput/{Arn}", path_shape: "GetRouterOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETROUTEROUTPUT}

    # Updates the configuration of an existing router output in AWS
    # Elemental MediaConnect.
    rest_operation update_router_output, "UpdateRouterOutput", ::AWS::MediaConnect::UpdateRouterOutputRequest, ::AWS::MediaConnect::UpdateRouterOutputResponse, "PUT", "/v1/routerOutput/{Arn}", path_shape: "UpdateRouterOutputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEROUTEROUTPUT}

    # Deletes a router output from AWS Elemental MediaConnect.
    rest_operation delete_router_output, "DeleteRouterOutput", ::AWS::MediaConnect::DeleteRouterOutputRequest, ::AWS::MediaConnect::DeleteRouterOutputResponse, "DELETE", "/v1/routerOutput/{Arn}", path_shape: "DeleteRouterOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROUTEROUTPUT}

    # Retrieves a list of router outputs in AWS Elemental MediaConnect.
    rest_operation list_router_outputs, "ListRouterOutputs", ::AWS::MediaConnect::ListRouterOutputsRequest, ::AWS::MediaConnect::ListRouterOutputsResponse, "POST", "/v1/routerOutputs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTROUTEROUTPUTS}

    # Restarts a router output. This operation can be used to recover from
    # errors or refresh the output state.
    rest_operation restart_router_output, "RestartRouterOutput", ::AWS::MediaConnect::RestartRouterOutputRequest, ::AWS::MediaConnect::RestartRouterOutputResponse, "POST", "/v1/routerOutput/restart/{Arn}", path_shape: "RestartRouterOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTARTROUTEROUTPUT}

    # Starts a router output in AWS Elemental MediaConnect.
    rest_operation start_router_output, "StartRouterOutput", ::AWS::MediaConnect::StartRouterOutputRequest, ::AWS::MediaConnect::StartRouterOutputResponse, "POST", "/v1/routerOutput/start/{Arn}", path_shape: "StartRouterOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTROUTEROUTPUT}

    # Stops a router output in AWS Elemental MediaConnect.
    rest_operation stop_router_output, "StopRouterOutput", ::AWS::MediaConnect::StopRouterOutputRequest, ::AWS::MediaConnect::StopRouterOutputResponse, "POST", "/v1/routerOutput/stop/{Arn}", path_shape: "StopRouterOutputRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPROUTEROUTPUT}

    # Associates a router input with a router output in AWS Elemental
    # MediaConnect.
    rest_operation take_router_input, "TakeRouterInput", ::AWS::MediaConnect::TakeRouterInputRequest, ::AWS::MediaConnect::TakeRouterInputResponse, "PUT", "/v1/routerOutput/takeRouterInput/{RouterOutputArn}", path_shape: "TakeRouterInputRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAKEROUTERINPUT}

    # Retrieves information about multiple router outputs in AWS Elemental
    # MediaConnect.
    rest_operation batch_get_router_output, "BatchGetRouterOutput", ::AWS::MediaConnect::BatchGetRouterOutputRequest, ::AWS::MediaConnect::BatchGetRouterOutputResponse, "GET", "/v1/routerOutputs",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETROUTEROUTPUT}

    # Registers a new source endpoint in MediaConnect.
    rest_operation register_source_endpoint, "RegisterSourceEndpoint", ::AWS::MediaConnect::RegisterSourceEndpointRequest, ::AWS::MediaConnect::RegisterSourceEndpointResponse, "POST", "/v1/sourceEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, SourceEndpointServiceQuotaExceededException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERSOURCEENDPOINT},
      idempotency_token: true

    # Retrieves information about a source endpoint.
    rest_operation get_source_endpoint, "GetSourceEndpoint", ::AWS::MediaConnect::GetSourceEndpointRequest, ::AWS::MediaConnect::GetSourceEndpointResponse, "GET", "/v1/sourceEndpoint/{Arn}", path_shape: "GetSourceEndpointRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSOURCEENDPOINT}

    # Updates the configuration of a source endpoint.
    rest_operation update_source_endpoint, "UpdateSourceEndpoint", ::AWS::MediaConnect::UpdateSourceEndpointRequest, ::AWS::MediaConnect::UpdateSourceEndpointResponse, "PUT", "/v1/sourceEndpoint/{Arn}", path_shape: "UpdateSourceEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESOURCEENDPOINT}

    # Deregisters a source endpoint from MediaConnect.
    rest_operation deregister_source_endpoint, "DeregisterSourceEndpoint", ::AWS::MediaConnect::DeregisterSourceEndpointRequest, ::AWS::MediaConnect::DeregisterSourceEndpointResponse, "DELETE", "/v1/sourceEndpoint/{Arn}", path_shape: "DeregisterSourceEndpointRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERSOURCEENDPOINT}

    # Retrieves a list of the source endpoints in your account. The results
    # are paginated. Use the NextToken value that's returned to retrieve
    # additional results.
    rest_operation list_source_endpoints, "ListSourceEndpoints", ::AWS::MediaConnect::ListSourceEndpointsRequest, ::AWS::MediaConnect::ListSourceEndpointsResponse, "POST", "/v1/sourceEndpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSOURCEENDPOINTS}

    # Retrieves information about multiple source endpoints in a single
    # request.
    rest_operation batch_get_source_endpoint, "BatchGetSourceEndpoint", ::AWS::MediaConnect::BatchGetSourceEndpointRequest, ::AWS::MediaConnect::BatchGetSourceEndpointResponse, "GET", "/v1/sourceEndpoints",
      errors: [BadRequestException, ConflictException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETSOURCEENDPOINT}

    def list_entitlements_pages(input : ListEntitlementsRequest) : ::Iterator(ListEntitlementsResponse)
      Paginators::ListEntitlements.new(self, input)
    end

    define_kwargs_overload(:list_entitlements_pages, ListEntitlementsRequest, ::Iterator(ListEntitlementsResponse))

    def list_entitlements_each_item(input : ListEntitlementsRequest) : ::Iterator(ListedEntitlement)
      list_entitlements_pages(input).flat_map do |page|
        page.entitlements || ::Array(ListedEntitlement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entitlements_each_item, ListEntitlementsRequest, ::Iterator(ListedEntitlement))

    def list_bridges_pages(input : ListBridgesRequest) : ::Iterator(ListBridgesResponse)
      Paginators::ListBridges.new(self, input)
    end

    define_kwargs_overload(:list_bridges_pages, ListBridgesRequest, ::Iterator(ListBridgesResponse))

    def list_bridges_each_item(input : ListBridgesRequest) : ::Iterator(ListedBridge)
      list_bridges_pages(input).flat_map do |page|
        page.bridges || ::Array(ListedBridge?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bridges_each_item, ListBridgesRequest, ::Iterator(ListedBridge))

    def list_destination_endpoints_pages(input : ListDestinationEndpointsRequest) : ::Iterator(ListDestinationEndpointsResponse)
      Paginators::ListDestinationEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_destination_endpoints_pages, ListDestinationEndpointsRequest, ::Iterator(ListDestinationEndpointsResponse))

    def list_destination_endpoints_each_item(input : ListDestinationEndpointsRequest) : ::Iterator(ListedDestinationEndpoint)
      list_destination_endpoints_pages(input).flat_map do |page|
        page.destination_endpoints || ::Array(ListedDestinationEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_destination_endpoints_each_item, ListDestinationEndpointsRequest, ::Iterator(ListedDestinationEndpoint))

    def list_flows_pages(input : ListFlowsRequest) : ::Iterator(ListFlowsResponse)
      Paginators::ListFlows.new(self, input)
    end

    define_kwargs_overload(:list_flows_pages, ListFlowsRequest, ::Iterator(ListFlowsResponse))

    def list_flows_each_item(input : ListFlowsRequest) : ::Iterator(ListedFlow)
      list_flows_pages(input).flat_map do |page|
        page.flows || ::Array(ListedFlow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flows_each_item, ListFlowsRequest, ::Iterator(ListedFlow))

    def list_gateway_instances_pages(input : ListGatewayInstancesRequest) : ::Iterator(ListGatewayInstancesResponse)
      Paginators::ListGatewayInstances.new(self, input)
    end

    define_kwargs_overload(:list_gateway_instances_pages, ListGatewayInstancesRequest, ::Iterator(ListGatewayInstancesResponse))

    def list_gateway_instances_each_item(input : ListGatewayInstancesRequest) : ::Iterator(ListedGatewayInstance)
      list_gateway_instances_pages(input).flat_map do |page|
        page.instances || ::Array(ListedGatewayInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_instances_each_item, ListGatewayInstancesRequest, ::Iterator(ListedGatewayInstance))

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(ListedGateway)
      list_gateways_pages(input).flat_map do |page|
        page.gateways || ::Array(ListedGateway?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(ListedGateway))

    def list_offerings_pages(input : ListOfferingsRequest) : ::Iterator(ListOfferingsResponse)
      Paginators::ListOfferings.new(self, input)
    end

    define_kwargs_overload(:list_offerings_pages, ListOfferingsRequest, ::Iterator(ListOfferingsResponse))

    def list_offerings_each_item(input : ListOfferingsRequest) : ::Iterator(Offering)
      list_offerings_pages(input).flat_map do |page|
        page.offerings || ::Array(Offering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_offerings_each_item, ListOfferingsRequest, ::Iterator(Offering))

    def list_reservations_pages(input : ListReservationsRequest) : ::Iterator(ListReservationsResponse)
      Paginators::ListReservations.new(self, input)
    end

    define_kwargs_overload(:list_reservations_pages, ListReservationsRequest, ::Iterator(ListReservationsResponse))

    def list_reservations_each_item(input : ListReservationsRequest) : ::Iterator(Reservation)
      list_reservations_pages(input).flat_map do |page|
        page.reservations || ::Array(Reservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reservations_each_item, ListReservationsRequest, ::Iterator(Reservation))

    def list_router_inputs_pages(input : ListRouterInputsRequest) : ::Iterator(ListRouterInputsResponse)
      Paginators::ListRouterInputs.new(self, input)
    end

    define_kwargs_overload(:list_router_inputs_pages, ListRouterInputsRequest, ::Iterator(ListRouterInputsResponse))

    def list_router_inputs_each_item(input : ListRouterInputsRequest) : ::Iterator(ListedRouterInput)
      list_router_inputs_pages(input).flat_map do |page|
        page.router_inputs || ::Array(ListedRouterInput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_router_inputs_each_item, ListRouterInputsRequest, ::Iterator(ListedRouterInput))

    def list_router_network_interfaces_pages(input : ListRouterNetworkInterfacesRequest) : ::Iterator(ListRouterNetworkInterfacesResponse)
      Paginators::ListRouterNetworkInterfaces.new(self, input)
    end

    define_kwargs_overload(:list_router_network_interfaces_pages, ListRouterNetworkInterfacesRequest, ::Iterator(ListRouterNetworkInterfacesResponse))

    def list_router_network_interfaces_each_item(input : ListRouterNetworkInterfacesRequest) : ::Iterator(ListedRouterNetworkInterface)
      list_router_network_interfaces_pages(input).flat_map do |page|
        page.router_network_interfaces || ::Array(ListedRouterNetworkInterface?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_router_network_interfaces_each_item, ListRouterNetworkInterfacesRequest, ::Iterator(ListedRouterNetworkInterface))

    def list_router_outputs_pages(input : ListRouterOutputsRequest) : ::Iterator(ListRouterOutputsResponse)
      Paginators::ListRouterOutputs.new(self, input)
    end

    define_kwargs_overload(:list_router_outputs_pages, ListRouterOutputsRequest, ::Iterator(ListRouterOutputsResponse))

    def list_router_outputs_each_item(input : ListRouterOutputsRequest) : ::Iterator(ListedRouterOutput)
      list_router_outputs_pages(input).flat_map do |page|
        page.router_outputs || ::Array(ListedRouterOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_router_outputs_each_item, ListRouterOutputsRequest, ::Iterator(ListedRouterOutput))

    def list_source_endpoints_pages(input : ListSourceEndpointsRequest) : ::Iterator(ListSourceEndpointsResponse)
      Paginators::ListSourceEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_source_endpoints_pages, ListSourceEndpointsRequest, ::Iterator(ListSourceEndpointsResponse))

    def list_source_endpoints_each_item(input : ListSourceEndpointsRequest) : ::Iterator(ListedSourceEndpoint)
      list_source_endpoints_pages(input).flat_map do |page|
        page.source_endpoints || ::Array(ListedSourceEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_endpoints_each_item, ListSourceEndpointsRequest, ::Iterator(ListedSourceEndpoint))

    # Wait until the Destination Endpoint is CONNECTED
    def wait_until_destination_endpoint_connected(input : GetDestinationEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetDestinationEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "DestinationEndpointConnected",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetDestinationEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_destination_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.connection_state).try { |__v| __v.to_s == "CONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.connection_state).try { |__v| __v.to_s == "DISCONNECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetDestinationEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_destination_endpoint_connected, GetDestinationEndpointRequest, GetDestinationEndpointResponse)

    # Wait until the Destination Endpoint is DISCONNECTED
    def wait_until_destination_endpoint_disconnected(input : GetDestinationEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetDestinationEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "DestinationEndpointDisconnected",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetDestinationEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_destination_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.connection_state).try { |__v| __v.to_s == "DISCONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.connection_state).try { |__v| __v.to_s == "CONNECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetDestinationEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_destination_endpoint_disconnected, GetDestinationEndpointRequest, GetDestinationEndpointResponse)

    # Wait until the Destination Endpoint is deregistered
    def wait_until_destination_endpoint_deregistered(input : GetDestinationEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "DestinationEndpointDeregistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetDestinationEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_destination_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_destination_endpoint_deregistered, GetDestinationEndpointRequest, ::Nil)

    # Wait until the Destination Endpoint is registered
    def wait_until_destination_endpoint_registered(input : GetDestinationEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetDestinationEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "DestinationEndpointRegistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetDestinationEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_destination_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTERED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.destination_endpoint).try(&.registration_state).try { |__v| __v.to_s == "DEREGISTERING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetDestinationEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_destination_endpoint_registered, GetDestinationEndpointRequest, GetDestinationEndpointResponse)

    # Wait until a flow is active
    def wait_until_flow_active(input : DescribeFlowRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFlowResponse
      AWS::Waiters.poll(
        waiter_name: "FlowActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFlowResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_flow(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "STANDBY" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(DescribeFlowResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_flow_active, DescribeFlowRequest, DescribeFlowResponse)

    # Wait until a flow is in standby mode
    def wait_until_flow_standby(input : DescribeFlowRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFlowResponse
      AWS::Waiters.poll(
        waiter_name: "FlowStandby",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFlowResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_flow(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "STANDBY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(DescribeFlowResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_flow_standby, DescribeFlowRequest, DescribeFlowResponse)

    # Wait until a flow is deleted
    def wait_until_flow_deleted(input : DescribeFlowRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "FlowDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFlowResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_flow(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.flow).try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_flow_deleted, DescribeFlowRequest, ::Nil)

    # Wait until the Input is ACTIVE
    def wait_until_input_active(input : GetRouterInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterInputResponse
      AWS::Waiters.poll(
        waiter_name: "InputActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "MIGRATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetRouterInputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_active, GetRouterInputRequest, GetRouterInputResponse)

    # Wait until the Input is STANDBY
    def wait_until_input_standby(input : GetRouterInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterInputResponse
      AWS::Waiters.poll(
        waiter_name: "InputStandby",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "STANDBY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetRouterInputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_standby, GetRouterInputRequest, GetRouterInputResponse)

    # Wait until the Input is deleted
    def wait_until_input_deleted(input : GetRouterInputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "InputDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterInputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_input(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_input).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_input_deleted, GetRouterInputRequest, ::Nil)

    # Wait until the Output is ACTIVE
    def wait_until_output_active(input : GetRouterOutputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterOutputResponse
      AWS::Waiters.poll(
        waiter_name: "OutputActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterOutputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_output(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "MIGRATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetRouterOutputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_output_active, GetRouterOutputRequest, GetRouterOutputResponse)

    # Wait until the Output is deleted
    def wait_until_output_deleted(input : GetRouterOutputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "OutputDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterOutputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_output(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_output_deleted, GetRouterOutputRequest, ::Nil)

    # Wait until the Output is ROUTED
    def wait_until_output_routed(input : GetRouterOutputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterOutputResponse
      AWS::Waiters.poll(
        waiter_name: "OutputRouted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterOutputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_output(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.routed_state).try { |__v| __v.to_s == "ROUTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.routed_state).try { |__v| __v.to_s == "ROUTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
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
      end.as(GetRouterOutputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_output_routed, GetRouterOutputRequest, GetRouterOutputResponse)

    # Wait until the Output is STANDBY
    def wait_until_output_standby(input : GetRouterOutputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterOutputResponse
      AWS::Waiters.poll(
        waiter_name: "OutputStandby",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterOutputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_output(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "STANDBY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.state).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetRouterOutputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_output_standby, GetRouterOutputRequest, GetRouterOutputResponse)

    # Wait until the Output is UNROUTED
    def wait_until_output_unrouted(input : GetRouterOutputRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRouterOutputResponse
      AWS::Waiters.poll(
        waiter_name: "OutputUnrouted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRouterOutputResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_router_output(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.routed_state).try { |__v| __v.to_s == "UNROUTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.router_output).try(&.routed_state).try { |__v| __v.to_s == "ROUTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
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
      end.as(GetRouterOutputResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_output_unrouted, GetRouterOutputRequest, GetRouterOutputResponse)

    # Wait until the Source Endpoint is CONNECTED
    def wait_until_source_endpoint_connected(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSourceEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointConnected",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "CONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetSourceEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_connected, GetSourceEndpointRequest, GetSourceEndpointResponse)

    # Wait until the Source Endpoint is DISCONNECTED
    def wait_until_source_endpoint_disconnected(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSourceEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointDisconnected",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "DISCONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetSourceEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_disconnected, GetSourceEndpointRequest, GetSourceEndpointResponse)

    # Wait until the Source Endpoint has begun connecting
    def wait_until_source_endpoint_connecting(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSourceEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointConnecting",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "CONNECTING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "CONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetSourceEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_connecting, GetSourceEndpointRequest, GetSourceEndpointResponse)

    # Wait until the Source Endpoint is registered
    def wait_until_source_endpoint_registered(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSourceEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointRegistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTERED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.registration_state).try { |__v| __v.to_s == "DEREGISTERING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetSourceEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_registered, GetSourceEndpointRequest, GetSourceEndpointResponse)

    # Wait until the Source Endpoint has begun disconnecting
    def wait_until_source_endpoint_disconnecting(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSourceEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointDisconnecting",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "DISCONNECTING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.connection_state).try { |__v| __v.to_s == "DISCONNECTED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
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
      end.as(GetSourceEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_disconnecting, GetSourceEndpointRequest, GetSourceEndpointResponse)

    # Wait until the Source Endpoint is deregistered
    def wait_until_source_endpoint_deregistered(input : GetSourceEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "SourceEndpointDeregistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSourceEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_source_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.source_endpoint).try(&.registration_state).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ServiceUnavailableException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestsException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_source_endpoint_deregistered, GetSourceEndpointRequest, ::Nil)
    OPERATIONS = {
      {name: :list_entitlements, input: ListEntitlementsRequest, output: ListEntitlementsResponse, kind: :request},
      {name: :list_tags_for_global_resource, input: ListTagsForGlobalResourceRequest, output: ListTagsForGlobalResourceResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_global_resource, input: TagGlobalResourceRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_global_resource, input: UntagGlobalResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_bridge, input: CreateBridgeRequest, output: CreateBridgeResponse, kind: :request},
      {name: :describe_bridge, input: DescribeBridgeRequest, output: DescribeBridgeResponse, kind: :request},
      {name: :update_bridge, input: UpdateBridgeRequest, output: UpdateBridgeResponse, kind: :request},
      {name: :delete_bridge, input: DeleteBridgeRequest, output: DeleteBridgeResponse, kind: :request},
      {name: :list_bridges, input: ListBridgesRequest, output: ListBridgesResponse, kind: :request},
      {name: :add_bridge_outputs, input: AddBridgeOutputsRequest, output: AddBridgeOutputsResponse, kind: :request},
      {name: :add_bridge_sources, input: AddBridgeSourcesRequest, output: AddBridgeSourcesResponse, kind: :request},
      {name: :remove_bridge_output, input: RemoveBridgeOutputRequest, output: RemoveBridgeOutputResponse, kind: :request},
      {name: :remove_bridge_source, input: RemoveBridgeSourceRequest, output: RemoveBridgeSourceResponse, kind: :request},
      {name: :update_bridge_output, input: UpdateBridgeOutputRequest, output: UpdateBridgeOutputResponse, kind: :request},
      {name: :update_bridge_source, input: UpdateBridgeSourceRequest, output: UpdateBridgeSourceResponse, kind: :request},
      {name: :update_bridge_state, input: UpdateBridgeStateRequest, output: UpdateBridgeStateResponse, kind: :request},
      {name: :register_destination_endpoint, input: RegisterDestinationEndpointRequest, output: RegisterDestinationEndpointResponse, kind: :request},
      {name: :get_destination_endpoint, input: GetDestinationEndpointRequest, output: GetDestinationEndpointResponse, kind: :request},
      {name: :update_destination_endpoint, input: UpdateDestinationEndpointRequest, output: UpdateDestinationEndpointResponse, kind: :request},
      {name: :deregister_destination_endpoint, input: DeregisterDestinationEndpointRequest, output: DeregisterDestinationEndpointResponse, kind: :request},
      {name: :list_destination_endpoints, input: ListDestinationEndpointsRequest, output: ListDestinationEndpointsResponse, kind: :request},
      {name: :connect_endpoints, input: ConnectEndpointsRequest, output: ConnectEndpointsResponse, kind: :request},
      {name: :disconnect_endpoints, input: DisconnectEndpointsRequest, output: DisconnectEndpointsResponse, kind: :request},
      {name: :batch_get_destination_endpoint, input: BatchGetDestinationEndpointRequest, output: BatchGetDestinationEndpointResponse, kind: :request},
      {name: :create_flow, input: CreateFlowRequest, output: CreateFlowResponse, kind: :request},
      {name: :describe_flow, input: DescribeFlowRequest, output: DescribeFlowResponse, kind: :request},
      {name: :update_flow, input: UpdateFlowRequest, output: UpdateFlowResponse, kind: :request},
      {name: :delete_flow, input: DeleteFlowRequest, output: DeleteFlowResponse, kind: :request},
      {name: :list_flows, input: ListFlowsRequest, output: ListFlowsResponse, kind: :request},
      {name: :add_flow_media_streams, input: AddFlowMediaStreamsRequest, output: AddFlowMediaStreamsResponse, kind: :request},
      {name: :add_flow_outputs, input: AddFlowOutputsRequest, output: AddFlowOutputsResponse, kind: :request},
      {name: :add_flow_sources, input: AddFlowSourcesRequest, output: AddFlowSourcesResponse, kind: :request},
      {name: :add_flow_vpc_interfaces, input: AddFlowVpcInterfacesRequest, output: AddFlowVpcInterfacesResponse, kind: :request},
      {name: :describe_flow_source_metadata, input: DescribeFlowSourceMetadataRequest, output: DescribeFlowSourceMetadataResponse, kind: :request},
      {name: :describe_flow_source_thumbnail, input: DescribeFlowSourceThumbnailRequest, output: DescribeFlowSourceThumbnailResponse, kind: :request},
      {name: :grant_flow_entitlements, input: GrantFlowEntitlementsRequest, output: GrantFlowEntitlementsResponse, kind: :request},
      {name: :remove_flow_media_stream, input: RemoveFlowMediaStreamRequest, output: RemoveFlowMediaStreamResponse, kind: :request},
      {name: :remove_flow_output, input: RemoveFlowOutputRequest, output: RemoveFlowOutputResponse, kind: :request},
      {name: :remove_flow_source, input: RemoveFlowSourceRequest, output: RemoveFlowSourceResponse, kind: :request},
      {name: :remove_flow_vpc_interface, input: RemoveFlowVpcInterfaceRequest, output: RemoveFlowVpcInterfaceResponse, kind: :request},
      {name: :revoke_flow_entitlement, input: RevokeFlowEntitlementRequest, output: RevokeFlowEntitlementResponse, kind: :request},
      {name: :start_flow, input: StartFlowRequest, output: StartFlowResponse, kind: :request},
      {name: :stop_flow, input: StopFlowRequest, output: StopFlowResponse, kind: :request},
      {name: :update_flow_entitlement, input: UpdateFlowEntitlementRequest, output: UpdateFlowEntitlementResponse, kind: :request},
      {name: :update_flow_media_stream, input: UpdateFlowMediaStreamRequest, output: UpdateFlowMediaStreamResponse, kind: :request},
      {name: :update_flow_output, input: UpdateFlowOutputRequest, output: UpdateFlowOutputResponse, kind: :request},
      {name: :update_flow_source, input: UpdateFlowSourceRequest, output: UpdateFlowSourceResponse, kind: :request},
      {name: :describe_gateway_instance, input: DescribeGatewayInstanceRequest, output: DescribeGatewayInstanceResponse, kind: :request},
      {name: :update_gateway_instance, input: UpdateGatewayInstanceRequest, output: UpdateGatewayInstanceResponse, kind: :request},
      {name: :deregister_gateway_instance, input: DeregisterGatewayInstanceRequest, output: DeregisterGatewayInstanceResponse, kind: :request},
      {name: :list_gateway_instances, input: ListGatewayInstancesRequest, output: ListGatewayInstancesResponse, kind: :request},
      {name: :create_gateway, input: CreateGatewayRequest, output: CreateGatewayResponse, kind: :request},
      {name: :describe_gateway, input: DescribeGatewayRequest, output: DescribeGatewayResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: DeleteGatewayResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :describe_offering, input: DescribeOfferingRequest, output: DescribeOfferingResponse, kind: :request},
      {name: :list_offerings, input: ListOfferingsRequest, output: ListOfferingsResponse, kind: :request},
      {name: :purchase_offering, input: PurchaseOfferingRequest, output: PurchaseOfferingResponse, kind: :request},
      {name: :describe_reservation, input: DescribeReservationRequest, output: DescribeReservationResponse, kind: :request},
      {name: :list_reservations, input: ListReservationsRequest, output: ListReservationsResponse, kind: :request},
      {name: :create_router_input, input: CreateRouterInputRequest, output: CreateRouterInputResponse, kind: :request},
      {name: :get_router_input, input: GetRouterInputRequest, output: GetRouterInputResponse, kind: :request},
      {name: :update_router_input, input: UpdateRouterInputRequest, output: UpdateRouterInputResponse, kind: :request},
      {name: :delete_router_input, input: DeleteRouterInputRequest, output: DeleteRouterInputResponse, kind: :request},
      {name: :list_router_inputs, input: ListRouterInputsRequest, output: ListRouterInputsResponse, kind: :request},
      {name: :get_router_input_source_metadata, input: GetRouterInputSourceMetadataRequest, output: GetRouterInputSourceMetadataResponse, kind: :request},
      {name: :get_router_input_thumbnail, input: GetRouterInputThumbnailRequest, output: GetRouterInputThumbnailResponse, kind: :request},
      {name: :restart_router_input, input: RestartRouterInputRequest, output: RestartRouterInputResponse, kind: :request},
      {name: :start_router_input, input: StartRouterInputRequest, output: StartRouterInputResponse, kind: :request},
      {name: :stop_router_input, input: StopRouterInputRequest, output: StopRouterInputResponse, kind: :request},
      {name: :batch_get_router_input, input: BatchGetRouterInputRequest, output: BatchGetRouterInputResponse, kind: :request},
      {name: :create_router_network_interface, input: CreateRouterNetworkInterfaceRequest, output: CreateRouterNetworkInterfaceResponse, kind: :request},
      {name: :get_router_network_interface, input: GetRouterNetworkInterfaceRequest, output: GetRouterNetworkInterfaceResponse, kind: :request},
      {name: :update_router_network_interface, input: UpdateRouterNetworkInterfaceRequest, output: UpdateRouterNetworkInterfaceResponse, kind: :request},
      {name: :delete_router_network_interface, input: DeleteRouterNetworkInterfaceRequest, output: DeleteRouterNetworkInterfaceResponse, kind: :request},
      {name: :list_router_network_interfaces, input: ListRouterNetworkInterfacesRequest, output: ListRouterNetworkInterfacesResponse, kind: :request},
      {name: :batch_get_router_network_interface, input: BatchGetRouterNetworkInterfaceRequest, output: BatchGetRouterNetworkInterfaceResponse, kind: :request},
      {name: :create_router_output, input: CreateRouterOutputRequest, output: CreateRouterOutputResponse, kind: :request},
      {name: :get_router_output, input: GetRouterOutputRequest, output: GetRouterOutputResponse, kind: :request},
      {name: :update_router_output, input: UpdateRouterOutputRequest, output: UpdateRouterOutputResponse, kind: :request},
      {name: :delete_router_output, input: DeleteRouterOutputRequest, output: DeleteRouterOutputResponse, kind: :request},
      {name: :list_router_outputs, input: ListRouterOutputsRequest, output: ListRouterOutputsResponse, kind: :request},
      {name: :restart_router_output, input: RestartRouterOutputRequest, output: RestartRouterOutputResponse, kind: :request},
      {name: :start_router_output, input: StartRouterOutputRequest, output: StartRouterOutputResponse, kind: :request},
      {name: :stop_router_output, input: StopRouterOutputRequest, output: StopRouterOutputResponse, kind: :request},
      {name: :take_router_input, input: TakeRouterInputRequest, output: TakeRouterInputResponse, kind: :request},
      {name: :batch_get_router_output, input: BatchGetRouterOutputRequest, output: BatchGetRouterOutputResponse, kind: :request},
      {name: :register_source_endpoint, input: RegisterSourceEndpointRequest, output: RegisterSourceEndpointResponse, kind: :request},
      {name: :get_source_endpoint, input: GetSourceEndpointRequest, output: GetSourceEndpointResponse, kind: :request},
      {name: :update_source_endpoint, input: UpdateSourceEndpointRequest, output: UpdateSourceEndpointResponse, kind: :request},
      {name: :deregister_source_endpoint, input: DeregisterSourceEndpointRequest, output: DeregisterSourceEndpointResponse, kind: :request},
      {name: :list_source_endpoints, input: ListSourceEndpointsRequest, output: ListSourceEndpointsResponse, kind: :request},
      {name: :batch_get_source_endpoint, input: BatchGetSourceEndpointRequest, output: BatchGetSourceEndpointResponse, kind: :request},
    }
  end
end
