require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppRunner
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AppRunner", "apprunner", "1.0", config, sdk_id: "AppRunner")
    end

    # Associate your own domain name with the App Runner subdomain URL of
    # your App Runner service.
    #
    # After you call `AssociateCustomDomain` and receive a successful
    # response, use the information in the CustomDomain record that's
    # returned to add CNAME records to your Domain Name System (DNS). For
    # each mapped domain name, add a mapping to the target App Runner
    # subdomain and one or more certificate validation records. App Runner
    # then performs DNS validation to verify that you own or control the
    # domain name that you associated. App Runner tracks domain validity in
    # a certificate stored in [AWS Certificate Manager
    # (ACM)](https://docs.aws.amazon.com/acm/latest/userguide).
    json_operation associate_custom_domain, "AssociateCustomDomain", ::AWS::AppRunner::AssociateCustomDomainRequest, ::AWS::AppRunner::AssociateCustomDomainResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException]

    # Create an App Runner automatic scaling configuration resource. App
    # Runner requires this resource when you create or update App Runner
    # services and you require non-default auto scaling settings. You can
    # share an auto scaling configuration across multiple services.
    #
    # Create multiple revisions of a configuration by calling this action
    # multiple times using the same `AutoScalingConfigurationName`. The call
    # returns incremental `AutoScalingConfigurationRevision` values. When
    # you create a service and configure an auto scaling configuration
    # resource, the service uses the latest active revision of the auto
    # scaling configuration by default. You can optionally configure the
    # service to use a specific revision.
    #
    # Configure a higher `MinSize` to increase the spread of your App Runner
    # service over more Availability Zones in the Amazon Web Services
    # Region. The tradeoff is a higher minimal cost.
    #
    # Configure a lower `MaxSize` to control your cost. The tradeoff is
    # lower responsiveness during peak demand.
    json_operation create_auto_scaling_configuration, "CreateAutoScalingConfiguration", ::AWS::AppRunner::CreateAutoScalingConfigurationRequest, ::AWS::AppRunner::CreateAutoScalingConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ServiceQuotaExceededException]

    # Create an App Runner connection resource. App Runner requires a
    # connection resource when you create App Runner services that access
    # private repositories from certain third-party providers. You can share
    # a connection across multiple services.
    #
    # A connection resource is needed to access GitHub and Bitbucket
    # repositories. Both require a user interface approval process through
    # the App Runner console before you can use the connection.
    json_operation create_connection, "CreateConnection", ::AWS::AppRunner::CreateConnectionRequest, ::AWS::AppRunner::CreateConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ServiceQuotaExceededException]

    # Create an App Runner observability configuration resource. App Runner
    # requires this resource when you create or update App Runner services
    # and you want to enable non-default observability features. You can
    # share an observability configuration across multiple services.
    #
    # Create multiple revisions of a configuration by calling this action
    # multiple times using the same `ObservabilityConfigurationName`. The
    # call returns incremental `ObservabilityConfigurationRevision` values.
    # When you create a service and configure an observability configuration
    # resource, the service uses the latest active revision of the
    # observability configuration by default. You can optionally configure
    # the service to use a specific revision.
    #
    # The observability configuration resource is designed to configure
    # multiple features (currently one feature, tracing). This action takes
    # optional parameters that describe the configuration of these features
    # (currently one parameter, `TraceConfiguration`). If you don't specify
    # a feature parameter, App Runner doesn't enable the feature.
    json_operation create_observability_configuration, "CreateObservabilityConfiguration", ::AWS::AppRunner::CreateObservabilityConfigurationRequest, ::AWS::AppRunner::CreateObservabilityConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ServiceQuotaExceededException]

    # Create an App Runner service. After the service is created, the action
    # also automatically starts a deployment.
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the
    # [ListOperations](https://docs.aws.amazon.com/apprunner/latest/api/API_ListOperations.html)
    # call to track the operation's progress.
    json_operation create_service, "CreateService", ::AWS::AppRunner::CreateServiceRequest, ::AWS::AppRunner::CreateServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true}

    # Create an App Runner VPC connector resource. App Runner requires this
    # resource when you want to associate your App Runner service to a
    # custom Amazon Virtual Private Cloud (Amazon VPC).
    json_operation create_vpc_connector, "CreateVpcConnector", ::AWS::AppRunner::CreateVpcConnectorRequest, ::AWS::AppRunner::CreateVpcConnectorResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ServiceQuotaExceededException]

    # Create an App Runner VPC Ingress Connection resource. App Runner
    # requires this resource when you want to associate your App Runner
    # service with an Amazon VPC endpoint.
    json_operation create_vpc_ingress_connection, "CreateVpcIngressConnection", ::AWS::AppRunner::CreateVpcIngressConnectionRequest, ::AWS::AppRunner::CreateVpcIngressConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ServiceQuotaExceededException]

    # Delete an App Runner automatic scaling configuration resource. You can
    # delete a top level auto scaling configuration, a specific revision of
    # one, or all revisions associated with the top level configuration. You
    # can't delete the default auto scaling configuration or a configuration
    # that's used by one or more App Runner services.
    json_operation delete_auto_scaling_configuration, "DeleteAutoScalingConfiguration", ::AWS::AppRunner::DeleteAutoScalingConfigurationRequest, ::AWS::AppRunner::DeleteAutoScalingConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Delete an App Runner connection. You must first ensure that there are
    # no running App Runner services that use this connection. If there are
    # any, the `DeleteConnection` action fails.
    json_operation delete_connection, "DeleteConnection", ::AWS::AppRunner::DeleteConnectionRequest, ::AWS::AppRunner::DeleteConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Delete an App Runner observability configuration resource. You can
    # delete a specific revision or the latest active revision. You can't
    # delete a configuration that's used by one or more App Runner services.
    json_operation delete_observability_configuration, "DeleteObservabilityConfiguration", ::AWS::AppRunner::DeleteObservabilityConfigurationRequest, ::AWS::AppRunner::DeleteObservabilityConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Delete an App Runner service.
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the ListOperations call to track the
    # operation's progress.
    #
    # **Note:**
    #
    # Make sure that you don't have any active VPCIngressConnections
    # associated with the service you want to delete.
    json_operation delete_service, "DeleteService", ::AWS::AppRunner::DeleteServiceRequest, ::AWS::AppRunner::DeleteServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Delete an App Runner VPC connector resource. You can't delete a
    # connector that's used by one or more App Runner services.
    json_operation delete_vpc_connector, "DeleteVpcConnector", ::AWS::AppRunner::DeleteVpcConnectorRequest, ::AWS::AppRunner::DeleteVpcConnectorResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Delete an App Runner VPC Ingress Connection resource that's associated
    # with an App Runner service. The VPC Ingress Connection must be in one
    # of the following states to be deleted:
    #
    # - `AVAILABLE`
    # - `FAILED_CREATION`
    # - `FAILED_UPDATE`
    # - `FAILED_DELETION`
    json_operation delete_vpc_ingress_connection, "DeleteVpcIngressConnection", ::AWS::AppRunner::DeleteVpcIngressConnectionRequest, ::AWS::AppRunner::DeleteVpcIngressConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    # Return a full description of an App Runner automatic scaling
    # configuration resource.
    json_operation describe_auto_scaling_configuration, "DescribeAutoScalingConfiguration", ::AWS::AppRunner::DescribeAutoScalingConfigurationRequest, ::AWS::AppRunner::DescribeAutoScalingConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Return a description of custom domain names that are associated with
    # an App Runner service.
    json_operation describe_custom_domains, "DescribeCustomDomains", ::AWS::AppRunner::DescribeCustomDomainsRequest, ::AWS::AppRunner::DescribeCustomDomainsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Return a full description of an App Runner observability configuration
    # resource.
    json_operation describe_observability_configuration, "DescribeObservabilityConfiguration", ::AWS::AppRunner::DescribeObservabilityConfigurationRequest, ::AWS::AppRunner::DescribeObservabilityConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Return a full description of an App Runner service.
    json_operation describe_service, "DescribeService", ::AWS::AppRunner::DescribeServiceRequest, ::AWS::AppRunner::DescribeServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Return a description of an App Runner VPC connector resource.
    json_operation describe_vpc_connector, "DescribeVpcConnector", ::AWS::AppRunner::DescribeVpcConnectorRequest, ::AWS::AppRunner::DescribeVpcConnectorResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Return a full description of an App Runner VPC Ingress Connection
    # resource.
    json_operation describe_vpc_ingress_connection, "DescribeVpcIngressConnection", ::AWS::AppRunner::DescribeVpcIngressConnectionRequest, ::AWS::AppRunner::DescribeVpcIngressConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Disassociate a custom domain name from an App Runner service.
    #
    # Certificates tracking domain validity are associated with a custom
    # domain and are stored in [AWS Certificate Manager
    # (ACM)](https://docs.aws.amazon.com/acm/latest/userguide). These
    # certificates aren't deleted as part of this action. App Runner delays
    # certificate deletion for 30 days after a domain is disassociated from
    # your service.
    json_operation disassociate_custom_domain, "DisassociateCustomDomain", ::AWS::AppRunner::DisassociateCustomDomainRequest, ::AWS::AppRunner::DisassociateCustomDomainResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    # Returns a list of active App Runner automatic scaling configurations
    # in your Amazon Web Services account. You can query the revisions for a
    # specific configuration name or the revisions for all active
    # configurations in your account. You can optionally query only the
    # latest revision of each requested name.
    #
    # To retrieve a full description of a particular configuration revision,
    # call and provide one of the ARNs returned by
    # `ListAutoScalingConfigurations`.
    json_operation list_auto_scaling_configurations, "ListAutoScalingConfigurations", ::AWS::AppRunner::ListAutoScalingConfigurationsRequest, ::AWS::AppRunner::ListAutoScalingConfigurationsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Returns a list of App Runner connections that are associated with your
    # Amazon Web Services account.
    json_operation list_connections, "ListConnections", ::AWS::AppRunner::ListConnectionsRequest, ::AWS::AppRunner::ListConnectionsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Returns a list of active App Runner observability configurations in
    # your Amazon Web Services account. You can query the revisions for a
    # specific configuration name or the revisions for all active
    # configurations in your account. You can optionally query only the
    # latest revision of each requested name.
    #
    # To retrieve a full description of a particular configuration revision,
    # call and provide one of the ARNs returned by
    # `ListObservabilityConfigurations`.
    json_operation list_observability_configurations, "ListObservabilityConfigurations", ::AWS::AppRunner::ListObservabilityConfigurationsRequest, ::AWS::AppRunner::ListObservabilityConfigurationsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Return a list of operations that occurred on an App Runner service.
    #
    # The resulting list of OperationSummary objects is sorted in reverse
    # chronological order. The first object on the list represents the last
    # started operation.
    json_operation list_operations, "ListOperations", ::AWS::AppRunner::ListOperationsRequest, ::AWS::AppRunner::ListOperationsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Returns a list of running App Runner services in your Amazon Web
    # Services account.
    json_operation list_services, "ListServices", ::AWS::AppRunner::ListServicesRequest, ::AWS::AppRunner::ListServicesResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Returns a list of the associated App Runner services using an auto
    # scaling configuration.
    json_operation list_services_for_auto_scaling_configuration, "ListServicesForAutoScalingConfiguration", ::AWS::AppRunner::ListServicesForAutoScalingConfigurationRequest, ::AWS::AppRunner::ListServicesForAutoScalingConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # List tags that are associated with for an App Runner resource. The
    # response contains a list of tag key-value pairs.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppRunner::ListTagsForResourceRequest, ::AWS::AppRunner::ListTagsForResourceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    # Returns a list of App Runner VPC connectors in your Amazon Web
    # Services account.
    json_operation list_vpc_connectors, "ListVpcConnectors", ::AWS::AppRunner::ListVpcConnectorsRequest, ::AWS::AppRunner::ListVpcConnectorsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Return a list of App Runner VPC Ingress Connections in your Amazon Web
    # Services account.
    json_operation list_vpc_ingress_connections, "ListVpcIngressConnections", ::AWS::AppRunner::ListVpcIngressConnectionsRequest, ::AWS::AppRunner::ListVpcIngressConnectionsResponse,
      errors: [InternalServiceErrorException, InvalidRequestException]

    # Pause an active App Runner service. App Runner reduces compute
    # capacity for the service to zero and loses state (for example,
    # ephemeral storage is removed).
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the ListOperations call to track the
    # operation's progress.
    json_operation pause_service, "PauseService", ::AWS::AppRunner::PauseServiceRequest, ::AWS::AppRunner::PauseServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Resume an active App Runner service. App Runner provisions compute
    # capacity for the service.
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the ListOperations call to track the
    # operation's progress.
    json_operation resume_service, "ResumeService", ::AWS::AppRunner::ResumeServiceRequest, ::AWS::AppRunner::ResumeServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Initiate a manual deployment of the latest commit in a source code
    # repository or the latest image in a source image repository to an App
    # Runner service.
    #
    # For a source code repository, App Runner retrieves the commit and
    # builds a Docker image. For a source image repository, App Runner
    # retrieves the latest Docker image. In both cases, App Runner then
    # deploys the new image to your service and starts a new container
    # instance.
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the ListOperations call to track the
    # operation's progress.
    json_operation start_deployment, "StartDeployment", ::AWS::AppRunner::StartDeploymentRequest, ::AWS::AppRunner::StartDeploymentResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Add tags to, or update the tag values of, an App Runner resource. A
    # tag is a key-value pair.
    json_operation tag_resource, "TagResource", ::AWS::AppRunner::TagResourceRequest, ::AWS::AppRunner::TagResourceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    # Remove tags from an App Runner resource.
    json_operation untag_resource, "UntagResource", ::AWS::AppRunner::UntagResourceRequest, ::AWS::AppRunner::UntagResourceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    # Update an auto scaling configuration to be the default. The existing
    # default auto scaling configuration will be set to non-default
    # automatically.
    json_operation update_default_auto_scaling_configuration, "UpdateDefaultAutoScalingConfiguration", ::AWS::AppRunner::UpdateDefaultAutoScalingConfigurationRequest, ::AWS::AppRunner::UpdateDefaultAutoScalingConfigurationResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException]

    # Update an App Runner service. You can update the source configuration
    # and instance configuration of the service. You can also update the ARN
    # of the auto scaling configuration resource that's associated with the
    # service. However, you can't change the name or the encryption
    # configuration of the service. These can be set only when you create
    # the service.
    #
    # To update the tags applied to your service, use the separate actions
    # TagResource and UntagResource.
    #
    # This is an asynchronous operation. On a successful call, you can use
    # the returned `OperationId` and the ListOperations call to track the
    # operation's progress.
    json_operation update_service, "UpdateService", ::AWS::AppRunner::UpdateServiceRequest, ::AWS::AppRunner::UpdateServiceResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Update an existing App Runner VPC Ingress Connection resource. The VPC
    # Ingress Connection must be in one of the following states to be
    # updated:
    #
    # - AVAILABLE
    # - FAILED_CREATION
    # - FAILED_UPDATE
    json_operation update_vpc_ingress_connection, "UpdateVpcIngressConnection", ::AWS::AppRunner::UpdateVpcIngressConnectionRequest, ::AWS::AppRunner::UpdateVpcIngressConnectionResponse,
      errors: [InternalServiceErrorException, InvalidRequestException, InvalidStateException, ResourceNotFoundException]

    def describe_custom_domains_pages(input : DescribeCustomDomainsRequest) : ::Iterator(DescribeCustomDomainsResponse)
      Paginators::DescribeCustomDomains.new(self, input)
    end

    define_kwargs_overload(:describe_custom_domains_pages, DescribeCustomDomainsRequest, ::Iterator(DescribeCustomDomainsResponse))

    def list_auto_scaling_configurations_pages(input : ListAutoScalingConfigurationsRequest) : ::Iterator(ListAutoScalingConfigurationsResponse)
      Paginators::ListAutoScalingConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_auto_scaling_configurations_pages, ListAutoScalingConfigurationsRequest, ::Iterator(ListAutoScalingConfigurationsResponse))

    def list_auto_scaling_configurations_each_item(input : ListAutoScalingConfigurationsRequest) : ::Iterator(AutoScalingConfigurationSummary)
      list_auto_scaling_configurations_pages(input).flat_map do |page|
        page.auto_scaling_configuration_summary_list || ::Array(AutoScalingConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_auto_scaling_configurations_each_item, ListAutoScalingConfigurationsRequest, ::Iterator(AutoScalingConfigurationSummary))

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(ConnectionSummary)
      list_connections_pages(input).flat_map do |page|
        page.connection_summary_list || ::Array(ConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(ConnectionSummary))

    def list_observability_configurations_pages(input : ListObservabilityConfigurationsRequest) : ::Iterator(ListObservabilityConfigurationsResponse)
      Paginators::ListObservabilityConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_observability_configurations_pages, ListObservabilityConfigurationsRequest, ::Iterator(ListObservabilityConfigurationsResponse))

    def list_observability_configurations_each_item(input : ListObservabilityConfigurationsRequest) : ::Iterator(ObservabilityConfigurationSummary)
      list_observability_configurations_pages(input).flat_map do |page|
        page.observability_configuration_summary_list || ::Array(ObservabilityConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_observability_configurations_each_item, ListObservabilityConfigurationsRequest, ::Iterator(ObservabilityConfigurationSummary))

    def list_operations_pages(input : ListOperationsRequest) : ::Iterator(ListOperationsResponse)
      Paginators::ListOperations.new(self, input)
    end

    define_kwargs_overload(:list_operations_pages, ListOperationsRequest, ::Iterator(ListOperationsResponse))

    def list_operations_each_item(input : ListOperationsRequest) : ::Iterator(OperationSummary)
      list_operations_pages(input).flat_map do |page|
        page.operation_summary_list || ::Array(OperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_operations_each_item, ListOperationsRequest, ::Iterator(OperationSummary))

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

    def list_services_for_auto_scaling_configuration_pages(input : ListServicesForAutoScalingConfigurationRequest) : ::Iterator(ListServicesForAutoScalingConfigurationResponse)
      Paginators::ListServicesForAutoScalingConfiguration.new(self, input)
    end

    define_kwargs_overload(:list_services_for_auto_scaling_configuration_pages, ListServicesForAutoScalingConfigurationRequest, ::Iterator(ListServicesForAutoScalingConfigurationResponse))

    def list_services_for_auto_scaling_configuration_each_item(input : ListServicesForAutoScalingConfigurationRequest) : ::Iterator(::String)
      list_services_for_auto_scaling_configuration_pages(input).flat_map do |page|
        page.service_arn_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_for_auto_scaling_configuration_each_item, ListServicesForAutoScalingConfigurationRequest, ::Iterator(::String))

    def list_vpc_connectors_pages(input : ListVpcConnectorsRequest) : ::Iterator(ListVpcConnectorsResponse)
      Paginators::ListVpcConnectors.new(self, input)
    end

    define_kwargs_overload(:list_vpc_connectors_pages, ListVpcConnectorsRequest, ::Iterator(ListVpcConnectorsResponse))

    def list_vpc_connectors_each_item(input : ListVpcConnectorsRequest) : ::Iterator(VpcConnector)
      list_vpc_connectors_pages(input).flat_map do |page|
        page.vpc_connectors || ::Array(VpcConnector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_connectors_each_item, ListVpcConnectorsRequest, ::Iterator(VpcConnector))

    def list_vpc_ingress_connections_pages(input : ListVpcIngressConnectionsRequest) : ::Iterator(ListVpcIngressConnectionsResponse)
      Paginators::ListVpcIngressConnections.new(self, input)
    end

    define_kwargs_overload(:list_vpc_ingress_connections_pages, ListVpcIngressConnectionsRequest, ::Iterator(ListVpcIngressConnectionsResponse))

    def list_vpc_ingress_connections_each_item(input : ListVpcIngressConnectionsRequest) : ::Iterator(VpcIngressConnectionSummary)
      list_vpc_ingress_connections_pages(input).flat_map do |page|
        page.vpc_ingress_connection_summary_list || ::Array(VpcIngressConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_ingress_connections_each_item, ListVpcIngressConnectionsRequest, ::Iterator(VpcIngressConnectionSummary))
    OPERATIONS = {
      {name: :associate_custom_domain, input: AssociateCustomDomainRequest, output: AssociateCustomDomainResponse, kind: :request},
      {name: :create_auto_scaling_configuration, input: CreateAutoScalingConfigurationRequest, output: CreateAutoScalingConfigurationResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_observability_configuration, input: CreateObservabilityConfigurationRequest, output: CreateObservabilityConfigurationResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :create_vpc_connector, input: CreateVpcConnectorRequest, output: CreateVpcConnectorResponse, kind: :request},
      {name: :create_vpc_ingress_connection, input: CreateVpcIngressConnectionRequest, output: CreateVpcIngressConnectionResponse, kind: :request},
      {name: :delete_auto_scaling_configuration, input: DeleteAutoScalingConfigurationRequest, output: DeleteAutoScalingConfigurationResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_observability_configuration, input: DeleteObservabilityConfigurationRequest, output: DeleteObservabilityConfigurationResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :delete_vpc_connector, input: DeleteVpcConnectorRequest, output: DeleteVpcConnectorResponse, kind: :request},
      {name: :delete_vpc_ingress_connection, input: DeleteVpcIngressConnectionRequest, output: DeleteVpcIngressConnectionResponse, kind: :request},
      {name: :describe_auto_scaling_configuration, input: DescribeAutoScalingConfigurationRequest, output: DescribeAutoScalingConfigurationResponse, kind: :request},
      {name: :describe_custom_domains, input: DescribeCustomDomainsRequest, output: DescribeCustomDomainsResponse, kind: :request},
      {name: :describe_observability_configuration, input: DescribeObservabilityConfigurationRequest, output: DescribeObservabilityConfigurationResponse, kind: :request},
      {name: :describe_service, input: DescribeServiceRequest, output: DescribeServiceResponse, kind: :request},
      {name: :describe_vpc_connector, input: DescribeVpcConnectorRequest, output: DescribeVpcConnectorResponse, kind: :request},
      {name: :describe_vpc_ingress_connection, input: DescribeVpcIngressConnectionRequest, output: DescribeVpcIngressConnectionResponse, kind: :request},
      {name: :disassociate_custom_domain, input: DisassociateCustomDomainRequest, output: DisassociateCustomDomainResponse, kind: :request},
      {name: :list_auto_scaling_configurations, input: ListAutoScalingConfigurationsRequest, output: ListAutoScalingConfigurationsResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :list_observability_configurations, input: ListObservabilityConfigurationsRequest, output: ListObservabilityConfigurationsResponse, kind: :request},
      {name: :list_operations, input: ListOperationsRequest, output: ListOperationsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_services_for_auto_scaling_configuration, input: ListServicesForAutoScalingConfigurationRequest, output: ListServicesForAutoScalingConfigurationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_vpc_connectors, input: ListVpcConnectorsRequest, output: ListVpcConnectorsResponse, kind: :request},
      {name: :list_vpc_ingress_connections, input: ListVpcIngressConnectionsRequest, output: ListVpcIngressConnectionsResponse, kind: :request},
      {name: :pause_service, input: PauseServiceRequest, output: PauseServiceResponse, kind: :request},
      {name: :resume_service, input: ResumeServiceRequest, output: ResumeServiceResponse, kind: :request},
      {name: :start_deployment, input: StartDeploymentRequest, output: StartDeploymentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_default_auto_scaling_configuration, input: UpdateDefaultAutoScalingConfigurationRequest, output: UpdateDefaultAutoScalingConfigurationResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :update_vpc_ingress_connection, input: UpdateVpcIngressConnectionRequest, output: UpdateVpcIngressConnectionResponse, kind: :request},
    }
  end
end
