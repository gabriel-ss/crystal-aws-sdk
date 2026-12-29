require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApiGatewayV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("apigateway", config, sdk_id: "ApiGatewayV2")
    end

    # Creates an Api resource.
    rest_operation create_api, "CreateApi", ::AWS::ApiGatewayV2::CreateApiRequest, ::AWS::ApiGatewayV2::CreateApiResponse, "POST", "/v2/apis",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates an API mapping.
    rest_operation create_api_mapping, "CreateApiMapping", ::AWS::ApiGatewayV2::CreateApiMappingRequest, ::AWS::ApiGatewayV2::CreateApiMappingResponse, "POST", "/v2/domainnames/{DomainName}/apimappings", path_shape: "CreateApiMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates an Authorizer for an API.
    rest_operation create_authorizer, "CreateAuthorizer", ::AWS::ApiGatewayV2::CreateAuthorizerRequest, ::AWS::ApiGatewayV2::CreateAuthorizerResponse, "POST", "/v2/apis/{ApiId}/authorizers", path_shape: "CreateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a Deployment for an API.
    rest_operation create_deployment, "CreateDeployment", ::AWS::ApiGatewayV2::CreateDeploymentRequest, ::AWS::ApiGatewayV2::CreateDeploymentResponse, "POST", "/v2/apis/{ApiId}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a domain name.
    rest_operation create_domain_name, "CreateDomainName", ::AWS::ApiGatewayV2::CreateDomainNameRequest, ::AWS::ApiGatewayV2::CreateDomainNameResponse, "POST", "/v2/domainnames",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates an Integration.
    rest_operation create_integration, "CreateIntegration", ::AWS::ApiGatewayV2::CreateIntegrationRequest, ::AWS::ApiGatewayV2::CreateIntegrationResponse, "POST", "/v2/apis/{ApiId}/integrations", path_shape: "CreateIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates an IntegrationResponses.
    rest_operation create_integration_response, "CreateIntegrationResponse", ::AWS::ApiGatewayV2::CreateIntegrationResponseRequest, ::AWS::ApiGatewayV2::CreateIntegrationResponseResponse, "POST", "/v2/apis/{ApiId}/integrations/{IntegrationId}/integrationresponses", path_shape: "CreateIntegrationResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a Model for an API.
    rest_operation create_model, "CreateModel", ::AWS::ApiGatewayV2::CreateModelRequest, ::AWS::ApiGatewayV2::CreateModelResponse, "POST", "/v2/apis/{ApiId}/models", path_shape: "CreateModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a portal.
    rest_operation create_portal, "CreatePortal", ::AWS::ApiGatewayV2::CreatePortalRequest, ::AWS::ApiGatewayV2::CreatePortalResponse, "POST", "/v2/portals",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, TooManyRequestsException]

    # Creates a new portal product.
    rest_operation create_portal_product, "CreatePortalProduct", ::AWS::ApiGatewayV2::CreatePortalProductRequest, ::AWS::ApiGatewayV2::CreatePortalProductResponse, "POST", "/v2/portalproducts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, TooManyRequestsException]

    # Creates a new product page for a portal product.
    rest_operation create_product_page, "CreateProductPage", ::AWS::ApiGatewayV2::CreateProductPageRequest, ::AWS::ApiGatewayV2::CreateProductPageResponse, "POST", "/v2/portalproducts/{PortalProductId}/productpages", path_shape: "CreateProductPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Creates a product REST endpoint page for a portal product.
    rest_operation create_product_rest_endpoint_page, "CreateProductRestEndpointPage", ::AWS::ApiGatewayV2::CreateProductRestEndpointPageRequest, ::AWS::ApiGatewayV2::CreateProductRestEndpointPageResponse, "POST", "/v2/portalproducts/{PortalProductId}/productrestendpointpages", path_shape: "CreateProductRestEndpointPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Creates a Route for an API.
    rest_operation create_route, "CreateRoute", ::AWS::ApiGatewayV2::CreateRouteRequest, ::AWS::ApiGatewayV2::CreateRouteResponse, "POST", "/v2/apis/{ApiId}/routes", path_shape: "CreateRouteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a RouteResponse for a Route.
    rest_operation create_route_response, "CreateRouteResponse", ::AWS::ApiGatewayV2::CreateRouteResponseRequest, ::AWS::ApiGatewayV2::CreateRouteResponseResponse, "POST", "/v2/apis/{ApiId}/routes/{RouteId}/routeresponses", path_shape: "CreateRouteResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a RoutingRule.
    rest_operation create_routing_rule, "CreateRoutingRule", ::AWS::ApiGatewayV2::CreateRoutingRuleRequest, ::AWS::ApiGatewayV2::CreateRoutingRuleResponse, "POST", "/v2/domainnames/{DomainName}/routingrules", path_shape: "CreateRoutingRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a Stage for an API.
    rest_operation create_stage, "CreateStage", ::AWS::ApiGatewayV2::CreateStageRequest, ::AWS::ApiGatewayV2::CreateStageResponse, "POST", "/v2/apis/{ApiId}/stages", path_shape: "CreateStageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Creates a VPC link.
    rest_operation create_vpc_link, "CreateVpcLink", ::AWS::ApiGatewayV2::CreateVpcLinkRequest, ::AWS::ApiGatewayV2::CreateVpcLinkResponse, "POST", "/v2/vpclinks",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Deletes the AccessLogSettings for a Stage. To disable access logging
    # for a Stage, delete its AccessLogSettings.
    rest_operation delete_access_log_settings, "DeleteAccessLogSettings", ::AWS::ApiGatewayV2::DeleteAccessLogSettingsRequest, nil, "DELETE", "/v2/apis/{ApiId}/stages/{StageName}/accesslogsettings", return_type: Nil, path_shape: "DeleteAccessLogSettingsRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes an Api resource.
    rest_operation delete_api, "DeleteApi", ::AWS::ApiGatewayV2::DeleteApiRequest, nil, "DELETE", "/v2/apis/{ApiId}", return_type: Nil, path_shape: "DeleteApiRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes an API mapping.
    rest_operation delete_api_mapping, "DeleteApiMapping", ::AWS::ApiGatewayV2::DeleteApiMappingRequest, nil, "DELETE", "/v2/domainnames/{DomainName}/apimappings/{ApiMappingId}", return_type: Nil, path_shape: "DeleteApiMappingRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes an Authorizer.
    rest_operation delete_authorizer, "DeleteAuthorizer", ::AWS::ApiGatewayV2::DeleteAuthorizerRequest, nil, "DELETE", "/v2/apis/{ApiId}/authorizers/{AuthorizerId}", return_type: Nil, path_shape: "DeleteAuthorizerRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a CORS configuration.
    rest_operation delete_cors_configuration, "DeleteCorsConfiguration", ::AWS::ApiGatewayV2::DeleteCorsConfigurationRequest, nil, "DELETE", "/v2/apis/{ApiId}/cors", return_type: Nil, path_shape: "DeleteCorsConfigurationRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a Deployment.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::ApiGatewayV2::DeleteDeploymentRequest, nil, "DELETE", "/v2/apis/{ApiId}/deployments/{DeploymentId}", return_type: Nil, path_shape: "DeleteDeploymentRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a domain name.
    rest_operation delete_domain_name, "DeleteDomainName", ::AWS::ApiGatewayV2::DeleteDomainNameRequest, nil, "DELETE", "/v2/domainnames/{DomainName}", return_type: Nil, path_shape: "DeleteDomainNameRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes an Integration.
    rest_operation delete_integration, "DeleteIntegration", ::AWS::ApiGatewayV2::DeleteIntegrationRequest, nil, "DELETE", "/v2/apis/{ApiId}/integrations/{IntegrationId}", return_type: Nil, path_shape: "DeleteIntegrationRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes an IntegrationResponses.
    rest_operation delete_integration_response, "DeleteIntegrationResponse", ::AWS::ApiGatewayV2::DeleteIntegrationResponseRequest, nil, "DELETE", "/v2/apis/{ApiId}/integrations/{IntegrationId}/integrationresponses/{IntegrationResponseId}", return_type: Nil, path_shape: "DeleteIntegrationResponseRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a Model.
    rest_operation delete_model, "DeleteModel", ::AWS::ApiGatewayV2::DeleteModelRequest, nil, "DELETE", "/v2/apis/{ApiId}/models/{ModelId}", return_type: Nil, path_shape: "DeleteModelRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a portal.
    rest_operation delete_portal, "DeletePortal", ::AWS::ApiGatewayV2::DeletePortalRequest, nil, "DELETE", "/v2/portals/{PortalId}", return_type: Nil, path_shape: "DeletePortalRequest",
      errors: [AccessDeniedException, BadRequestException, TooManyRequestsException]

    # Deletes a portal product.
    rest_operation delete_portal_product, "DeletePortalProduct", ::AWS::ApiGatewayV2::DeletePortalProductRequest, nil, "DELETE", "/v2/portalproducts/{PortalProductId}", return_type: Nil, path_shape: "DeletePortalProductRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes the sharing policy for a portal product.
    rest_operation delete_portal_product_sharing_policy, "DeletePortalProductSharingPolicy", ::AWS::ApiGatewayV2::DeletePortalProductSharingPolicyRequest, nil, "DELETE", "/v2/portalproducts/{PortalProductId}/sharingpolicy", return_type: Nil, path_shape: "DeletePortalProductSharingPolicyRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a product page of a portal product.
    rest_operation delete_product_page, "DeleteProductPage", ::AWS::ApiGatewayV2::DeleteProductPageRequest, nil, "DELETE", "/v2/portalproducts/{PortalProductId}/productpages/{ProductPageId}", return_type: Nil, path_shape: "DeleteProductPageRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a product REST endpoint page.
    rest_operation delete_product_rest_endpoint_page, "DeleteProductRestEndpointPage", ::AWS::ApiGatewayV2::DeleteProductRestEndpointPageRequest, nil, "DELETE", "/v2/portalproducts/{PortalProductId}/productrestendpointpages/{ProductRestEndpointPageId}", return_type: Nil, path_shape: "DeleteProductRestEndpointPageRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a Route.
    rest_operation delete_route, "DeleteRoute", ::AWS::ApiGatewayV2::DeleteRouteRequest, nil, "DELETE", "/v2/apis/{ApiId}/routes/{RouteId}", return_type: Nil, path_shape: "DeleteRouteRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a route request parameter. Supported only for WebSocket APIs.
    rest_operation delete_route_request_parameter, "DeleteRouteRequestParameter", ::AWS::ApiGatewayV2::DeleteRouteRequestParameterRequest, nil, "DELETE", "/v2/apis/{ApiId}/routes/{RouteId}/requestparameters/{RequestParameterKey}", return_type: Nil, path_shape: "DeleteRouteRequestParameterRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a RouteResponse.
    rest_operation delete_route_response, "DeleteRouteResponse", ::AWS::ApiGatewayV2::DeleteRouteResponseRequest, nil, "DELETE", "/v2/apis/{ApiId}/routes/{RouteId}/routeresponses/{RouteResponseId}", return_type: Nil, path_shape: "DeleteRouteResponseRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes the RouteSettings for a stage.
    rest_operation delete_route_settings, "DeleteRouteSettings", ::AWS::ApiGatewayV2::DeleteRouteSettingsRequest, nil, "DELETE", "/v2/apis/{ApiId}/stages/{StageName}/routesettings/{RouteKey}", return_type: Nil, path_shape: "DeleteRouteSettingsRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a routing rule.
    rest_operation delete_routing_rule, "DeleteRoutingRule", ::AWS::ApiGatewayV2::DeleteRoutingRuleRequest, nil, "DELETE", "/v2/domainnames/{DomainName}/routingrules/{RoutingRuleId}", return_type: Nil, path_shape: "DeleteRoutingRuleRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a Stage.
    rest_operation delete_stage, "DeleteStage", ::AWS::ApiGatewayV2::DeleteStageRequest, nil, "DELETE", "/v2/apis/{ApiId}/stages/{StageName}", return_type: Nil, path_shape: "DeleteStageRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes a VPC link.
    rest_operation delete_vpc_link, "DeleteVpcLink", ::AWS::ApiGatewayV2::DeleteVpcLinkRequest, ::AWS::ApiGatewayV2::DeleteVpcLinkResponse, "DELETE", "/v2/vpclinks/{VpcLinkId}", path_shape: "DeleteVpcLinkRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Deletes the publication of a portal portal.
    rest_operation disable_portal, "DisablePortal", ::AWS::ApiGatewayV2::DisablePortalRequest, nil, "DELETE", "/v2/portals/{PortalId}/publish", return_type: Nil, path_shape: "DisablePortalRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    rest_operation export_api, "ExportApi", ::AWS::ApiGatewayV2::ExportApiRequest, ::AWS::ApiGatewayV2::ExportApiResponse, "GET", "/v2/apis/{ApiId}/exports/{Specification}", path_shape: "ExportApiRequest", decode: :response,
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets an Api resource.
    rest_operation get_api, "GetApi", ::AWS::ApiGatewayV2::GetApiRequest, ::AWS::ApiGatewayV2::GetApiResponse, "GET", "/v2/apis/{ApiId}", path_shape: "GetApiRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets an API mapping.
    rest_operation get_api_mapping, "GetApiMapping", ::AWS::ApiGatewayV2::GetApiMappingRequest, ::AWS::ApiGatewayV2::GetApiMappingResponse, "GET", "/v2/domainnames/{DomainName}/apimappings/{ApiMappingId}", path_shape: "GetApiMappingRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets API mappings.
    rest_operation get_api_mappings, "GetApiMappings", ::AWS::ApiGatewayV2::GetApiMappingsRequest, ::AWS::ApiGatewayV2::GetApiMappingsResponse, "GET", "/v2/domainnames/{DomainName}/apimappings", path_shape: "GetApiMappingsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a collection of Api resources.
    rest_operation get_apis, "GetApis", ::AWS::ApiGatewayV2::GetApisRequest, ::AWS::ApiGatewayV2::GetApisResponse, "GET", "/v2/apis",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets an Authorizer.
    rest_operation get_authorizer, "GetAuthorizer", ::AWS::ApiGatewayV2::GetAuthorizerRequest, ::AWS::ApiGatewayV2::GetAuthorizerResponse, "GET", "/v2/apis/{ApiId}/authorizers/{AuthorizerId}", path_shape: "GetAuthorizerRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the Authorizers for an API.
    rest_operation get_authorizers, "GetAuthorizers", ::AWS::ApiGatewayV2::GetAuthorizersRequest, ::AWS::ApiGatewayV2::GetAuthorizersResponse, "GET", "/v2/apis/{ApiId}/authorizers", path_shape: "GetAuthorizersRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a Deployment.
    rest_operation get_deployment, "GetDeployment", ::AWS::ApiGatewayV2::GetDeploymentRequest, ::AWS::ApiGatewayV2::GetDeploymentResponse, "GET", "/v2/apis/{ApiId}/deployments/{DeploymentId}", path_shape: "GetDeploymentRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the Deployments for an API.
    rest_operation get_deployments, "GetDeployments", ::AWS::ApiGatewayV2::GetDeploymentsRequest, ::AWS::ApiGatewayV2::GetDeploymentsResponse, "GET", "/v2/apis/{ApiId}/deployments", path_shape: "GetDeploymentsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a domain name.
    rest_operation get_domain_name, "GetDomainName", ::AWS::ApiGatewayV2::GetDomainNameRequest, ::AWS::ApiGatewayV2::GetDomainNameResponse, "GET", "/v2/domainnames/{DomainName}", path_shape: "GetDomainNameRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the domain names for an AWS account.
    rest_operation get_domain_names, "GetDomainNames", ::AWS::ApiGatewayV2::GetDomainNamesRequest, ::AWS::ApiGatewayV2::GetDomainNamesResponse, "GET", "/v2/domainnames",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets an Integration.
    rest_operation get_integration, "GetIntegration", ::AWS::ApiGatewayV2::GetIntegrationRequest, ::AWS::ApiGatewayV2::GetIntegrationResponse, "GET", "/v2/apis/{ApiId}/integrations/{IntegrationId}", path_shape: "GetIntegrationRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets an IntegrationResponses.
    rest_operation get_integration_response, "GetIntegrationResponse", ::AWS::ApiGatewayV2::GetIntegrationResponseRequest, ::AWS::ApiGatewayV2::GetIntegrationResponseResponse, "GET", "/v2/apis/{ApiId}/integrations/{IntegrationId}/integrationresponses/{IntegrationResponseId}", path_shape: "GetIntegrationResponseRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the IntegrationResponses for an Integration.
    rest_operation get_integration_responses, "GetIntegrationResponses", ::AWS::ApiGatewayV2::GetIntegrationResponsesRequest, ::AWS::ApiGatewayV2::GetIntegrationResponsesResponse, "GET", "/v2/apis/{ApiId}/integrations/{IntegrationId}/integrationresponses", path_shape: "GetIntegrationResponsesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets the Integrations for an API.
    rest_operation get_integrations, "GetIntegrations", ::AWS::ApiGatewayV2::GetIntegrationsRequest, ::AWS::ApiGatewayV2::GetIntegrationsResponse, "GET", "/v2/apis/{ApiId}/integrations", path_shape: "GetIntegrationsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a Model.
    rest_operation get_model, "GetModel", ::AWS::ApiGatewayV2::GetModelRequest, ::AWS::ApiGatewayV2::GetModelResponse, "GET", "/v2/apis/{ApiId}/models/{ModelId}", path_shape: "GetModelRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the Models for an API.
    rest_operation get_models, "GetModels", ::AWS::ApiGatewayV2::GetModelsRequest, ::AWS::ApiGatewayV2::GetModelsResponse, "GET", "/v2/apis/{ApiId}/models", path_shape: "GetModelsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a model template.
    rest_operation get_model_template, "GetModelTemplate", ::AWS::ApiGatewayV2::GetModelTemplateRequest, ::AWS::ApiGatewayV2::GetModelTemplateResponse, "GET", "/v2/apis/{ApiId}/models/{ModelId}/template", path_shape: "GetModelTemplateRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets a portal.
    rest_operation get_portal, "GetPortal", ::AWS::ApiGatewayV2::GetPortalRequest, ::AWS::ApiGatewayV2::GetPortalResponse, "GET", "/v2/portals/{PortalId}", path_shape: "GetPortalRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a portal product.
    rest_operation get_portal_product, "GetPortalProduct", ::AWS::ApiGatewayV2::GetPortalProductRequest, ::AWS::ApiGatewayV2::GetPortalProductResponse, "GET", "/v2/portalproducts/{PortalProductId}", path_shape: "GetPortalProductRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets the sharing policy for a portal product.
    rest_operation get_portal_product_sharing_policy, "GetPortalProductSharingPolicy", ::AWS::ApiGatewayV2::GetPortalProductSharingPolicyRequest, ::AWS::ApiGatewayV2::GetPortalProductSharingPolicyResponse, "GET", "/v2/portalproducts/{PortalProductId}/sharingpolicy", path_shape: "GetPortalProductSharingPolicyRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a product page of a portal product.
    rest_operation get_product_page, "GetProductPage", ::AWS::ApiGatewayV2::GetProductPageRequest, ::AWS::ApiGatewayV2::GetProductPageResponse, "GET", "/v2/portalproducts/{PortalProductId}/productpages/{ProductPageId}", path_shape: "GetProductPageRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a product REST endpoint page.
    rest_operation get_product_rest_endpoint_page, "GetProductRestEndpointPage", ::AWS::ApiGatewayV2::GetProductRestEndpointPageRequest, ::AWS::ApiGatewayV2::GetProductRestEndpointPageResponse, "GET", "/v2/portalproducts/{PortalProductId}/productrestendpointpages/{ProductRestEndpointPageId}", path_shape: "GetProductRestEndpointPageRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a Route.
    rest_operation get_route, "GetRoute", ::AWS::ApiGatewayV2::GetRouteRequest, ::AWS::ApiGatewayV2::GetRouteResponse, "GET", "/v2/apis/{ApiId}/routes/{RouteId}", path_shape: "GetRouteRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets a RouteResponse.
    rest_operation get_route_response, "GetRouteResponse", ::AWS::ApiGatewayV2::GetRouteResponseRequest, ::AWS::ApiGatewayV2::GetRouteResponseResponse, "GET", "/v2/apis/{ApiId}/routes/{RouteId}/routeresponses/{RouteResponseId}", path_shape: "GetRouteResponseRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the RouteResponses for a Route.
    rest_operation get_route_responses, "GetRouteResponses", ::AWS::ApiGatewayV2::GetRouteResponsesRequest, ::AWS::ApiGatewayV2::GetRouteResponsesResponse, "GET", "/v2/apis/{ApiId}/routes/{RouteId}/routeresponses", path_shape: "GetRouteResponsesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets the Routes for an API.
    rest_operation get_routes, "GetRoutes", ::AWS::ApiGatewayV2::GetRoutesRequest, ::AWS::ApiGatewayV2::GetRoutesResponse, "GET", "/v2/apis/{ApiId}/routes", path_shape: "GetRoutesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a routing rule.
    rest_operation get_routing_rule, "GetRoutingRule", ::AWS::ApiGatewayV2::GetRoutingRuleRequest, ::AWS::ApiGatewayV2::GetRoutingRuleResponse, "GET", "/v2/domainnames/{DomainName}/routingrules/{RoutingRuleId}", path_shape: "GetRoutingRuleRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a Stage.
    rest_operation get_stage, "GetStage", ::AWS::ApiGatewayV2::GetStageRequest, ::AWS::ApiGatewayV2::GetStageResponse, "GET", "/v2/apis/{ApiId}/stages/{StageName}", path_shape: "GetStageRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets the Stages for an API.
    rest_operation get_stages, "GetStages", ::AWS::ApiGatewayV2::GetStagesRequest, ::AWS::ApiGatewayV2::GetStagesResponse, "GET", "/v2/apis/{ApiId}/stages", path_shape: "GetStagesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Gets a collection of Tag resources.
    rest_operation get_tags, "GetTags", ::AWS::ApiGatewayV2::GetTagsRequest, ::AWS::ApiGatewayV2::GetTagsResponse, "GET", "/v2/tags/{ResourceArn}", path_shape: "GetTagsRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Gets a VPC link.
    rest_operation get_vpc_link, "GetVpcLink", ::AWS::ApiGatewayV2::GetVpcLinkRequest, ::AWS::ApiGatewayV2::GetVpcLinkResponse, "GET", "/v2/vpclinks/{VpcLinkId}", path_shape: "GetVpcLinkRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Gets a collection of VPC links.
    rest_operation get_vpc_links, "GetVpcLinks", ::AWS::ApiGatewayV2::GetVpcLinksRequest, ::AWS::ApiGatewayV2::GetVpcLinksResponse, "GET", "/v2/vpclinks",
      errors: [BadRequestException, TooManyRequestsException]

    # Imports an API.
    rest_operation import_api, "ImportApi", ::AWS::ApiGatewayV2::ImportApiRequest, ::AWS::ApiGatewayV2::ImportApiResponse, "PUT", "/v2/apis",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Lists portal products.
    rest_operation list_portal_products, "ListPortalProducts", ::AWS::ApiGatewayV2::ListPortalProductsRequest, ::AWS::ApiGatewayV2::ListPortalProductsResponse, "GET", "/v2/portalproducts",
      errors: [AccessDeniedException, BadRequestException, TooManyRequestsException]

    # Lists portals.
    rest_operation list_portals, "ListPortals", ::AWS::ApiGatewayV2::ListPortalsRequest, ::AWS::ApiGatewayV2::ListPortalsResponse, "GET", "/v2/portals",
      errors: [AccessDeniedException, BadRequestException, TooManyRequestsException]

    # Lists the product pages for a portal product.
    rest_operation list_product_pages, "ListProductPages", ::AWS::ApiGatewayV2::ListProductPagesRequest, ::AWS::ApiGatewayV2::ListProductPagesResponse, "GET", "/v2/portalproducts/{PortalProductId}/productpages", path_shape: "ListProductPagesRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Lists the product REST endpoint pages of a portal product.
    rest_operation list_product_rest_endpoint_pages, "ListProductRestEndpointPages", ::AWS::ApiGatewayV2::ListProductRestEndpointPagesRequest, ::AWS::ApiGatewayV2::ListProductRestEndpointPagesResponse, "GET", "/v2/portalproducts/{PortalProductId}/productrestendpointpages", path_shape: "ListProductRestEndpointPagesRequest",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Lists routing rules.
    rest_operation list_routing_rules, "ListRoutingRules", ::AWS::ApiGatewayV2::ListRoutingRulesRequest, ::AWS::ApiGatewayV2::ListRoutingRulesResponse, "GET", "/v2/domainnames/{DomainName}/routingrules", path_shape: "ListRoutingRulesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Creates a portal preview.
    rest_operation preview_portal, "PreviewPortal", ::AWS::ApiGatewayV2::PreviewPortalRequest, ::AWS::ApiGatewayV2::PreviewPortalResponse, "POST", "/v2/portals/{PortalId}/preview", path_shape: "PreviewPortalRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Publishes a portal.
    rest_operation publish_portal, "PublishPortal", ::AWS::ApiGatewayV2::PublishPortalRequest, ::AWS::ApiGatewayV2::PublishPortalResponse, "POST", "/v2/portals/{PortalId}/publish", path_shape: "PublishPortalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates the sharing policy for a portal product.
    rest_operation put_portal_product_sharing_policy, "PutPortalProductSharingPolicy", ::AWS::ApiGatewayV2::PutPortalProductSharingPolicyRequest, ::AWS::ApiGatewayV2::PutPortalProductSharingPolicyResponse, "PUT", "/v2/portalproducts/{PortalProductId}/sharingpolicy", path_shape: "PutPortalProductSharingPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates a routing rule.
    rest_operation put_routing_rule, "PutRoutingRule", ::AWS::ApiGatewayV2::PutRoutingRuleRequest, ::AWS::ApiGatewayV2::PutRoutingRuleResponse, "PUT", "/v2/domainnames/{DomainName}/routingrules/{RoutingRuleId}", path_shape: "PutRoutingRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Puts an Api resource.
    rest_operation reimport_api, "ReimportApi", ::AWS::ApiGatewayV2::ReimportApiRequest, ::AWS::ApiGatewayV2::ReimportApiResponse, "PUT", "/v2/apis/{ApiId}", path_shape: "ReimportApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Resets all authorizer cache entries on a stage. Supported only for
    # HTTP APIs.
    rest_operation reset_authorizers_cache, "ResetAuthorizersCache", ::AWS::ApiGatewayV2::ResetAuthorizersCacheRequest, nil, "DELETE", "/v2/apis/{ApiId}/stages/{StageName}/cache/authorizers", return_type: Nil, path_shape: "ResetAuthorizersCacheRequest",
      errors: [NotFoundException, TooManyRequestsException]

    # Creates a new Tag resource to represent a tag.
    rest_operation tag_resource, "TagResource", ::AWS::ApiGatewayV2::TagResourceRequest, ::AWS::ApiGatewayV2::TagResourceResponse, "POST", "/v2/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Deletes a Tag.
    rest_operation untag_resource, "UntagResource", ::AWS::ApiGatewayV2::UntagResourceRequest, nil, "DELETE", "/v2/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates an Api resource.
    rest_operation update_api, "UpdateApi", ::AWS::ApiGatewayV2::UpdateApiRequest, ::AWS::ApiGatewayV2::UpdateApiResponse, "PATCH", "/v2/apis/{ApiId}", path_shape: "UpdateApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # The API mapping.
    rest_operation update_api_mapping, "UpdateApiMapping", ::AWS::ApiGatewayV2::UpdateApiMappingRequest, ::AWS::ApiGatewayV2::UpdateApiMappingResponse, "PATCH", "/v2/domainnames/{DomainName}/apimappings/{ApiMappingId}", path_shape: "UpdateApiMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates an Authorizer.
    rest_operation update_authorizer, "UpdateAuthorizer", ::AWS::ApiGatewayV2::UpdateAuthorizerRequest, ::AWS::ApiGatewayV2::UpdateAuthorizerResponse, "PATCH", "/v2/apis/{ApiId}/authorizers/{AuthorizerId}", path_shape: "UpdateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a Deployment.
    rest_operation update_deployment, "UpdateDeployment", ::AWS::ApiGatewayV2::UpdateDeploymentRequest, ::AWS::ApiGatewayV2::UpdateDeploymentResponse, "PATCH", "/v2/apis/{ApiId}/deployments/{DeploymentId}", path_shape: "UpdateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a domain name.
    rest_operation update_domain_name, "UpdateDomainName", ::AWS::ApiGatewayV2::UpdateDomainNameRequest, ::AWS::ApiGatewayV2::UpdateDomainNameResponse, "PATCH", "/v2/domainnames/{DomainName}", path_shape: "UpdateDomainNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates an Integration.
    rest_operation update_integration, "UpdateIntegration", ::AWS::ApiGatewayV2::UpdateIntegrationRequest, ::AWS::ApiGatewayV2::UpdateIntegrationResponse, "PATCH", "/v2/apis/{ApiId}/integrations/{IntegrationId}", path_shape: "UpdateIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates an IntegrationResponses.
    rest_operation update_integration_response, "UpdateIntegrationResponse", ::AWS::ApiGatewayV2::UpdateIntegrationResponseRequest, ::AWS::ApiGatewayV2::UpdateIntegrationResponseResponse, "PATCH", "/v2/apis/{ApiId}/integrations/{IntegrationId}/integrationresponses/{IntegrationResponseId}", path_shape: "UpdateIntegrationResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a Model.
    rest_operation update_model, "UpdateModel", ::AWS::ApiGatewayV2::UpdateModelRequest, ::AWS::ApiGatewayV2::UpdateModelResponse, "PATCH", "/v2/apis/{ApiId}/models/{ModelId}", path_shape: "UpdateModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a portal.
    rest_operation update_portal, "UpdatePortal", ::AWS::ApiGatewayV2::UpdatePortalRequest, ::AWS::ApiGatewayV2::UpdatePortalResponse, "PATCH", "/v2/portals/{PortalId}", path_shape: "UpdatePortalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates the portal product.
    rest_operation update_portal_product, "UpdatePortalProduct", ::AWS::ApiGatewayV2::UpdatePortalProductRequest, ::AWS::ApiGatewayV2::UpdatePortalProductResponse, "PATCH", "/v2/portalproducts/{PortalProductId}", path_shape: "UpdatePortalProductRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates a product page of a portal product.
    rest_operation update_product_page, "UpdateProductPage", ::AWS::ApiGatewayV2::UpdateProductPageRequest, ::AWS::ApiGatewayV2::UpdateProductPageResponse, "PATCH", "/v2/portalproducts/{PortalProductId}/productpages/{ProductPageId}", path_shape: "UpdateProductPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates a product REST endpoint page.
    rest_operation update_product_rest_endpoint_page, "UpdateProductRestEndpointPage", ::AWS::ApiGatewayV2::UpdateProductRestEndpointPageRequest, ::AWS::ApiGatewayV2::UpdateProductRestEndpointPageResponse, "PATCH", "/v2/portalproducts/{PortalProductId}/productrestendpointpages/{ProductRestEndpointPageId}", path_shape: "UpdateProductRestEndpointPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates a Route.
    rest_operation update_route, "UpdateRoute", ::AWS::ApiGatewayV2::UpdateRouteRequest, ::AWS::ApiGatewayV2::UpdateRouteResponse, "PATCH", "/v2/apis/{ApiId}/routes/{RouteId}", path_shape: "UpdateRouteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a RouteResponse.
    rest_operation update_route_response, "UpdateRouteResponse", ::AWS::ApiGatewayV2::UpdateRouteResponseRequest, ::AWS::ApiGatewayV2::UpdateRouteResponseResponse, "PATCH", "/v2/apis/{ApiId}/routes/{RouteId}/routeresponses/{RouteResponseId}", path_shape: "UpdateRouteResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a Stage.
    rest_operation update_stage, "UpdateStage", ::AWS::ApiGatewayV2::UpdateStageRequest, ::AWS::ApiGatewayV2::UpdateStageResponse, "PATCH", "/v2/apis/{ApiId}/stages/{StageName}", path_shape: "UpdateStageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException]

    # Updates a VPC link.
    rest_operation update_vpc_link, "UpdateVpcLink", ::AWS::ApiGatewayV2::UpdateVpcLinkRequest, ::AWS::ApiGatewayV2::UpdateVpcLinkResponse, "PATCH", "/v2/vpclinks/{VpcLinkId}", path_shape: "UpdateVpcLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    def list_routing_rules_pages(input : ListRoutingRulesRequest) : ::Iterator(ListRoutingRulesResponse)
      Paginators::ListRoutingRules.new(self, input)
    end

    define_kwargs_overload(:list_routing_rules_pages, ListRoutingRulesRequest, ::Iterator(ListRoutingRulesResponse))

    def list_routing_rules_each_item(input : ListRoutingRulesRequest) : ::Iterator(RoutingRule)
      list_routing_rules_pages(input).flat_map do |page|
        page.routing_rules || ::Array(RoutingRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routing_rules_each_item, ListRoutingRulesRequest, ::Iterator(RoutingRule))
    OPERATIONS = {
      {name: :create_api, input: CreateApiRequest, output: CreateApiResponse, kind: :request},
      {name: :create_api_mapping, input: CreateApiMappingRequest, output: CreateApiMappingResponse, kind: :request},
      {name: :create_authorizer, input: CreateAuthorizerRequest, output: CreateAuthorizerResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :create_domain_name, input: CreateDomainNameRequest, output: CreateDomainNameResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationRequest, output: CreateIntegrationResponse, kind: :request},
      {name: :create_integration_response, input: CreateIntegrationResponseRequest, output: CreateIntegrationResponseResponse, kind: :request},
      {name: :create_model, input: CreateModelRequest, output: CreateModelResponse, kind: :request},
      {name: :create_portal, input: CreatePortalRequest, output: CreatePortalResponse, kind: :request},
      {name: :create_portal_product, input: CreatePortalProductRequest, output: CreatePortalProductResponse, kind: :request},
      {name: :create_product_page, input: CreateProductPageRequest, output: CreateProductPageResponse, kind: :request},
      {name: :create_product_rest_endpoint_page, input: CreateProductRestEndpointPageRequest, output: CreateProductRestEndpointPageResponse, kind: :request},
      {name: :create_route, input: CreateRouteRequest, output: CreateRouteResponse, kind: :request},
      {name: :create_route_response, input: CreateRouteResponseRequest, output: CreateRouteResponseResponse, kind: :request},
      {name: :create_routing_rule, input: CreateRoutingRuleRequest, output: CreateRoutingRuleResponse, kind: :request},
      {name: :create_stage, input: CreateStageRequest, output: CreateStageResponse, kind: :request},
      {name: :create_vpc_link, input: CreateVpcLinkRequest, output: CreateVpcLinkResponse, kind: :request},
      {name: :delete_access_log_settings, input: DeleteAccessLogSettingsRequest, output: Nil, kind: :request},
      {name: :delete_api, input: DeleteApiRequest, output: Nil, kind: :request},
      {name: :delete_api_mapping, input: DeleteApiMappingRequest, output: Nil, kind: :request},
      {name: :delete_authorizer, input: DeleteAuthorizerRequest, output: Nil, kind: :request},
      {name: :delete_cors_configuration, input: DeleteCorsConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: Nil, kind: :request},
      {name: :delete_domain_name, input: DeleteDomainNameRequest, output: Nil, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: Nil, kind: :request},
      {name: :delete_integration_response, input: DeleteIntegrationResponseRequest, output: Nil, kind: :request},
      {name: :delete_model, input: DeleteModelRequest, output: Nil, kind: :request},
      {name: :delete_portal, input: DeletePortalRequest, output: Nil, kind: :request},
      {name: :delete_portal_product, input: DeletePortalProductRequest, output: Nil, kind: :request},
      {name: :delete_portal_product_sharing_policy, input: DeletePortalProductSharingPolicyRequest, output: Nil, kind: :request},
      {name: :delete_product_page, input: DeleteProductPageRequest, output: Nil, kind: :request},
      {name: :delete_product_rest_endpoint_page, input: DeleteProductRestEndpointPageRequest, output: Nil, kind: :request},
      {name: :delete_route, input: DeleteRouteRequest, output: Nil, kind: :request},
      {name: :delete_route_request_parameter, input: DeleteRouteRequestParameterRequest, output: Nil, kind: :request},
      {name: :delete_route_response, input: DeleteRouteResponseRequest, output: Nil, kind: :request},
      {name: :delete_route_settings, input: DeleteRouteSettingsRequest, output: Nil, kind: :request},
      {name: :delete_routing_rule, input: DeleteRoutingRuleRequest, output: Nil, kind: :request},
      {name: :delete_stage, input: DeleteStageRequest, output: Nil, kind: :request},
      {name: :delete_vpc_link, input: DeleteVpcLinkRequest, output: DeleteVpcLinkResponse, kind: :request},
      {name: :disable_portal, input: DisablePortalRequest, output: Nil, kind: :request},
      {name: :export_api, input: ExportApiRequest, output: ExportApiResponse, kind: :request},
      {name: :get_api, input: GetApiRequest, output: GetApiResponse, kind: :request},
      {name: :get_api_mapping, input: GetApiMappingRequest, output: GetApiMappingResponse, kind: :request},
      {name: :get_api_mappings, input: GetApiMappingsRequest, output: GetApiMappingsResponse, kind: :request},
      {name: :get_apis, input: GetApisRequest, output: GetApisResponse, kind: :request},
      {name: :get_authorizer, input: GetAuthorizerRequest, output: GetAuthorizerResponse, kind: :request},
      {name: :get_authorizers, input: GetAuthorizersRequest, output: GetAuthorizersResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :get_deployments, input: GetDeploymentsRequest, output: GetDeploymentsResponse, kind: :request},
      {name: :get_domain_name, input: GetDomainNameRequest, output: GetDomainNameResponse, kind: :request},
      {name: :get_domain_names, input: GetDomainNamesRequest, output: GetDomainNamesResponse, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: GetIntegrationResponse, kind: :request},
      {name: :get_integration_response, input: GetIntegrationResponseRequest, output: GetIntegrationResponseResponse, kind: :request},
      {name: :get_integration_responses, input: GetIntegrationResponsesRequest, output: GetIntegrationResponsesResponse, kind: :request},
      {name: :get_integrations, input: GetIntegrationsRequest, output: GetIntegrationsResponse, kind: :request},
      {name: :get_model, input: GetModelRequest, output: GetModelResponse, kind: :request},
      {name: :get_models, input: GetModelsRequest, output: GetModelsResponse, kind: :request},
      {name: :get_model_template, input: GetModelTemplateRequest, output: GetModelTemplateResponse, kind: :request},
      {name: :get_portal, input: GetPortalRequest, output: GetPortalResponse, kind: :request},
      {name: :get_portal_product, input: GetPortalProductRequest, output: GetPortalProductResponse, kind: :request},
      {name: :get_portal_product_sharing_policy, input: GetPortalProductSharingPolicyRequest, output: GetPortalProductSharingPolicyResponse, kind: :request},
      {name: :get_product_page, input: GetProductPageRequest, output: GetProductPageResponse, kind: :request},
      {name: :get_product_rest_endpoint_page, input: GetProductRestEndpointPageRequest, output: GetProductRestEndpointPageResponse, kind: :request},
      {name: :get_route, input: GetRouteRequest, output: GetRouteResponse, kind: :request},
      {name: :get_route_response, input: GetRouteResponseRequest, output: GetRouteResponseResponse, kind: :request},
      {name: :get_route_responses, input: GetRouteResponsesRequest, output: GetRouteResponsesResponse, kind: :request},
      {name: :get_routes, input: GetRoutesRequest, output: GetRoutesResponse, kind: :request},
      {name: :get_routing_rule, input: GetRoutingRuleRequest, output: GetRoutingRuleResponse, kind: :request},
      {name: :get_stage, input: GetStageRequest, output: GetStageResponse, kind: :request},
      {name: :get_stages, input: GetStagesRequest, output: GetStagesResponse, kind: :request},
      {name: :get_tags, input: GetTagsRequest, output: GetTagsResponse, kind: :request},
      {name: :get_vpc_link, input: GetVpcLinkRequest, output: GetVpcLinkResponse, kind: :request},
      {name: :get_vpc_links, input: GetVpcLinksRequest, output: GetVpcLinksResponse, kind: :request},
      {name: :import_api, input: ImportApiRequest, output: ImportApiResponse, kind: :request},
      {name: :list_portal_products, input: ListPortalProductsRequest, output: ListPortalProductsResponse, kind: :request},
      {name: :list_portals, input: ListPortalsRequest, output: ListPortalsResponse, kind: :request},
      {name: :list_product_pages, input: ListProductPagesRequest, output: ListProductPagesResponse, kind: :request},
      {name: :list_product_rest_endpoint_pages, input: ListProductRestEndpointPagesRequest, output: ListProductRestEndpointPagesResponse, kind: :request},
      {name: :list_routing_rules, input: ListRoutingRulesRequest, output: ListRoutingRulesResponse, kind: :request},
      {name: :preview_portal, input: PreviewPortalRequest, output: PreviewPortalResponse, kind: :request},
      {name: :publish_portal, input: PublishPortalRequest, output: PublishPortalResponse, kind: :request},
      {name: :put_portal_product_sharing_policy, input: PutPortalProductSharingPolicyRequest, output: PutPortalProductSharingPolicyResponse, kind: :request},
      {name: :put_routing_rule, input: PutRoutingRuleRequest, output: PutRoutingRuleResponse, kind: :request},
      {name: :reimport_api, input: ReimportApiRequest, output: ReimportApiResponse, kind: :request},
      {name: :reset_authorizers_cache, input: ResetAuthorizersCacheRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_api, input: UpdateApiRequest, output: UpdateApiResponse, kind: :request},
      {name: :update_api_mapping, input: UpdateApiMappingRequest, output: UpdateApiMappingResponse, kind: :request},
      {name: :update_authorizer, input: UpdateAuthorizerRequest, output: UpdateAuthorizerResponse, kind: :request},
      {name: :update_deployment, input: UpdateDeploymentRequest, output: UpdateDeploymentResponse, kind: :request},
      {name: :update_domain_name, input: UpdateDomainNameRequest, output: UpdateDomainNameResponse, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: UpdateIntegrationResponse, kind: :request},
      {name: :update_integration_response, input: UpdateIntegrationResponseRequest, output: UpdateIntegrationResponseResponse, kind: :request},
      {name: :update_model, input: UpdateModelRequest, output: UpdateModelResponse, kind: :request},
      {name: :update_portal, input: UpdatePortalRequest, output: UpdatePortalResponse, kind: :request},
      {name: :update_portal_product, input: UpdatePortalProductRequest, output: UpdatePortalProductResponse, kind: :request},
      {name: :update_product_page, input: UpdateProductPageRequest, output: UpdateProductPageResponse, kind: :request},
      {name: :update_product_rest_endpoint_page, input: UpdateProductRestEndpointPageRequest, output: UpdateProductRestEndpointPageResponse, kind: :request},
      {name: :update_route, input: UpdateRouteRequest, output: UpdateRouteResponse, kind: :request},
      {name: :update_route_response, input: UpdateRouteResponseRequest, output: UpdateRouteResponseResponse, kind: :request},
      {name: :update_stage, input: UpdateStageRequest, output: UpdateStageResponse, kind: :request},
      {name: :update_vpc_link, input: UpdateVpcLinkRequest, output: UpdateVpcLinkResponse, kind: :request},
    }
  end
end
