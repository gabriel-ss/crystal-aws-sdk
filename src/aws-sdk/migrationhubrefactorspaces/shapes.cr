require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MigrationHubRefactorSpaces
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The user does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ApiGatewayEndpointType, ApiGatewayEndpointType,
    {Regional, "REGIONAL", ""},
    {Private, "PRIVATE", ""},
  )

  # A wrapper object holding the Amazon API Gateway proxy configuration.
  class ApiGatewayProxyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint URL of the API Gateway proxy.
    member proxy_url : ::String, "ProxyUrl"

    # The resource ID of the API Gateway for the proxy.
    member api_gateway_id : ::String, "ApiGatewayId"

    # The `VpcLink` ID of the API Gateway proxy.
    member vpc_link_id : ::String, "VpcLinkId"

    # The Amazon Resource Name (ARN) of the Network Load Balancer configured
    # by the API Gateway proxy.
    member nlb_arn : ::String, "NlbArn"

    # The name of the Network Load Balancer that is configured by the API
    # Gateway proxy.
    member nlb_name : ::String, "NlbName"

    # The type of API Gateway endpoint created.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ApiGatewayEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ApiGatewayEndpointType

    # The name of the API Gateway stage. The name defaults to `prod`.
    member stage_name : ::String, "StageName"

    define_shape_methods
  end

  # A wrapper object holding the Amazon API Gateway endpoint input.
  class ApiGatewayProxyInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of endpoint to use for the API Gateway proxy. If no value is
    # specified in the request, the value is set to `REGIONAL` by default.
    #
    # If the value is set to `PRIVATE` in the request, this creates a
    # private API endpoint that is isolated from the public internet. The
    # private endpoint can only be accessed by using Amazon Virtual Private
    # Cloud (Amazon VPC) interface endpoints for the Amazon API Gateway that
    # has been granted access. For more information about creating a private
    # connection with Refactor Spaces and interface endpoint (Amazon Web
    # Services PrivateLink) availability, see [Access Refactor Spaces using
    # an interface endpoint (Amazon Web Services
    # PrivateLink)](https://docs.aws.amazon.com/migrationhub-refactor-spaces/latest/userguide/vpc-interface-endpoints.html).
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ApiGatewayEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ApiGatewayEndpointType

    # The name of the API Gateway stage. The name defaults to `prod`.
    member stage_name : ::String, "StageName"

    define_shape_methods
  end

  # A wrapper object holding the Amazon API Gateway proxy summary.
  class ApiGatewayProxySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint URL of the API Gateway proxy.
    member proxy_url : ::String, "ProxyUrl"

    # The resource ID of the API Gateway for the proxy.
    member api_gateway_id : ::String, "ApiGatewayId"

    # The `VpcLink` ID of the API Gateway proxy.
    member vpc_link_id : ::String, "VpcLinkId"

    # The Amazon Resource Name (ARN) of the Network Load Balancer configured
    # by the API Gateway proxy.
    member nlb_arn : ::String, "NlbArn"

    # The name of the Network Load Balancer that is configured by the API
    # Gateway proxy.
    member nlb_name : ::String, "NlbName"

    # The type of API Gateway endpoint created.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ApiGatewayEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ApiGatewayEndpointType

    # The name of the API Gateway stage. The name defaults to `prod`.
    member stage_name : ::String, "StageName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ApplicationState, ApplicationState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
  )

  # The list of `ApplicationSummary` objects.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the application owner (which is
    # always the same as the environment owner account ID).
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the application creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The unique identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the virtual private cloud (VPC).
    member vpc_id : ::String, "VpcId"

    # The proxy type of the proxy created within the application.
    member proxy_type : (AWS::MigrationHubRefactorSpaces::ProxyType | ::String), "ProxyType", converter: AWS::MigrationHubRefactorSpaces::Converters::ProxyType

    # The endpoint URL of the Amazon API Gateway proxy.
    member api_gateway_proxy : AWS::MigrationHubRefactorSpaces::ApiGatewayProxySummary, "ApiGatewayProxy"

    # The current state of the application.
    member state : (AWS::MigrationHubRefactorSpaces::ApplicationState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ApplicationState

    # The tags assigned to the application.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the application resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the application was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the application is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", proxy_type="
      @proxy_type.inspect(io)
      io << ", api_gateway_proxy="
      @api_gateway_proxy.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to use for the application.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the virtual private cloud (VPC).
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The proxy type of the proxy created within the application.
    member proxy_type : (AWS::MigrationHubRefactorSpaces::ProxyType | ::String), "ProxyType", converter: AWS::MigrationHubRefactorSpaces::Converters::ProxyType, required: true

    # A wrapper object holding the API Gateway endpoint type and stage name
    # for the proxy.
    member api_gateway_proxy : AWS::MigrationHubRefactorSpaces::ApiGatewayProxyInput, "ApiGatewayProxy"

    # The tags to assign to the application. A tag is a label that you
    # assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", environment_identifier="
      @environment_identifier.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", proxy_type="
      @proxy_type.inspect(io)
      io << ", api_gateway_proxy="
      @api_gateway_proxy.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the application. The format for this
    # ARN is
    # `arn:aws:refactor-spaces:region:account-id:resource-type/resource-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the application owner (which is
    # always the same as the environment owner account ID).
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of application creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The unique identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the environment in which the application is created.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the Amazon VPC.
    member vpc_id : ::String, "VpcId"

    # The proxy type of the proxy created within the application.
    member proxy_type : (AWS::MigrationHubRefactorSpaces::ProxyType | ::String), "ProxyType", converter: AWS::MigrationHubRefactorSpaces::Converters::ProxyType

    # A wrapper object holding the API Gateway endpoint type and stage name
    # for the proxy.
    member api_gateway_proxy : AWS::MigrationHubRefactorSpaces::ApiGatewayProxyInput, "ApiGatewayProxy"

    # The current state of the application.
    member state : (AWS::MigrationHubRefactorSpaces::ApplicationState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ApplicationState

    # The tags assigned to the application. A tag is a label that you assign
    # to an Amazon Web Services resource. Each tag consists of a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # A timestamp that indicates when the application was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the application is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", proxy_type="
      @proxy_type.inspect(io)
      io << ", api_gateway_proxy="
      @api_gateway_proxy.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the environment.
    member name : ::String, "Name", required: true

    # **Required.**
    # The network fabric type of the environment.
    member network_fabric_type : (AWS::MigrationHubRefactorSpaces::NetworkFabricType | ::String), "NetworkFabricType", converter: AWS::MigrationHubRefactorSpaces::Converters::NetworkFabricType, required: true

    # The description of the environment.
    member description : ::String, "Description"

    # The tags to assign to the environment. A tag is a label that you
    # assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", network_fabric_type="
      @network_fabric_type.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the environment.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "Arn"

    # A description of the environment.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The network fabric type of the environment.
    member network_fabric_type : (AWS::MigrationHubRefactorSpaces::NetworkFabricType | ::String), "NetworkFabricType", converter: AWS::MigrationHubRefactorSpaces::Converters::NetworkFabricType

    # The Amazon Web Services account ID of environment owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The current state of the environment.
    member state : (AWS::MigrationHubRefactorSpaces::EnvironmentState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::EnvironmentState

    # The tags assigned to the created environment. A tag is a label that
    # you assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair..
    member tags : ::Hash(::String, ::String), "Tags"

    # A timestamp that indicates when the environment was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the environment is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", network_fabric_type="
      @network_fabric_type.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class CreateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment in which the route is created.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application within which the route is being created.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The ID of the service in which the route is created. Traffic that
    # matches this route is forwarded to this service.
    member service_identifier : ::String, "ServiceIdentifier", required: true

    # **Required.**
    # The route type of the route. `DEFAULT` indicates that all traffic that
    # does not match another route is forwarded to the default route.
    # Applications must have a default route before any other routes can be
    # created. `URI_PATH` indicates a route that is based on a URI path.
    member route_type : (AWS::MigrationHubRefactorSpaces::RouteType | ::String), "RouteType", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteType, required: true

    # Configuration for the default route type.
    member default_route : AWS::MigrationHubRefactorSpaces::DefaultRouteInput, "DefaultRoute"

    # The configuration for the URI path route type.
    member uri_path_route : AWS::MigrationHubRefactorSpaces::UriPathRouteInput, "UriPathRoute"

    # The tags to assign to the route. A tag is a label that you assign to
    # an Amazon Web Services resource. Each tag consists of a key-value
    # pair..
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_identifier="
      @environment_identifier.inspect(io)
      io << ", application_identifier="
      @application_identifier.inspect(io)
      io << ", service_identifier="
      @service_identifier.inspect(io)
      io << ", route_type="
      @route_type.inspect(io)
      io << ", default_route="
      @default_route.inspect(io)
      io << ", uri_path_route="
      @uri_path_route.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the route.
    member route_id : ::String, "RouteId"

    # The Amazon Resource Name (ARN) of the route. The format for this ARN
    # is
    # `arn:aws:refactor-spaces:region:account-id:resource-type/resource-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the route owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the route creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The route type of the route.
    member route_type : (AWS::MigrationHubRefactorSpaces::RouteType | ::String), "RouteType", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteType

    # The ID of service in which the route is created. Traffic that matches
    # this route is forwarded to this service.
    member service_id : ::String, "ServiceId"

    # The ID of the application in which the route is created.
    member application_id : ::String, "ApplicationId"

    # Configuration for the URI path route type.
    member uri_path_route : AWS::MigrationHubRefactorSpaces::UriPathRouteInput, "UriPathRoute"

    # The current state of the route. Activation state only allows `ACTIVE`
    # or `INACTIVE` as user inputs. `FAILED` is a route state that is system
    # generated.
    member state : (AWS::MigrationHubRefactorSpaces::RouteState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteState

    # The tags assigned to the created route. A tag is a label that you
    # assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # A timestamp that indicates when the route was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the route is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_id="
      @route_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", route_type="
      @route_type.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", uri_path_route="
      @uri_path_route.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ID of the environment in which the service is created.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application which the service is created.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The type of endpoint to use for the service. The type can be a URL in
    # a VPC or an Lambda function.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ServiceEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceEndpointType, required: true

    # The description of the service.
    member description : ::String, "Description"

    # The ID of the VPC.
    member vpc_id : ::String, "VpcId"

    # The configuration for the URL endpoint type. When creating a route to
    # a service, Refactor Spaces automatically resolves the address in the
    # `UrlEndpointInput` object URL when the Domain Name System (DNS)
    # time-to-live (TTL) expires, or every 60 seconds for TTLs less than 60
    # seconds.
    member url_endpoint : AWS::MigrationHubRefactorSpaces::UrlEndpointInput, "UrlEndpoint"

    # The configuration for the Lambda endpoint type.
    member lambda_endpoint : AWS::MigrationHubRefactorSpaces::LambdaEndpointInput, "LambdaEndpoint"

    # The tags to assign to the service. A tag is a label that you assign to
    # an Amazon Web Services resource. Each tag consists of a key-value
    # pair..
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", environment_identifier="
      @environment_identifier.inspect(io)
      io << ", application_identifier="
      @application_identifier.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", url_endpoint="
      @url_endpoint.inspect(io)
      io << ", lambda_endpoint="
      @lambda_endpoint.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The name of the service.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the service owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the service creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The description of the created service.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the application that the created service belongs to.
    member application_id : ::String, "ApplicationId"

    # The ID of the VPC.
    member vpc_id : ::String, "VpcId"

    # The endpoint type of the service.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ServiceEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceEndpointType

    # The configuration for the URL endpoint type.
    member url_endpoint : AWS::MigrationHubRefactorSpaces::UrlEndpointInput, "UrlEndpoint"

    # The configuration for the Lambda endpoint type.
    member lambda_endpoint : AWS::MigrationHubRefactorSpaces::LambdaEndpointInput, "LambdaEndpoint"

    # The current state of the service.
    member state : (AWS::MigrationHubRefactorSpaces::ServiceState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceState

    # The tags assigned to the created service. A tag is a label that you
    # assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair..
    member tags : ::Hash(::String, ::String), "Tags"

    # A timestamp that indicates when the service was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the service is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_id="
      @service_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", url_endpoint="
      @url_endpoint.inspect(io)
      io << ", lambda_endpoint="
      @lambda_endpoint.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  # The configuration for the default route type.
  class DefaultRouteInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If set to `ACTIVE`, traffic is forwarded to this route’s service
    # after the route is created.
    member activation_state : (AWS::MigrationHubRefactorSpaces::RouteActivationState | ::String), "ActivationState", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteActivationState

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn"

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The unique identifier of the application’s environment.
    member environment_id : ::String, "EnvironmentId"

    # The current state of the application.
    member state : (AWS::MigrationHubRefactorSpaces::ApplicationState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ApplicationState

    # A timestamp that indicates when the environment was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the environment.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "Arn"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The current state of the environment.
    member state : (AWS::MigrationHubRefactorSpaces::EnvironmentState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::EnvironmentState

    # A timestamp that indicates when the environment was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource associated with the policy.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment to delete the route from.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application to delete the route from.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The ID of the route to delete.
    member route_identifier : ::String, "RouteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteIdentifier"}

    define_shape_methods
  end

  class DeleteRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the route to delete.
    member route_id : ::String, "RouteId"

    # The Amazon Resource Name (ARN) of the route.
    member arn : ::String, "Arn"

    # The ID of the service that the route belongs to.
    member service_id : ::String, "ServiceId"

    # The ID of the application that the route belongs to.
    member application_id : ::String, "ApplicationId"

    # The current state of the route.
    member state : (AWS::MigrationHubRefactorSpaces::RouteState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteState

    # A timestamp that indicates when the route was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment that the service is in.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # Deletes a Refactor Spaces service.
    #
    # **Note:**
    #
    # The `RefactorSpacesSecurityGroup` security group must be removed from
    # all Amazon Web Services resources in the virtual private cloud (VPC)
    # prior to deleting a service with a URL endpoint in a VPC.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The ID of the service to delete.
    member service_identifier : ::String, "ServiceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ServiceIdentifier"}

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The name of the service.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "Arn"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the application that the service is in.
    member application_id : ::String, "ApplicationId"

    # The current state of the service.
    member state : (AWS::MigrationHubRefactorSpaces::ServiceState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceState

    # A timestamp that indicates when the service was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::EnvironmentState, EnvironmentState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # The summary information for environments as a response to
  # `ListEnvironments`.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the environment.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "Arn"

    # A description of the environment.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The network fabric type of the environment.
    member network_fabric_type : (AWS::MigrationHubRefactorSpaces::NetworkFabricType | ::String), "NetworkFabricType", converter: AWS::MigrationHubRefactorSpaces::Converters::NetworkFabricType

    # The Amazon Web Services account ID of the environment owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The ID of the Transit Gateway set up by the environment.
    member transit_gateway_id : ::String, "TransitGatewayId"

    # The current state of the environment.
    member state : (AWS::MigrationHubRefactorSpaces::EnvironmentState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::EnvironmentState

    # The tags assigned to the environment.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the environment resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the environment was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the environment is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", network_fabric_type="
      @network_fabric_type.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", transit_gateway_id="
      @transit_gateway_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  # Provides summary information for the `EnvironmentVpc` resource as a
  # response to `ListEnvironmentVpc`.
  class EnvironmentVpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the VPC.
    member vpc_id : ::String, "VpcId"

    # The Amazon Web Services account ID of the virtual private cloud (VPC)
    # owner.
    member account_id : ::String, "AccountId"

    # The list of Amazon Virtual Private Cloud (Amazon VPC) CIDR blocks.
    member cidr_blocks : ::Array(::String), "CidrBlocks"

    # The name of the VPC at the time it is added to the environment.
    member vpc_name : ::String, "VpcName"

    # A timestamp that indicates when the VPC was last updated by the
    # environment.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the VPC is first added to the
    # environment.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ErrorCode, ErrorCode,
    {InvalidResourceState, "INVALID_RESOURCE_STATE", ""},
    {ResourceLimitExceeded, "RESOURCE_LIMIT_EXCEEDED", ""},
    {ResourceCreationFailure, "RESOURCE_CREATION_FAILURE", ""},
    {ResourceUpdateFailure, "RESOURCE_UPDATE_FAILURE", ""},
    {ServiceEndpointHealthCheckFailure, "SERVICE_ENDPOINT_HEALTH_CHECK_FAILURE", ""},
    {ResourceDeletionFailure, "RESOURCE_DELETION_FAILURE", ""},
    {ResourceRetrievalFailure, "RESOURCE_RETRIEVAL_FAILURE", ""},
    {ResourceInUse, "RESOURCE_IN_USE", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {StateTransitionFailure, "STATE_TRANSITION_FAILURE", ""},
    {RequestLimitExceeded, "REQUEST_LIMIT_EXCEEDED", ""},
    {NotAuthorized, "NOT_AUTHORIZED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ErrorResourceType, ErrorResourceType,
    {Environment, "ENVIRONMENT", ""},
    {Application, "APPLICATION", ""},
    {Route, "ROUTE", ""},
    {Service, "SERVICE", ""},
    {TransitGateway, "TRANSIT_GATEWAY", ""},
    {TransitGatewayAttachment, "TRANSIT_GATEWAY_ATTACHMENT", ""},
    {ApiGateway, "API_GATEWAY", ""},
    {Nlb, "NLB", ""},
    {TargetGroup, "TARGET_GROUP", ""},
    {LoadBalancerListener, "LOAD_BALANCER_LISTENER", ""},
    {VpcLink, "VPC_LINK", ""},
    {Lambda, "LAMBDA", ""},
    {Vpc, "VPC", ""},
    {Subnet, "SUBNET", ""},
    {RouteTable, "ROUTE_TABLE", ""},
    {SecurityGroup, "SECURITY_GROUP", ""},
    {VpcEndpointServiceConfiguration, "VPC_ENDPOINT_SERVICE_CONFIGURATION", ""},
    {ResourceShare, "RESOURCE_SHARE", ""},
    {IamRole, "IAM_ROLE", ""},
  )

  # Error associated with a resource returned for a Get or List resource
  # response.
  class ErrorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code associated with the error.
    member code : (AWS::MigrationHubRefactorSpaces::ErrorCode | ::String), "Code", converter: AWS::MigrationHubRefactorSpaces::Converters::ErrorCode

    # The message associated with the error.
    member message : ::String, "Message"

    # The Amazon Web Services account ID of the resource owner.
    member account_id : ::String, "AccountId"

    # The ID of the resource.
    member resource_identifier : ::String, "ResourceIdentifier"

    # The type of resource.
    member resource_type : (AWS::MigrationHubRefactorSpaces::ErrorResourceType | ::String), "ResourceType", converter: AWS::MigrationHubRefactorSpaces::Converters::ErrorResourceType

    # Additional details about the error.
    member additional_details : ::Hash(::String, ::String), "AdditionalDetails"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the application owner (which is
    # always the same as the environment owner account ID).
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the application creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The unique identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the virtual private cloud (VPC).
    member vpc_id : ::String, "VpcId"

    # The proxy type of the proxy created within the application.
    member proxy_type : (AWS::MigrationHubRefactorSpaces::ProxyType | ::String), "ProxyType", converter: AWS::MigrationHubRefactorSpaces::Converters::ProxyType

    # The endpoint URL of the API Gateway proxy.
    member api_gateway_proxy : AWS::MigrationHubRefactorSpaces::ApiGatewayProxyConfig, "ApiGatewayProxy"

    # The current state of the application.
    member state : (AWS::MigrationHubRefactorSpaces::ApplicationState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ApplicationState

    # The tags assigned to the application. A tag is a label that you assign
    # to an Amazon Web Services resource. Each tag consists of a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the application resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the application was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the application is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", proxy_type="
      @proxy_type.inspect(io)
      io << ", api_gateway_proxy="
      @api_gateway_proxy.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the environment.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "Arn"

    # The description of the environment.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The network fabric type of the environment.
    member network_fabric_type : (AWS::MigrationHubRefactorSpaces::NetworkFabricType | ::String), "NetworkFabricType", converter: AWS::MigrationHubRefactorSpaces::Converters::NetworkFabricType

    # The Amazon Web Services account ID of the environment owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The ID of the Transit Gateway set up by the environment, if
    # applicable.
    member transit_gateway_id : ::String, "TransitGatewayId"

    # The current state of the environment.
    member state : (AWS::MigrationHubRefactorSpaces::EnvironmentState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::EnvironmentState

    # The tags to assign to the environment. A tag is a label that you
    # assign to an Amazon Web Services resource. Each tag consists of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the environment resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the environment was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the environment is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", network_fabric_type="
      @network_fabric_type.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", transit_gateway_id="
      @transit_gateway_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource associated with the
    # policy.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON-formatted string for an Amazon Web Services resource-based
    # policy.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The ID of the route.
    member route_identifier : ::String, "RouteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteIdentifier"}

    define_shape_methods
  end

  class GetRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the route.
    #
    # **DEFAULT**: All traffic that does not match another route is
    # forwarded to the default route. Applications must have a default route
    # before any other routes can be created.
    #
    # **URI_PATH**: A route that is based on a URI path.
    member route_id : ::String, "RouteId"

    # The Amazon Resource Name (ARN) of the route.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the route owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the route creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The type of route.
    member route_type : (AWS::MigrationHubRefactorSpaces::RouteType | ::String), "RouteType", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteType

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The ID of the application that the route belongs to.
    member application_id : ::String, "ApplicationId"

    # Unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # This is the path that Refactor Spaces uses to match traffic. Paths
    # must start with `/` and are relative to the base of the application.
    # To use path parameters in the source path, add a variable in curly
    # braces. For example, the resource path {user} represents a path
    # parameter called 'user'.
    member source_path : ::String, "SourcePath"

    # A list of HTTP methods to match. An empty list matches all values. If
    # a method is present, only HTTP requests using that method are
    # forwarded to this route’s service.
    member methods : ::Array((AWS::MigrationHubRefactorSpaces::HttpMethod | ::String)), "Methods", converter: ::JSON::ArrayConverter(AWS::MigrationHubRefactorSpaces::Converters::HttpMethod)

    # Indicates whether to match all subpaths of the given source path. If
    # this value is `false`, requests must match the source path exactly
    # before they are forwarded to this route's service.
    member include_child_paths : ::Bool, "IncludeChildPaths"

    # A mapping of Amazon API Gateway path resources to resource IDs.
    member path_resource_to_id : ::Hash(::String, ::String), "PathResourceToId"

    # The current state of the route.
    member state : (AWS::MigrationHubRefactorSpaces::RouteState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteState

    # The tags assigned to the route. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the route resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the route was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the route is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # If set to `true`, this option appends the source path to the service
    # URL endpoint.
    member append_source_path : ::Bool, "AppendSourcePath"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_id="
      @route_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", route_type="
      @route_type.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", source_path="
      @source_path.inspect(io)
      io << ", methods="
      @methods.inspect(io)
      io << ", include_child_paths="
      @include_child_paths.inspect(io)
      io << ", path_resource_to_id="
      @path_resource_to_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", append_source_path="
      @append_source_path.inspect(io)
      io << ">"
    end
  end

  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The ID of the service.
    member service_identifier : ::String, "ServiceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ServiceIdentifier"}

    define_shape_methods
  end

  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The name of the service.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the service owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the service creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The description of the service.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the virtual private cloud (VPC).
    member vpc_id : ::String, "VpcId"

    # The endpoint type of the service.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ServiceEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceEndpointType

    # The configuration for the URL endpoint type.
    #
    # The **Url** isthe URL of the endpoint type.
    #
    # The **HealthUrl** is the health check URL of the endpoint type.
    member url_endpoint : AWS::MigrationHubRefactorSpaces::UrlEndpointConfig, "UrlEndpoint"

    # The configuration for the Lambda endpoint type.
    #
    # The **Arn** is the Amazon Resource Name (ARN) of the Lambda function
    # associated with this service.
    member lambda_endpoint : AWS::MigrationHubRefactorSpaces::LambdaEndpointConfig, "LambdaEndpoint"

    # The current state of the service.
    member state : (AWS::MigrationHubRefactorSpaces::ServiceState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceState

    # The tags assigned to the service. A tag is a label that you assign to
    # an Amazon Web Services resource. Each tag consists of a key-value
    # pair.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the service resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the service was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the service is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_id="
      @service_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", url_endpoint="
      @url_endpoint.inspect(io)
      io << ", lambda_endpoint="
      @lambda_endpoint.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::HttpMethod, HttpMethod,
    {Delete, "DELETE", ""},
    {Get, "GET", ""},
    {Head, "HEAD", ""},
    {Options, "OPTIONS", ""},
    {Patch, "PATCH", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidResourcePolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource policy is not valid.
  class InvalidResourcePolicyException < ServiceError
    json_error InvalidResourcePolicyExceptionPayload, message: message, message_key: "Message"
  end

  # The configuration for the Lambda endpoint type.
  class LambdaEndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Lambda endpoint.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The input for the Lambda endpoint type.
  class LambdaEndpointInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function or alias.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # The summary for the Lambda endpoint type.
  class LambdaEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Lambda endpoint.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `ApplicationSummary` objects.
    member application_summary_list : ::Array(AWS::MigrationHubRefactorSpaces::ApplicationSummary), "ApplicationSummaryList"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentVpcsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEnvironmentVpcsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `EnvironmentVpc` objects.
    member environment_vpc_list : ::Array(AWS::MigrationHubRefactorSpaces::EnvironmentVpc), "EnvironmentVpcList"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `EnvironmentSummary` objects.
    member environment_summary_list : ::Array(AWS::MigrationHubRefactorSpaces::EnvironmentSummary), "EnvironmentSummaryList"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `RouteSummary` objects.
    member route_summary_list : ::Array(AWS::MigrationHubRefactorSpaces::RouteSummary), "RouteSummaryList"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # The token for the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `ServiceSummary` objects.
    member service_summary_list : ::Array(AWS::MigrationHubRefactorSpaces::ServiceSummary), "ServiceSummaryList"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags assigned to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::NetworkFabricType, NetworkFabricType,
    {TransitGateway, "TRANSIT_GATEWAY", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ProxyType, ProxyType,
    {ApiGateway, "API_GATEWAY", ""},
  )

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which the policy is
    # being attached.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A JSON-formatted string for an Amazon Web Services resource-based
    # policy.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::RouteActivationState, RouteActivationState,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::RouteState, RouteState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The summary information for the routes as a response to `ListRoutes`.
  class RouteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the route.
    member route_id : ::String, "RouteId"

    # The Amazon Resource Name (ARN) of the route.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the route owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the route creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # The route type of the route.
    member route_type : (AWS::MigrationHubRefactorSpaces::RouteType | ::String), "RouteType", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteType

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The unique identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # This is the path that Refactor Spaces uses to match traffic. Paths
    # must start with `/` and are relative to the base of the application.
    # To use path parameters in the source path, add a variable in curly
    # braces. For example, the resource path {user} represents a path
    # parameter called 'user'.
    member source_path : ::String, "SourcePath"

    # A list of HTTP methods to match. An empty list matches all values. If
    # a method is present, only HTTP requests using that method are
    # forwarded to this route’s service.
    member methods : ::Array((AWS::MigrationHubRefactorSpaces::HttpMethod | ::String)), "Methods", converter: ::JSON::ArrayConverter(AWS::MigrationHubRefactorSpaces::Converters::HttpMethod)

    # Indicates whether to match all subpaths of the given source path. If
    # this value is `false`, requests must match the source path exactly
    # before they are forwarded to this route's service.
    member include_child_paths : ::Bool, "IncludeChildPaths"

    # A mapping of Amazon API Gateway path resources to resource IDs.
    member path_resource_to_id : ::Hash(::String, ::String), "PathResourceToId"

    # The current state of the route.
    member state : (AWS::MigrationHubRefactorSpaces::RouteState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteState

    # The tags assigned to the route.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the route resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the route was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the route is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # If set to `true`, this option appends the source path to the service
    # URL endpoint.
    member append_source_path : ::Bool, "AppendSourcePath"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_id="
      @route_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", route_type="
      @route_type.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", source_path="
      @source_path.inspect(io)
      io << ", methods="
      @methods.inspect(io)
      io << ", include_child_paths="
      @include_child_paths.inspect(io)
      io << ", path_resource_to_id="
      @path_resource_to_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", append_source_path="
      @append_source_path.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::RouteType, RouteType,
    {Default, "DEFAULT", ""},
    {UriPath, "URI_PATH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ServiceEndpointType, ServiceEndpointType,
    {Lambda, "LAMBDA", ""},
    {Url, "URL", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of resource.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # Service quota requirement to identify originating service. Reached
    # throttling quota exception service code.
    member service_code : ::String, "ServiceCode"

    # Service quota requirement to identify originating quota. Reached
    # throttling quota exception.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubRefactorSpaces::ServiceState, ServiceState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # A summary for the service as a response to `ListServices`.
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the service.
    member service_id : ::String, "ServiceId"

    # The name of the service.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID of the service owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # The Amazon Web Services account ID of the service creator.
    member created_by_account_id : ::String, "CreatedByAccountId"

    # A description of the service.
    member description : ::String, "Description"

    # The unique identifier of the environment.
    member environment_id : ::String, "EnvironmentId"

    # The unique identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the virtual private cloud (VPC).
    member vpc_id : ::String, "VpcId"

    # The endpoint type of the service.
    member endpoint_type : (AWS::MigrationHubRefactorSpaces::ServiceEndpointType | ::String), "EndpointType", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceEndpointType

    # The summary of the configuration for the URL endpoint type.
    member url_endpoint : AWS::MigrationHubRefactorSpaces::UrlEndpointSummary, "UrlEndpoint"

    # A summary of the configuration for the Lambda endpoint type.
    member lambda_endpoint : AWS::MigrationHubRefactorSpaces::LambdaEndpointSummary, "LambdaEndpoint"

    # The current state of the service.
    member state : (AWS::MigrationHubRefactorSpaces::ServiceState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::ServiceState

    # The tags assigned to the service.
    member tags : ::Hash(::String, ::String), "Tags"

    # Any error associated with the service resource.
    member error : AWS::MigrationHubRefactorSpaces::ErrorResponse, "Error"

    # A timestamp that indicates when the service was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the service is created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_id="
      @service_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", created_by_account_id="
      @created_by_account_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", url_endpoint="
      @url_endpoint.inspect(io)
      io << ", lambda_endpoint="
      @lambda_endpoint.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The new or modified tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # Service quota requirement to identify originating quota. Reached
    # throttling quota exception.
    member quota_code : ::String, "QuotaCode"

    # Service quota requirement to identify originating service. Reached
    # throttling quota exception service code.
    member service_code : ::String, "ServiceCode"

    # The number of seconds to wait before retrying.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Request was denied because the request was throttled.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of keys of the tags to be removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment in which the route is being updated.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentIdentifier"}

    # **Required.**
    # The ID of the application within which the route is being updated.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The unique identifier of the route to update.
    member route_identifier : ::String, "RouteIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteIdentifier"}

    # **Required.**
    # If set to `ACTIVE`, traffic is forwarded to this route’s service
    # after the route is updated.
    member activation_state : (AWS::MigrationHubRefactorSpaces::RouteActivationState | ::String), "ActivationState", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteActivationState, required: true

    define_shape_methods
  end

  class UpdateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the route.
    member route_id : ::String, "RouteId"

    # The Amazon Resource Name (ARN) of the route. The format for this ARN
    # is
    # `arn:aws:refactor-spaces:region:account-id:resource-type/resource-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The ID of service in which the route was created. Traffic that matches
    # this route is forwarded to this service.
    member service_id : ::String, "ServiceId"

    # The ID of the application in which the route is being updated.
    member application_id : ::String, "ApplicationId"

    # The current state of the route.
    member state : (AWS::MigrationHubRefactorSpaces::RouteState | ::String), "State", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteState

    # A timestamp that indicates when the route was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The configuration for the URI path route type.
  class UriPathRouteInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is the path that Refactor Spaces uses to match traffic. Paths
    # must start with `/` and are relative to the base of the application.
    # To use path parameters in the source path, add a variable in curly
    # braces. For example, the resource path {user} represents a path
    # parameter called 'user'.
    member source_path : ::String, "SourcePath", required: true

    # **Required.**
    # If set to `ACTIVE`, traffic is forwarded to this route’s service
    # after the route is created.
    member activation_state : (AWS::MigrationHubRefactorSpaces::RouteActivationState | ::String), "ActivationState", converter: AWS::MigrationHubRefactorSpaces::Converters::RouteActivationState, required: true

    # A list of HTTP methods to match. An empty list matches all values. If
    # a method is present, only HTTP requests using that method are
    # forwarded to this route’s service.
    member methods : ::Array((AWS::MigrationHubRefactorSpaces::HttpMethod | ::String)), "Methods", converter: ::JSON::ArrayConverter(AWS::MigrationHubRefactorSpaces::Converters::HttpMethod)

    # Indicates whether to match all subpaths of the given source path. If
    # this value is `false`, requests must match the source path exactly
    # before they are forwarded to this route's service.
    member include_child_paths : ::Bool, "IncludeChildPaths"

    # If set to `true`, this option appends the source path to the service
    # URL endpoint.
    member append_source_path : ::Bool, "AppendSourcePath"

    define_shape_methods
  end

  # The configuration for the URL endpoint type.
  class UrlEndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP URL endpoint.
    member url : ::String, "Url"

    # The health check URL of the URL endpoint type.
    member health_url : ::String, "HealthUrl"

    define_shape_methods
  end

  # The configuration for the URL endpoint type.
  class UrlEndpointInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL to route traffic to. The URL must be an [rfc3986-formatted
    # URL](https://datatracker.ietf.org/doc/html/rfc3986). If the host is a
    # domain name, the name must be resolvable over the public internet. If
    # the scheme is `https`, the top level domain of the host must be listed
    # in the [IANA root zone
    # database](https://www.iana.org/domains/root/db).
    member url : ::String, "Url", required: true

    # The health check URL of the URL endpoint type. If the URL is a public
    # endpoint, the `HealthUrl` must also be a public endpoint. If the URL
    # is a private endpoint inside a virtual private cloud (VPC), the health
    # URL must also be a private endpoint, and the host must be the same as
    # the URL.
    member health_url : ::String, "HealthUrl"

    define_shape_methods
  end

  # The summary of the configuration for the URL endpoint type.
  class UrlEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to route traffic to. The URL must be an [rfc3986-formatted
    # URL](https://datatracker.ietf.org/doc/html/rfc3986). If the host is a
    # domain name, the name must be resolvable over the public internet. If
    # the scheme is `https`, the top level domain of the host must be listed
    # in the [IANA root zone
    # database](https://www.iana.org/domains/root/db).
    member url : ::String, "Url"

    # The health check URL of the URL endpoint type. If the URL is a public
    # endpoint, the `HealthUrl` must also be a public endpoint. If the URL
    # is a private endpoint inside a virtual private cloud (VPC), the health
    # URL must also be a private endpoint, and the host must be the same as
    # the URL.
    member health_url : ::String, "HealthUrl"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an Amazon Web
  # Service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
