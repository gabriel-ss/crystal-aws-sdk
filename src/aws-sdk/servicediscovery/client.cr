require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ServiceDiscovery
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Route53AutoNaming_v20170314", "servicediscovery", config, sdk_id: "ServiceDiscovery")
    end

    # Creates an HTTP namespace. Service instances registered using an HTTP
    # namespace can be discovered using a `DiscoverInstances` request but
    # can't be discovered using DNS.
    #
    # For the current quota on the number of namespaces that you can create
    # using the same Amazon Web Services account, see [Cloud Map
    # quotas](https://docs.aws.amazon.com/cloud-map/latest/dg/cloud-map-limits.html)
    # in the *Cloud Map Developer Guide*.
    cbor_operation create_http_namespace, "CreateHttpNamespace", ::AWS::ServiceDiscovery::CreateHttpNamespaceRequest, ::AWS::ServiceDiscovery::CreateHttpNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceAlreadyExists, ResourceLimitExceeded, TooManyTagsException],
      idempotency_token: true

    # Creates a private namespace based on DNS, which is visible only inside
    # a specified Amazon VPC. The namespace defines your service naming
    # scheme. For example, if you name your namespace `example.com` and name
    # your service `backend`, the resulting DNS name for the service is
    # `backend.example.com`. Service instances that are registered using a
    # private DNS namespace can be discovered using either a
    # `DiscoverInstances` request or using DNS. For the current quota on the
    # number of namespaces that you can create using the same Amazon Web
    # Services account, see [Cloud Map
    # quotas](https://docs.aws.amazon.com/cloud-map/latest/dg/cloud-map-limits.html)
    # in the *Cloud Map Developer Guide*.
    cbor_operation create_private_dns_namespace, "CreatePrivateDnsNamespace", ::AWS::ServiceDiscovery::CreatePrivateDnsNamespaceRequest, ::AWS::ServiceDiscovery::CreatePrivateDnsNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceAlreadyExists, ResourceLimitExceeded, TooManyTagsException],
      idempotency_token: true

    # Creates a public namespace based on DNS, which is visible on the
    # internet. The namespace defines your service naming scheme. For
    # example, if you name your namespace `example.com` and name your
    # service `backend`, the resulting DNS name for the service is
    # `backend.example.com`. You can discover instances that were registered
    # with a public DNS namespace by using either a `DiscoverInstances`
    # request or using DNS. For the current quota on the number of
    # namespaces that you can create using the same Amazon Web Services
    # account, see [Cloud Map
    # quotas](https://docs.aws.amazon.com/cloud-map/latest/dg/cloud-map-limits.html)
    # in the *Cloud Map Developer Guide*.
    #
    # **Important:**
    #
    # The `CreatePublicDnsNamespace` API operation is not supported in the
    # Amazon Web Services GovCloud (US) Regions.
    cbor_operation create_public_dns_namespace, "CreatePublicDnsNamespace", ::AWS::ServiceDiscovery::CreatePublicDnsNamespaceRequest, ::AWS::ServiceDiscovery::CreatePublicDnsNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceAlreadyExists, ResourceLimitExceeded, TooManyTagsException],
      idempotency_token: true

    # Creates a service. This action defines the configuration for the
    # following entities:
    #
    # - For public and private DNS namespaces, one of the following
    #   combinations of DNS records in Amazon Route 53: `A`
    # - `AAAA`
    # - `A` and `AAAA`
    # - `SRV`
    # - `CNAME`
    #
    # Optionally, a health check
    #
    # After you create the service, you can submit a
    # [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html)
    # request, and Cloud Map uses the values in the configuration to create
    # the specified entities.
    #
    # For the current quota on the number of instances that you can register
    # using the same namespace and using the same service, see [Cloud Map
    # quotas](https://docs.aws.amazon.com/cloud-map/latest/dg/cloud-map-limits.html)
    # in the *Cloud Map Developer Guide*.
    cbor_operation create_service, "CreateService", ::AWS::ServiceDiscovery::CreateServiceRequest, ::AWS::ServiceDiscovery::CreateServiceResponse,
      errors: [InvalidInput, NamespaceNotFound, ResourceLimitExceeded, ServiceAlreadyExists, TooManyTagsException],
      idempotency_token: true

    # Deletes a namespace from the current account. If the namespace still
    # contains one or more services, the request fails.
    cbor_operation delete_namespace, "DeleteNamespace", ::AWS::ServiceDiscovery::DeleteNamespaceRequest, ::AWS::ServiceDiscovery::DeleteNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceNotFound, ResourceInUse]

    # Deletes a specified service and all associated service attributes. If
    # the service still contains one or more registered instances, the
    # request fails.
    cbor_operation delete_service, "DeleteService", ::AWS::ServiceDiscovery::DeleteServiceRequest, ::AWS::ServiceDiscovery::DeleteServiceResponse,
      errors: [InvalidInput, ResourceInUse, ServiceNotFound]

    # Deletes specific attributes associated with a service.
    cbor_operation delete_service_attributes, "DeleteServiceAttributes", ::AWS::ServiceDiscovery::DeleteServiceAttributesRequest, ::AWS::ServiceDiscovery::DeleteServiceAttributesResponse,
      errors: [InvalidInput, ServiceNotFound]

    # Deletes the Amazon Route 53 DNS records and health check, if any,
    # that Cloud Map created for the specified instance.
    cbor_operation deregister_instance, "DeregisterInstance", ::AWS::ServiceDiscovery::DeregisterInstanceRequest, ::AWS::ServiceDiscovery::DeregisterInstanceResponse,
      errors: [DuplicateRequest, InstanceNotFound, InvalidInput, ResourceInUse, ServiceNotFound]

    # Discovers registered instances for a specified namespace and service.
    # You can use `DiscoverInstances` to discover instances for any type of
    # namespace. `DiscoverInstances` returns a randomized list of instances
    # allowing customers to distribute traffic evenly across instances. For
    # public and private DNS namespaces, you can also use DNS queries to
    # discover instances.
    cbor_operation discover_instances, "DiscoverInstances", ::AWS::ServiceDiscovery::DiscoverInstancesRequest, ::AWS::ServiceDiscovery::DiscoverInstancesResponse,
      errors: [InvalidInput, NamespaceNotFound, RequestLimitExceeded, ServiceNotFound],
      host_prefix: "data-"

    # Discovers the increasing revision associated with an instance.
    cbor_operation discover_instances_revision, "DiscoverInstancesRevision", ::AWS::ServiceDiscovery::DiscoverInstancesRevisionRequest, ::AWS::ServiceDiscovery::DiscoverInstancesRevisionResponse,
      errors: [InvalidInput, NamespaceNotFound, RequestLimitExceeded, ServiceNotFound],
      host_prefix: "data-"

    # Gets information about a specified instance.
    cbor_operation get_instance, "GetInstance", ::AWS::ServiceDiscovery::GetInstanceRequest, ::AWS::ServiceDiscovery::GetInstanceResponse,
      errors: [InstanceNotFound, InvalidInput, ServiceNotFound]

    # Gets the current health status (`Healthy`, `Unhealthy`, or `Unknown`)
    # of one or more instances that are associated with a specified service.
    #
    # **Note:**
    #
    # There's a brief delay between when you register an instance and when
    # the health status for the instance is available.
    cbor_operation get_instances_health_status, "GetInstancesHealthStatus", ::AWS::ServiceDiscovery::GetInstancesHealthStatusRequest, ::AWS::ServiceDiscovery::GetInstancesHealthStatusResponse,
      errors: [InstanceNotFound, InvalidInput, ServiceNotFound]

    # Gets information about a namespace.
    cbor_operation get_namespace, "GetNamespace", ::AWS::ServiceDiscovery::GetNamespaceRequest, ::AWS::ServiceDiscovery::GetNamespaceResponse,
      errors: [InvalidInput, NamespaceNotFound]

    # Gets information about any operation that returns an operation ID in
    # the response, such as a `CreateHttpNamespace` request.
    #
    # **Note:**
    #
    # To get a list of operations that match specified criteria, see
    # [ListOperations](https://docs.aws.amazon.com/cloud-map/latest/api/API_ListOperations.html).
    cbor_operation get_operation, "GetOperation", ::AWS::ServiceDiscovery::GetOperationRequest, ::AWS::ServiceDiscovery::GetOperationResponse,
      errors: [InvalidInput, OperationNotFound]

    # Gets the settings for a specified service.
    cbor_operation get_service, "GetService", ::AWS::ServiceDiscovery::GetServiceRequest, ::AWS::ServiceDiscovery::GetServiceResponse,
      errors: [InvalidInput, ServiceNotFound]

    # Returns the attributes associated with a specified service.
    cbor_operation get_service_attributes, "GetServiceAttributes", ::AWS::ServiceDiscovery::GetServiceAttributesRequest, ::AWS::ServiceDiscovery::GetServiceAttributesResponse,
      errors: [InvalidInput, ServiceNotFound]

    # Lists summary information about the instances that you registered by
    # using a specified service.
    cbor_operation list_instances, "ListInstances", ::AWS::ServiceDiscovery::ListInstancesRequest, ::AWS::ServiceDiscovery::ListInstancesResponse,
      errors: [InvalidInput, ServiceNotFound]

    # Lists summary information about the namespaces that were created by
    # the current Amazon Web Services account and shared with the current
    # Amazon Web Services account.
    cbor_operation list_namespaces, "ListNamespaces", ::AWS::ServiceDiscovery::ListNamespacesRequest, ::AWS::ServiceDiscovery::ListNamespacesResponse,
      errors: [InvalidInput]

    # Lists operations that match the criteria that you specify.
    cbor_operation list_operations, "ListOperations", ::AWS::ServiceDiscovery::ListOperationsRequest, ::AWS::ServiceDiscovery::ListOperationsResponse,
      errors: [InvalidInput]

    # Lists summary information for all the services that are associated
    # with one or more namespaces.
    cbor_operation list_services, "ListServices", ::AWS::ServiceDiscovery::ListServicesRequest, ::AWS::ServiceDiscovery::ListServicesResponse,
      errors: [InvalidInput]

    # Lists tags for the specified resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ServiceDiscovery::ListTagsForResourceRequest, ::AWS::ServiceDiscovery::ListTagsForResourceResponse,
      errors: [InvalidInput, ResourceNotFoundException]

    # Creates or updates one or more records and, optionally, creates a
    # health check based on the settings in a specified service. When you
    # submit a `RegisterInstance` request, the following occurs:
    #
    # - For each DNS record that you define in the service that's specified
    #   by `ServiceId`, a record is created or updated in the hosted zone
    #   that's associated with the corresponding namespace.
    # - If the service includes `HealthCheckConfig`, a health check is
    #   created based on the settings in the health check configuration.
    # - The health check, if any, is associated with each of the new or
    #   updated records.
    #
    # **Important:**
    #
    # One `RegisterInstance` request must complete before you can submit
    # another request and specify the same service ID and instance ID.
    #
    # For more information, see
    # [CreateService](https://docs.aws.amazon.com/cloud-map/latest/api/API_CreateService.html).
    #
    # When Cloud Map receives a DNS query for the specified DNS name, it
    # returns the applicable value:
    #
    # - **If the health check is healthy**: returns all the records
    # - **If the health check is unhealthy**: returns the applicable value
    #   for the last healthy instance
    # - **If you didn't specify a health check configuration**: returns all
    #   the records
    #
    # For the current quota on the number of instances that you can register
    # using the same namespace and using the same service, see [Cloud Map
    # quotas](https://docs.aws.amazon.com/cloud-map/latest/dg/cloud-map-limits.html)
    # in the *Cloud Map Developer Guide*.
    cbor_operation register_instance, "RegisterInstance", ::AWS::ServiceDiscovery::RegisterInstanceRequest, ::AWS::ServiceDiscovery::RegisterInstanceResponse,
      errors: [DuplicateRequest, InvalidInput, ResourceInUse, ResourceLimitExceeded, ServiceNotFound],
      idempotency_token: true

    # Adds one or more tags to the specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::ServiceDiscovery::TagResourceRequest, ::AWS::ServiceDiscovery::TagResourceResponse,
      errors: [InvalidInput, ResourceNotFoundException, TooManyTagsException]

    # Removes one or more tags from the specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::ServiceDiscovery::UntagResourceRequest, ::AWS::ServiceDiscovery::UntagResourceResponse,
      errors: [InvalidInput, ResourceNotFoundException]

    # Updates an HTTP namespace.
    cbor_operation update_http_namespace, "UpdateHttpNamespace", ::AWS::ServiceDiscovery::UpdateHttpNamespaceRequest, ::AWS::ServiceDiscovery::UpdateHttpNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceNotFound, ResourceInUse],
      idempotency_token: true

    # Submits a request to change the health status of a custom health check
    # to healthy or unhealthy.
    #
    # You can use `UpdateInstanceCustomHealthStatus` to change the status
    # only for custom health checks, which you define using
    # `HealthCheckCustomConfig` when you create a service. You can't use it
    # to change the status for Route 53 health checks, which you define
    # using `HealthCheckConfig`.
    #
    # For more information, see
    # [HealthCheckCustomConfig](https://docs.aws.amazon.com/cloud-map/latest/api/API_HealthCheckCustomConfig.html).
    cbor_operation update_instance_custom_health_status, "UpdateInstanceCustomHealthStatus", ::AWS::ServiceDiscovery::UpdateInstanceCustomHealthStatusRequest, nil, return_type: Nil,
      errors: [CustomHealthNotFound, InstanceNotFound, InvalidInput, ServiceNotFound]

    # Updates a private DNS namespace.
    cbor_operation update_private_dns_namespace, "UpdatePrivateDnsNamespace", ::AWS::ServiceDiscovery::UpdatePrivateDnsNamespaceRequest, ::AWS::ServiceDiscovery::UpdatePrivateDnsNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceNotFound, ResourceInUse],
      idempotency_token: true

    # Updates a public DNS namespace.
    cbor_operation update_public_dns_namespace, "UpdatePublicDnsNamespace", ::AWS::ServiceDiscovery::UpdatePublicDnsNamespaceRequest, ::AWS::ServiceDiscovery::UpdatePublicDnsNamespaceResponse,
      errors: [DuplicateRequest, InvalidInput, NamespaceNotFound, ResourceInUse],
      idempotency_token: true

    # Submits a request to perform the following operations:
    #
    # - Update the TTL setting for existing `DnsRecords` configurations
    # - Add, update, or delete `HealthCheckConfig` for a specified service
    #   You can't add, update, or delete a `HealthCheckCustomConfig`
    #   configuration.
    #
    # For public and private DNS namespaces, note the following:
    #
    # - If you omit any existing `DnsRecords` or `HealthCheckConfig`
    #   configurations from an `UpdateService` request, the configurations
    #   are deleted from the service.
    # - If you omit an existing `HealthCheckCustomConfig` configuration from
    #   an `UpdateService` request, the configuration isn't deleted from the
    #   service.
    #
    # **Note:**
    #
    # You can't call `UpdateService` and update settings in the following
    # scenarios:
    #
    # - When the service is associated with an HTTP namespace
    # - When the service is associated with a shared namespace and contains
    #   instances that were registered by Amazon Web Services accounts other
    #   than the account making the `UpdateService` call
    #
    # When you update settings for a service, Cloud Map also updates the
    # corresponding settings in all the records and health checks that were
    # created by using the specified service.
    cbor_operation update_service, "UpdateService", ::AWS::ServiceDiscovery::UpdateServiceRequest, ::AWS::ServiceDiscovery::UpdateServiceResponse,
      errors: [DuplicateRequest, InvalidInput, ServiceNotFound]

    # Submits a request to update a specified service to add service-level
    # attributes.
    cbor_operation update_service_attributes, "UpdateServiceAttributes", ::AWS::ServiceDiscovery::UpdateServiceAttributesRequest, ::AWS::ServiceDiscovery::UpdateServiceAttributesResponse,
      errors: [InvalidInput, ServiceAttributesLimitExceededException, ServiceNotFound]

    def get_instances_health_status_pages(input : GetInstancesHealthStatusRequest) : ::Iterator(GetInstancesHealthStatusResponse)
      Paginators::GetInstancesHealthStatus.new(self, input)
    end

    define_kwargs_overload(:get_instances_health_status_pages, GetInstancesHealthStatusRequest, ::Iterator(GetInstancesHealthStatusResponse))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(InstanceSummary)
      list_instances_pages(input).flat_map do |page|
        page.instances || ::Array(InstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(InstanceSummary))

    def list_namespaces_pages(input : ListNamespacesRequest) : ::Iterator(ListNamespacesResponse)
      Paginators::ListNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_namespaces_pages, ListNamespacesRequest, ::Iterator(ListNamespacesResponse))

    def list_namespaces_each_item(input : ListNamespacesRequest) : ::Iterator(NamespaceSummary)
      list_namespaces_pages(input).flat_map do |page|
        page.namespaces || ::Array(NamespaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_namespaces_each_item, ListNamespacesRequest, ::Iterator(NamespaceSummary))

    def list_operations_pages(input : ListOperationsRequest) : ::Iterator(ListOperationsResponse)
      Paginators::ListOperations.new(self, input)
    end

    define_kwargs_overload(:list_operations_pages, ListOperationsRequest, ::Iterator(ListOperationsResponse))

    def list_operations_each_item(input : ListOperationsRequest) : ::Iterator(OperationSummary)
      list_operations_pages(input).flat_map do |page|
        page.operations || ::Array(OperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_operations_each_item, ListOperationsRequest, ::Iterator(OperationSummary))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.services || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))
    OPERATIONS = {
      {name: :create_http_namespace, input: CreateHttpNamespaceRequest, output: CreateHttpNamespaceResponse, kind: :request},
      {name: :create_private_dns_namespace, input: CreatePrivateDnsNamespaceRequest, output: CreatePrivateDnsNamespaceResponse, kind: :request},
      {name: :create_public_dns_namespace, input: CreatePublicDnsNamespaceRequest, output: CreatePublicDnsNamespaceResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :delete_namespace, input: DeleteNamespaceRequest, output: DeleteNamespaceResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :delete_service_attributes, input: DeleteServiceAttributesRequest, output: DeleteServiceAttributesResponse, kind: :request},
      {name: :deregister_instance, input: DeregisterInstanceRequest, output: DeregisterInstanceResponse, kind: :request},
      {name: :discover_instances, input: DiscoverInstancesRequest, output: DiscoverInstancesResponse, kind: :request},
      {name: :discover_instances_revision, input: DiscoverInstancesRevisionRequest, output: DiscoverInstancesRevisionResponse, kind: :request},
      {name: :get_instance, input: GetInstanceRequest, output: GetInstanceResponse, kind: :request},
      {name: :get_instances_health_status, input: GetInstancesHealthStatusRequest, output: GetInstancesHealthStatusResponse, kind: :request},
      {name: :get_namespace, input: GetNamespaceRequest, output: GetNamespaceResponse, kind: :request},
      {name: :get_operation, input: GetOperationRequest, output: GetOperationResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :get_service_attributes, input: GetServiceAttributesRequest, output: GetServiceAttributesResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
      {name: :list_namespaces, input: ListNamespacesRequest, output: ListNamespacesResponse, kind: :request},
      {name: :list_operations, input: ListOperationsRequest, output: ListOperationsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_instance, input: RegisterInstanceRequest, output: RegisterInstanceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_http_namespace, input: UpdateHttpNamespaceRequest, output: UpdateHttpNamespaceResponse, kind: :request},
      {name: :update_instance_custom_health_status, input: UpdateInstanceCustomHealthStatusRequest, output: Nil, kind: :request},
      {name: :update_private_dns_namespace, input: UpdatePrivateDnsNamespaceRequest, output: UpdatePrivateDnsNamespaceResponse, kind: :request},
      {name: :update_public_dns_namespace, input: UpdatePublicDnsNamespaceRequest, output: UpdatePublicDnsNamespaceResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :update_service_attributes, input: UpdateServiceAttributesRequest, output: UpdateServiceAttributesResponse, kind: :request},
    }
  end
end
