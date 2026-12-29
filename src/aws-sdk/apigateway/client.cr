require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "../core/middleware/apigateway_accept"
require "./service_error"

module AWS::APIGateway
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("apigateway", config, service_middlewares: [AWS::ApiGatewayAcceptMiddleware.new] of AWS::Middleware::Base, sdk_id: "API Gateway")
    end

    # Create an ApiKey resource.
    rest_operation create_api_key, "CreateApiKey", ::AWS::APIGateway::CreateApiKeyRequest, ::AWS::APIGateway::ApiKey, "POST", "/apikeys",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Adds a new Authorizer resource to an existing RestApi resource.
    rest_operation create_authorizer, "CreateAuthorizer", ::AWS::APIGateway::CreateAuthorizerRequest, ::AWS::APIGateway::Authorizer, "POST", "/restapis/{restApiId}/authorizers", path_shape: "CreateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a new BasePathMapping resource.
    rest_operation create_base_path_mapping, "CreateBasePathMapping", ::AWS::APIGateway::CreateBasePathMappingRequest, ::AWS::APIGateway::BasePathMapping, "POST", "/domainnames/{domainName}/basepathmappings", path_shape: "CreateBasePathMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a Deployment resource, which makes a specified RestApi
    # callable over the internet.
    rest_operation create_deployment, "CreateDeployment", ::AWS::APIGateway::CreateDeploymentRequest, ::AWS::APIGateway::Deployment, "POST", "/restapis/{restApiId}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a documentation part.
    rest_operation create_documentation_part, "CreateDocumentationPart", ::AWS::APIGateway::CreateDocumentationPartRequest, ::AWS::APIGateway::DocumentationPart, "POST", "/restapis/{restApiId}/documentation/parts", path_shape: "CreateDocumentationPartRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a documentation version
    rest_operation create_documentation_version, "CreateDocumentationVersion", ::AWS::APIGateway::CreateDocumentationVersionRequest, ::AWS::APIGateway::DocumentationVersion, "POST", "/restapis/{restApiId}/documentation/versions", path_shape: "CreateDocumentationVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a new domain name.
    rest_operation create_domain_name, "CreateDomainName", ::AWS::APIGateway::CreateDomainNameRequest, ::AWS::APIGateway::DomainName, "POST", "/domainnames",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, TooManyRequestsException, UnauthorizedException]

    # Creates a domain name access association resource between an access
    # association source and a private custom domain name.
    rest_operation create_domain_name_access_association, "CreateDomainNameAccessAssociation", ::AWS::APIGateway::CreateDomainNameAccessAssociationRequest, ::AWS::APIGateway::DomainNameAccessAssociation, "POST", "/domainnameaccessassociations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, TooManyRequestsException, UnauthorizedException]

    # Adds a new Model resource to an existing RestApi resource.
    rest_operation create_model, "CreateModel", ::AWS::APIGateway::CreateModelRequest, ::AWS::APIGateway::Model, "POST", "/restapis/{restApiId}/models", path_shape: "CreateModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a RequestValidator of a given RestApi.
    rest_operation create_request_validator, "CreateRequestValidator", ::AWS::APIGateway::CreateRequestValidatorRequest, ::AWS::APIGateway::RequestValidator, "POST", "/restapis/{restApiId}/requestvalidators", path_shape: "CreateRequestValidatorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a Resource resource.
    rest_operation create_resource, "CreateResource", ::AWS::APIGateway::CreateResourceRequest, ::AWS::APIGateway::Resource, "POST", "/restapis/{restApiId}/resources/{parentId}", path_shape: "CreateResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a new RestApi resource.
    rest_operation create_rest_api, "CreateRestApi", ::AWS::APIGateway::CreateRestApiRequest, ::AWS::APIGateway::RestApi, "POST", "/restapis",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, TooManyRequestsException, UnauthorizedException]

    # Creates a new Stage resource that references a pre-existing Deployment
    # for the API.
    rest_operation create_stage, "CreateStage", ::AWS::APIGateway::CreateStageRequest, ::AWS::APIGateway::Stage, "POST", "/restapis/{restApiId}/stages", path_shape: "CreateStageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a usage plan with the throttle and quota limits, as well as
    # the associated API stages, specified in the payload.
    rest_operation create_usage_plan, "CreateUsagePlan", ::AWS::APIGateway::CreateUsagePlanRequest, ::AWS::APIGateway::UsagePlan, "POST", "/usageplans",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a usage plan key for adding an existing API key to a usage
    # plan.
    rest_operation create_usage_plan_key, "CreateUsagePlanKey", ::AWS::APIGateway::CreateUsagePlanKeyRequest, ::AWS::APIGateway::UsagePlanKey, "POST", "/usageplans/{usagePlanId}/keys", path_shape: "CreateUsagePlanKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a VPC link, under the caller's account in a selected region,
    # in an asynchronous operation that typically takes 2-4 minutes to
    # complete and become operational. The caller must have permissions to
    # create and update VPC Endpoint services.
    rest_operation create_vpc_link, "CreateVpcLink", ::AWS::APIGateway::CreateVpcLinkRequest, ::AWS::APIGateway::VpcLink, "POST", "/vpclinks",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, TooManyRequestsException, UnauthorizedException]

    # Deletes the ApiKey resource.
    rest_operation delete_api_key, "DeleteApiKey", ::AWS::APIGateway::DeleteApiKeyRequest, nil, "DELETE", "/apikeys/{apiKey}", return_type: Nil, path_shape: "DeleteApiKeyRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes an existing Authorizer resource.
    rest_operation delete_authorizer, "DeleteAuthorizer", ::AWS::APIGateway::DeleteAuthorizerRequest, nil, "DELETE", "/restapis/{restApiId}/authorizers/{authorizerId}", return_type: Nil, path_shape: "DeleteAuthorizerRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes the BasePathMapping resource.
    rest_operation delete_base_path_mapping, "DeleteBasePathMapping", ::AWS::APIGateway::DeleteBasePathMappingRequest, nil, "DELETE", "/domainnames/{domainName}/basepathmappings/{basePath}", return_type: Nil, path_shape: "DeleteBasePathMappingRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes the ClientCertificate resource.
    rest_operation delete_client_certificate, "DeleteClientCertificate", ::AWS::APIGateway::DeleteClientCertificateRequest, nil, "DELETE", "/clientcertificates/{clientCertificateId}", return_type: Nil, path_shape: "DeleteClientCertificateRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a Deployment resource. Deleting a deployment will only succeed
    # if there are no Stage resources associated with it.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::APIGateway::DeleteDeploymentRequest, nil, "DELETE", "/restapis/{restApiId}/deployments/{deploymentId}", return_type: Nil, path_shape: "DeleteDeploymentRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a documentation part
    rest_operation delete_documentation_part, "DeleteDocumentationPart", ::AWS::APIGateway::DeleteDocumentationPartRequest, nil, "DELETE", "/restapis/{restApiId}/documentation/parts/{documentationPartId}", return_type: Nil, path_shape: "DeleteDocumentationPartRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a documentation version.
    rest_operation delete_documentation_version, "DeleteDocumentationVersion", ::AWS::APIGateway::DeleteDocumentationVersionRequest, nil, "DELETE", "/restapis/{restApiId}/documentation/versions/{documentationVersion}", return_type: Nil, path_shape: "DeleteDocumentationVersionRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes the DomainName resource.
    rest_operation delete_domain_name, "DeleteDomainName", ::AWS::APIGateway::DeleteDomainNameRequest, nil, "DELETE", "/domainnames/{domainName}", return_type: Nil, path_shape: "DeleteDomainNameRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes the DomainNameAccessAssociation resource.
    #
    # Only the Amazon Web Services account that created the
    # DomainNameAccessAssociation resource can delete it. To stop an access
    # association source in another Amazon Web Services account from
    # accessing your private custom domain name, use the
    # RejectDomainNameAccessAssociation operation.
    rest_operation delete_domain_name_access_association, "DeleteDomainNameAccessAssociation", ::AWS::APIGateway::DeleteDomainNameAccessAssociationRequest, nil, "DELETE", "/domainnameaccessassociations/{domainNameAccessAssociationArn}", return_type: Nil, path_shape: "DeleteDomainNameAccessAssociationRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Clears any customization of a GatewayResponse of a specified response
    # type on the given RestApi and resets it with the default settings.
    rest_operation delete_gateway_response, "DeleteGatewayResponse", ::AWS::APIGateway::DeleteGatewayResponseRequest, nil, "DELETE", "/restapis/{restApiId}/gatewayresponses/{responseType}", return_type: Nil, path_shape: "DeleteGatewayResponseRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a delete integration.
    rest_operation delete_integration, "DeleteIntegration", ::AWS::APIGateway::DeleteIntegrationRequest, nil, "DELETE", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration", return_type: Nil, path_shape: "DeleteIntegrationRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a delete integration response.
    rest_operation delete_integration_response, "DeleteIntegrationResponse", ::AWS::APIGateway::DeleteIntegrationResponseRequest, nil, "DELETE", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration/responses/{statusCode}", return_type: Nil, path_shape: "DeleteIntegrationResponseRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes an existing Method resource.
    rest_operation delete_method, "DeleteMethod", ::AWS::APIGateway::DeleteMethodRequest, nil, "DELETE", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}", return_type: Nil, path_shape: "DeleteMethodRequest",
      errors: [ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes an existing MethodResponse resource.
    rest_operation delete_method_response, "DeleteMethodResponse", ::AWS::APIGateway::DeleteMethodResponseRequest, nil, "DELETE", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/responses/{statusCode}", return_type: Nil, path_shape: "DeleteMethodResponseRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a model.
    rest_operation delete_model, "DeleteModel", ::AWS::APIGateway::DeleteModelRequest, nil, "DELETE", "/restapis/{restApiId}/models/{modelName}", return_type: Nil, path_shape: "DeleteModelRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a RequestValidator of a given RestApi.
    rest_operation delete_request_validator, "DeleteRequestValidator", ::AWS::APIGateway::DeleteRequestValidatorRequest, nil, "DELETE", "/restapis/{restApiId}/requestvalidators/{requestValidatorId}", return_type: Nil, path_shape: "DeleteRequestValidatorRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a Resource resource.
    rest_operation delete_resource, "DeleteResource", ::AWS::APIGateway::DeleteResourceRequest, nil, "DELETE", "/restapis/{restApiId}/resources/{resourceId}", return_type: Nil, path_shape: "DeleteResourceRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes the specified API.
    rest_operation delete_rest_api, "DeleteRestApi", ::AWS::APIGateway::DeleteRestApiRequest, nil, "DELETE", "/restapis/{restApiId}", return_type: Nil, path_shape: "DeleteRestApiRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a Stage resource.
    rest_operation delete_stage, "DeleteStage", ::AWS::APIGateway::DeleteStageRequest, nil, "DELETE", "/restapis/{restApiId}/stages/{stageName}", return_type: Nil, path_shape: "DeleteStageRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a usage plan of a given plan Id.
    rest_operation delete_usage_plan, "DeleteUsagePlan", ::AWS::APIGateway::DeleteUsagePlanRequest, nil, "DELETE", "/usageplans/{usagePlanId}", return_type: Nil, path_shape: "DeleteUsagePlanRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes a usage plan key and remove the underlying API key from the
    # associated usage plan.
    rest_operation delete_usage_plan_key, "DeleteUsagePlanKey", ::AWS::APIGateway::DeleteUsagePlanKeyRequest, nil, "DELETE", "/usageplans/{usagePlanId}/keys/{keyId}", return_type: Nil, path_shape: "DeleteUsagePlanKeyRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Deletes an existing VpcLink of a specified identifier.
    rest_operation delete_vpc_link, "DeleteVpcLink", ::AWS::APIGateway::DeleteVpcLinkRequest, nil, "DELETE", "/vpclinks/{vpcLinkId}", return_type: Nil, path_shape: "DeleteVpcLinkRequest",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Flushes all authorizer cache entries on a stage.
    rest_operation flush_stage_authorizers_cache, "FlushStageAuthorizersCache", ::AWS::APIGateway::FlushStageAuthorizersCacheRequest, nil, "DELETE", "/restapis/{restApiId}/stages/{stageName}/cache/authorizers", return_type: Nil, path_shape: "FlushStageAuthorizersCacheRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Flushes a stage's cache.
    rest_operation flush_stage_cache, "FlushStageCache", ::AWS::APIGateway::FlushStageCacheRequest, nil, "DELETE", "/restapis/{restApiId}/stages/{stageName}/cache/data", return_type: Nil, path_shape: "FlushStageCacheRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Generates a ClientCertificate resource.
    rest_operation generate_client_certificate, "GenerateClientCertificate", ::AWS::APIGateway::GenerateClientCertificateRequest, ::AWS::APIGateway::ClientCertificate, "POST", "/clientcertificates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, TooManyRequestsException, UnauthorizedException]

    # Gets information about the current Account resource.
    rest_operation get_account, "GetAccount", ::AWS::APIGateway::GetAccountRequest, ::AWS::APIGateway::Account, "GET", "/account",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about the current ApiKey resource.
    rest_operation get_api_key, "GetApiKey", ::AWS::APIGateway::GetApiKeyRequest, ::AWS::APIGateway::ApiKey, "GET", "/apikeys/{apiKey}", path_shape: "GetApiKeyRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about the current ApiKeys resource.
    rest_operation get_api_keys, "GetApiKeys", ::AWS::APIGateway::GetApiKeysRequest, ::AWS::APIGateway::ApiKeys, "GET", "/apikeys",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describe an existing Authorizer resource.
    rest_operation get_authorizer, "GetAuthorizer", ::AWS::APIGateway::GetAuthorizerRequest, ::AWS::APIGateway::Authorizer, "GET", "/restapis/{restApiId}/authorizers/{authorizerId}", path_shape: "GetAuthorizerRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describe an existing Authorizers resource.
    rest_operation get_authorizers, "GetAuthorizers", ::AWS::APIGateway::GetAuthorizersRequest, ::AWS::APIGateway::Authorizers, "GET", "/restapis/{restApiId}/authorizers", path_shape: "GetAuthorizersRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describe a BasePathMapping resource.
    rest_operation get_base_path_mapping, "GetBasePathMapping", ::AWS::APIGateway::GetBasePathMappingRequest, ::AWS::APIGateway::BasePathMapping, "GET", "/domainnames/{domainName}/basepathmappings/{basePath}", path_shape: "GetBasePathMappingRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a collection of BasePathMapping resources.
    rest_operation get_base_path_mappings, "GetBasePathMappings", ::AWS::APIGateway::GetBasePathMappingsRequest, ::AWS::APIGateway::BasePathMappings, "GET", "/domainnames/{domainName}/basepathmappings", path_shape: "GetBasePathMappingsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about the current ClientCertificate resource.
    rest_operation get_client_certificate, "GetClientCertificate", ::AWS::APIGateway::GetClientCertificateRequest, ::AWS::APIGateway::ClientCertificate, "GET", "/clientcertificates/{clientCertificateId}", path_shape: "GetClientCertificateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a collection of ClientCertificate resources.
    rest_operation get_client_certificates, "GetClientCertificates", ::AWS::APIGateway::GetClientCertificatesRequest, ::AWS::APIGateway::ClientCertificates, "GET", "/clientcertificates",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about a Deployment resource.
    rest_operation get_deployment, "GetDeployment", ::AWS::APIGateway::GetDeploymentRequest, ::AWS::APIGateway::Deployment, "GET", "/restapis/{restApiId}/deployments/{deploymentId}", path_shape: "GetDeploymentRequest",
      errors: [BadRequestException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Gets information about a Deployments collection.
    rest_operation get_deployments, "GetDeployments", ::AWS::APIGateway::GetDeploymentsRequest, ::AWS::APIGateway::Deployments, "GET", "/restapis/{restApiId}/deployments", path_shape: "GetDeploymentsRequest",
      errors: [BadRequestException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Gets a documentation part.
    rest_operation get_documentation_part, "GetDocumentationPart", ::AWS::APIGateway::GetDocumentationPartRequest, ::AWS::APIGateway::DocumentationPart, "GET", "/restapis/{restApiId}/documentation/parts/{documentationPartId}", path_shape: "GetDocumentationPartRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets documentation parts.
    rest_operation get_documentation_parts, "GetDocumentationParts", ::AWS::APIGateway::GetDocumentationPartsRequest, ::AWS::APIGateway::DocumentationParts, "GET", "/restapis/{restApiId}/documentation/parts", path_shape: "GetDocumentationPartsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a documentation version.
    rest_operation get_documentation_version, "GetDocumentationVersion", ::AWS::APIGateway::GetDocumentationVersionRequest, ::AWS::APIGateway::DocumentationVersion, "GET", "/restapis/{restApiId}/documentation/versions/{documentationVersion}", path_shape: "GetDocumentationVersionRequest",
      errors: [NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets documentation versions.
    rest_operation get_documentation_versions, "GetDocumentationVersions", ::AWS::APIGateway::GetDocumentationVersionsRequest, ::AWS::APIGateway::DocumentationVersions, "GET", "/restapis/{restApiId}/documentation/versions", path_shape: "GetDocumentationVersionsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a domain name that is contained in a simpler, more
    # intuitive URL that can be called.
    rest_operation get_domain_name, "GetDomainName", ::AWS::APIGateway::GetDomainNameRequest, ::AWS::APIGateway::DomainName, "GET", "/domainnames/{domainName}", path_shape: "GetDomainNameRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a collection on DomainNameAccessAssociations resources.
    rest_operation get_domain_name_access_associations, "GetDomainNameAccessAssociations", ::AWS::APIGateway::GetDomainNameAccessAssociationsRequest, ::AWS::APIGateway::DomainNameAccessAssociations, "GET", "/domainnameaccessassociations",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a collection of DomainName resources.
    rest_operation get_domain_names, "GetDomainNames", ::AWS::APIGateway::GetDomainNamesRequest, ::AWS::APIGateway::DomainNames, "GET", "/domainnames",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Exports a deployed version of a RestApi in a specified format.
    rest_operation get_export, "GetExport", ::AWS::APIGateway::GetExportRequest, ::AWS::APIGateway::ExportResponse, "GET", "/restapis/{restApiId}/stages/{stageName}/exports/{exportType}", path_shape: "GetExportRequest", decode: :response,
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a GatewayResponse of a specified response type on the given
    # RestApi.
    rest_operation get_gateway_response, "GetGatewayResponse", ::AWS::APIGateway::GetGatewayResponseRequest, ::AWS::APIGateway::GatewayResponse, "GET", "/restapis/{restApiId}/gatewayresponses/{responseType}", path_shape: "GetGatewayResponseRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets the GatewayResponses collection on the given RestApi. If an API
    # developer has not added any definitions for gateway responses, the
    # result will be the API Gateway-generated default GatewayResponses
    # collection for the supported response types.
    rest_operation get_gateway_responses, "GetGatewayResponses", ::AWS::APIGateway::GetGatewayResponsesRequest, ::AWS::APIGateway::GatewayResponses, "GET", "/restapis/{restApiId}/gatewayresponses", path_shape: "GetGatewayResponsesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Get the integration settings.
    rest_operation get_integration, "GetIntegration", ::AWS::APIGateway::GetIntegrationRequest, ::AWS::APIGateway::Integration, "GET", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration", path_shape: "GetIntegrationRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a get integration response.
    rest_operation get_integration_response, "GetIntegrationResponse", ::AWS::APIGateway::GetIntegrationResponseRequest, ::AWS::APIGateway::IntegrationResponse, "GET", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration/responses/{statusCode}", path_shape: "GetIntegrationResponseRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describe an existing Method resource.
    rest_operation get_method, "GetMethod", ::AWS::APIGateway::GetMethodRequest, ::AWS::APIGateway::Method, "GET", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}", path_shape: "GetMethodRequest",
      errors: [NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describes a MethodResponse resource.
    rest_operation get_method_response, "GetMethodResponse", ::AWS::APIGateway::GetMethodResponseRequest, ::AWS::APIGateway::MethodResponse, "GET", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/responses/{statusCode}", path_shape: "GetMethodResponseRequest",
      errors: [NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describes an existing model defined for a RestApi resource.
    rest_operation get_model, "GetModel", ::AWS::APIGateway::GetModelRequest, ::AWS::APIGateway::Model, "GET", "/restapis/{restApiId}/models/{modelName}", path_shape: "GetModelRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describes existing Models defined for a RestApi resource.
    rest_operation get_models, "GetModels", ::AWS::APIGateway::GetModelsRequest, ::AWS::APIGateway::Models, "GET", "/restapis/{restApiId}/models", path_shape: "GetModelsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Generates a sample mapping template that can be used to transform a
    # payload into the structure of a model.
    rest_operation get_model_template, "GetModelTemplate", ::AWS::APIGateway::GetModelTemplateRequest, ::AWS::APIGateway::Template, "GET", "/restapis/{restApiId}/models/{modelName}/default_template", path_shape: "GetModelTemplateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a RequestValidator of a given RestApi.
    rest_operation get_request_validator, "GetRequestValidator", ::AWS::APIGateway::GetRequestValidatorRequest, ::AWS::APIGateway::RequestValidator, "GET", "/restapis/{restApiId}/requestvalidators/{requestValidatorId}", path_shape: "GetRequestValidatorRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets the RequestValidators collection of a given RestApi.
    rest_operation get_request_validators, "GetRequestValidators", ::AWS::APIGateway::GetRequestValidatorsRequest, ::AWS::APIGateway::RequestValidators, "GET", "/restapis/{restApiId}/requestvalidators", path_shape: "GetRequestValidatorsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Lists information about a resource.
    rest_operation get_resource, "GetResource", ::AWS::APIGateway::GetResourceRequest, ::AWS::APIGateway::Resource, "GET", "/restapis/{restApiId}/resources/{resourceId}", path_shape: "GetResourceRequest",
      errors: [NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Lists information about a collection of Resource resources.
    rest_operation get_resources, "GetResources", ::AWS::APIGateway::GetResourcesRequest, ::AWS::APIGateway::Resources, "GET", "/restapis/{restApiId}/resources", path_shape: "GetResourcesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Lists the RestApi resource in the collection.
    rest_operation get_rest_api, "GetRestApi", ::AWS::APIGateway::GetRestApiRequest, ::AWS::APIGateway::RestApi, "GET", "/restapis/{restApiId}", path_shape: "GetRestApiRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Lists the RestApis resources for your collection.
    rest_operation get_rest_apis, "GetRestApis", ::AWS::APIGateway::GetRestApisRequest, ::AWS::APIGateway::RestApis, "GET", "/restapis",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Generates a client SDK for a RestApi and Stage.
    rest_operation get_sdk, "GetSdk", ::AWS::APIGateway::GetSdkRequest, ::AWS::APIGateway::SdkResponse, "GET", "/restapis/{restApiId}/stages/{stageName}/sdks/{sdkType}", path_shape: "GetSdkRequest", decode: :response,
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets an SDK type.
    rest_operation get_sdk_type, "GetSdkType", ::AWS::APIGateway::GetSdkTypeRequest, ::AWS::APIGateway::SdkType, "GET", "/sdktypes/{id}", path_shape: "GetSdkTypeRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets SDK types
    rest_operation get_sdk_types, "GetSdkTypes", ::AWS::APIGateway::GetSdkTypesRequest, ::AWS::APIGateway::SdkTypes, "GET", "/sdktypes",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about a Stage resource.
    rest_operation get_stage, "GetStage", ::AWS::APIGateway::GetStageRequest, ::AWS::APIGateway::Stage, "GET", "/restapis/{restApiId}/stages/{stageName}", path_shape: "GetStageRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets information about one or more Stage resources.
    rest_operation get_stages, "GetStages", ::AWS::APIGateway::GetStagesRequest, ::AWS::APIGateway::Stages, "GET", "/restapis/{restApiId}/stages", path_shape: "GetStagesRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets the Tags collection for a given resource.
    rest_operation get_tags, "GetTags", ::AWS::APIGateway::GetTagsRequest, ::AWS::APIGateway::Tags, "GET", "/tags/{resourceArn}", path_shape: "GetTagsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets the usage data of a usage plan in a specified time interval.
    rest_operation get_usage, "GetUsage", ::AWS::APIGateway::GetUsageRequest, ::AWS::APIGateway::Usage, "GET", "/usageplans/{usagePlanId}/usage", path_shape: "GetUsageRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a usage plan of a given plan identifier.
    rest_operation get_usage_plan, "GetUsagePlan", ::AWS::APIGateway::GetUsagePlanRequest, ::AWS::APIGateway::UsagePlan, "GET", "/usageplans/{usagePlanId}", path_shape: "GetUsagePlanRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a usage plan key of a given key identifier.
    rest_operation get_usage_plan_key, "GetUsagePlanKey", ::AWS::APIGateway::GetUsagePlanKeyRequest, ::AWS::APIGateway::UsagePlanKey, "GET", "/usageplans/{usagePlanId}/keys/{keyId}", path_shape: "GetUsagePlanKeyRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets all the usage plan keys representing the API keys added to a
    # specified usage plan.
    rest_operation get_usage_plan_keys, "GetUsagePlanKeys", ::AWS::APIGateway::GetUsagePlanKeysRequest, ::AWS::APIGateway::UsagePlanKeys, "GET", "/usageplans/{usagePlanId}/keys", path_shape: "GetUsagePlanKeysRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets all the usage plans of the caller's account.
    rest_operation get_usage_plans, "GetUsagePlans", ::AWS::APIGateway::GetUsagePlansRequest, ::AWS::APIGateway::UsagePlans, "GET", "/usageplans",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets a specified VPC link under the caller's account in a region.
    rest_operation get_vpc_link, "GetVpcLink", ::AWS::APIGateway::GetVpcLinkRequest, ::AWS::APIGateway::VpcLink, "GET", "/vpclinks/{vpcLinkId}", path_shape: "GetVpcLinkRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Gets the VpcLinks collection under the caller's account in a selected
    # region.
    rest_operation get_vpc_links, "GetVpcLinks", ::AWS::APIGateway::GetVpcLinksRequest, ::AWS::APIGateway::VpcLinks, "GET", "/vpclinks",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Import API keys from an external source, such as a CSV-formatted file.
    rest_operation import_api_keys, "ImportApiKeys", ::AWS::APIGateway::ImportApiKeysRequest, ::AWS::APIGateway::ApiKeyIds, "POST", "/apikeys?mode=import",
      body: input.body, content_type: "application/octet-stream",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Imports documentation parts
    rest_operation import_documentation_parts, "ImportDocumentationParts", ::AWS::APIGateway::ImportDocumentationPartsRequest, ::AWS::APIGateway::DocumentationPartIds, "PUT", "/restapis/{restApiId}/documentation/parts", path_shape: "ImportDocumentationPartsRequest",
      body: input.body, content_type: "application/octet-stream",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # A feature of the API Gateway control service for creating a new API
    # from an external API definition file.
    rest_operation import_rest_api, "ImportRestApi", ::AWS::APIGateway::ImportRestApiRequest, ::AWS::APIGateway::RestApi, "POST", "/restapis?mode=import",
      body: input.body, content_type: "application/octet-stream",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Creates a customization of a GatewayResponse of a specified response
    # type and status code on the given RestApi.
    rest_operation put_gateway_response, "PutGatewayResponse", ::AWS::APIGateway::PutGatewayResponseRequest, ::AWS::APIGateway::GatewayResponse, "PUT", "/restapis/{restApiId}/gatewayresponses/{responseType}", path_shape: "PutGatewayResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Sets up a method's integration.
    rest_operation put_integration, "PutIntegration", ::AWS::APIGateway::PutIntegrationRequest, ::AWS::APIGateway::Integration, "PUT", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration", path_shape: "PutIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents a put integration.
    rest_operation put_integration_response, "PutIntegrationResponse", ::AWS::APIGateway::PutIntegrationResponseRequest, ::AWS::APIGateway::IntegrationResponse, "PUT", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration/responses/{statusCode}", path_shape: "PutIntegrationResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Add a method to an existing Resource resource.
    rest_operation put_method, "PutMethod", ::AWS::APIGateway::PutMethodRequest, ::AWS::APIGateway::Method, "PUT", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}", path_shape: "PutMethodRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Adds a MethodResponse to an existing Method resource.
    rest_operation put_method_response, "PutMethodResponse", ::AWS::APIGateway::PutMethodResponseRequest, ::AWS::APIGateway::MethodResponse, "PUT", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/responses/{statusCode}", path_shape: "PutMethodResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # A feature of the API Gateway control service for updating an existing
    # API with an input of external API definitions. The update can take the
    # form of merging the supplied definition into the existing API or
    # overwriting the existing API.
    rest_operation put_rest_api, "PutRestApi", ::AWS::APIGateway::PutRestApiRequest, ::AWS::APIGateway::RestApi, "PUT", "/restapis/{restApiId}", path_shape: "PutRestApiRequest",
      body: input.body, content_type: "application/octet-stream",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Rejects a domain name access association with a private custom domain
    # name.
    #
    # To reject a domain name access association with an access association
    # source in another Amazon Web Services account, use this operation. To
    # remove a domain name access association with an access association
    # source in your own account, use the DeleteDomainNameAccessAssociation
    # operation.
    rest_operation reject_domain_name_access_association, "RejectDomainNameAccessAssociation", ::AWS::APIGateway::RejectDomainNameAccessAssociationRequest, nil, "POST", "/rejectdomainnameaccessassociations", return_type: Nil,
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Adds or updates a tag on a given resource.
    rest_operation tag_resource, "TagResource", ::AWS::APIGateway::TagResourceRequest, nil, "PUT", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Simulate the execution of an Authorizer in your RestApi with headers,
    # parameters, and an incoming request body.
    rest_operation test_invoke_authorizer, "TestInvokeAuthorizer", ::AWS::APIGateway::TestInvokeAuthorizerRequest, ::AWS::APIGateway::TestInvokeAuthorizerResponse, "POST", "/restapis/{restApiId}/authorizers/{authorizerId}", path_shape: "TestInvokeAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Simulate the invocation of a Method in your RestApi with headers,
    # parameters, and an incoming request body.
    rest_operation test_invoke_method, "TestInvokeMethod", ::AWS::APIGateway::TestInvokeMethodRequest, ::AWS::APIGateway::TestInvokeMethodResponse, "POST", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}", path_shape: "TestInvokeMethodRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Removes a tag from a given resource.
    rest_operation untag_resource, "UntagResource", ::AWS::APIGateway::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about the current Account resource.
    rest_operation update_account, "UpdateAccount", ::AWS::APIGateway::UpdateAccountRequest, ::AWS::APIGateway::Account, "PATCH", "/account",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about an ApiKey resource.
    rest_operation update_api_key, "UpdateApiKey", ::AWS::APIGateway::UpdateApiKeyRequest, ::AWS::APIGateway::ApiKey, "PATCH", "/apikeys/{apiKey}", path_shape: "UpdateApiKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates an existing Authorizer resource. For a `JWT` authorizer, the
    # only JWT patch operation is `replace` on the path `/jwtConfiguration`.
    # Its value is the complete configuration as a JSON string in the
    # `JwtConfigurationInput` shape. This replaces the entire configuration;
    # nothing from the previous configuration is retained. A `replace`
    # operation on the path `/type` is supported in both directions.
    rest_operation update_authorizer, "UpdateAuthorizer", ::AWS::APIGateway::UpdateAuthorizerRequest, ::AWS::APIGateway::Authorizer, "PATCH", "/restapis/{restApiId}/authorizers/{authorizerId}", path_shape: "UpdateAuthorizerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about the BasePathMapping resource.
    rest_operation update_base_path_mapping, "UpdateBasePathMapping", ::AWS::APIGateway::UpdateBasePathMappingRequest, ::AWS::APIGateway::BasePathMapping, "PATCH", "/domainnames/{domainName}/basepathmappings/{basePath}", path_shape: "UpdateBasePathMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about an ClientCertificate resource.
    rest_operation update_client_certificate, "UpdateClientCertificate", ::AWS::APIGateway::UpdateClientCertificateRequest, ::AWS::APIGateway::ClientCertificate, "PATCH", "/clientcertificates/{clientCertificateId}", path_shape: "UpdateClientCertificateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about a Deployment resource.
    rest_operation update_deployment, "UpdateDeployment", ::AWS::APIGateway::UpdateDeploymentRequest, ::AWS::APIGateway::Deployment, "PATCH", "/restapis/{restApiId}/deployments/{deploymentId}", path_shape: "UpdateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates a documentation part.
    rest_operation update_documentation_part, "UpdateDocumentationPart", ::AWS::APIGateway::UpdateDocumentationPartRequest, ::AWS::APIGateway::DocumentationPart, "PATCH", "/restapis/{restApiId}/documentation/parts/{documentationPartId}", path_shape: "UpdateDocumentationPartRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates a documentation version.
    rest_operation update_documentation_version, "UpdateDocumentationVersion", ::AWS::APIGateway::UpdateDocumentationVersionRequest, ::AWS::APIGateway::DocumentationVersion, "PATCH", "/restapis/{restApiId}/documentation/versions/{documentationVersion}", path_shape: "UpdateDocumentationVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about the DomainName resource.
    rest_operation update_domain_name, "UpdateDomainName", ::AWS::APIGateway::UpdateDomainNameRequest, ::AWS::APIGateway::DomainName, "PATCH", "/domainnames/{domainName}", path_shape: "UpdateDomainNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates a GatewayResponse of a specified response type on the given
    # RestApi.
    rest_operation update_gateway_response, "UpdateGatewayResponse", ::AWS::APIGateway::UpdateGatewayResponseRequest, ::AWS::APIGateway::GatewayResponse, "PATCH", "/restapis/{restApiId}/gatewayresponses/{responseType}", path_shape: "UpdateGatewayResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents an update integration.
    rest_operation update_integration, "UpdateIntegration", ::AWS::APIGateway::UpdateIntegrationRequest, ::AWS::APIGateway::Integration, "PATCH", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration", path_shape: "UpdateIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Represents an update integration response.
    rest_operation update_integration_response, "UpdateIntegrationResponse", ::AWS::APIGateway::UpdateIntegrationResponseRequest, ::AWS::APIGateway::IntegrationResponse, "PATCH", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/integration/responses/{statusCode}", path_shape: "UpdateIntegrationResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates an existing Method resource.
    rest_operation update_method, "UpdateMethod", ::AWS::APIGateway::UpdateMethodRequest, ::AWS::APIGateway::Method, "PATCH", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}", path_shape: "UpdateMethodRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates an existing MethodResponse resource.
    rest_operation update_method_response, "UpdateMethodResponse", ::AWS::APIGateway::UpdateMethodResponseRequest, ::AWS::APIGateway::MethodResponse, "PATCH", "/restapis/{restApiId}/resources/{resourceId}/methods/{httpMethod}/responses/{statusCode}", path_shape: "UpdateMethodResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about a model. The maximum size of the model is
    # 400 KB.
    rest_operation update_model, "UpdateModel", ::AWS::APIGateway::UpdateModelRequest, ::AWS::APIGateway::Model, "PATCH", "/restapis/{restApiId}/models/{modelName}", path_shape: "UpdateModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates a RequestValidator of a given RestApi.
    rest_operation update_request_validator, "UpdateRequestValidator", ::AWS::APIGateway::UpdateRequestValidatorRequest, ::AWS::APIGateway::RequestValidator, "PATCH", "/restapis/{restApiId}/requestvalidators/{requestValidatorId}", path_shape: "UpdateRequestValidatorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about a Resource resource.
    rest_operation update_resource, "UpdateResource", ::AWS::APIGateway::UpdateResourceRequest, ::AWS::APIGateway::Resource, "PATCH", "/restapis/{restApiId}/resources/{resourceId}", path_shape: "UpdateResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about the specified API.
    rest_operation update_rest_api, "UpdateRestApi", ::AWS::APIGateway::UpdateRestApiRequest, ::AWS::APIGateway::RestApi, "PATCH", "/restapis/{restApiId}", path_shape: "UpdateRestApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Changes information about a Stage resource.
    rest_operation update_stage, "UpdateStage", ::AWS::APIGateway::UpdateStageRequest, ::AWS::APIGateway::Stage, "PATCH", "/restapis/{restApiId}/stages/{stageName}", path_shape: "UpdateStageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Grants a temporary extension to the remaining quota of a usage plan
    # associated with a specified API key.
    rest_operation update_usage, "UpdateUsage", ::AWS::APIGateway::UpdateUsageRequest, ::AWS::APIGateway::Usage, "PATCH", "/usageplans/{usagePlanId}/keys/{keyId}/usage", path_shape: "UpdateUsageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates a usage plan of a given plan Id.
    rest_operation update_usage_plan, "UpdateUsagePlan", ::AWS::APIGateway::UpdateUsagePlanRequest, ::AWS::APIGateway::UsagePlan, "PATCH", "/usageplans/{usagePlanId}", path_shape: "UpdateUsagePlanRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Updates an existing VpcLink of a specified identifier.
    rest_operation update_vpc_link, "UpdateVpcLink", ::AWS::APIGateway::UpdateVpcLinkRequest, ::AWS::APIGateway::VpcLink, "PATCH", "/vpclinks/{vpcLinkId}", path_shape: "UpdateVpcLinkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, LimitExceededException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    def get_api_keys_pages(input : GetApiKeysRequest) : ::Iterator(ApiKeys)
      Paginators::GetApiKeys.new(self, input)
    end

    define_kwargs_overload(:get_api_keys_pages, GetApiKeysRequest, ::Iterator(ApiKeys))

    def get_api_keys_each_item(input : GetApiKeysRequest) : ::Iterator(ApiKey)
      get_api_keys_pages(input).flat_map do |page|
        page.items || ::Array(ApiKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_api_keys_each_item, GetApiKeysRequest, ::Iterator(ApiKey))

    def get_base_path_mappings_pages(input : GetBasePathMappingsRequest) : ::Iterator(BasePathMappings)
      Paginators::GetBasePathMappings.new(self, input)
    end

    define_kwargs_overload(:get_base_path_mappings_pages, GetBasePathMappingsRequest, ::Iterator(BasePathMappings))

    def get_base_path_mappings_each_item(input : GetBasePathMappingsRequest) : ::Iterator(BasePathMapping)
      get_base_path_mappings_pages(input).flat_map do |page|
        page.items || ::Array(BasePathMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_base_path_mappings_each_item, GetBasePathMappingsRequest, ::Iterator(BasePathMapping))

    def get_client_certificates_pages(input : GetClientCertificatesRequest) : ::Iterator(ClientCertificates)
      Paginators::GetClientCertificates.new(self, input)
    end

    define_kwargs_overload(:get_client_certificates_pages, GetClientCertificatesRequest, ::Iterator(ClientCertificates))

    def get_client_certificates_each_item(input : GetClientCertificatesRequest) : ::Iterator(ClientCertificate)
      get_client_certificates_pages(input).flat_map do |page|
        page.items || ::Array(ClientCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_client_certificates_each_item, GetClientCertificatesRequest, ::Iterator(ClientCertificate))

    def get_deployments_pages(input : GetDeploymentsRequest) : ::Iterator(Deployments)
      Paginators::GetDeployments.new(self, input)
    end

    define_kwargs_overload(:get_deployments_pages, GetDeploymentsRequest, ::Iterator(Deployments))

    def get_deployments_each_item(input : GetDeploymentsRequest) : ::Iterator(Deployment)
      get_deployments_pages(input).flat_map do |page|
        page.items || ::Array(Deployment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_deployments_each_item, GetDeploymentsRequest, ::Iterator(Deployment))

    def get_domain_names_pages(input : GetDomainNamesRequest) : ::Iterator(DomainNames)
      Paginators::GetDomainNames.new(self, input)
    end

    define_kwargs_overload(:get_domain_names_pages, GetDomainNamesRequest, ::Iterator(DomainNames))

    def get_domain_names_each_item(input : GetDomainNamesRequest) : ::Iterator(DomainName)
      get_domain_names_pages(input).flat_map do |page|
        page.items || ::Array(DomainName?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_domain_names_each_item, GetDomainNamesRequest, ::Iterator(DomainName))

    def get_models_pages(input : GetModelsRequest) : ::Iterator(Models)
      Paginators::GetModels.new(self, input)
    end

    define_kwargs_overload(:get_models_pages, GetModelsRequest, ::Iterator(Models))

    def get_models_each_item(input : GetModelsRequest) : ::Iterator(Model)
      get_models_pages(input).flat_map do |page|
        page.items || ::Array(Model?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_models_each_item, GetModelsRequest, ::Iterator(Model))

    def get_resources_pages(input : GetResourcesRequest) : ::Iterator(Resources)
      Paginators::GetResources.new(self, input)
    end

    define_kwargs_overload(:get_resources_pages, GetResourcesRequest, ::Iterator(Resources))

    def get_resources_each_item(input : GetResourcesRequest) : ::Iterator(Resource)
      get_resources_pages(input).flat_map do |page|
        page.items || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resources_each_item, GetResourcesRequest, ::Iterator(Resource))

    def get_rest_apis_pages(input : GetRestApisRequest) : ::Iterator(RestApis)
      Paginators::GetRestApis.new(self, input)
    end

    define_kwargs_overload(:get_rest_apis_pages, GetRestApisRequest, ::Iterator(RestApis))

    def get_rest_apis_each_item(input : GetRestApisRequest) : ::Iterator(RestApi)
      get_rest_apis_pages(input).flat_map do |page|
        page.items || ::Array(RestApi?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_rest_apis_each_item, GetRestApisRequest, ::Iterator(RestApi))

    def get_usage_pages(input : GetUsageRequest) : ::Iterator(Usage)
      Paginators::GetUsage.new(self, input)
    end

    define_kwargs_overload(:get_usage_pages, GetUsageRequest, ::Iterator(Usage))

    def get_usage_plan_keys_pages(input : GetUsagePlanKeysRequest) : ::Iterator(UsagePlanKeys)
      Paginators::GetUsagePlanKeys.new(self, input)
    end

    define_kwargs_overload(:get_usage_plan_keys_pages, GetUsagePlanKeysRequest, ::Iterator(UsagePlanKeys))

    def get_usage_plan_keys_each_item(input : GetUsagePlanKeysRequest) : ::Iterator(UsagePlanKey)
      get_usage_plan_keys_pages(input).flat_map do |page|
        page.items || ::Array(UsagePlanKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_usage_plan_keys_each_item, GetUsagePlanKeysRequest, ::Iterator(UsagePlanKey))

    def get_usage_plans_pages(input : GetUsagePlansRequest) : ::Iterator(UsagePlans)
      Paginators::GetUsagePlans.new(self, input)
    end

    define_kwargs_overload(:get_usage_plans_pages, GetUsagePlansRequest, ::Iterator(UsagePlans))

    def get_usage_plans_each_item(input : GetUsagePlansRequest) : ::Iterator(UsagePlan)
      get_usage_plans_pages(input).flat_map do |page|
        page.items || ::Array(UsagePlan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_usage_plans_each_item, GetUsagePlansRequest, ::Iterator(UsagePlan))

    def get_vpc_links_pages(input : GetVpcLinksRequest) : ::Iterator(VpcLinks)
      Paginators::GetVpcLinks.new(self, input)
    end

    define_kwargs_overload(:get_vpc_links_pages, GetVpcLinksRequest, ::Iterator(VpcLinks))

    def get_vpc_links_each_item(input : GetVpcLinksRequest) : ::Iterator(VpcLink)
      get_vpc_links_pages(input).flat_map do |page|
        page.items || ::Array(VpcLink?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_vpc_links_each_item, GetVpcLinksRequest, ::Iterator(VpcLink))
    OPERATIONS = {
      {name: :create_api_key, input: CreateApiKeyRequest, output: ApiKey, kind: :request},
      {name: :create_authorizer, input: CreateAuthorizerRequest, output: Authorizer, kind: :request},
      {name: :create_base_path_mapping, input: CreateBasePathMappingRequest, output: BasePathMapping, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: Deployment, kind: :request},
      {name: :create_documentation_part, input: CreateDocumentationPartRequest, output: DocumentationPart, kind: :request},
      {name: :create_documentation_version, input: CreateDocumentationVersionRequest, output: DocumentationVersion, kind: :request},
      {name: :create_domain_name, input: CreateDomainNameRequest, output: DomainName, kind: :request},
      {name: :create_domain_name_access_association, input: CreateDomainNameAccessAssociationRequest, output: DomainNameAccessAssociation, kind: :request},
      {name: :create_model, input: CreateModelRequest, output: Model, kind: :request},
      {name: :create_request_validator, input: CreateRequestValidatorRequest, output: RequestValidator, kind: :request},
      {name: :create_resource, input: CreateResourceRequest, output: Resource, kind: :request},
      {name: :create_rest_api, input: CreateRestApiRequest, output: RestApi, kind: :request},
      {name: :create_stage, input: CreateStageRequest, output: Stage, kind: :request},
      {name: :create_usage_plan, input: CreateUsagePlanRequest, output: UsagePlan, kind: :request},
      {name: :create_usage_plan_key, input: CreateUsagePlanKeyRequest, output: UsagePlanKey, kind: :request},
      {name: :create_vpc_link, input: CreateVpcLinkRequest, output: VpcLink, kind: :request},
      {name: :delete_api_key, input: DeleteApiKeyRequest, output: Nil, kind: :request},
      {name: :delete_authorizer, input: DeleteAuthorizerRequest, output: Nil, kind: :request},
      {name: :delete_base_path_mapping, input: DeleteBasePathMappingRequest, output: Nil, kind: :request},
      {name: :delete_client_certificate, input: DeleteClientCertificateRequest, output: Nil, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: Nil, kind: :request},
      {name: :delete_documentation_part, input: DeleteDocumentationPartRequest, output: Nil, kind: :request},
      {name: :delete_documentation_version, input: DeleteDocumentationVersionRequest, output: Nil, kind: :request},
      {name: :delete_domain_name, input: DeleteDomainNameRequest, output: Nil, kind: :request},
      {name: :delete_domain_name_access_association, input: DeleteDomainNameAccessAssociationRequest, output: Nil, kind: :request},
      {name: :delete_gateway_response, input: DeleteGatewayResponseRequest, output: Nil, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: Nil, kind: :request},
      {name: :delete_integration_response, input: DeleteIntegrationResponseRequest, output: Nil, kind: :request},
      {name: :delete_method, input: DeleteMethodRequest, output: Nil, kind: :request},
      {name: :delete_method_response, input: DeleteMethodResponseRequest, output: Nil, kind: :request},
      {name: :delete_model, input: DeleteModelRequest, output: Nil, kind: :request},
      {name: :delete_request_validator, input: DeleteRequestValidatorRequest, output: Nil, kind: :request},
      {name: :delete_resource, input: DeleteResourceRequest, output: Nil, kind: :request},
      {name: :delete_rest_api, input: DeleteRestApiRequest, output: Nil, kind: :request},
      {name: :delete_stage, input: DeleteStageRequest, output: Nil, kind: :request},
      {name: :delete_usage_plan, input: DeleteUsagePlanRequest, output: Nil, kind: :request},
      {name: :delete_usage_plan_key, input: DeleteUsagePlanKeyRequest, output: Nil, kind: :request},
      {name: :delete_vpc_link, input: DeleteVpcLinkRequest, output: Nil, kind: :request},
      {name: :flush_stage_authorizers_cache, input: FlushStageAuthorizersCacheRequest, output: Nil, kind: :request},
      {name: :flush_stage_cache, input: FlushStageCacheRequest, output: Nil, kind: :request},
      {name: :generate_client_certificate, input: GenerateClientCertificateRequest, output: ClientCertificate, kind: :request},
      {name: :get_account, input: GetAccountRequest, output: Account, kind: :request},
      {name: :get_api_key, input: GetApiKeyRequest, output: ApiKey, kind: :request},
      {name: :get_api_keys, input: GetApiKeysRequest, output: ApiKeys, kind: :request},
      {name: :get_authorizer, input: GetAuthorizerRequest, output: Authorizer, kind: :request},
      {name: :get_authorizers, input: GetAuthorizersRequest, output: Authorizers, kind: :request},
      {name: :get_base_path_mapping, input: GetBasePathMappingRequest, output: BasePathMapping, kind: :request},
      {name: :get_base_path_mappings, input: GetBasePathMappingsRequest, output: BasePathMappings, kind: :request},
      {name: :get_client_certificate, input: GetClientCertificateRequest, output: ClientCertificate, kind: :request},
      {name: :get_client_certificates, input: GetClientCertificatesRequest, output: ClientCertificates, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: Deployment, kind: :request},
      {name: :get_deployments, input: GetDeploymentsRequest, output: Deployments, kind: :request},
      {name: :get_documentation_part, input: GetDocumentationPartRequest, output: DocumentationPart, kind: :request},
      {name: :get_documentation_parts, input: GetDocumentationPartsRequest, output: DocumentationParts, kind: :request},
      {name: :get_documentation_version, input: GetDocumentationVersionRequest, output: DocumentationVersion, kind: :request},
      {name: :get_documentation_versions, input: GetDocumentationVersionsRequest, output: DocumentationVersions, kind: :request},
      {name: :get_domain_name, input: GetDomainNameRequest, output: DomainName, kind: :request},
      {name: :get_domain_name_access_associations, input: GetDomainNameAccessAssociationsRequest, output: DomainNameAccessAssociations, kind: :request},
      {name: :get_domain_names, input: GetDomainNamesRequest, output: DomainNames, kind: :request},
      {name: :get_export, input: GetExportRequest, output: ExportResponse, kind: :request},
      {name: :get_gateway_response, input: GetGatewayResponseRequest, output: GatewayResponse, kind: :request},
      {name: :get_gateway_responses, input: GetGatewayResponsesRequest, output: GatewayResponses, kind: :request},
      {name: :get_integration, input: GetIntegrationRequest, output: Integration, kind: :request},
      {name: :get_integration_response, input: GetIntegrationResponseRequest, output: IntegrationResponse, kind: :request},
      {name: :get_method, input: GetMethodRequest, output: Method, kind: :request},
      {name: :get_method_response, input: GetMethodResponseRequest, output: MethodResponse, kind: :request},
      {name: :get_model, input: GetModelRequest, output: Model, kind: :request},
      {name: :get_models, input: GetModelsRequest, output: Models, kind: :request},
      {name: :get_model_template, input: GetModelTemplateRequest, output: Template, kind: :request},
      {name: :get_request_validator, input: GetRequestValidatorRequest, output: RequestValidator, kind: :request},
      {name: :get_request_validators, input: GetRequestValidatorsRequest, output: RequestValidators, kind: :request},
      {name: :get_resource, input: GetResourceRequest, output: Resource, kind: :request},
      {name: :get_resources, input: GetResourcesRequest, output: Resources, kind: :request},
      {name: :get_rest_api, input: GetRestApiRequest, output: RestApi, kind: :request},
      {name: :get_rest_apis, input: GetRestApisRequest, output: RestApis, kind: :request},
      {name: :get_sdk, input: GetSdkRequest, output: SdkResponse, kind: :request},
      {name: :get_sdk_type, input: GetSdkTypeRequest, output: SdkType, kind: :request},
      {name: :get_sdk_types, input: GetSdkTypesRequest, output: SdkTypes, kind: :request},
      {name: :get_stage, input: GetStageRequest, output: Stage, kind: :request},
      {name: :get_stages, input: GetStagesRequest, output: Stages, kind: :request},
      {name: :get_tags, input: GetTagsRequest, output: Tags, kind: :request},
      {name: :get_usage, input: GetUsageRequest, output: Usage, kind: :request},
      {name: :get_usage_plan, input: GetUsagePlanRequest, output: UsagePlan, kind: :request},
      {name: :get_usage_plan_key, input: GetUsagePlanKeyRequest, output: UsagePlanKey, kind: :request},
      {name: :get_usage_plan_keys, input: GetUsagePlanKeysRequest, output: UsagePlanKeys, kind: :request},
      {name: :get_usage_plans, input: GetUsagePlansRequest, output: UsagePlans, kind: :request},
      {name: :get_vpc_link, input: GetVpcLinkRequest, output: VpcLink, kind: :request},
      {name: :get_vpc_links, input: GetVpcLinksRequest, output: VpcLinks, kind: :request},
      {name: :import_api_keys, input: ImportApiKeysRequest, output: ApiKeyIds, kind: :request},
      {name: :import_documentation_parts, input: ImportDocumentationPartsRequest, output: DocumentationPartIds, kind: :request},
      {name: :import_rest_api, input: ImportRestApiRequest, output: RestApi, kind: :request},
      {name: :put_gateway_response, input: PutGatewayResponseRequest, output: GatewayResponse, kind: :request},
      {name: :put_integration, input: PutIntegrationRequest, output: Integration, kind: :request},
      {name: :put_integration_response, input: PutIntegrationResponseRequest, output: IntegrationResponse, kind: :request},
      {name: :put_method, input: PutMethodRequest, output: Method, kind: :request},
      {name: :put_method_response, input: PutMethodResponseRequest, output: MethodResponse, kind: :request},
      {name: :put_rest_api, input: PutRestApiRequest, output: RestApi, kind: :request},
      {name: :reject_domain_name_access_association, input: RejectDomainNameAccessAssociationRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_invoke_authorizer, input: TestInvokeAuthorizerRequest, output: TestInvokeAuthorizerResponse, kind: :request},
      {name: :test_invoke_method, input: TestInvokeMethodRequest, output: TestInvokeMethodResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_account, input: UpdateAccountRequest, output: Account, kind: :request},
      {name: :update_api_key, input: UpdateApiKeyRequest, output: ApiKey, kind: :request},
      {name: :update_authorizer, input: UpdateAuthorizerRequest, output: Authorizer, kind: :request},
      {name: :update_base_path_mapping, input: UpdateBasePathMappingRequest, output: BasePathMapping, kind: :request},
      {name: :update_client_certificate, input: UpdateClientCertificateRequest, output: ClientCertificate, kind: :request},
      {name: :update_deployment, input: UpdateDeploymentRequest, output: Deployment, kind: :request},
      {name: :update_documentation_part, input: UpdateDocumentationPartRequest, output: DocumentationPart, kind: :request},
      {name: :update_documentation_version, input: UpdateDocumentationVersionRequest, output: DocumentationVersion, kind: :request},
      {name: :update_domain_name, input: UpdateDomainNameRequest, output: DomainName, kind: :request},
      {name: :update_gateway_response, input: UpdateGatewayResponseRequest, output: GatewayResponse, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: Integration, kind: :request},
      {name: :update_integration_response, input: UpdateIntegrationResponseRequest, output: IntegrationResponse, kind: :request},
      {name: :update_method, input: UpdateMethodRequest, output: Method, kind: :request},
      {name: :update_method_response, input: UpdateMethodResponseRequest, output: MethodResponse, kind: :request},
      {name: :update_model, input: UpdateModelRequest, output: Model, kind: :request},
      {name: :update_request_validator, input: UpdateRequestValidatorRequest, output: RequestValidator, kind: :request},
      {name: :update_resource, input: UpdateResourceRequest, output: Resource, kind: :request},
      {name: :update_rest_api, input: UpdateRestApiRequest, output: RestApi, kind: :request},
      {name: :update_stage, input: UpdateStageRequest, output: Stage, kind: :request},
      {name: :update_usage, input: UpdateUsageRequest, output: Usage, kind: :request},
      {name: :update_usage_plan, input: UpdateUsagePlanRequest, output: UsagePlan, kind: :request},
      {name: :update_vpc_link, input: UpdateVpcLinkRequest, output: VpcLink, kind: :request},
    }
  end
end
