require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppMesh
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "appmesh", sdk_id: "App Mesh")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_TAGRESOURCE             = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_TAGRESOURCE            = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE           = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE          = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEMESH            = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEMESH           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEMESH              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEMESH             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEMESH              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEMESH             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEMESH              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEMESH             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTMESHES              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTMESHES             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEVIRTUALGATEWAY  = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEVIRTUALGATEWAY = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEVIRTUALGATEWAY    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEVIRTUALGATEWAY   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVIRTUALGATEWAY    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVIRTUALGATEWAY   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEVIRTUALGATEWAY    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEVIRTUALGATEWAY   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVIRTUALGATEWAYS     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVIRTUALGATEWAYS    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEGATEWAYROUTE    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEGATEWAYROUTE   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEGATEWAYROUTE      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEGATEWAYROUTE     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEGATEWAYROUTE      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEGATEWAYROUTE     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEGATEWAYROUTE      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEGATEWAYROUTE     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTGATEWAYROUTES       = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTGATEWAYROUTES      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEVIRTUALNODE     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEVIRTUALNODE    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEVIRTUALNODE       = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEVIRTUALNODE      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVIRTUALNODE       = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVIRTUALNODE      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEVIRTUALNODE       = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEVIRTUALNODE      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVIRTUALNODES        = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVIRTUALNODES       = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEVIRTUALROUTER   = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEVIRTUALROUTER  = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEVIRTUALROUTER     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEVIRTUALROUTER    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVIRTUALROUTER     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVIRTUALROUTER    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEVIRTUALROUTER     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEVIRTUALROUTER    = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVIRTUALROUTERS      = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVIRTUALROUTERS     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEROUTE           = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEROUTE          = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEROUTE             = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEROUTE            = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEROUTE             = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEROUTE            = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEROUTE             = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEROUTE            = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTROUTES              = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTROUTES             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DESCRIBEVIRTUALSERVICE  = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DESCRIBEVIRTUALSERVICE = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEVIRTUALSERVICE    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEVIRTUALSERVICE   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVIRTUALSERVICE    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVIRTUALSERVICE   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEVIRTUALSERVICE    = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEVIRTUALSERVICE   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVIRTUALSERVICES     = ::Set(::String){"InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVIRTUALSERVICES    = ::Set(::String){"TooManyRequestsException"}
    # List the tags for an App Mesh resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppMesh::ListTagsForResourceRequest, ::AWS::AppMesh::ListTagsForResourceResponse, "GET", "/v20190125/tags",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource aren't specified in the
    # request parameters, they aren't changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    rest_operation tag_resource, "TagResource", ::AWS::AppMesh::TagResourceRequest, ::AWS::AppMesh::TagResourceResponse, "PUT", "/v20190125/tag",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, TooManyTagsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Deletes specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AppMesh::UntagResourceRequest, ::AWS::AppMesh::UntagResourceResponse, "PUT", "/v20190125/untag",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Describes an existing service mesh.
    rest_operation describe_mesh, "DescribeMesh", ::AWS::AppMesh::DescribeMeshRequest, ::AWS::AppMesh::DescribeMeshResponse, "GET", "/v20190125/meshes/{meshName}", path_shape: "DescribeMeshInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEMESH, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEMESH}

    # Updates an existing service mesh.
    rest_operation update_mesh, "UpdateMesh", ::AWS::AppMesh::UpdateMeshRequest, ::AWS::AppMesh::UpdateMeshResponse, "PUT", "/v20190125/meshes/{meshName}", path_shape: "UpdateMeshInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMESH, throttling_error_codes: THROTTLING_ERRORS_UPDATEMESH},
      idempotency_token: true

    # Deletes an existing service mesh.
    #
    # You must delete all resources (virtual services, routes, virtual
    # routers, and virtual nodes) in the service mesh before you can delete
    # the mesh itself.
    rest_operation delete_mesh, "DeleteMesh", ::AWS::AppMesh::DeleteMeshRequest, ::AWS::AppMesh::DeleteMeshResponse, "DELETE", "/v20190125/meshes/{meshName}", path_shape: "DeleteMeshInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMESH, throttling_error_codes: THROTTLING_ERRORS_DELETEMESH}

    # Creates a service mesh.
    #
    # A service mesh is a logical boundary for network traffic between
    # services that are represented by resources within the mesh. After you
    # create your service mesh, you can create virtual services, virtual
    # nodes, virtual routers, and routes to distribute traffic between the
    # applications in your mesh.
    #
    # For more information about service meshes, see [Service
    # meshes](https://docs.aws.amazon.com/app-mesh/latest/userguide/meshes.html).
    rest_operation create_mesh, "CreateMesh", ::AWS::AppMesh::CreateMeshRequest, ::AWS::AppMesh::CreateMeshResponse, "PUT", "/v20190125/meshes", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMESH, throttling_error_codes: THROTTLING_ERRORS_CREATEMESH},
      idempotency_token: true

    # Returns a list of existing service meshes.
    rest_operation list_meshes, "ListMeshes", ::AWS::AppMesh::ListMeshesRequest, ::AWS::AppMesh::ListMeshesResponse, "GET", "/v20190125/meshes",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMESHES, throttling_error_codes: THROTTLING_ERRORS_LISTMESHES}

    # Describes an existing virtual gateway.
    rest_operation describe_virtual_gateway, "DescribeVirtualGateway", ::AWS::AppMesh::DescribeVirtualGatewayRequest, ::AWS::AppMesh::DescribeVirtualGatewayResponse, "GET", "/v20190125/meshes/{meshName}/virtualGateways/{virtualGatewayName}", path_shape: "DescribeVirtualGatewayInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEVIRTUALGATEWAY, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEVIRTUALGATEWAY}

    # Updates an existing virtual gateway in a specified service mesh.
    rest_operation update_virtual_gateway, "UpdateVirtualGateway", ::AWS::AppMesh::UpdateVirtualGatewayRequest, ::AWS::AppMesh::UpdateVirtualGatewayResponse, "PUT", "/v20190125/meshes/{meshName}/virtualGateways/{virtualGatewayName}", path_shape: "UpdateVirtualGatewayInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVIRTUALGATEWAY, throttling_error_codes: THROTTLING_ERRORS_UPDATEVIRTUALGATEWAY},
      idempotency_token: true

    # Deletes an existing virtual gateway. You cannot delete a virtual
    # gateway if any gateway routes are associated to it.
    rest_operation delete_virtual_gateway, "DeleteVirtualGateway", ::AWS::AppMesh::DeleteVirtualGatewayRequest, ::AWS::AppMesh::DeleteVirtualGatewayResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualGateways/{virtualGatewayName}", path_shape: "DeleteVirtualGatewayInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVIRTUALGATEWAY, throttling_error_codes: THROTTLING_ERRORS_DELETEVIRTUALGATEWAY}

    # Creates a virtual gateway.
    #
    # A virtual gateway allows resources outside your mesh to communicate to
    # resources that are inside your mesh. The virtual gateway represents an
    # Envoy proxy running in an Amazon ECS task, in a Kubernetes service, or
    # on an Amazon EC2 instance. Unlike a virtual node, which represents an
    # Envoy running with an application, a virtual gateway represents Envoy
    # deployed by itself.
    #
    # For more information about virtual gateways, see [Virtual
    # gateways](https://docs.aws.amazon.com/app-mesh/latest/userguide/virtual_gateways.html).
    rest_operation create_virtual_gateway, "CreateVirtualGateway", ::AWS::AppMesh::CreateVirtualGatewayRequest, ::AWS::AppMesh::CreateVirtualGatewayResponse, "PUT", "/v20190125/meshes/{meshName}/virtualGateways", path_shape: "CreateVirtualGatewayInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVIRTUALGATEWAY, throttling_error_codes: THROTTLING_ERRORS_CREATEVIRTUALGATEWAY},
      idempotency_token: true

    # Returns a list of existing virtual gateways in a service mesh.
    rest_operation list_virtual_gateways, "ListVirtualGateways", ::AWS::AppMesh::ListVirtualGatewaysRequest, ::AWS::AppMesh::ListVirtualGatewaysResponse, "GET", "/v20190125/meshes/{meshName}/virtualGateways", path_shape: "ListVirtualGatewaysInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVIRTUALGATEWAYS, throttling_error_codes: THROTTLING_ERRORS_LISTVIRTUALGATEWAYS}

    # Describes an existing gateway route.
    rest_operation describe_gateway_route, "DescribeGatewayRoute", ::AWS::AppMesh::DescribeGatewayRouteRequest, ::AWS::AppMesh::DescribeGatewayRouteResponse, "GET", "/v20190125/meshes/{meshName}/virtualGateway/{virtualGatewayName}/gatewayRoutes/{gatewayRouteName}", path_shape: "DescribeGatewayRouteInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGATEWAYROUTE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEGATEWAYROUTE}

    # Updates an existing gateway route that is associated to a specified
    # virtual gateway in a service mesh.
    rest_operation update_gateway_route, "UpdateGatewayRoute", ::AWS::AppMesh::UpdateGatewayRouteRequest, ::AWS::AppMesh::UpdateGatewayRouteResponse, "PUT", "/v20190125/meshes/{meshName}/virtualGateway/{virtualGatewayName}/gatewayRoutes/{gatewayRouteName}", path_shape: "UpdateGatewayRouteInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGATEWAYROUTE, throttling_error_codes: THROTTLING_ERRORS_UPDATEGATEWAYROUTE},
      idempotency_token: true

    # Deletes an existing gateway route.
    rest_operation delete_gateway_route, "DeleteGatewayRoute", ::AWS::AppMesh::DeleteGatewayRouteRequest, ::AWS::AppMesh::DeleteGatewayRouteResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualGateway/{virtualGatewayName}/gatewayRoutes/{gatewayRouteName}", path_shape: "DeleteGatewayRouteInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGATEWAYROUTE, throttling_error_codes: THROTTLING_ERRORS_DELETEGATEWAYROUTE}

    # Creates a gateway route.
    #
    # A gateway route is attached to a virtual gateway and routes traffic to
    # an existing virtual service. If a route matches a request, it can
    # distribute traffic to a target virtual service.
    #
    # For more information about gateway routes, see [Gateway
    # routes](https://docs.aws.amazon.com/app-mesh/latest/userguide/gateway-routes.html).
    rest_operation create_gateway_route, "CreateGatewayRoute", ::AWS::AppMesh::CreateGatewayRouteRequest, ::AWS::AppMesh::CreateGatewayRouteResponse, "PUT", "/v20190125/meshes/{meshName}/virtualGateway/{virtualGatewayName}/gatewayRoutes", path_shape: "CreateGatewayRouteInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGATEWAYROUTE, throttling_error_codes: THROTTLING_ERRORS_CREATEGATEWAYROUTE},
      idempotency_token: true

    # Returns a list of existing gateway routes that are associated to a
    # virtual gateway.
    rest_operation list_gateway_routes, "ListGatewayRoutes", ::AWS::AppMesh::ListGatewayRoutesRequest, ::AWS::AppMesh::ListGatewayRoutesResponse, "GET", "/v20190125/meshes/{meshName}/virtualGateway/{virtualGatewayName}/gatewayRoutes", path_shape: "ListGatewayRoutesInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGATEWAYROUTES, throttling_error_codes: THROTTLING_ERRORS_LISTGATEWAYROUTES}

    # Describes an existing virtual node.
    rest_operation describe_virtual_node, "DescribeVirtualNode", ::AWS::AppMesh::DescribeVirtualNodeRequest, ::AWS::AppMesh::DescribeVirtualNodeResponse, "GET", "/v20190125/meshes/{meshName}/virtualNodes/{virtualNodeName}", path_shape: "DescribeVirtualNodeInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEVIRTUALNODE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEVIRTUALNODE}

    # Updates an existing virtual node in a specified service mesh.
    rest_operation update_virtual_node, "UpdateVirtualNode", ::AWS::AppMesh::UpdateVirtualNodeRequest, ::AWS::AppMesh::UpdateVirtualNodeResponse, "PUT", "/v20190125/meshes/{meshName}/virtualNodes/{virtualNodeName}", path_shape: "UpdateVirtualNodeInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVIRTUALNODE, throttling_error_codes: THROTTLING_ERRORS_UPDATEVIRTUALNODE},
      idempotency_token: true

    # Deletes an existing virtual node.
    #
    # You must delete any virtual services that list a virtual node as a
    # service provider before you can delete the virtual node itself.
    rest_operation delete_virtual_node, "DeleteVirtualNode", ::AWS::AppMesh::DeleteVirtualNodeRequest, ::AWS::AppMesh::DeleteVirtualNodeResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualNodes/{virtualNodeName}", path_shape: "DeleteVirtualNodeInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVIRTUALNODE, throttling_error_codes: THROTTLING_ERRORS_DELETEVIRTUALNODE}

    # Creates a virtual node within a service mesh.
    #
    # A virtual node acts as a logical pointer to a particular task group,
    # such as an Amazon ECS service or a Kubernetes deployment. When you
    # create a virtual node, you can specify the service discovery
    # information for your task group, and whether the proxy running in a
    # task group will communicate with other proxies using Transport Layer
    # Security (TLS).
    #
    # You define a `listener` for any inbound traffic that your virtual node
    # expects. Any virtual service that your virtual node expects to
    # communicate to is specified as a `backend`.
    #
    # The response metadata for your new virtual node contains the `arn`
    # that is associated with the virtual node. Set this value to the full
    # ARN; for example,
    # `arn:aws:appmesh:us-west-2:123456789012:myMesh/default/virtualNode/myApp`)
    # as the `APPMESH_RESOURCE_ARN` environment variable for your task
    # group's Envoy proxy container in your task definition or pod spec.
    # This is then mapped to the `node.id` and `node.cluster` Envoy
    # parameters.
    #
    # **Note:**
    #
    # By default, App Mesh uses the name of the resource you specified in
    # `APPMESH_RESOURCE_ARN` when Envoy is referring to itself in metrics
    # and traces. You can override this behavior by setting the
    # `APPMESH_RESOURCE_CLUSTER` environment variable with your own name.
    #
    # For more information about virtual nodes, see [Virtual
    # nodes](https://docs.aws.amazon.com/app-mesh/latest/userguide/virtual_nodes.html).
    # You must be using `1.15.0` or later of the Envoy image when setting
    # these variables. For more information aboutApp Mesh Envoy variables,
    # see [Envoy
    # image](https://docs.aws.amazon.com/app-mesh/latest/userguide/envoy.html)
    # in the App Mesh User Guide.
    rest_operation create_virtual_node, "CreateVirtualNode", ::AWS::AppMesh::CreateVirtualNodeRequest, ::AWS::AppMesh::CreateVirtualNodeResponse, "PUT", "/v20190125/meshes/{meshName}/virtualNodes", path_shape: "CreateVirtualNodeInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVIRTUALNODE, throttling_error_codes: THROTTLING_ERRORS_CREATEVIRTUALNODE},
      idempotency_token: true

    # Returns a list of existing virtual nodes.
    rest_operation list_virtual_nodes, "ListVirtualNodes", ::AWS::AppMesh::ListVirtualNodesRequest, ::AWS::AppMesh::ListVirtualNodesResponse, "GET", "/v20190125/meshes/{meshName}/virtualNodes", path_shape: "ListVirtualNodesInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVIRTUALNODES, throttling_error_codes: THROTTLING_ERRORS_LISTVIRTUALNODES}

    # Describes an existing virtual router.
    rest_operation describe_virtual_router, "DescribeVirtualRouter", ::AWS::AppMesh::DescribeVirtualRouterRequest, ::AWS::AppMesh::DescribeVirtualRouterResponse, "GET", "/v20190125/meshes/{meshName}/virtualRouters/{virtualRouterName}", path_shape: "DescribeVirtualRouterInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEVIRTUALROUTER, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEVIRTUALROUTER}

    # Updates an existing virtual router in a specified service mesh.
    rest_operation update_virtual_router, "UpdateVirtualRouter", ::AWS::AppMesh::UpdateVirtualRouterRequest, ::AWS::AppMesh::UpdateVirtualRouterResponse, "PUT", "/v20190125/meshes/{meshName}/virtualRouters/{virtualRouterName}", path_shape: "UpdateVirtualRouterInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVIRTUALROUTER, throttling_error_codes: THROTTLING_ERRORS_UPDATEVIRTUALROUTER},
      idempotency_token: true

    # Deletes an existing virtual router.
    #
    # You must delete any routes associated with the virtual router before
    # you can delete the router itself.
    rest_operation delete_virtual_router, "DeleteVirtualRouter", ::AWS::AppMesh::DeleteVirtualRouterRequest, ::AWS::AppMesh::DeleteVirtualRouterResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualRouters/{virtualRouterName}", path_shape: "DeleteVirtualRouterInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVIRTUALROUTER, throttling_error_codes: THROTTLING_ERRORS_DELETEVIRTUALROUTER}

    # Creates a virtual router within a service mesh.
    #
    # Specify a `listener` for any inbound traffic that your virtual router
    # receives. Create a virtual router for each protocol and port that you
    # need to route. Virtual routers handle traffic for one or more virtual
    # services within your mesh. After you create your virtual router,
    # create and associate routes for your virtual router that direct
    # incoming requests to different virtual nodes.
    #
    # For more information about virtual routers, see [Virtual
    # routers](https://docs.aws.amazon.com/app-mesh/latest/userguide/virtual_routers.html).
    rest_operation create_virtual_router, "CreateVirtualRouter", ::AWS::AppMesh::CreateVirtualRouterRequest, ::AWS::AppMesh::CreateVirtualRouterResponse, "PUT", "/v20190125/meshes/{meshName}/virtualRouters", path_shape: "CreateVirtualRouterInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVIRTUALROUTER, throttling_error_codes: THROTTLING_ERRORS_CREATEVIRTUALROUTER},
      idempotency_token: true

    # Returns a list of existing virtual routers in a service mesh.
    rest_operation list_virtual_routers, "ListVirtualRouters", ::AWS::AppMesh::ListVirtualRoutersRequest, ::AWS::AppMesh::ListVirtualRoutersResponse, "GET", "/v20190125/meshes/{meshName}/virtualRouters", path_shape: "ListVirtualRoutersInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVIRTUALROUTERS, throttling_error_codes: THROTTLING_ERRORS_LISTVIRTUALROUTERS}

    # Describes an existing route.
    rest_operation describe_route, "DescribeRoute", ::AWS::AppMesh::DescribeRouteRequest, ::AWS::AppMesh::DescribeRouteResponse, "GET", "/v20190125/meshes/{meshName}/virtualRouter/{virtualRouterName}/routes/{routeName}", path_shape: "DescribeRouteInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEROUTE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEROUTE}

    # Updates an existing route for a specified service mesh and virtual
    # router.
    rest_operation update_route, "UpdateRoute", ::AWS::AppMesh::UpdateRouteRequest, ::AWS::AppMesh::UpdateRouteResponse, "PUT", "/v20190125/meshes/{meshName}/virtualRouter/{virtualRouterName}/routes/{routeName}", path_shape: "UpdateRouteInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEROUTE, throttling_error_codes: THROTTLING_ERRORS_UPDATEROUTE},
      idempotency_token: true

    # Deletes an existing route.
    rest_operation delete_route, "DeleteRoute", ::AWS::AppMesh::DeleteRouteRequest, ::AWS::AppMesh::DeleteRouteResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualRouter/{virtualRouterName}/routes/{routeName}", path_shape: "DeleteRouteInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROUTE, throttling_error_codes: THROTTLING_ERRORS_DELETEROUTE}

    # Creates a route that is associated with a virtual router.
    #
    # You can route several different protocols and define a retry policy
    # for a route. Traffic can be routed to one or more virtual nodes.
    #
    # For more information about routes, see
    # [Routes](https://docs.aws.amazon.com/app-mesh/latest/userguide/routes.html).
    rest_operation create_route, "CreateRoute", ::AWS::AppMesh::CreateRouteRequest, ::AWS::AppMesh::CreateRouteResponse, "PUT", "/v20190125/meshes/{meshName}/virtualRouter/{virtualRouterName}/routes", path_shape: "CreateRouteInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEROUTE, throttling_error_codes: THROTTLING_ERRORS_CREATEROUTE},
      idempotency_token: true

    # Returns a list of existing routes in a service mesh.
    rest_operation list_routes, "ListRoutes", ::AWS::AppMesh::ListRoutesRequest, ::AWS::AppMesh::ListRoutesResponse, "GET", "/v20190125/meshes/{meshName}/virtualRouter/{virtualRouterName}/routes", path_shape: "ListRoutesInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTROUTES, throttling_error_codes: THROTTLING_ERRORS_LISTROUTES}

    # Describes an existing virtual service.
    rest_operation describe_virtual_service, "DescribeVirtualService", ::AWS::AppMesh::DescribeVirtualServiceRequest, ::AWS::AppMesh::DescribeVirtualServiceResponse, "GET", "/v20190125/meshes/{meshName}/virtualServices/{virtualServiceName}", path_shape: "DescribeVirtualServiceInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEVIRTUALSERVICE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEVIRTUALSERVICE}

    # Updates an existing virtual service in a specified service mesh.
    rest_operation update_virtual_service, "UpdateVirtualService", ::AWS::AppMesh::UpdateVirtualServiceRequest, ::AWS::AppMesh::UpdateVirtualServiceResponse, "PUT", "/v20190125/meshes/{meshName}/virtualServices/{virtualServiceName}", path_shape: "UpdateVirtualServiceInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVIRTUALSERVICE, throttling_error_codes: THROTTLING_ERRORS_UPDATEVIRTUALSERVICE},
      idempotency_token: true

    # Deletes an existing virtual service.
    rest_operation delete_virtual_service, "DeleteVirtualService", ::AWS::AppMesh::DeleteVirtualServiceRequest, ::AWS::AppMesh::DeleteVirtualServiceResponse, "DELETE", "/v20190125/meshes/{meshName}/virtualServices/{virtualServiceName}", path_shape: "DeleteVirtualServiceInput", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ResourceInUseException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVIRTUALSERVICE, throttling_error_codes: THROTTLING_ERRORS_DELETEVIRTUALSERVICE}

    # Creates a virtual service within a service mesh.
    #
    # A virtual service is an abstraction of a real service that is provided
    # by a virtual node directly or indirectly by means of a virtual router.
    # Dependent services call your virtual service by its
    # `virtualServiceName`, and those requests are routed to the virtual
    # node or virtual router that is specified as the provider for the
    # virtual service.
    #
    # For more information about virtual services, see [Virtual
    # services](https://docs.aws.amazon.com/app-mesh/latest/userguide/virtual_services.html).
    rest_operation create_virtual_service, "CreateVirtualService", ::AWS::AppMesh::CreateVirtualServiceRequest, ::AWS::AppMesh::CreateVirtualServiceResponse, "PUT", "/v20190125/meshes/{meshName}/virtualServices", path_shape: "CreateVirtualServiceInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVIRTUALSERVICE, throttling_error_codes: THROTTLING_ERRORS_CREATEVIRTUALSERVICE},
      idempotency_token: true

    # Returns a list of existing virtual services in a service mesh.
    rest_operation list_virtual_services, "ListVirtualServices", ::AWS::AppMesh::ListVirtualServicesRequest, ::AWS::AppMesh::ListVirtualServicesResponse, "GET", "/v20190125/meshes/{meshName}/virtualServices", path_shape: "ListVirtualServicesInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVIRTUALSERVICES, throttling_error_codes: THROTTLING_ERRORS_LISTVIRTUALSERVICES}

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(TagRef)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(TagRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(TagRef))

    def list_meshes_pages(input : ListMeshesRequest) : ::Iterator(ListMeshesResponse)
      Paginators::ListMeshes.new(self, input)
    end

    define_kwargs_overload(:list_meshes_pages, ListMeshesRequest, ::Iterator(ListMeshesResponse))

    def list_meshes_each_item(input : ListMeshesRequest) : ::Iterator(MeshRef)
      list_meshes_pages(input).flat_map do |page|
        page.meshes || ::Array(MeshRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_meshes_each_item, ListMeshesRequest, ::Iterator(MeshRef))

    def list_virtual_gateways_pages(input : ListVirtualGatewaysRequest) : ::Iterator(ListVirtualGatewaysResponse)
      Paginators::ListVirtualGateways.new(self, input)
    end

    define_kwargs_overload(:list_virtual_gateways_pages, ListVirtualGatewaysRequest, ::Iterator(ListVirtualGatewaysResponse))

    def list_virtual_gateways_each_item(input : ListVirtualGatewaysRequest) : ::Iterator(VirtualGatewayRef)
      list_virtual_gateways_pages(input).flat_map do |page|
        page.virtual_gateways || ::Array(VirtualGatewayRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_gateways_each_item, ListVirtualGatewaysRequest, ::Iterator(VirtualGatewayRef))

    def list_gateway_routes_pages(input : ListGatewayRoutesRequest) : ::Iterator(ListGatewayRoutesResponse)
      Paginators::ListGatewayRoutes.new(self, input)
    end

    define_kwargs_overload(:list_gateway_routes_pages, ListGatewayRoutesRequest, ::Iterator(ListGatewayRoutesResponse))

    def list_gateway_routes_each_item(input : ListGatewayRoutesRequest) : ::Iterator(GatewayRouteRef)
      list_gateway_routes_pages(input).flat_map do |page|
        page.gateway_routes || ::Array(GatewayRouteRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_routes_each_item, ListGatewayRoutesRequest, ::Iterator(GatewayRouteRef))

    def list_virtual_nodes_pages(input : ListVirtualNodesRequest) : ::Iterator(ListVirtualNodesResponse)
      Paginators::ListVirtualNodes.new(self, input)
    end

    define_kwargs_overload(:list_virtual_nodes_pages, ListVirtualNodesRequest, ::Iterator(ListVirtualNodesResponse))

    def list_virtual_nodes_each_item(input : ListVirtualNodesRequest) : ::Iterator(VirtualNodeRef)
      list_virtual_nodes_pages(input).flat_map do |page|
        page.virtual_nodes || ::Array(VirtualNodeRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_nodes_each_item, ListVirtualNodesRequest, ::Iterator(VirtualNodeRef))

    def list_virtual_routers_pages(input : ListVirtualRoutersRequest) : ::Iterator(ListVirtualRoutersResponse)
      Paginators::ListVirtualRouters.new(self, input)
    end

    define_kwargs_overload(:list_virtual_routers_pages, ListVirtualRoutersRequest, ::Iterator(ListVirtualRoutersResponse))

    def list_virtual_routers_each_item(input : ListVirtualRoutersRequest) : ::Iterator(VirtualRouterRef)
      list_virtual_routers_pages(input).flat_map do |page|
        page.virtual_routers || ::Array(VirtualRouterRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_routers_each_item, ListVirtualRoutersRequest, ::Iterator(VirtualRouterRef))

    def list_routes_pages(input : ListRoutesRequest) : ::Iterator(ListRoutesResponse)
      Paginators::ListRoutes.new(self, input)
    end

    define_kwargs_overload(:list_routes_pages, ListRoutesRequest, ::Iterator(ListRoutesResponse))

    def list_routes_each_item(input : ListRoutesRequest) : ::Iterator(RouteRef)
      list_routes_pages(input).flat_map do |page|
        page.routes || ::Array(RouteRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routes_each_item, ListRoutesRequest, ::Iterator(RouteRef))

    def list_virtual_services_pages(input : ListVirtualServicesRequest) : ::Iterator(ListVirtualServicesResponse)
      Paginators::ListVirtualServices.new(self, input)
    end

    define_kwargs_overload(:list_virtual_services_pages, ListVirtualServicesRequest, ::Iterator(ListVirtualServicesResponse))

    def list_virtual_services_each_item(input : ListVirtualServicesRequest) : ::Iterator(VirtualServiceRef)
      list_virtual_services_pages(input).flat_map do |page|
        page.virtual_services || ::Array(VirtualServiceRef?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_services_each_item, ListVirtualServicesRequest, ::Iterator(VirtualServiceRef))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :describe_mesh, input: DescribeMeshRequest, output: DescribeMeshResponse, kind: :request},
      {name: :update_mesh, input: UpdateMeshRequest, output: UpdateMeshResponse, kind: :request},
      {name: :delete_mesh, input: DeleteMeshRequest, output: DeleteMeshResponse, kind: :request},
      {name: :create_mesh, input: CreateMeshRequest, output: CreateMeshResponse, kind: :request},
      {name: :list_meshes, input: ListMeshesRequest, output: ListMeshesResponse, kind: :request},
      {name: :describe_virtual_gateway, input: DescribeVirtualGatewayRequest, output: DescribeVirtualGatewayResponse, kind: :request},
      {name: :update_virtual_gateway, input: UpdateVirtualGatewayRequest, output: UpdateVirtualGatewayResponse, kind: :request},
      {name: :delete_virtual_gateway, input: DeleteVirtualGatewayRequest, output: DeleteVirtualGatewayResponse, kind: :request},
      {name: :create_virtual_gateway, input: CreateVirtualGatewayRequest, output: CreateVirtualGatewayResponse, kind: :request},
      {name: :list_virtual_gateways, input: ListVirtualGatewaysRequest, output: ListVirtualGatewaysResponse, kind: :request},
      {name: :describe_gateway_route, input: DescribeGatewayRouteRequest, output: DescribeGatewayRouteResponse, kind: :request},
      {name: :update_gateway_route, input: UpdateGatewayRouteRequest, output: UpdateGatewayRouteResponse, kind: :request},
      {name: :delete_gateway_route, input: DeleteGatewayRouteRequest, output: DeleteGatewayRouteResponse, kind: :request},
      {name: :create_gateway_route, input: CreateGatewayRouteRequest, output: CreateGatewayRouteResponse, kind: :request},
      {name: :list_gateway_routes, input: ListGatewayRoutesRequest, output: ListGatewayRoutesResponse, kind: :request},
      {name: :describe_virtual_node, input: DescribeVirtualNodeRequest, output: DescribeVirtualNodeResponse, kind: :request},
      {name: :update_virtual_node, input: UpdateVirtualNodeRequest, output: UpdateVirtualNodeResponse, kind: :request},
      {name: :delete_virtual_node, input: DeleteVirtualNodeRequest, output: DeleteVirtualNodeResponse, kind: :request},
      {name: :create_virtual_node, input: CreateVirtualNodeRequest, output: CreateVirtualNodeResponse, kind: :request},
      {name: :list_virtual_nodes, input: ListVirtualNodesRequest, output: ListVirtualNodesResponse, kind: :request},
      {name: :describe_virtual_router, input: DescribeVirtualRouterRequest, output: DescribeVirtualRouterResponse, kind: :request},
      {name: :update_virtual_router, input: UpdateVirtualRouterRequest, output: UpdateVirtualRouterResponse, kind: :request},
      {name: :delete_virtual_router, input: DeleteVirtualRouterRequest, output: DeleteVirtualRouterResponse, kind: :request},
      {name: :create_virtual_router, input: CreateVirtualRouterRequest, output: CreateVirtualRouterResponse, kind: :request},
      {name: :list_virtual_routers, input: ListVirtualRoutersRequest, output: ListVirtualRoutersResponse, kind: :request},
      {name: :describe_route, input: DescribeRouteRequest, output: DescribeRouteResponse, kind: :request},
      {name: :update_route, input: UpdateRouteRequest, output: UpdateRouteResponse, kind: :request},
      {name: :delete_route, input: DeleteRouteRequest, output: DeleteRouteResponse, kind: :request},
      {name: :create_route, input: CreateRouteRequest, output: CreateRouteResponse, kind: :request},
      {name: :list_routes, input: ListRoutesRequest, output: ListRoutesResponse, kind: :request},
      {name: :describe_virtual_service, input: DescribeVirtualServiceRequest, output: DescribeVirtualServiceResponse, kind: :request},
      {name: :update_virtual_service, input: UpdateVirtualServiceRequest, output: UpdateVirtualServiceResponse, kind: :request},
      {name: :delete_virtual_service, input: DeleteVirtualServiceRequest, output: DeleteVirtualServiceResponse, kind: :request},
      {name: :create_virtual_service, input: CreateVirtualServiceRequest, output: CreateVirtualServiceResponse, kind: :request},
      {name: :list_virtual_services, input: ListVirtualServicesRequest, output: ListVirtualServicesResponse, kind: :request},
    }
  end
end
