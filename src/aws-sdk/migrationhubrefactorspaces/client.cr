require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MigrationHubRefactorSpaces
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("refactor-spaces", config, sdk_id: "Migration Hub Refactor Spaces")
    end

    # Creates an Amazon Web Services Migration Hub Refactor Spaces
    # application. The account that owns the environment also owns the
    # applications created inside the environment, regardless of the account
    # that creates the application. Refactor Spaces provisions an Amazon API
    # Gateway, API Gateway VPC link, and Network Load Balancer for the
    # application proxy inside your account.
    #
    # In environments created with a
    # [CreateEnvironment:NetworkFabricType](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/APIReference/API_CreateEnvironment.html#migrationhubrefactorspaces-CreateEnvironment-request-NetworkFabricType)
    # of `NONE` you need to configure [VPC to VPC
    # connectivity](https://docs.aws.amazon.com/whitepapers/latest/aws-vpc-connectivity-options/amazon-vpc-to-amazon-vpc-connectivity-options.html)
    # between your service VPC and the application proxy VPC to route
    # traffic through the application proxy to a service with a private URL
    # endpoint. For more information, see [Create an
    # application](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/userguide/getting-started-create-application.html)
    # in the *Refactor Spaces User Guide*.
    rest_operation create_application, "CreateApplication", ::AWS::MigrationHubRefactorSpaces::CreateApplicationRequest, ::AWS::MigrationHubRefactorSpaces::CreateApplicationResponse, "POST", "/environments/{EnvironmentIdentifier}/applications", path_shape: "CreateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an Amazon Web Services Migration Hub Refactor Spaces
    # environment. The caller owns the environment resource, and all
    # Refactor Spaces applications, services, and routes created within the
    # environment. They are referred to as the *environment owner*. The
    # environment owner has cross-account visibility and control of Refactor
    # Spaces resources that are added to the environment by other accounts
    # that the environment is shared with.
    #
    # When creating an environment with a
    # [CreateEnvironment:NetworkFabricType](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/APIReference/API_CreateEnvironment.html#migrationhubrefactorspaces-CreateEnvironment-request-NetworkFabricType)
    # of `TRANSIT_GATEWAY`, Refactor Spaces provisions a transit gateway to
    # enable services in VPCs to communicate directly across accounts. If
    # [CreateEnvironment:NetworkFabricType](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/APIReference/API_CreateEnvironment.html#migrationhubrefactorspaces-CreateEnvironment-request-NetworkFabricType)
    # is `NONE`, Refactor Spaces does not create a transit gateway and you
    # must use your network infrastructure to route traffic to services with
    # private URL endpoints.
    rest_operation create_environment, "CreateEnvironment", ::AWS::MigrationHubRefactorSpaces::CreateEnvironmentRequest, ::AWS::MigrationHubRefactorSpaces::CreateEnvironmentResponse, "POST", "/environments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an Amazon Web Services Migration Hub Refactor Spaces route.
    # The account owner of the service resource is always the environment
    # owner, regardless of which account creates the route. Routes target a
    # service in the application. If an application does not have any
    # routes, then the first route must be created as a `DEFAULT`
    # `RouteType`.
    #
    # When created, the default route defaults to an active state so state
    # is not a required input. However, like all other state values the
    # state of the default route can be updated after creation, but only
    # when all other routes are also inactive. Conversely, no route can be
    # active without the default route also being active.
    #
    # When you create a route, Refactor Spaces configures the Amazon API
    # Gateway to send traffic to the target service as follows:
    #
    # - **URL Endpoints** If the service has a URL endpoint, and the
    #   endpoint resolves to a private IP address, Refactor Spaces routes
    #   traffic using the API Gateway VPC link. If a service endpoint
    #   resolves to a public IP address, Refactor Spaces routes traffic over
    #   the public internet. Services can have HTTP or HTTPS URL endpoints.
    #   For HTTPS URLs, publicly-signed certificates are supported. Private
    #   Certificate Authorities (CAs) are permitted only if the CA's domain
    #   is also publicly resolvable. Refactor Spaces automatically resolves
    #   the public Domain Name System (DNS) names that are set in
    #   `CreateService:UrlEndpoint`when you create a service. The DNS names
    #   resolve when the DNS time-to-live (TTL) expires, or every 60 seconds
    #   for TTLs less than 60 seconds. This periodic DNS resolution ensures
    #   that the route configuration remains up-to-date. **One-time health
    #   check** A one-time health check is performed on the service when
    #   either the route is updated from inactive to active, or when it is
    #   created with an active state. If the health check fails, the route
    #   transitions the route state to `FAILED`, an error code of
    #   `SERVICE_ENDPOINT_HEALTH_CHECK_FAILURE` is provided, and no traffic
    #   is sent to the service. For private URLs, a target group is created
    #   on the Network Load Balancer and the load balancer target group runs
    #   default target health checks. By default, the health check is run
    #   against the service endpoint URL. Optionally, the health check can
    #   be performed against a different protocol, port, and/or path using
    #   the
    #   [CreateService:UrlEndpoint](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/APIReference/API_CreateService.html#migrationhubrefactorspaces-CreateService-request-UrlEndpoint)
    #   parameter. All other health check settings for the load balancer use
    #   the default values described in the [Health checks for your target
    #   groups](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html)
    #   in the *Elastic Load Balancing guide*. The health check is
    #   considered successful if at least one target within the target group
    #   transitions to a healthy state.
    # - **Lambda function endpoints** If the service has an Lambda function
    #   endpoint, then Refactor Spaces configures the Lambda function's
    #   resource policy to allow the application's API Gateway to invoke the
    #   function. The Lambda function state is checked. If the function is
    #   not active, the function configuration is updated so that Lambda
    #   resources are provisioned. If the Lambda state is `Failed`, then the
    #   route creation fails. For more information, see the
    #   [GetFunctionConfiguration's State response
    #   parameter](https://docs.aws.amazon.com/lambda/latest/dg/API_GetFunctionConfiguration.html#SSS-GetFunctionConfiguration-response-State)
    #   in the *Lambda Developer Guide*. A check is performed to determine
    #   that a Lambda function with the specified ARN exists. If it does not
    #   exist, the health check fails. For public URLs, a connection is
    #   opened to the public endpoint. If the URL is not reachable, the
    #   health check fails.
    #
    # **Environments without a network bridge**
    #
    # When you create environments without a network bridge
    # ([CreateEnvironment:NetworkFabricType](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/APIReference/API_CreateEnvironment.html#migrationhubrefactorspaces-CreateEnvironment-request-NetworkFabricType)
    # is `NONE)` and you use your own networking infrastructure, you need to
    # configure [VPC to VPC
    # connectivity](https://docs.aws.amazon.com/whitepapers/latest/aws-vpc-connectivity-options/amazon-vpc-to-amazon-vpc-connectivity-options.html)
    # between your network and the application proxy VPC. Route creation
    # from the application proxy to service endpoints will fail if your
    # network is not configured to connect to the application proxy VPC. For
    # more information, see [Create a
    # route](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/userguide/getting-started-create-role.html)
    # in the *Refactor Spaces User Guide*.
    rest_operation create_route, "CreateRoute", ::AWS::MigrationHubRefactorSpaces::CreateRouteRequest, ::AWS::MigrationHubRefactorSpaces::CreateRouteResponse, "POST", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/routes", path_shape: "CreateRouteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an Amazon Web Services Migration Hub Refactor Spaces service.
    # The account owner of the service is always the environment owner,
    # regardless of which account in the environment creates the service.
    # Services have either a URL endpoint in a virtual private cloud (VPC),
    # or a Lambda function endpoint.
    #
    # **Important:**
    #
    # If an Amazon Web Services resource is launched in a service VPC, and
    # you want it to be accessible to all of an environment’s services
    # with VPCs and routes, apply the `RefactorSpacesSecurityGroup` to the
    # resource. Alternatively, to add more cross-account constraints, apply
    # your own security group.
    rest_operation create_service, "CreateService", ::AWS::MigrationHubRefactorSpaces::CreateServiceRequest, ::AWS::MigrationHubRefactorSpaces::CreateServiceResponse, "POST", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/services", path_shape: "CreateServiceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an Amazon Web Services Migration Hub Refactor Spaces
    # application. Before you can delete an application, you must first
    # delete any services or routes within the application.
    rest_operation delete_application, "DeleteApplication", ::AWS::MigrationHubRefactorSpaces::DeleteApplicationRequest, ::AWS::MigrationHubRefactorSpaces::DeleteApplicationResponse, "DELETE", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Web Services Migration Hub Refactor Spaces
    # environment. Before you can delete an environment, you must first
    # delete any applications and services within the environment.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::MigrationHubRefactorSpaces::DeleteEnvironmentRequest, ::AWS::MigrationHubRefactorSpaces::DeleteEnvironmentResponse, "DELETE", "/environments/{EnvironmentIdentifier}", path_shape: "DeleteEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the resource policy set for the environment.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::MigrationHubRefactorSpaces::DeleteResourcePolicyRequest, ::AWS::MigrationHubRefactorSpaces::DeleteResourcePolicyResponse, "DELETE", "/resourcepolicy/{Identifier}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Web Services Migration Hub Refactor Spaces route.
    rest_operation delete_route, "DeleteRoute", ::AWS::MigrationHubRefactorSpaces::DeleteRouteRequest, ::AWS::MigrationHubRefactorSpaces::DeleteRouteResponse, "DELETE", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/routes/{RouteIdentifier}", path_shape: "DeleteRouteRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Web Services Migration Hub Refactor Spaces service.
    rest_operation delete_service, "DeleteService", ::AWS::MigrationHubRefactorSpaces::DeleteServiceRequest, ::AWS::MigrationHubRefactorSpaces::DeleteServiceResponse, "DELETE", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/services/{ServiceIdentifier}", path_shape: "DeleteServiceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets an Amazon Web Services Migration Hub Refactor Spaces application.
    rest_operation get_application, "GetApplication", ::AWS::MigrationHubRefactorSpaces::GetApplicationRequest, ::AWS::MigrationHubRefactorSpaces::GetApplicationResponse, "GET", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets an Amazon Web Services Migration Hub Refactor Spaces environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::MigrationHubRefactorSpaces::GetEnvironmentRequest, ::AWS::MigrationHubRefactorSpaces::GetEnvironmentResponse, "GET", "/environments/{EnvironmentIdentifier}", path_shape: "GetEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the resource-based permission policy that is set for the given
    # environment.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::MigrationHubRefactorSpaces::GetResourcePolicyRequest, ::AWS::MigrationHubRefactorSpaces::GetResourcePolicyResponse, "GET", "/resourcepolicy/{Identifier}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets an Amazon Web Services Migration Hub Refactor Spaces route.
    rest_operation get_route, "GetRoute", ::AWS::MigrationHubRefactorSpaces::GetRouteRequest, ::AWS::MigrationHubRefactorSpaces::GetRouteResponse, "GET", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/routes/{RouteIdentifier}", path_shape: "GetRouteRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets an Amazon Web Services Migration Hub Refactor Spaces service.
    rest_operation get_service, "GetService", ::AWS::MigrationHubRefactorSpaces::GetServiceRequest, ::AWS::MigrationHubRefactorSpaces::GetServiceResponse, "GET", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/services/{ServiceIdentifier}", path_shape: "GetServiceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all the Amazon Web Services Migration Hub Refactor Spaces
    # applications within an environment.
    rest_operation list_applications, "ListApplications", ::AWS::MigrationHubRefactorSpaces::ListApplicationsRequest, ::AWS::MigrationHubRefactorSpaces::ListApplicationsResponse, "GET", "/environments/{EnvironmentIdentifier}/applications", path_shape: "ListApplicationsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists Amazon Web Services Migration Hub Refactor Spaces environments
    # owned by a caller account or shared with the caller account.
    rest_operation list_environments, "ListEnvironments", ::AWS::MigrationHubRefactorSpaces::ListEnvironmentsRequest, ::AWS::MigrationHubRefactorSpaces::ListEnvironmentsResponse, "GET", "/environments",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all Amazon Web Services Migration Hub Refactor Spaces service
    # virtual private clouds (VPCs) that are part of the environment.
    rest_operation list_environment_vpcs, "ListEnvironmentVpcs", ::AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsRequest, ::AWS::MigrationHubRefactorSpaces::ListEnvironmentVpcsResponse, "GET", "/environments/{EnvironmentIdentifier}/vpcs", path_shape: "ListEnvironmentVpcsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the Amazon Web Services Migration Hub Refactor Spaces routes
    # within an application.
    rest_operation list_routes, "ListRoutes", ::AWS::MigrationHubRefactorSpaces::ListRoutesRequest, ::AWS::MigrationHubRefactorSpaces::ListRoutesResponse, "GET", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/routes", path_shape: "ListRoutesRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all the Amazon Web Services Migration Hub Refactor Spaces
    # services within an application.
    rest_operation list_services, "ListServices", ::AWS::MigrationHubRefactorSpaces::ListServicesRequest, ::AWS::MigrationHubRefactorSpaces::ListServicesResponse, "GET", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/services", path_shape: "ListServicesRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the tags of a resource. The caller account must be the same as
    # the resource’s `OwnerAccountId`. Listing tags in other accounts is
    # not supported.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MigrationHubRefactorSpaces::ListTagsForResourceRequest, ::AWS::MigrationHubRefactorSpaces::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Attaches a resource-based permission policy to the Amazon Web Services
    # Migration Hub Refactor Spaces environment. The policy must contain the
    # same actions and condition statements as the
    # `arn:aws:ram::aws:permission/AWSRAMDefaultPermissionRefactorSpacesEnvironment`
    # permission in Resource Access Manager. The policy must not contain new
    # lines or blank lines.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::MigrationHubRefactorSpaces::PutResourcePolicyRequest, ::AWS::MigrationHubRefactorSpaces::PutResourcePolicyResponse, "PUT", "/resourcepolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidResourcePolicyException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the tags of a given resource. Tags are metadata which can be
    # used to manage a resource. To tag a resource, the caller account must
    # be the same as the resource’s `OwnerAccountId`. Tagging resources in
    # other accounts is not supported.
    #
    # **Note:**
    #
    # Amazon Web Services Migration Hub Refactor Spaces does not propagate
    # tags to orchestrated resources, such as an environment’s transit
    # gateway.
    rest_operation tag_resource, "TagResource", ::AWS::MigrationHubRefactorSpaces::TagResourceRequest, ::AWS::MigrationHubRefactorSpaces::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds to or modifies the tags of the given resource. Tags are metadata
    # which can be used to manage a resource. To untag a resource, the
    # caller account must be the same as the resource’s `OwnerAccountId`.
    # Untagging resources across accounts is not supported.
    rest_operation untag_resource, "UntagResource", ::AWS::MigrationHubRefactorSpaces::UntagResourceRequest, ::AWS::MigrationHubRefactorSpaces::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an Amazon Web Services Migration Hub Refactor Spaces route.
    rest_operation update_route, "UpdateRoute", ::AWS::MigrationHubRefactorSpaces::UpdateRouteRequest, ::AWS::MigrationHubRefactorSpaces::UpdateRouteResponse, "PATCH", "/environments/{EnvironmentIdentifier}/applications/{ApplicationIdentifier}/routes/{RouteIdentifier}", path_shape: "UpdateRouteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.application_summary_list || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environment_summary_list || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_environment_vpcs_pages(input : ListEnvironmentVpcsRequest) : ::Iterator(ListEnvironmentVpcsResponse)
      Paginators::ListEnvironmentVpcs.new(self, input)
    end

    define_kwargs_overload(:list_environment_vpcs_pages, ListEnvironmentVpcsRequest, ::Iterator(ListEnvironmentVpcsResponse))

    def list_environment_vpcs_each_item(input : ListEnvironmentVpcsRequest) : ::Iterator(EnvironmentVpc)
      list_environment_vpcs_pages(input).flat_map do |page|
        page.environment_vpc_list || ::Array(EnvironmentVpc?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_vpcs_each_item, ListEnvironmentVpcsRequest, ::Iterator(EnvironmentVpc))

    def list_routes_pages(input : ListRoutesRequest) : ::Iterator(ListRoutesResponse)
      Paginators::ListRoutes.new(self, input)
    end

    define_kwargs_overload(:list_routes_pages, ListRoutesRequest, ::Iterator(ListRoutesResponse))

    def list_routes_each_item(input : ListRoutesRequest) : ::Iterator(RouteSummary)
      list_routes_pages(input).flat_map do |page|
        page.route_summary_list || ::Array(RouteSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routes_each_item, ListRoutesRequest, ::Iterator(RouteSummary))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.service_summary_list || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))
    OPERATIONS = {
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :create_route, input: CreateRouteRequest, output: CreateRouteResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_route, input: DeleteRouteRequest, output: DeleteRouteResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_route, input: GetRouteRequest, output: GetRouteResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_environment_vpcs, input: ListEnvironmentVpcsRequest, output: ListEnvironmentVpcsResponse, kind: :request},
      {name: :list_routes, input: ListRoutesRequest, output: ListRoutesResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_route, input: UpdateRouteRequest, output: UpdateRouteResponse, kind: :request},
    }
  end
end
