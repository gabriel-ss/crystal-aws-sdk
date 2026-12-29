require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ServiceDiscovery
  class CreateHttpNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name that you want to assign to this namespace.
    member name : ::String, "Name", required: true

    # A unique string that identifies the request and that allows failed
    # `CreateHttpNamespace` requests to be retried without the risk of
    # running the operation twice. `CreatorRequestId` can be any unique
    # string (for example, a date/time stamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # A description for the namespace.
    member description : ::String, "Description"

    # The tags to add to the namespace. Each tag consists of a key and an
    # optional value that you define. Tags keys can be up to 128 characters
    # in length, and tag values can be up to 256 characters in length.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateHttpNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class CreatePrivateDnsNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name that you want to assign to this namespace. When you create a
    # private DNS namespace, Cloud Map automatically creates an Amazon
    # Route 53 private hosted zone that has the same name as the namespace.
    member name : ::String, "Name", required: true

    # A unique string that identifies the request and that allows failed
    # `CreatePrivateDnsNamespace` requests to be retried without the risk of
    # running the operation twice. `CreatorRequestId` can be any unique
    # string (for example, a date/timestamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # A description for the namespace.
    member description : ::String, "Description"

    # **Required.**
    # The ID of the Amazon VPC that you want to associate the namespace
    # with.
    member vpc : ::String, "Vpc", required: true

    # The tags to add to the namespace. Each tag consists of a key and an
    # optional value that you define. Tags keys can be up to 128 characters
    # in length, and tag values can be up to 256 characters in length.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags"

    # Properties for the private DNS namespace.
    member properties : AWS::ServiceDiscovery::PrivateDnsNamespaceProperties, "Properties"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePrivateDnsNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class CreatePublicDnsNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name that you want to assign to this namespace.
    #
    # **Note:**
    #
    # Do not include sensitive information in the name. The name is publicly
    # available using DNS queries.
    member name : ::String, "Name", required: true

    # A unique string that identifies the request and that allows failed
    # `CreatePublicDnsNamespace` requests to be retried without the risk of
    # running the operation twice. `CreatorRequestId` can be any unique
    # string (for example, a date/timestamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # A description for the namespace.
    member description : ::String, "Description"

    # The tags to add to the namespace. Each tag consists of a key and an
    # optional value that you define. Tags keys can be up to 128 characters
    # in length, and tag values can be up to 256 characters in length.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags"

    # Properties for the public DNS namespace.
    member properties : AWS::ServiceDiscovery::PublicDnsNamespaceProperties, "Properties"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePublicDnsNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class CreateServiceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name that you want to assign to the service.
    #
    # **Note:**
    #
    # Do not include sensitive information in the name if the namespace is
    # discoverable by public DNS queries.
    #
    # If you want Cloud Map to create an `SRV` record when you register an
    # instance and you're using a system that requires a specific `SRV`
    # format, such as [HAProxy](http://www.haproxy.org/), specify the
    # following for `Name`:
    #
    # - Start the name with an underscore (_), such as `_exampleservice`.
    # - End the name with *._protocol*, such as `._tcp`.
    #
    # When you register an instance, Cloud Map creates an `SRV` record and
    # assigns a name to the record by concatenating the service name and the
    # namespace name (for example,
    #
    # `_exampleservice._tcp.example.com`).
    #
    # **Note:**
    #
    # For services that are accessible by DNS queries, you can't create
    # multiple services with names that differ only by case (such as EXAMPLE
    # and example). Otherwise, these services have the same DNS name and
    # can't be distinguished. However, if you use a namespace that's only
    # accessible by API calls, then you can create services that with names
    # that differ only by case.
    member name : ::String, "Name", required: true

    # The ID or Amazon Resource Name (ARN) of the namespace that you want to
    # use to create the service. For namespaces shared with your Amazon Web
    # Services account, specify the namespace ARN. For more information
    # about shared namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member namespace_id : ::String, "NamespaceId"

    # A unique string that identifies the request and that allows failed
    # `CreateService` requests to be retried without the risk of running the
    # operation twice. `CreatorRequestId` can be any unique string (for
    # example, a date/timestamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # A description for the service.
    member description : ::String, "Description"

    # A complex type that contains information about the Amazon Route 53
    # records that you want Cloud Map to create when you register an
    # instance.
    member dns_config : AWS::ServiceDiscovery::DnsConfig, "DnsConfig"

    # *Public DNS and HTTP namespaces only.* A complex type that contains
    # settings for an optional Route 53 health check. If you specify
    # settings for a health check, Cloud Map associates the health check
    # with all the Route 53 DNS records that you specify in `DnsConfig`.
    #
    # **Important:**
    #
    # If you specify a health check configuration, you can specify either
    # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
    #
    # For information about the charges for health checks, see [Cloud Map
    # Pricing](http://aws.amazon.com/cloud-map/pricing/).
    member health_check_config : AWS::ServiceDiscovery::HealthCheckConfig, "HealthCheckConfig"

    # A complex type that contains information about an optional custom
    # health check.
    #
    # **Important:**
    #
    # If you specify a health check configuration, you can specify either
    # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
    #
    # You can't add, update, or delete a `HealthCheckCustomConfig`
    # configuration from an existing service.
    member health_check_custom_config : AWS::ServiceDiscovery::HealthCheckCustomConfig, "HealthCheckCustomConfig"

    # The tags to add to the service. Each tag consists of a key and an
    # optional value that you define. Tags keys can be up to 128 characters
    # in length, and tag values can be up to 256 characters in length.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags"

    # If present, specifies that the service instances are only discoverable
    # using the `DiscoverInstances` API operation. No DNS records is
    # registered for the service instances. The only valid value is `HTTP`.
    member type_ : (AWS::ServiceDiscovery::ServiceTypeOption | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::ServiceTypeOption

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about the new service.
    member service : AWS::ServiceDiscovery::Service, "Service"

    define_shape_methods
  end

  struct CustomHealthNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The health check for the instance that's specified by `ServiceId` and
  # `InstanceId` isn't a custom health check.
  class CustomHealthNotFound < ServiceError
    cbor_error CustomHealthNotFoundPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::CustomHealthStatus, CustomHealthStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  class DeleteNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the namespace that you want to
    # delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class DeleteServiceAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service from which the
    # attributes will be deleted. For services created in a namespace shared
    # with your Amazon Web Services account, specify the service ARN. For
    # more information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # A list of keys corresponding to each attribute that you want to
    # delete.
    member attributes : ::Array(::String), "Attributes", required: true

    define_shape_methods
  end

  class DeleteServiceAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # delete. If the namespace associated with the service is shared with
    # your Amazon Web Services account, specify the service ARN. For more
    # information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html).
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeregisterInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that the instance
    # is associated with. If the namespace associated with the service is
    # shared with your account, specify the service ARN. For more
    # information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # The value that you specified for `Id` in the
    # [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html)
    # request.
    member instance_id : ::String, "InstanceId", required: true

    define_shape_methods
  end

  class DeregisterInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class DiscoverInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The `HttpName` name of the namespace. The `HttpName` is found in the
    # `HttpProperties` member of the `Properties` member of the namespace.
    # In most cases, `Name` and `HttpName` match. However, if you reuse
    # `Name` for namespace creation, a generated hash is added to `HttpName`
    # to distinguish the two.
    member namespace_name : ::String, "NamespaceName", required: true

    # **Required.**
    # The name of the service that you specified when you registered the
    # instance.
    member service_name : ::String, "ServiceName", required: true

    # The maximum number of instances that you want Cloud Map to return in
    # the response to a `DiscoverInstances` request. If you don't specify a
    # value for `MaxResults`, Cloud Map returns up to 100 instances.
    member max_results : ::Int32, "MaxResults"

    # Filters to scope the results based on custom attributes for the
    # instance (for example, `{version=v1, az=1a}`). Only instances that
    # match all the specified key-value pairs are returned.
    member query_parameters : ::Hash(::String, ::String), "QueryParameters"

    # Opportunistic filters to scope the results based on custom attributes.
    # If there are instances that match both the filters specified in both
    # the `QueryParameters` parameter and this parameter, all of these
    # instances are returned. Otherwise, the filters are ignored, and only
    # instances that match the filters that are specified in the
    # `QueryParameters` parameter are returned.
    member optional_parameters : ::Hash(::String, ::String), "OptionalParameters"

    # The health status of the instances that you want to discover. This
    # parameter is ignored for services that don't have a health check
    # configured, and all instances are returned.
    #
    # HEALTHY
    #
    # Returns healthy instances.
    #
    # UNHEALTHY
    #
    # Returns unhealthy instances.
    #
    # ALL
    #
    # Returns all instances.
    #
    # HEALTHY_OR_ELSE_ALL
    #
    # Returns healthy instances, unless none are reporting a healthy state.
    # In that case, return all instances. This is also called failing open.
    member health_status : (AWS::ServiceDiscovery::HealthStatusFilter | ::String), "HealthStatus", converter: AWS::ServiceDiscovery::Converters::HealthStatusFilter

    # The ID of the Amazon Web Services account that owns the namespace
    # associated with the instance, as specified in the namespace
    # `ResourceOwner` field. For instances associated with namespaces that
    # are shared with your account, you must specify an `OwnerAccount`.
    member owner_account : ::String, "OwnerAccount"

    define_shape_methods
  end

  class DiscoverInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains one `HttpInstanceSummary` for each
    # registered instance.
    member instances : ::Array(AWS::ServiceDiscovery::HttpInstanceSummary), "Instances"

    # The increasing revision associated to the response Instances list. If
    # a new instance is registered or deregistered, the `InstancesRevision`
    # updates. The health status updates don't update `InstancesRevision`.
    member instances_revision : ::Int64, "InstancesRevision"

    define_shape_methods
  end

  class DiscoverInstancesRevisionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The `HttpName` name of the namespace. The `HttpName` is found in the
    # `HttpProperties` member of the `Properties` member of the namespace.
    member namespace_name : ::String, "NamespaceName", required: true

    # **Required.**
    # The name of the service that you specified when you registered the
    # instance.
    member service_name : ::String, "ServiceName", required: true

    # The ID of the Amazon Web Services account that owns the namespace
    # associated with the instance, as specified in the namespace
    # `ResourceOwner` field. For instances associated with namespaces that
    # are shared with your account, you must specify an `OwnerAccount`. For
    # more information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member owner_account : ::String, "OwnerAccount"

    define_shape_methods
  end

  class DiscoverInstancesRevisionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The increasing revision associated to the response Instances list. If
    # a new instance is registered or deregistered, the `InstancesRevision`
    # updates. The health status updates don't update `InstancesRevision`.
    member instances_revision : ::Int64, "InstancesRevision"

    define_shape_methods
  end

  # A complex type that contains information about the Amazon Route 53 DNS
  # records that you want Cloud Map to create when you register an instance.
  class DnsConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array that contains one `DnsRecord` object for each Route 53 DNS
    # record that you want Cloud Map to create when you register an
    # instance.
    #
    # **Important:**
    #
    # The record type of a service specified in a `DnsRecord` object can't
    # be updated. To change a record type, you need to delete the service
    # and recreate it with a new `DnsConfig`.
    member dns_records : ::Array(AWS::ServiceDiscovery::DnsRecord), "DnsRecords", required: true

    # **Deprecated.** Top level attribute in request should be used to
    # reference namespace-id
    #
    # *Use NamespaceId in
    # [Service](https://docs.aws.amazon.com/cloud-map/latest/api/API_Service.html)
    # instead.*
    #
    # The ID of the namespace to use for DNS configuration.
    member namespace_id : ::String, "NamespaceId"

    # The routing policy that you want to apply to all Route 53 DNS records
    # that Cloud Map creates when you register an instance and specify this
    # service.
    #
    # **Note:**
    #
    # If you want to use this service to register instances that create
    # alias records, specify `WEIGHTED` for the routing policy.
    #
    # You can specify the following values:
    #
    # MULTIVALUE
    #
    # If you define a health check for the service and the health check is
    # healthy, Route 53 returns the applicable value for up to eight
    # instances.
    #
    # For example, suppose that the service includes configurations for one
    # `A` record and a health check. You use the service to register 10
    # instances. Route 53 responds to DNS queries with IP addresses for up
    # to eight healthy instances. If fewer than eight instances are healthy,
    # Route 53 responds to every DNS query with the IP addresses for all of
    # the healthy instances.
    #
    # If you don't define a health check for the service, Route 53 assumes
    # that all instances are healthy and returns the values for up to eight
    # instances.
    #
    # For more information about the multivalue routing policy, see
    # [Multivalue Answer
    # Routing](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html#routing-policy-multivalue)
    # in the *Route 53 Developer Guide*.
    #
    # WEIGHTED
    #
    # Route 53 returns the applicable value from one randomly selected
    # instance from among the instances that you registered using the same
    # service. Currently, all records have the same weight, so you can't
    # route more or less traffic to any instances.
    #
    # For example, suppose that the service includes configurations for one
    # `A` record and a health check. You use the service to register 10
    # instances. Route 53 responds to DNS queries with the IP address for
    # one randomly selected instance from among the healthy instances. If no
    # instances are healthy, Route 53 responds to DNS queries as if all of
    # the instances were healthy.
    #
    # If you don't define a health check for the service, Route 53 assumes
    # that all instances are healthy and returns the applicable value for
    # one randomly selected instance.
    #
    # For more information about the weighted routing policy, see [Weighted
    # Routing](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html#routing-policy-weighted)
    # in the *Route 53 Developer Guide*.
    member routing_policy : (AWS::ServiceDiscovery::RoutingPolicy | ::String), "RoutingPolicy", converter: AWS::ServiceDiscovery::Converters::RoutingPolicy

    define_shape_methods
  end

  # A complex type that contains information about changes to the Route 53
  # DNS records that Cloud Map creates when you register an instance.
  class DnsConfigChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array that contains one `DnsRecord` object for each Route 53
    # record that you want Cloud Map to create when you register an
    # instance.
    member dns_records : ::Array(AWS::ServiceDiscovery::DnsRecord), "DnsRecords", required: true

    define_shape_methods
  end

  # A complex type that contains the ID for the Route 53 hosted zone that
  # Cloud Map creates when you create a namespace.
  class DnsProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID for the Route 53 hosted zone that Cloud Map creates when you
    # create a namespace.
    member hosted_zone_id : ::String, "HostedZoneId"

    # Start of Authority (SOA) record for the hosted zone.
    member soa : AWS::ServiceDiscovery::SOA, "SOA"

    define_shape_methods
  end

  # A complex type that contains information about the Route 53 DNS records
  # that you want Cloud Map to create when you register an instance.
  class DnsRecord
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the resource, which indicates the type of value that
    # Route 53 returns in response to DNS queries. You can specify values
    # for `Type` in the following combinations:
    #
    # - **`A`**
    # - **`AAAA`**
    # - **`A`** and **`AAAA`**
    # - **`SRV`**
    # - **`CNAME`**
    #
    # If you want Cloud Map to create a Route 53 alias record when you
    # register an instance, specify `A` or `AAAA` for `Type`.
    #
    # You specify other settings, such as the IP address for `A` and `AAAA`
    # records, when you register an instance. For more information, see
    # [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html).
    #
    # The following values are supported:
    #
    # A
    #
    # Route 53 returns the IP address of the resource in IPv4 format, such
    # as 192.0.2.44.
    #
    # AAAA
    #
    # Route 53 returns the IP address of the resource in IPv6 format, such
    # as 2001:0db8:85a3:0000:0000:abcd:0001:2345.
    #
    # CNAME
    #
    # Route 53 returns the domain name of the resource, such as
    # www.example.com. Note the following:
    #
    # - You specify the domain name that you want to route traffic to when
    #   you register an instance. For more information, see
    #   [Attributes](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html#cloudmap-RegisterInstance-request-Attributes)
    #   in the topic
    #   [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html).
    # - You must specify `WEIGHTED` for the value of `RoutingPolicy`.
    # - You can't specify both `CNAME` for `Type` and settings for
    #   `HealthCheckConfig`. If you do, the request will fail with an
    #   `InvalidInput` error.
    #
    # SRV
    #
    # Route 53 returns the value for an `SRV` record. The value for an
    # `SRV` record uses the following values:
    #
    # `priority weight port service-hostname`
    #
    # Note the following about the values:
    #
    # - The values of `priority` and `weight` are both set to `1` and can't
    #   be changed.
    # - The value of `port` comes from the value that you specify for the
    #   `AWS_INSTANCE_PORT` attribute when you submit a
    #   [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html)
    #   request.
    # - The value of `service-hostname` is a concatenation of the following
    #   values: The value that you specify for `InstanceId` when you
    #   register an instance.
    # - The name of the service.
    # - The name of the namespace.
    #
    # For example, if the value of `InstanceId` is `test`, the name of the
    # service is `backend`, and the name of the namespace is `example.com`,
    # the value of `service-hostname` is the following:
    #
    # `test.backend.example.com`
    #
    # If you specify settings for an `SRV` record, note the following:
    #
    # - If you specify values for `AWS_INSTANCE_IPV4`, `AWS_INSTANCE_IPV6`,
    #   or both in the `RegisterInstance` request, Cloud Map automatically
    #   creates `A` and/or `AAAA` records that have the same name as the
    #   value of `service-hostname` in the `SRV` record. You can ignore
    #   these records.
    # - If you're using a system that requires a specific `SRV` format, such
    #   as HAProxy, see the
    #   [Name](https://docs.aws.amazon.com/cloud-map/latest/api/API_CreateService.html#cloudmap-CreateService-request-Name)
    #   element in the documentation about `CreateService` for information
    #   about how to specify the correct name format.
    member type_ : (AWS::ServiceDiscovery::RecordType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::RecordType, required: true

    # **Required.**
    # The amount of time, in seconds, that you want DNS resolvers to cache
    # the settings for this record.
    #
    # **Note:**
    #
    # Alias records don't include a TTL because Route 53 uses the TTL for
    # the Amazon Web Services resource that an alias record routes traffic
    # to. If you include the `AWS_ALIAS_DNS_NAME` attribute when you submit
    # a
    # [RegisterInstance](https://docs.aws.amazon.com/cloud-map/latest/api/API_RegisterInstance.html)
    # request, the `TTL` value is ignored. Always specify a TTL for the
    # service; you can use a service to register instances that create
    # either alias or non-alias records.
    member ttl : ::Int64, "TTL", required: true

    define_shape_methods
  end

  struct DuplicateRequestPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The ID of the operation that's already in progress.
    member duplicate_operation_id : ::String, "DuplicateOperationId"

    define_shape_methods
  end

  # The operation is already in progress.
  class DuplicateRequest < ServiceError
    cbor_error DuplicateRequestPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::FilterCondition, FilterCondition,
    {Eq, "EQ", ""},
    {In, "IN", ""},
    {Between, "BETWEEN", ""},
    {BeginsWith, "BEGINS_WITH", ""},
  )

  class GetInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that the instance
    # is associated with. For services created in a shared namespace,
    # specify the service ARN. For more information about shared namespaces,
    # see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # The ID of the instance that you want to get information about.
    member instance_id : ::String, "InstanceId", required: true

    define_shape_methods
  end

  class GetInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account that created the namespace
    # that contains the service that the instance is associated with. If
    # this isn't your account ID, it's the ID of the account that shared the
    # namespace with your account.
    member resource_owner : ::String, "ResourceOwner"

    # A complex type that contains information about a specified instance.
    member instance : AWS::ServiceDiscovery::Instance, "Instance"

    define_shape_methods
  end

  class GetInstancesHealthStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that the instance
    # is associated with. For services created in a shared namespace,
    # specify the service ARN. For more information about shared namespaces,
    # see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # An array that contains the IDs of all the instances that you want to
    # get the health status for.
    #
    # If you omit `Instances`, Cloud Map returns the health status for all
    # the instances that are associated with the specified service.
    #
    # **Note:**
    #
    # To get the IDs for the instances that you've registered by using a
    # specified service, submit a
    # [ListInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_ListInstances.html)
    # request.
    member instances : ::Array(::String), "Instances"

    # The maximum number of instances that you want Cloud Map to return in
    # the response to a `GetInstancesHealthStatus` request. If you don't
    # specify a value for `MaxResults`, Cloud Map returns up to 100
    # instances.
    member max_results : ::Int32, "MaxResults"

    # For the first `GetInstancesHealthStatus` request, omit this value.
    #
    # If more than `MaxResults` instances match the specified criteria, you
    # can submit another `GetInstancesHealthStatus` request to get the next
    # group of results. Specify the value of `NextToken` from the previous
    # response in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInstancesHealthStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains the IDs and the health status of the
    # instances that you specified in the `GetInstancesHealthStatus`
    # request.
    member status : ::Hash(::String, (AWS::ServiceDiscovery::HealthStatus | ::String)), "Status", converter: ::JSON::HashValueConverter(AWS::ServiceDiscovery::Converters::HealthStatus)

    # If more than `MaxResults` instances match the specified criteria, you
    # can submit another `GetInstancesHealthStatus` request to get the next
    # group of results. Specify the value of `NextToken` from the previous
    # response in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the namespace that you want to
    # get information about. For namespaces shared with your Amazon Web
    # Services account, specify the namespace ARN. For more information
    # about shared namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about the specified
    # namespace.
    member namespace : AWS::ServiceDiscovery::Namespace, "Namespace"

    define_shape_methods
  end

  class GetOperationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the operation that you want to get more information about.
    member operation_id : ::String, "OperationId", required: true

    # The ID of the Amazon Web Services account that owns the namespace
    # associated with the operation, as specified in the namespace
    # `ResourceOwner` field. For operations associated with namespaces that
    # are shared with your account, you must specify an `OwnerAccount`.
    member owner_account : ::String, "OwnerAccount"

    define_shape_methods
  end

  class GetOperationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about the operation.
    member operation : AWS::ServiceDiscovery::Operation, "Operation"

    define_shape_methods
  end

  class GetServiceAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # get attributes for. For services created in a namespace shared with
    # your Amazon Web Services account, specify the service ARN. For more
    # information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    define_shape_methods
  end

  class GetServiceAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains the service ARN and a list of attribute
    # key-value pairs associated with the service.
    member service_attributes : AWS::ServiceDiscovery::ServiceAttributes, "ServiceAttributes"

    define_shape_methods
  end

  class GetServiceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # get settings for. For services created by consumers in a shared
    # namespace, specify the service ARN. For more information about shared
    # namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetServiceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains information about the service.
    member service : AWS::ServiceDiscovery::Service, "Service"

    define_shape_methods
  end

  # *Public DNS and HTTP namespaces only.* A complex type that contains
  # settings for an optional health check. If you specify settings for a
  # health check, Cloud Map associates the health check with the records
  # that you specify in `DnsConfig`.
  #
  # **Important:**
  #
  # If you specify a health check configuration, you can specify either
  # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
  #
  # Health checks are basic Route 53 health checks that monitor an Amazon
  # Web Services endpoint. For information about pricing for health checks,
  # see [Amazon Route 53 Pricing](http://aws.amazon.com/route53/pricing/).
  #
  # Note the following about configuring health checks.
  #
  # A and AAAA records
  #
  # If `DnsConfig` includes configurations for both `A` and `AAAA` records,
  # Cloud Map creates a health check that uses the IPv4 address to check the
  # health of the resource. If the endpoint tthat's specified by the IPv4
  # address is unhealthy, Route 53 considers both the `A` and `AAAA`
  # records to be unhealthy.
  #
  # CNAME records
  #
  # You can't specify settings for `HealthCheckConfig` when the `DNSConfig`
  # includes `CNAME` for the value of `Type`. If you do, the `CreateService`
  # request will fail with an `InvalidInput` error.
  #
  # Request interval
  #
  # A Route 53 health checker in each health-checking Amazon Web Services
  # Region sends a health check request to an endpoint every 30 seconds. On
  # average, your endpoint receives a health check request about every two
  # seconds. However, health checkers don't coordinate with one another.
  # Therefore, you might sometimes see several requests in one second that's
  # followed by a few seconds with no health checks at all.
  #
  # Health checking regions
  #
  # Health checkers perform checks from all Route 53 health-checking
  # Regions. For a list of the current Regions, see
  # [Regions](https://docs.aws.amazon.com/Route53/latest/APIReference/API_HealthCheckConfig.html#Route53-Type-HealthCheckConfig-Regions).
  #
  # Alias records
  #
  # When you register an instance, if you include the `AWS_ALIAS_DNS_NAME`
  # attribute, Cloud Map creates a Route 53 alias record. Note the
  # following:
  #
  # - Route 53 automatically sets `EvaluateTargetHealth` to true for alias
  #   records. When `EvaluateTargetHealth` is true, the alias record
  #   inherits the health of the referenced Amazon Web Services resource.
  #   such as an ELB load balancer. For more information, see
  #   [EvaluateTargetHealth](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AliasTarget.html#Route53-Type-AliasTarget-EvaluateTargetHealth).
  # - If you include `HealthCheckConfig` and then use the service to
  #   register an instance that creates an alias record, Route 53 doesn't
  #   create the health check.
  #
  # Charges for health checks
  #
  # Health checks are basic Route 53 health checks that monitor an Amazon
  # Web Services endpoint. For information about pricing for health checks,
  # see [Amazon Route 53 Pricing](http://aws.amazon.com/route53/pricing/).
  class HealthCheckConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of health check that you want to create, which indicates how
    # Route 53 determines whether an endpoint is healthy.
    #
    # **Important:**
    #
    # You can't change the value of `Type` after you create a health check.
    #
    # You can create the following types of health checks:
    #
    # - **HTTP**: Route 53 tries to establish a TCP connection. If
    #   successful, Route 53 submits an HTTP request and waits for an HTTP
    #   status code of 200 or greater and less than 400.
    # - **HTTPS**: Route 53 tries to establish a TCP connection. If
    #   successful, Route 53 submits an HTTPS request and waits for an HTTP
    #   status code of 200 or greater and less than 400. If you specify
    #   HTTPS for the value of `Type`, the endpoint must support TLS v1.0 or
    #   later.
    # - **TCP**: Route 53 tries to establish a TCP connection. If you
    #   specify `TCP` for `Type`, don't specify a value for `ResourcePath`.
    #
    # For more information, see [How Route 53 Determines Whether an
    # Endpoint Is
    # Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # in the *Route 53 Developer Guide*.
    member type_ : (AWS::ServiceDiscovery::HealthCheckType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::HealthCheckType, required: true

    # The path that you want Route 53 to request when performing health
    # checks. The path can be any value that your endpoint returns an HTTP
    # status code of a 2xx or 3xx format for when the endpoint is healthy.
    # An example file is `/docs/route53-health-check.html`. Route 53
    # automatically adds the DNS name for the service. If you don't specify
    # a value for `ResourcePath`, the default value is `/`.
    #
    # If you specify `TCP` for `Type`, you must *not* specify a value for
    # `ResourcePath`.
    member resource_path : ::String, "ResourcePath"

    # The number of consecutive health checks that an endpoint must pass or
    # fail for Route 53 to change the current status of the endpoint from
    # unhealthy to healthy or the other way around. For more information,
    # see [How Route 53 Determines Whether an Endpoint Is
    # Healthy](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-failover-determining-health-of-endpoints.html)
    # in the *Route 53 Developer Guide*.
    member failure_threshold : ::Int32, "FailureThreshold"

    define_shape_methods
  end

  # A complex type that contains information about an optional custom health
  # check. A custom health check, which requires that you use a third-party
  # health checker to evaluate the health of your resources, is useful in
  # the following circumstances:
  #
  # - You can't use a health check that's defined by `HealthCheckConfig`
  #   because the resource isn't available over the internet. For example,
  #   you can use a custom health check when the instance is in an Amazon
  #   VPC. (To check the health of resources in a VPC, the health checker
  #   must also be in the VPC.)
  # - You want to use a third-party health checker regardless of where your
  #   resources are located.
  #
  # **Important:**
  #
  # If you specify a health check configuration, you can specify either
  # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
  #
  # To change the status of a custom health check, submit an
  # `UpdateInstanceCustomHealthStatus` request. Cloud Map doesn't monitor
  # the status of the resource, it just keeps a record of the status
  # specified in the most recent `UpdateInstanceCustomHealthStatus` request.
  #
  # Here's how custom health checks work:
  #
  # - You create a service.
  # - You register an instance.
  # - You configure a third-party health checker to monitor the resource
  #   that's associated with the new instance. Cloud Map doesn't check the
  #   health of the resource directly.
  # - The third-party health-checker determines that the resource is
  #   unhealthy and notifies your application.
  # - Your application submits an `UpdateInstanceCustomHealthStatus`
  #   request.
  # - Cloud Map waits for 30 seconds.
  # - If another `UpdateInstanceCustomHealthStatus` request doesn't arrive
  #   during that time to change the status back to healthy, Cloud Map stops
  #   routing traffic to the resource.
  class HealthCheckCustomConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Deprecated.** Configurable FailureThreshold of
    # HealthCheckCustomConfig is deprecated. It will always have value 1.
    #
    # **Important:**
    #
    # This parameter is no longer supported and is always set to 1. Cloud
    # Map waits for approximately 30 seconds after receiving an
    # `UpdateInstanceCustomHealthStatus` request before changing the status
    # of the service instance.
    #
    # The number of 30-second intervals that you want Cloud Map to wait
    # after receiving an `UpdateInstanceCustomHealthStatus` request before
    # it changes the health status of a service instance.
    #
    # Sending a second or subsequent `UpdateInstanceCustomHealthStatus`
    # request with the same value before 30 seconds has passed doesn't
    # accelerate the change. Cloud Map still waits `30` seconds after the
    # first request to make the change.
    member failure_threshold : ::Int32, "FailureThreshold"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::HealthCheckType, HealthCheckType,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
    {Tcp, "TCP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::HealthStatus, HealthStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::HealthStatusFilter, HealthStatusFilter,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {All, "ALL", ""},
    {HealthyOrElseAll, "HEALTHY_OR_ELSE_ALL", ""},
  )

  # In a response to a
  # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html)
  # request, `HttpInstanceSummary` contains information about one instance
  # that matches the values that you specified in the request.
  class HttpInstanceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of an instance that matches the values that you specified in
    # the request.
    member instance_id : ::String, "InstanceId"

    # The `HttpName` name of the namespace. It's found in the
    # `HttpProperties` member of the `Properties` member of the namespace.
    member namespace_name : ::String, "NamespaceName"

    # The name of the service that you specified when you registered the
    # instance.
    member service_name : ::String, "ServiceName"

    # If you configured health checking in the service, the current health
    # status of the service instance.
    member health_status : (AWS::ServiceDiscovery::HealthStatus | ::String), "HealthStatus", converter: AWS::ServiceDiscovery::Converters::HealthStatus

    # If you included any attributes when you registered the instance, the
    # values of those attributes.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods
  end

  # Updated properties for the HTTP namespace.
  class HttpNamespaceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An updated description for the HTTP namespace.
    member description : ::String, "Description", required: true

    define_shape_methods
  end

  # A complex type that contains the name of an HTTP namespace.
  class HttpProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of an HTTP namespace.
    member http_name : ::String, "HttpName"

    define_shape_methods
  end

  # A complex type that contains information about an instance that Cloud
  # Map creates when you submit a `RegisterInstance` request.
  class Instance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An identifier that you want to associate with the instance. Note the
    # following:
    #
    # - If the service that's specified by `ServiceId` includes settings for
    #   an `SRV` record, the value of `InstanceId` is automatically included
    #   as part of the value for the `SRV` record. For more information, see
    #   [DnsRecord >
    #   Type](https://docs.aws.amazon.com/cloud-map/latest/api/API_DnsRecord.html#cloudmap-Type-DnsRecord-Type).
    # - You can use this value to update an existing instance.
    # - To register a new instance, you must specify a value that's unique
    #   among instances that you register by using the same service.
    # - If you specify an existing `InstanceId` and `ServiceId`, Cloud Map
    #   updates the existing DNS records. If there's also an existing health
    #   check, Cloud Map deletes the old health check and creates a new one.
    #   The health check isn't deleted immediately, so it will still appear
    #   for a while if you submit a `ListHealthChecks` request, for example.
    member id : ::String, "Id", required: true

    # A unique string that identifies the request and that allows failed
    # `RegisterInstance` requests to be retried without the risk of
    # executing the operation twice. You must use a unique
    # `CreatorRequestId` string every time you submit a `RegisterInstance`
    # request if you're registering additional instances for the same
    # namespace and service. `CreatorRequestId` can be any unique string
    # (for example, a date/time stamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # A string map that contains the following information for the service
    # that you specify in `ServiceId`:
    #
    # - The attributes that apply to the records that are defined in the
    #   service.
    # - For each attribute, the applicable value.
    #
    # **Note:**
    #
    # Do not include sensitive information in the attributes if the
    # namespace is discoverable by public DNS queries.
    #
    # Supported attribute keys include the following:
    #
    # AWS_ALIAS_DNS_NAME
    #
    # If you want Cloud Map to create a Route 53 alias record that routes
    # traffic to an Elastic Load Balancing load balancer, specify the DNS
    # name that's associated with the load balancer. For information about
    # how to get the DNS name, see
    # [AliasTarget->DNSName](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AliasTarget.html#Route53-Type-AliasTarget-DNSName)
    # in the *Route 53 API Reference*.
    #
    # Note the following:
    #
    # - The configuration for the service that's specified by `ServiceId`
    #   must include settings for an `A` record, an `AAAA` record, or both.
    # - In the service that's specified by `ServiceId`, the value of
    #   `RoutingPolicy` must be `WEIGHTED`.
    # - If the service that's specified by `ServiceId` includes
    #   `HealthCheckConfig` settings, Cloud Map creates the health check,
    #   but it won't associate the health check with the alias record.
    # - Auto naming currently doesn't support creating alias records that
    #   route traffic to Amazon Web Services resources other than ELB load
    #   balancers.
    # - If you specify a value for `AWS_ALIAS_DNS_NAME`, don't specify
    #   values for any of the `AWS_INSTANCE` attributes.
    #
    # AWS_EC2_INSTANCE_ID
    #
    # *HTTP namespaces only.* The Amazon EC2 instance ID for the instance.
    # The `AWS_INSTANCE_IPV4` attribute contains the primary private IPv4
    # address.
    #
    # AWS_INIT_HEALTH_STATUS
    #
    # If the service configuration includes `HealthCheckCustomConfig`, you
    # can optionally use `AWS_INIT_HEALTH_STATUS` to specify the initial
    # status of the custom health check, `HEALTHY` or `UNHEALTHY`. If you
    # don't specify a value for `AWS_INIT_HEALTH_STATUS`, the initial status
    # is `HEALTHY`.
    #
    # AWS_INSTANCE_CNAME
    #
    # If the service configuration includes a `CNAME` record, the domain
    # name that you want Route 53 to return in response to DNS queries (for
    # example, `example.com`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `CNAME` record.
    #
    # AWS_INSTANCE_IPV4
    #
    # If the service configuration includes an `A` record, the IPv4 address
    # that you want Route 53 to return in response to DNS queries (for
    # example, `192.0.2.44`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `A` record. If the service includes settings
    # for an `SRV` record, you must specify a value for `AWS_INSTANCE_IPV4`,
    # `AWS_INSTANCE_IPV6`, or both.
    #
    # AWS_INSTANCE_IPV6
    #
    # If the service configuration includes an `AAAA` record, the IPv6
    # address that you want Route 53 to return in response to DNS queries
    # (for example, `2001:0db8:85a3:0000:0000:abcd:0001:2345`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `AAAA` record. If the service includes
    # settings for an `SRV` record, you must specify a value for
    # `AWS_INSTANCE_IPV4`, `AWS_INSTANCE_IPV6`, or both.
    #
    # AWS_INSTANCE_PORT
    #
    # If the service includes an `SRV` record, the value that you want
    # Route 53 to return for the port.
    #
    # If the service includes `HealthCheckConfig`, the port on the endpoint
    # that you want Route 53 to send requests to.
    #
    # This value is required if you specified settings for an `SRV` record
    # or a Route 53 health check when you created the service.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # The ID of the Amazon Web Services account that registered the
    # instance. If this isn't your account ID, it's the ID of the account
    # that shared the namespace with your account or the ID of another
    # account with which the namespace has been shared. For more information
    # about shared namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member created_by_account : ::String, "CreatedByAccount"

    define_shape_methods
  end

  struct InstanceNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # No instance exists with the specified ID, or the instance was recently
  # registered, and information about the instance hasn't propagated yet.
  class InstanceNotFound < ServiceError
    cbor_error InstanceNotFoundPayload, message: message
  end

  # A complex type that contains information about the instances that you
  # registered by using a specified service.
  class InstanceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID for an instance that you created by using a specified service.
    member id : ::String, "Id"

    # A string map that contains the following information:
    #
    # - The attributes that are associated with the instance.
    # - For each attribute, the applicable value.
    #
    # Supported attribute keys include the following:
    #
    # AWS_ALIAS_DNS_NAME
    #
    # For an alias record that routes traffic to an Elastic Load Balancing
    # load balancer, the DNS name that's associated with the load balancer.
    #
    # AWS_EC2_INSTANCE_ID (HTTP namespaces only)
    #
    # The Amazon EC2 instance ID for the instance. When the
    # `AWS_EC2_INSTANCE_ID` attribute is specified, then the
    # `AWS_INSTANCE_IPV4` attribute contains the primary private IPv4
    # address.
    #
    # AWS_INIT_HEALTH_STATUS
    #
    # If the service configuration includes `HealthCheckCustomConfig`, you
    # can optionally use `AWS_INIT_HEALTH_STATUS` to specify the initial
    # status of the custom health check, `HEALTHY` or `UNHEALTHY`. If you
    # don't specify a value for `AWS_INIT_HEALTH_STATUS`, the initial status
    # is `HEALTHY`.
    #
    # AWS_INSTANCE_CNAME
    #
    # For a `CNAME` record, the domain name that Route 53 returns in
    # response to DNS queries (for example, `example.com`).
    #
    # AWS_INSTANCE_IPV4
    #
    # For an `A` record, the IPv4 address that Route 53 returns in response
    # to DNS queries (for example, `192.0.2.44`).
    #
    # AWS_INSTANCE_IPV6
    #
    # For an `AAAA` record, the IPv6 address that Route 53 returns in
    # response to DNS queries (for example,
    # `2001:0db8:85a3:0000:0000:abcd:0001:2345`).
    #
    # AWS_INSTANCE_PORT
    #
    # For an `SRV` record, the value that Route 53 returns for the port. In
    # addition, if the service includes `HealthCheckConfig`, the port on the
    # endpoint that Route 53 sends requests to.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # The ID of the Amazon Web Services account that registered the
    # instance. If this isn't your account ID, it's the ID of the account
    # that shared the namespace with your account or the ID of another
    # account with which the namespace has been shared. For more information
    # about shared namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member created_by_account : ::String, "CreatedByAccount"

    define_shape_methods
  end

  struct InvalidInputPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more specified values aren't valid. For example, a required value
  # might be missing, a numeric value might be outside the allowed range, or
  # a string value might exceed length constraints.
  class InvalidInput < ServiceError
    cbor_error InvalidInputPayload, message: message
  end

  class ListInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # list instances for. For services created in a shared namespace,
    # specify the service ARN. For more information about shared namespaces,
    # see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # For the first `ListInstances` request, omit this value.
    #
    # If more than `MaxResults` instances match the specified criteria, you
    # can submit another `ListInstances` request to get the next group of
    # results. Specify the value of `NextToken` from the previous response
    # in the next request.
    member next_token : ::String, "NextToken"

    # The maximum number of instances that you want Cloud Map to return in
    # the response to a `ListInstances` request. If you don't specify a
    # value for `MaxResults`, Cloud Map returns up to 100 instances.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account that created the namespace
    # that contains the specified service. If this isn't your account ID,
    # it's the ID of the account that shared the namespace with your
    # account.
    member resource_owner : ::String, "ResourceOwner"

    # Summary information about the instances that are associated with the
    # specified service.
    member instances : ::Array(AWS::ServiceDiscovery::InstanceSummary), "Instances"

    # If more than `MaxResults` instances match the specified criteria, you
    # can submit another `ListInstances` request to get the next group of
    # results. Specify the value of `NextToken` from the previous response
    # in the next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNamespacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For the first `ListNamespaces` request, omit this value.
    #
    # If the response contains `NextToken`, submit another `ListNamespaces`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` namespaces and then filters them based on
    # the specified criteria. It's possible that no namespaces in the first
    # `MaxResults` namespaces matched the specified criteria but that
    # subsequent groups of `MaxResults` namespaces do contain namespaces
    # that match the criteria.
    member next_token : ::String, "NextToken"

    # The maximum number of namespaces that you want Cloud Map to return in
    # the response to a `ListNamespaces` request. If you don't specify a
    # value for `MaxResults`, Cloud Map returns up to 100 namespaces.
    member max_results : ::Int32, "MaxResults"

    # A complex type that contains specifications for the namespaces that
    # you want to list.
    #
    # If you specify more than one filter, a namespace must match all
    # filters to be returned by `ListNamespaces`.
    member filters : ::Array(AWS::ServiceDiscovery::NamespaceFilter), "Filters"

    define_shape_methods
  end

  class ListNamespacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that contains one `NamespaceSummary` object for each
    # namespace that matches the specified filter criteria.
    member namespaces : ::Array(AWS::ServiceDiscovery::NamespaceSummary), "Namespaces"

    # If the response contains `NextToken`, submit another `ListNamespaces`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` namespaces and then filters them based on
    # the specified criteria. It's possible that no namespaces in the first
    # `MaxResults` namespaces matched the specified criteria but that
    # subsequent groups of `MaxResults` namespaces do contain namespaces
    # that match the criteria.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOperationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For the first `ListOperations` request, omit this value.
    #
    # If the response contains `NextToken`, submit another `ListOperations`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` operations and then filters them based on
    # the specified criteria. It's possible that no operations in the first
    # `MaxResults` operations matched the specified criteria but that
    # subsequent groups of `MaxResults` operations do contain operations
    # that match the criteria.
    member next_token : ::String, "NextToken"

    # The maximum number of items that you want Cloud Map to return in the
    # response to a `ListOperations` request. If you don't specify a value
    # for `MaxResults`, Cloud Map returns up to 100 operations.
    member max_results : ::Int32, "MaxResults"

    # A complex type that contains specifications for the operations that
    # you want to list, for example, operations that you started between a
    # specified start date and end date.
    #
    # If you specify more than one filter, an operation must match all
    # filters to be returned by `ListOperations`.
    member filters : ::Array(AWS::ServiceDiscovery::OperationFilter), "Filters"

    define_shape_methods
  end

  class ListOperationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the operations that match the specified
    # criteria.
    member operations : ::Array(AWS::ServiceDiscovery::OperationSummary), "Operations"

    # If the response contains `NextToken`, submit another `ListOperations`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` operations and then filters them based on
    # the specified criteria. It's possible that no operations in the first
    # `MaxResults` operations matched the specified criteria but that
    # subsequent groups of `MaxResults` operations do contain operations
    # that match the criteria.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For the first `ListServices` request, omit this value.
    #
    # If the response contains `NextToken`, submit another `ListServices`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` services and then filters them based on
    # the specified criteria. It's possible that no services in the first
    # `MaxResults` services matched the specified criteria but that
    # subsequent groups of `MaxResults` services do contain services that
    # match the criteria.
    member next_token : ::String, "NextToken"

    # The maximum number of services that you want Cloud Map to return in
    # the response to a `ListServices` request. If you don't specify a value
    # for `MaxResults`, Cloud Map returns up to 100 services.
    member max_results : ::Int32, "MaxResults"

    # A complex type that contains specifications for the namespaces that
    # you want to list services for.
    #
    # If you specify more than one filter, an operation must match all
    # filters to be returned by `ListServices`.
    member filters : ::Array(AWS::ServiceDiscovery::ServiceFilter), "Filters"

    define_shape_methods
  end

  class ListServicesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that contains one `ServiceSummary` object for each service
    # that matches the specified filter criteria.
    member services : ::Array(AWS::ServiceDiscovery::ServiceSummary), "Services"

    # If the response contains `NextToken`, submit another `ListServices`
    # request to get the next group of results. Specify the value of
    # `NextToken` from the previous response in the next request.
    #
    # **Note:**
    #
    # Cloud Map gets `MaxResults` services and then filters them based on
    # the specified criteria. It's possible that no services in the first
    # `MaxResults` services matched the specified criteria but that
    # subsequent groups of `MaxResults` services do contain services that
    # match the criteria.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # retrieve tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags that are assigned to the resource.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags"

    define_shape_methods
  end

  # A complex type that contains information about a specified namespace.
  class Namespace
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of a namespace.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) that Cloud Map assigns to the namespace
    # when you create it.
    member arn : ::String, "Arn"

    # The ID of the Amazon Web Services account that created the namespace.
    # If this isn't your account ID, it's the ID of the account that shared
    # the namespace with your account. For more information about shared
    # namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member resource_owner : ::String, "ResourceOwner"

    # The name of the namespace, such as `example.com`.
    member name : ::String, "Name"

    # The type of the namespace. The methods for discovering instances
    # depends on the value that you specify:
    #
    # HTTP
    #
    # Instances can be discovered only programmatically, using the Cloud Map
    # `DiscoverInstances` API.
    #
    # DNS_PUBLIC
    #
    # Instances can be discovered using public DNS queries and using the
    # `DiscoverInstances` API.
    #
    # DNS_PRIVATE
    #
    # Instances can be discovered using DNS queries in VPCs and using the
    # `DiscoverInstances` API.
    member type_ : (AWS::ServiceDiscovery::NamespaceType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::NamespaceType

    # The description that you specify for the namespace when you create it.
    member description : ::String, "Description"

    # The number of services that are associated with the namespace.
    member service_count : ::Int32, "ServiceCount"

    # A complex type that contains information that's specific to the type
    # of the namespace.
    member properties : AWS::ServiceDiscovery::NamespaceProperties, "Properties"

    # The date that the namespace was created, in Unix date/time format and
    # Coordinated Universal Time (UTC). The value of `CreateDate` is
    # accurate to milliseconds. For example, the value `1516925490.087`
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # A unique string that identifies the request and that allows failed
    # requests to be retried without the risk of running an operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods
  end

  struct NamespaceAlreadyExistsPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The `CreatorRequestId` that was used to create the namespace.
    member creator_request_id : ::String, "CreatorRequestId"

    # The ID of the existing namespace.
    member namespace_id : ::String, "NamespaceId"

    define_shape_methods
  end

  # The namespace that you're trying to create already exists.
  class NamespaceAlreadyExists < ServiceError
    cbor_error NamespaceAlreadyExistsPayload, message: message
  end

  # A complex type that identifies the namespaces that you want to list. You
  # can choose to list public or private namespaces.
  class NamespaceFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the namespaces that you want to get using one of the
    # following.
    #
    # - `TYPE`: Gets the namespaces of the specified type.
    # - `NAME`: Gets the namespaces with the specified name.
    # - `HTTP_NAME`: Gets the namespaces with the specified HTTP name.
    # - `RESOURCE_OWNER`: Gets the namespaces created by your Amazon Web
    #   Services account or by other accounts. This can be used to filter
    #   for shared namespaces. For more information about shared namespaces,
    #   see [Cross-account Cloud Map namespace
    #   sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    #   in the *Cloud Map Developer Guide*.
    member name : (AWS::ServiceDiscovery::NamespaceFilterName | ::String), "Name", converter: AWS::ServiceDiscovery::Converters::NamespaceFilterName, required: true

    # **Required.**
    # Specify the values that are applicable to the value that you specify
    # for `Name`.
    #
    # - `TYPE`: Specify `HTTP`, `DNS_PUBLIC`, or `DNS_PRIVATE`.
    # - `NAME`: Specify the name of the namespace, which is found in
    #   `Namespace.Name`.
    # - `HTTP_NAME`: Specify the HTTP name of the namespace, which is found
    #   in `Namespace.Properties.HttpProperties.HttpName`.
    # - `RESOURCE_OWNER`: Specify one of `SELF` or `OTHER_ACCOUNTS`. `SELF`
    #   can be used to filter namespaces created by you and `OTHER_ACCOUNTS`
    #   can be used to filter namespaces shared with you that were created
    #   by other accounts.
    member values : ::Array(::String), "Values", required: true

    # Specify the operator that you want to use to determine whether a
    # namespace matches the specified value. Valid values for `Condition`
    # are one of the following.
    #
    # - `EQ`: When you specify `EQ` for `Condition`, you can specify only
    #   one value. `EQ` is supported for `TYPE`, `NAME`, `RESOURCE_OWNER`
    #   and `HTTP_NAME`. `EQ` is the default condition and can be omitted.
    # - `BEGINS_WITH`: When you specify `BEGINS_WITH` for `Condition`, you
    #   can specify only one value. `BEGINS_WITH` is supported for `TYPE`,
    #   `NAME`, and `HTTP_NAME`.
    member condition : (AWS::ServiceDiscovery::FilterCondition | ::String), "Condition", converter: AWS::ServiceDiscovery::Converters::FilterCondition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::NamespaceFilterName, NamespaceFilterName,
    {Type, "TYPE", ""},
    {Name, "NAME", ""},
    {HttpName, "HTTP_NAME", ""},
    {ResourceOwner, "RESOURCE_OWNER", ""},
  )

  struct NamespaceNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # No namespace exists with the specified ID.
  class NamespaceNotFound < ServiceError
    cbor_error NamespaceNotFoundPayload, message: message
  end

  # A complex type that contains information that's specific to the
  # namespace type.
  class NamespaceProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A complex type that contains the ID for the Route 53 hosted zone that
    # Cloud Map creates when you create a namespace.
    member dns_properties : AWS::ServiceDiscovery::DnsProperties, "DnsProperties"

    # A complex type that contains the name of an HTTP namespace.
    member http_properties : AWS::ServiceDiscovery::HttpProperties, "HttpProperties"

    define_shape_methods
  end

  # A complex type that contains information about a namespace.
  class NamespaceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the namespace.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) that Cloud Map assigns to the namespace
    # when you create it.
    member arn : ::String, "Arn"

    # The ID of the Amazon Web Services account that created the namespace.
    # If this isn't your account ID, it's the ID of the account that shared
    # the namespace with your account. For more information about shared
    # namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member resource_owner : ::String, "ResourceOwner"

    # The name of the namespace. When you create a namespace, Cloud Map
    # automatically creates a Route 53 hosted zone that has the same name
    # as the namespace.
    member name : ::String, "Name"

    # The type of the namespace, either public or private.
    member type_ : (AWS::ServiceDiscovery::NamespaceType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::NamespaceType

    # A description for the namespace.
    member description : ::String, "Description"

    # The number of services that were created using the namespace.
    member service_count : ::Int32, "ServiceCount"

    # The properties of the namespace.
    member properties : AWS::ServiceDiscovery::NamespaceProperties, "Properties"

    # The date and time that the namespace was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::NamespaceType, NamespaceType,
    {DnsPublic, "DNS_PUBLIC", ""},
    {DnsPrivate, "DNS_PRIVATE", ""},
    {Http, "HTTP", ""},
  )

  # A complex type that contains information about a specified operation.
  class Operation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the operation that you want to get information about.
    member id : ::String, "Id"

    # The ID of the Amazon Web Services account that owns the namespace
    # associated with the operation.
    member owner_account : ::String, "OwnerAccount"

    # The name of the operation that's associated with the specified ID.
    member type_ : (AWS::ServiceDiscovery::OperationType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::OperationType

    # The status of the operation. Values include the following:
    #
    # SUBMITTED
    #
    # This is the initial state that occurs immediately after you submit a
    # request.
    #
    # PENDING
    #
    # Cloud Map is performing the operation.
    #
    # SUCCESS
    #
    # The operation succeeded.
    #
    # FAIL
    #
    # The operation failed. For the failure reason, see `ErrorMessage`.
    member status : (AWS::ServiceDiscovery::OperationStatus | ::String), "Status", converter: AWS::ServiceDiscovery::Converters::OperationStatus

    # If the value of `Status` is `FAIL`, the reason that the operation
    # failed.
    member error_message : ::String, "ErrorMessage"

    # The code associated with `ErrorMessage`. Values for `ErrorCode`
    # include the following:
    #
    # - `ACCESS_DENIED`
    # - `CANNOT_CREATE_HOSTED_ZONE`
    # - `EXPIRED_TOKEN`
    # - `HOSTED_ZONE_NOT_FOUND`
    # - `INTERNAL_FAILURE`
    # - `INVALID_CHANGE_BATCH`
    # - `THROTTLED_REQUEST`
    member error_code : ::String, "ErrorCode"

    # The date and time that the request was submitted, in Unix date/time
    # format and Coordinated Universal Time (UTC). The value of `CreateDate`
    # is accurate to milliseconds. For example, the value `1516925490.087`
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the value of `Status` changed to the current
    # value, in Unix date/time format and Coordinated Universal Time (UTC).
    # The value of `UpdateDate` is accurate to milliseconds. For example,
    # the value `1516925490.087` represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member update_date : ::Time, "UpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # The name of the target entity that's associated with the operation:
    #
    # NAMESPACE
    #
    # The namespace ID is returned in the `ResourceId` property.
    #
    # SERVICE
    #
    # The service ID is returned in the `ResourceId` property.
    #
    # INSTANCE
    #
    # The instance ID is returned in the `ResourceId` property.
    member targets : ::Hash((AWS::ServiceDiscovery::OperationTargetType | ::String), ::String), "Targets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceDiscovery::OperationTargetType, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # A complex type that lets you select the operations that you want to
  # list.
  class OperationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the operations that you want to get:
    #
    # - **NAMESPACE_ID**: Gets operations related to specified namespaces.
    # - **SERVICE_ID**: Gets operations related to specified services.
    # - **STATUS**: Gets operations based on the status of the operations:
    #   `SUBMITTED`, `PENDING`, `SUCCEED`, or `FAIL`.
    # - **TYPE**: Gets specified types of operation.
    # - **UPDATE_DATE**: Gets operations that changed status during a
    #   specified date/time range.
    member name : (AWS::ServiceDiscovery::OperationFilterName | ::String), "Name", converter: AWS::ServiceDiscovery::Converters::OperationFilterName, required: true

    # **Required.**
    # Specify values that are applicable to the value that you specify for
    # `Name`:
    #
    # - **NAMESPACE_ID**: Specify one namespace ID.
    # - **SERVICE_ID**: Specify one service ID.
    # - **STATUS**: Specify one or more statuses: `SUBMITTED`, `PENDING`,
    #   `SUCCEED`, or `FAIL`.
    # - **TYPE**: Specify one or more of the following types:
    #   `CREATE_NAMESPACE`, `DELETE_NAMESPACE`, `UPDATE_SERVICE`,
    #   `REGISTER_INSTANCE`, or `DEREGISTER_INSTANCE`.
    # - **UPDATE_DATE**: Specify a start date and an end date in Unix
    #   date/time format and Coordinated Universal Time (UTC). The start
    #   date must be the first value.
    member values : ::Array(::String), "Values", required: true

    # The operator that you want to use to determine whether an operation
    # matches the specified value. Valid values for condition include:
    #
    # - `EQ`: When you specify `EQ` for the condition, you can specify only
    #   one value. `EQ` is supported for `NAMESPACE_ID`, `SERVICE_ID`,
    #   `STATUS`, and `TYPE`. `EQ` is the default condition and can be
    #   omitted.
    # - `IN`: When you specify `IN` for the condition, you can specify a
    #   list of one or more values. `IN` is supported for `STATUS` and
    #   `TYPE`. An operation must match one of the specified values to be
    #   returned in the response.
    # - `BETWEEN`: Specify a start date and an end date in Unix date/time
    #   format and Coordinated Universal Time (UTC). The start date must be
    #   the first value. `BETWEEN` is supported for `UPDATE_DATE`.
    member condition : (AWS::ServiceDiscovery::FilterCondition | ::String), "Condition", converter: AWS::ServiceDiscovery::Converters::FilterCondition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::OperationFilterName, OperationFilterName,
    {NamespaceId, "NAMESPACE_ID", ""},
    {ServiceId, "SERVICE_ID", ""},
    {Status, "STATUS", ""},
    {Type, "TYPE", ""},
    {UpdateDate, "UPDATE_DATE", ""},
  )

  struct OperationNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # No operation exists with the specified ID.
  class OperationNotFound < ServiceError
    cbor_error OperationNotFoundPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::OperationStatus, OperationStatus,
    {Submitted, "SUBMITTED", ""},
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Fail, "FAIL", ""},
  )

  # A complex type that contains information about an operation that matches
  # the criteria that you specified in a
  # [ListOperations](https://docs.aws.amazon.com/cloud-map/latest/api/API_ListOperations.html)
  # request.
  class OperationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID for an operation.
    member id : ::String, "Id"

    # The status of the operation. Values include the following:
    #
    # - **SUBMITTED**: This is the initial state immediately after you
    #   submit a request.
    # - **PENDING**: Cloud Map is performing the operation.
    # - **SUCCESS**: The operation succeeded.
    # - **FAIL**: The operation failed. For the failure reason, see
    #   `ErrorMessage`.
    member status : (AWS::ServiceDiscovery::OperationStatus | ::String), "Status", converter: AWS::ServiceDiscovery::Converters::OperationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::OperationTargetType, OperationTargetType,
    {Namespace, "NAMESPACE", ""},
    {Service, "SERVICE", ""},
    {Instance, "INSTANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::OperationType, OperationType,
    {CreateNamespace, "CREATE_NAMESPACE", ""},
    {DeleteNamespace, "DELETE_NAMESPACE", ""},
    {UpdateNamespace, "UPDATE_NAMESPACE", ""},
    {UpdateService, "UPDATE_SERVICE", ""},
    {RegisterInstance, "REGISTER_INSTANCE", ""},
    {DeregisterInstance, "DEREGISTER_INSTANCE", ""},
  )

  # Updated properties for the private DNS namespace.
  class PrivateDnsNamespaceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An updated description for the private DNS namespace.
    member description : ::String, "Description"

    # Properties to be updated in the private DNS namespace.
    member properties : AWS::ServiceDiscovery::PrivateDnsNamespacePropertiesChange, "Properties"

    define_shape_methods
  end

  # DNS properties for the private DNS namespace.
  class PrivateDnsNamespaceProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # DNS properties for the private DNS namespace.
    member dns_properties : AWS::ServiceDiscovery::PrivateDnsPropertiesMutable, "DnsProperties", required: true

    define_shape_methods
  end

  # Updated properties for the private DNS namespace.
  class PrivateDnsNamespacePropertiesChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Updated DNS properties for the private DNS namespace.
    member dns_properties : AWS::ServiceDiscovery::PrivateDnsPropertiesMutableChange, "DnsProperties", required: true

    define_shape_methods
  end

  # DNS properties for the private DNS namespace.
  class PrivateDnsPropertiesMutable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Fields for the Start of Authority (SOA) record for the hosted zone for
    # the private DNS namespace.
    member soa : AWS::ServiceDiscovery::SOA, "SOA", required: true

    define_shape_methods
  end

  # Updated DNS properties for the private DNS namespace.
  class PrivateDnsPropertiesMutableChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Updated fields for the Start of Authority (SOA) record for the hosted
    # zone for the private DNS namespace.
    member soa : AWS::ServiceDiscovery::SOAChange, "SOA", required: true

    define_shape_methods
  end

  # Updated properties for the public DNS namespace.
  class PublicDnsNamespaceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An updated description for the public DNS namespace.
    member description : ::String, "Description"

    # Properties to be updated in the public DNS namespace.
    member properties : AWS::ServiceDiscovery::PublicDnsNamespacePropertiesChange, "Properties"

    define_shape_methods
  end

  # DNS properties for the public DNS namespace.
  class PublicDnsNamespaceProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # DNS properties for the public DNS namespace.
    member dns_properties : AWS::ServiceDiscovery::PublicDnsPropertiesMutable, "DnsProperties", required: true

    define_shape_methods
  end

  # Updated properties for the public DNS namespace.
  class PublicDnsNamespacePropertiesChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Updated DNS properties for the hosted zone for the public DNS
    # namespace.
    member dns_properties : AWS::ServiceDiscovery::PublicDnsPropertiesMutableChange, "DnsProperties", required: true

    define_shape_methods
  end

  # DNS properties for the public DNS namespace.
  class PublicDnsPropertiesMutable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Start of Authority (SOA) record for the hosted zone for the public DNS
    # namespace.
    member soa : AWS::ServiceDiscovery::SOA, "SOA", required: true

    define_shape_methods
  end

  # Updated DNS properties for the public DNS namespace.
  class PublicDnsPropertiesMutableChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Updated fields for the Start of Authority (SOA) record for the hosted
    # zone for the public DNS namespace.
    member soa : AWS::ServiceDiscovery::SOAChange, "SOA", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::RecordType, RecordType,
    {Srv, "SRV", ""},
    {A, "A", ""},
    {Aaaa, "AAAA", ""},
    {Cname, "CNAME", ""},
  )

  class RegisterInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # use for settings for the instance. For services created in a shared
    # namespace, specify the service ARN. For more information about shared
    # namespaces, see [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # An identifier that you want to associate with the instance. Note the
    # following:
    #
    # - If the service that's specified by `ServiceId` includes settings for
    #   an `SRV` record, the value of `InstanceId` is automatically included
    #   as part of the value for the `SRV` record. For more information, see
    #   [DnsRecord >
    #   Type](https://docs.aws.amazon.com/cloud-map/latest/api/API_DnsRecord.html#cloudmap-Type-DnsRecord-Type).
    # - You can use this value to update an existing instance.
    # - To register a new instance, you must specify a value that's unique
    #   among instances that you register by using the same service.
    # - If you specify an existing `InstanceId` and `ServiceId`, Cloud Map
    #   updates the existing DNS records, if any. If there's also an
    #   existing health check, Cloud Map deletes the old health check and
    #   creates a new one. The health check isn't deleted immediately, so it
    #   will still appear for a while if you submit a `ListHealthChecks`
    #   request, for example.
    #
    # **Note:**
    #
    # Do not include sensitive information in `InstanceId` if the namespace
    # is discoverable by public DNS queries and any `Type` member of
    # `DnsRecord` for the service contains `SRV` because the `InstanceId` is
    # discoverable by public DNS queries.
    member instance_id : ::String, "InstanceId", required: true

    # A unique string that identifies the request and that allows failed
    # `RegisterInstance` requests to be retried without the risk of
    # executing the operation twice. You must use a unique
    # `CreatorRequestId` string every time you submit a `RegisterInstance`
    # request if you're registering additional instances for the same
    # namespace and service. `CreatorRequestId` can be any unique string
    # (for example, a date/time stamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # **Required.**
    # A string map that contains the following information for the service
    # that you specify in `ServiceId`:
    #
    # - The attributes that apply to the records that are defined in the
    #   service.
    # - For each attribute, the applicable value.
    #
    # **Important:**
    #
    # Do not include sensitive information in the attributes if the
    # namespace is discoverable by public DNS queries.
    #
    # The following are the supported attribute keys.
    #
    # AWS_ALIAS_DNS_NAME
    #
    # If you want Cloud Map to create an Amazon Route 53 alias record that
    # routes traffic to an Elastic Load Balancing load balancer, specify the
    # DNS name that's associated with the load balancer. For information
    # about how to get the DNS name, see "DNSName" in the topic
    # [AliasTarget](https://docs.aws.amazon.com/Route53/latest/APIReference/API_AliasTarget.html)
    # in the *Route 53 API Reference*.
    #
    # Note the following:
    #
    # - The configuration for the service that's specified by `ServiceId`
    #   must include settings for an `A` record, an `AAAA` record, or both.
    # - In the service that's specified by `ServiceId`, the value of
    #   `RoutingPolicy` must be `WEIGHTED`.
    # - If the service that's specified by `ServiceId` includes
    #   `HealthCheckConfig` settings, Cloud Map will create the Route 53
    #   health check, but it doesn't associate the health check with the
    #   alias record.
    # - Cloud Map currently doesn't support creating alias records that
    #   route traffic to Amazon Web Services resources other than Elastic
    #   Load Balancing load balancers.
    # - If you specify a value for `AWS_ALIAS_DNS_NAME`, don't specify
    #   values for any of the `AWS_INSTANCE` attributes.
    # - The `AWS_ALIAS_DNS_NAME` is not supported in the GovCloud (US)
    #   Regions.
    #
    # AWS_EC2_INSTANCE_ID
    #
    # *HTTP namespaces only.* The Amazon EC2 instance ID for the instance.
    # If the `AWS_EC2_INSTANCE_ID` attribute is specified, then the only
    # other attribute that can be specified is `AWS_INIT_HEALTH_STATUS`.
    # When the `AWS_EC2_INSTANCE_ID` attribute is specified, then the
    # `AWS_INSTANCE_IPV4` attribute will be filled out with the primary
    # private IPv4 address.
    #
    # AWS_INIT_HEALTH_STATUS
    #
    # If the service configuration includes `HealthCheckCustomConfig`, you
    # can optionally use `AWS_INIT_HEALTH_STATUS` to specify the initial
    # status of the custom health check, `HEALTHY` or `UNHEALTHY`. If you
    # don't specify a value for `AWS_INIT_HEALTH_STATUS`, the initial status
    # is `HEALTHY`.
    #
    # AWS_INSTANCE_CNAME
    #
    # If the service configuration includes a `CNAME` record, the domain
    # name that you want Route 53 to return in response to DNS queries (for
    # example, `example.com`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `CNAME` record.
    #
    # AWS_INSTANCE_IPV4
    #
    # If the service configuration includes an `A` record, the IPv4 address
    # that you want Route 53 to return in response to DNS queries (for
    # example, `192.0.2.44`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `A` record. If the service includes settings
    # for an `SRV` record, you must specify a value for `AWS_INSTANCE_IPV4`,
    # `AWS_INSTANCE_IPV6`, or both.
    #
    # AWS_INSTANCE_IPV6
    #
    # If the service configuration includes an `AAAA` record, the IPv6
    # address that you want Route 53 to return in response to DNS queries
    # (for example, `2001:0db8:85a3:0000:0000:abcd:0001:2345`).
    #
    # This value is required if the service specified by `ServiceId`
    # includes settings for an `AAAA` record. If the service includes
    # settings for an `SRV` record, you must specify a value for
    # `AWS_INSTANCE_IPV4`, `AWS_INSTANCE_IPV6`, or both.
    #
    # AWS_INSTANCE_PORT
    #
    # If the service includes an `SRV` record, the value that you want
    # Route 53 to return for the port.
    #
    # If the service includes `HealthCheckConfig`, the port on the endpoint
    # that you want Route 53 to send requests to.
    #
    # This value is required if you specified settings for an `SRV` record
    # or a Route 53 health check when you created the service.
    #
    # Custom attributes
    #
    # You can add up to 30 custom attributes. For each key-value pair, the
    # maximum length of the attribute name is 255 characters, and the
    # maximum length of the attribute value is 1,024 characters. The total
    # size of all provided attributes (sum of all keys and values) must not
    # exceed 5,000 characters.
    member attributes : ::Hash(::String, ::String), "Attributes", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  struct RequestLimitExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation can't be completed because you've reached the quota for
  # the number of requests. For more information, see [Cloud Map API request
  # throttling
  # quota](https://docs.aws.amazon.com/cloud-map/latest/dg/throttling.html)
  # in the *Cloud Map Developer Guide*.
  class RequestLimitExceeded < ServiceError
    cbor_error RequestLimitExceededPayload, message: message
  end

  struct ResourceInUsePayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource can't be deleted because it contains other
  # resources. For example, you can't delete a service that contains any
  # instances.
  class ResourceInUse < ServiceError
    cbor_error ResourceInUsePayload, message: message
  end

  struct ResourceLimitExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource can't be created because you've reached the quota on the
  # number of resources.
  class ResourceLimitExceeded < ServiceError
    cbor_error ResourceLimitExceededPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation can't be completed because the resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::RoutingPolicy, RoutingPolicy,
    {Multivalue, "MULTIVALUE", ""},
    {Weighted, "WEIGHTED", ""},
  )

  # Start of Authority (SOA) properties for a public or private DNS
  # namespace.
  class SOA
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The time to live (TTL) for purposes of negative caching.
    member ttl : ::Int64, "TTL", required: true

    define_shape_methods
  end

  # Updated Start of Authority (SOA) properties for a public or private DNS
  # namespace.
  class SOAChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The updated time to live (TTL) for purposes of negative caching.
    member ttl : ::Int64, "TTL", required: true

    define_shape_methods
  end

  # A complex type that contains information about the specified service.
  class Service
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID that Cloud Map assigned to the service when you created it.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) that Cloud Map assigns to the service
    # when you create it.
    member arn : ::String, "Arn"

    # The ID of the Amazon Web Services account that created the namespace
    # with which the service is associated. If this isn't your account ID,
    # it is the ID of the account that shared the namespace with your
    # account. For more information about shared namespaces, see
    # [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member resource_owner : ::String, "ResourceOwner"

    # The name of the service.
    member name : ::String, "Name"

    # The ID of the namespace that was used to create the service.
    member namespace_id : ::String, "NamespaceId"

    # The description of the service.
    member description : ::String, "Description"

    # The number of instances that are currently associated with the
    # service. Instances that were previously associated with the service
    # but that are deleted aren't included in the count. The count might not
    # reflect pending registrations and deregistrations.
    member instance_count : ::Int32, "InstanceCount"

    # A complex type that contains information about the Route 53 DNS
    # records that you want Cloud Map to create when you register an
    # instance.
    #
    # **Important:**
    #
    # The record types of a service can only be changed by deleting the
    # service and recreating it with a new `Dnsconfig`.
    member dns_config : AWS::ServiceDiscovery::DnsConfig, "DnsConfig"

    # Describes the systems that can be used to discover the service
    # instances.
    #
    # DNS_HTTP
    #
    # The service instances can be discovered using either DNS queries or
    # the `DiscoverInstances` API operation.
    #
    # HTTP
    #
    # The service instances can only be discovered using the
    # `DiscoverInstances` API operation.
    #
    # DNS
    #
    # Reserved.
    member type_ : (AWS::ServiceDiscovery::ServiceType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::ServiceType

    # *Public DNS and HTTP namespaces only.* A complex type that contains
    # settings for an optional health check. If you specify settings for a
    # health check, Cloud Map associates the health check with the records
    # that you specify in `DnsConfig`.
    #
    # For information about the charges for health checks, see [Amazon
    # Route 53 Pricing](http://aws.amazon.com/route53/pricing/).
    member health_check_config : AWS::ServiceDiscovery::HealthCheckConfig, "HealthCheckConfig"

    # A complex type that contains information about an optional custom
    # health check.
    #
    # **Important:**
    #
    # If you specify a health check configuration, you can specify either
    # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
    member health_check_custom_config : AWS::ServiceDiscovery::HealthCheckCustomConfig, "HealthCheckCustomConfig"

    # The date and time that the service was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreateDate` is
    # accurate to milliseconds. For example, the value `1516925490.087`
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # A unique string that identifies the request and that allows failed
    # requests to be retried without the risk of running the operation
    # twice. `CreatorRequestId` can be any unique string (for example, a
    # date/timestamp).
    member creator_request_id : ::String, "CreatorRequestId"

    # The ID of the Amazon Web Services account that created the service. If
    # this isn't your account ID, it is the ID of account of the namespace
    # owner or of another account with which the namespace has been shared.
    # For more information about shared namespaces, see [Cross-account Cloud
    # Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member created_by_account : ::String, "CreatedByAccount"

    define_shape_methods
  end

  struct ServiceAlreadyExistsPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The `CreatorRequestId` that was used to create the service.
    member creator_request_id : ::String, "CreatorRequestId"

    # The ID of the existing service.
    member service_id : ::String, "ServiceId"

    # The ARN of the existing service.
    member service_arn : ::String, "ServiceArn"

    define_shape_methods
  end

  # The service can't be created because a service with the same name
  # already exists.
  class ServiceAlreadyExists < ServiceError
    cbor_error ServiceAlreadyExistsPayload, message: message
  end

  # A complex type that contains information about attributes associated
  # with a specific service.
  class ServiceAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the service that the attributes are associated with.
    member service_arn : ::String, "ServiceArn"

    # The ID of the Amazon Web Services account that created the namespace
    # with which the service is associated. If this isn't your account ID,
    # it is the ID of the account that shared the namespace with your
    # account. For more information about shared namespaces, see
    # [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member resource_owner : ::String, "ResourceOwner"

    # A string map that contains the following information for the service
    # that you specify in `ServiceArn`:
    #
    # - The attributes that apply to the service.
    # - For each attribute, the applicable value.
    #
    # You can specify a total of 30 attributes.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods
  end

  struct ServiceAttributesLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The attribute can't be added to the service because you've exceeded the
  # quota for the number of attributes you can add to a service.
  class ServiceAttributesLimitExceededException < ServiceError
    cbor_error ServiceAttributesLimitExceededExceptionPayload, message: message
  end

  # A complex type that contains changes to an existing service.
  class ServiceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A description for the service.
    member description : ::String, "Description"

    # Information about the Route 53 DNS records that you want Cloud Map to
    # create when you register an instance.
    member dns_config : AWS::ServiceDiscovery::DnsConfigChange, "DnsConfig"

    # *Public DNS and HTTP namespaces only.* Settings for an optional health
    # check. If you specify settings for a health check, Cloud Map
    # associates the health check with the records that you specify in
    # `DnsConfig`.
    member health_check_config : AWS::ServiceDiscovery::HealthCheckConfig, "HealthCheckConfig"

    define_shape_methods
  end

  # A complex type that lets you specify the namespaces that you want to
  # list services for.
  class ServiceFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the services that you want to get using one of the following.
    #
    # - `NAMESPACE_ID`: Gets the services associated with the specified
    #   namespace.
    # - `RESOURCE_OWNER`: Gets the services associated with the namespaces
    #   created by your Amazon Web Services account or by other accounts.
    #   This can be used to filter for services created in a shared
    #   namespace. For more information about shared namespaces, see
    #   [Cross-account Cloud Map namespace
    #   sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    #   in the *Cloud Map Developer Guide*.
    member name : (AWS::ServiceDiscovery::ServiceFilterName | ::String), "Name", converter: AWS::ServiceDiscovery::Converters::ServiceFilterName, required: true

    # **Required.**
    # The values that are applicable to the value that you specify for
    # `Condition` to filter the list of services.
    #
    # - **NAMESPACE_ID**: Specify one namespace ID or ARN. Specify the
    #   namespace ARN for namespaces that are shared with your Amazon Web
    #   Services account.
    # - **RESOURCE_OWNER**: Specify one of `SELF` or `OTHER_ACCOUNTS`.
    #   `SELF` can be used to filter services associated with namespaces
    #   created by you and `OTHER_ACCOUNTS` can be used to filter services
    #   associated with namespaces that were shared with you.
    member values : ::Array(::String), "Values", required: true

    # The operator that you want to use to determine whether a service is
    # returned by `ListServices`. Valid values for `Condition` include the
    # following:
    #
    # - `EQ`: When you specify `EQ`, specify one value. `EQ` is the default
    #   condition and can be omitted.
    member condition : (AWS::ServiceDiscovery::FilterCondition | ::String), "Condition", converter: AWS::ServiceDiscovery::Converters::FilterCondition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::ServiceFilterName, ServiceFilterName,
    {NamespaceId, "NAMESPACE_ID", ""},
    {ResourceOwner, "RESOURCE_OWNER", ""},
  )

  struct ServiceNotFoundPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # No service exists with the specified ID.
  class ServiceNotFound < ServiceError
    cbor_error ServiceNotFoundPayload, message: message
  end

  # A complex type that contains information about a specified service.
  class ServiceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID that Cloud Map assigned to the service when you created it.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) that Cloud Map assigns to the service
    # when you create it.
    member arn : ::String, "Arn"

    # The ID of the Amazon Web Services account that created the namespace
    # with which the service is associated. If this isn't your account ID,
    # it is the ID of the account that shared the namespace with your
    # account. For more information about shared namespaces, see
    # [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member resource_owner : ::String, "ResourceOwner"

    # The name of the service.
    member name : ::String, "Name"

    # Describes the systems that can be used to discover the service
    # instances.
    #
    # DNS_HTTP
    #
    # The service instances can be discovered using either DNS queries or
    # the `DiscoverInstances` API operation.
    #
    # HTTP
    #
    # The service instances can only be discovered using the
    # `DiscoverInstances` API operation.
    #
    # DNS
    #
    # Reserved.
    member type_ : (AWS::ServiceDiscovery::ServiceType | ::String), "Type", converter: AWS::ServiceDiscovery::Converters::ServiceType

    # The description that you specify when you create the service.
    member description : ::String, "Description"

    # The number of instances that are currently associated with the
    # service. Instances that were previously associated with the service
    # but that are deleted aren't included in the count. The count might not
    # reflect pending registrations and deregistrations.
    member instance_count : ::Int32, "InstanceCount"

    # Information about the Route 53 DNS records that you want Cloud Map to
    # create when you register an instance.
    member dns_config : AWS::ServiceDiscovery::DnsConfig, "DnsConfig"

    # *Public DNS and HTTP namespaces only.* Settings for an optional health
    # check. If you specify settings for a health check, Cloud Map
    # associates the health check with the records that you specify in
    # `DnsConfig`.
    member health_check_config : AWS::ServiceDiscovery::HealthCheckConfig, "HealthCheckConfig"

    # Information about an optional custom health check. A custom health
    # check, which requires that you use a third-party health checker to
    # evaluate the health of your resources, is useful in the following
    # circumstances:
    #
    # - You can't use a health check that's defined by `HealthCheckConfig`
    #   because the resource isn't available over the internet. For example,
    #   you can use a custom health check when the instance is in an Amazon
    #   VPC. (To check the health of resources in a VPC, the health checker
    #   must also be in the VPC.)
    # - You want to use a third-party health checker regardless of where
    #   your resources are located.
    #
    # **Important:**
    #
    # If you specify a health check configuration, you can specify either
    # `HealthCheckCustomConfig` or `HealthCheckConfig` but not both.
    member health_check_custom_config : AWS::ServiceDiscovery::HealthCheckCustomConfig, "HealthCheckCustomConfig"

    # The date and time that the service was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the Amazon Web Services account that created the service. If
    # this isn't your account ID, it is the account ID of the namespace
    # owner or of another account with which the namespace has been shared.
    # For more information about shared namespaces, see [Cross-account Cloud
    # Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member created_by_account : ::String, "CreatedByAccount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::ServiceType, ServiceType,
    {Http, "HTTP", ""},
    {DnsHttp, "DNS_HTTP", ""},
    {Dns, "DNS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceDiscovery::ServiceTypeOption, ServiceTypeOption,
    {Http, "HTTP", ""},
  )

  # A custom key-value pair that's associated with a resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key identifier, or name, of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The string value that's associated with the key of the tag. You can
    # set the value of a tag to an empty string, but you can't set the value
    # of a tag to null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # retrieve tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags to add to the specified resource. Specifying the tag key is
    # required. You can set the value of a tag to an empty string, but you
    # can't set the value of a tag to null.
    member tags : ::Array(AWS::ServiceDiscovery::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The name of the resource.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The list of tags on the resource is over the quota. The maximum number
  # of tags that can be applied to a resource is 50.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # retrieve tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag keys to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateHttpNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the namespace that you want to
    # update.
    member id : ::String, "Id", required: true

    # A unique string that identifies the request and that allows failed
    # `UpdateHttpNamespace` requests to be retried without the risk of
    # running the operation twice. `UpdaterRequestId` can be any unique
    # string (for example, a date/timestamp).
    member updater_request_id : ::String, "UpdaterRequestId"

    # **Required.**
    # Updated properties for the the HTTP namespace.
    member namespace : AWS::ServiceDiscovery::HttpNamespaceChange, "Namespace", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @updater_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateHttpNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class UpdateInstanceCustomHealthStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that includes the
    # configuration for the custom health check that you want to change the
    # status for. For services created in a shared namespace, specify the
    # service ARN. For more information about shared namespaces, see
    # [Cross-account Cloud Map namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # The ID of the instance that you want to change the health status for.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The new status of the instance, `HEALTHY` or `UNHEALTHY`.
    member status : (AWS::ServiceDiscovery::CustomHealthStatus | ::String), "Status", converter: AWS::ServiceDiscovery::Converters::CustomHealthStatus, required: true

    define_shape_methods
  end

  class UpdatePrivateDnsNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the namespace that you want to
    # update.
    member id : ::String, "Id", required: true

    # A unique string that identifies the request and that allows failed
    # `UpdatePrivateDnsNamespace` requests to be retried without the risk of
    # running the operation twice. `UpdaterRequestId` can be any unique
    # string (for example, a date/timestamp).
    member updater_request_id : ::String, "UpdaterRequestId"

    # **Required.**
    # Updated properties for the private DNS namespace.
    member namespace : AWS::ServiceDiscovery::PrivateDnsNamespaceChange, "Namespace", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @updater_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePrivateDnsNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class UpdatePublicDnsNamespaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the namespace being updated.
    member id : ::String, "Id", required: true

    # A unique string that identifies the request and that allows failed
    # `UpdatePublicDnsNamespace` requests to be retried without the risk of
    # running the operation twice. `UpdaterRequestId` can be any unique
    # string (for example, a date/timestamp).
    member updater_request_id : ::String, "UpdaterRequestId"

    # **Required.**
    # Updated properties for the public DNS namespace.
    member namespace : AWS::ServiceDiscovery::PublicDnsNamespaceChange, "Namespace", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @updater_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePublicDnsNamespaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class UpdateServiceAttributesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # update. For services created in a namespace shared with your Amazon
    # Web Services account, specify the service ARN.
    member service_id : ::String, "ServiceId", required: true

    # **Required.**
    # A string map that contains attribute key-value pairs.
    member attributes : ::Hash(::String, ::String), "Attributes", required: true

    define_shape_methods
  end

  class UpdateServiceAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateServiceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the service that you want to
    # update. If the namespace associated with the service is shared with
    # your Amazon Web Services account, specify the service ARN. For more
    # information about shared namespaces, see [Cross-account Cloud Map
    # namespace
    # sharing](https://docs.aws.amazon.com/cloud-map/latest/dg/sharing-namespaces.html)
    # in the *Cloud Map Developer Guide*
    member id : ::String, "Id", required: true

    # **Required.**
    # A complex type that contains the new settings for the service. You can
    # specify a maximum of 30 attributes (key-value pairs).
    member service : AWS::ServiceDiscovery::ServiceChange, "Service", required: true

    define_shape_methods
  end

  class UpdateServiceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A value that you can use to determine whether the request completed
    # successfully. To get the status of the operation, see
    # [GetOperation](https://docs.aws.amazon.com/cloud-map/latest/api/API_GetOperation.html).
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end
end
