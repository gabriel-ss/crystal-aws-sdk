require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ElasticsearchService
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("es", config, sdk_id: "Elasticsearch Service")
    end

    # Allows the destination domain owner to accept an inbound cross-cluster
    # search connection request.
    rest_operation accept_inbound_cross_cluster_search_connection, "AcceptInboundCrossClusterSearchConnection", ::AWS::ElasticsearchService::AcceptInboundCrossClusterSearchConnectionRequest, ::AWS::ElasticsearchService::AcceptInboundCrossClusterSearchConnectionResponse, "PUT", "/2015-01-01/es/ccs/inboundConnection/{CrossClusterSearchConnectionId}/accept", path_shape: "AcceptInboundCrossClusterSearchConnectionRequest",
      errors: [DisabledOperationException, LimitExceededException, ResourceNotFoundException]

    # Attaches tags to an existing Elasticsearch domain. Tags are a set of
    # case-sensitive key value pairs. An Elasticsearch domain may have up to
    # 10 tags. See [Tagging Amazon Elasticsearch Service Domains for more
    # information.](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-awsresorcetagging)
    rest_operation add_tags, "AddTags", ::AWS::ElasticsearchService::AddTagsRequest, nil, "POST", "/2015-01-01/tags", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, LimitExceededException, ValidationException]

    # Associates a package with an Amazon ES domain.
    rest_operation associate_package, "AssociatePackage", ::AWS::ElasticsearchService::AssociatePackageRequest, ::AWS::ElasticsearchService::AssociatePackageResponse, "POST", "/2015-01-01/packages/associate/{PackageID}/{DomainName}", path_shape: "AssociatePackageRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Provides access to an Amazon OpenSearch Service domain through the use
    # of an interface VPC endpoint.
    rest_operation authorize_vpc_endpoint_access, "AuthorizeVpcEndpointAccess", ::AWS::ElasticsearchService::AuthorizeVpcEndpointAccessRequest, ::AWS::ElasticsearchService::AuthorizeVpcEndpointAccessResponse, "POST", "/2015-01-01/es/domain/{DomainName}/authorizeVpcEndpointAccess", path_shape: "AuthorizeVpcEndpointAccessRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Cancels a pending configuration change on an Amazon OpenSearch Service
    # domain.
    rest_operation cancel_domain_config_change, "CancelDomainConfigChange", ::AWS::ElasticsearchService::CancelDomainConfigChangeRequest, ::AWS::ElasticsearchService::CancelDomainConfigChangeResponse, "POST", "/2015-01-01/es/domain/{DomainName}/config/cancel", path_shape: "CancelDomainConfigChangeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Cancels a scheduled service software update for an Amazon ES domain.
    # You can only perform this operation before the `AutomatedUpdateDate`
    # and when the `UpdateStatus` is in the `PENDING_UPDATE` state.
    rest_operation cancel_elasticsearch_service_software_update, "CancelElasticsearchServiceSoftwareUpdate", ::AWS::ElasticsearchService::CancelElasticsearchServiceSoftwareUpdateRequest, ::AWS::ElasticsearchService::CancelElasticsearchServiceSoftwareUpdateResponse, "POST", "/2015-01-01/es/serviceSoftwareUpdate/cancel",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Creates a new Elasticsearch domain. For more information, see
    # [Creating Elasticsearch
    # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomains)
    # in the *Amazon Elasticsearch Service Developer Guide*.
    rest_operation create_elasticsearch_domain, "CreateElasticsearchDomain", ::AWS::ElasticsearchService::CreateElasticsearchDomainRequest, ::AWS::ElasticsearchService::CreateElasticsearchDomainResponse, "POST", "/2015-01-01/es/domain",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, InvalidTypeException, LimitExceededException, ResourceAlreadyExistsException, ValidationException]

    # Creates a new cross-cluster search connection from a source domain to
    # a destination domain.
    rest_operation create_outbound_cross_cluster_search_connection, "CreateOutboundCrossClusterSearchConnection", ::AWS::ElasticsearchService::CreateOutboundCrossClusterSearchConnectionRequest, ::AWS::ElasticsearchService::CreateOutboundCrossClusterSearchConnectionResponse, "POST", "/2015-01-01/es/ccs/outboundConnection",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, LimitExceededException, ResourceAlreadyExistsException]

    # Create a package for use with Amazon ES domains.
    rest_operation create_package, "CreatePackage", ::AWS::ElasticsearchService::CreatePackageRequest, ::AWS::ElasticsearchService::CreatePackageResponse, "POST", "/2015-01-01/packages",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceAlreadyExistsException, ValidationException]

    # Creates an Amazon OpenSearch Service-managed VPC endpoint.
    rest_operation create_vpc_endpoint, "CreateVpcEndpoint", ::AWS::ElasticsearchService::CreateVpcEndpointRequest, ::AWS::ElasticsearchService::CreateVpcEndpointResponse, "POST", "/2015-01-01/es/vpcEndpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, LimitExceededException, ValidationException]

    # Permanently deletes the specified Elasticsearch domain and all of its
    # data. Once a domain is deleted, it cannot be recovered.
    rest_operation delete_elasticsearch_domain, "DeleteElasticsearchDomain", ::AWS::ElasticsearchService::DeleteElasticsearchDomainRequest, ::AWS::ElasticsearchService::DeleteElasticsearchDomainResponse, "DELETE", "/2015-01-01/es/domain/{DomainName}", path_shape: "DeleteElasticsearchDomainRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes the service-linked role that Elasticsearch Service uses to
    # manage and maintain VPC domains. Role deletion will fail if any
    # existing VPC domains use the role. You must delete any such
    # Elasticsearch domains before deleting the role. See [Deleting
    # Elasticsearch Service
    # Role](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-enabling-slr)
    # in *VPC Endpoints for Amazon Elasticsearch Service Domains*.
    rest_operation delete_elasticsearch_service_role, "DeleteElasticsearchServiceRole", nil, nil, "DELETE", "/2015-01-01/es/role", return_type: Nil,
      errors: [BaseException, InternalException, ValidationException]

    # Allows the destination domain owner to delete an existing inbound
    # cross-cluster search connection.
    rest_operation delete_inbound_cross_cluster_search_connection, "DeleteInboundCrossClusterSearchConnection", ::AWS::ElasticsearchService::DeleteInboundCrossClusterSearchConnectionRequest, ::AWS::ElasticsearchService::DeleteInboundCrossClusterSearchConnectionResponse, "DELETE", "/2015-01-01/es/ccs/inboundConnection/{CrossClusterSearchConnectionId}", path_shape: "DeleteInboundCrossClusterSearchConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Allows the source domain owner to delete an existing outbound
    # cross-cluster search connection.
    rest_operation delete_outbound_cross_cluster_search_connection, "DeleteOutboundCrossClusterSearchConnection", ::AWS::ElasticsearchService::DeleteOutboundCrossClusterSearchConnectionRequest, ::AWS::ElasticsearchService::DeleteOutboundCrossClusterSearchConnectionResponse, "DELETE", "/2015-01-01/es/ccs/outboundConnection/{CrossClusterSearchConnectionId}", path_shape: "DeleteOutboundCrossClusterSearchConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Delete the package.
    rest_operation delete_package, "DeletePackage", ::AWS::ElasticsearchService::DeletePackageRequest, ::AWS::ElasticsearchService::DeletePackageResponse, "DELETE", "/2015-01-01/packages/{PackageID}", path_shape: "DeletePackageRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes an Amazon OpenSearch Service-managed interface VPC endpoint.
    rest_operation delete_vpc_endpoint, "DeleteVpcEndpoint", ::AWS::ElasticsearchService::DeleteVpcEndpointRequest, ::AWS::ElasticsearchService::DeleteVpcEndpointResponse, "DELETE", "/2015-01-01/es/vpcEndpoints/{VpcEndpointId}", path_shape: "DeleteVpcEndpointRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Provides scheduled Auto-Tune action details for the Elasticsearch
    # domain, such as Auto-Tune action type, description, severity, and
    # scheduled date.
    rest_operation describe_domain_auto_tunes, "DescribeDomainAutoTunes", ::AWS::ElasticsearchService::DescribeDomainAutoTunesRequest, ::AWS::ElasticsearchService::DescribeDomainAutoTunesResponse, "GET", "/2015-01-01/es/domain/{DomainName}/autoTunes", path_shape: "DescribeDomainAutoTunesRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns information about the current blue/green deployment happening
    # on a domain, including a change ID, status, and progress stages.
    rest_operation describe_domain_change_progress, "DescribeDomainChangeProgress", ::AWS::ElasticsearchService::DescribeDomainChangeProgressRequest, ::AWS::ElasticsearchService::DescribeDomainChangeProgressResponse, "GET", "/2015-01-01/es/domain/{DomainName}/progress", path_shape: "DescribeDomainChangeProgressRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns domain configuration information about the specified
    # Elasticsearch domain, including the domain ID, domain endpoint, and
    # domain ARN.
    rest_operation describe_elasticsearch_domain, "DescribeElasticsearchDomain", ::AWS::ElasticsearchService::DescribeElasticsearchDomainRequest, ::AWS::ElasticsearchService::DescribeElasticsearchDomainResponse, "GET", "/2015-01-01/es/domain/{DomainName}", path_shape: "DescribeElasticsearchDomainRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Provides cluster configuration information about the specified
    # Elasticsearch domain, such as the state, creation date, update
    # version, and update date for cluster options.
    rest_operation describe_elasticsearch_domain_config, "DescribeElasticsearchDomainConfig", ::AWS::ElasticsearchService::DescribeElasticsearchDomainConfigRequest, ::AWS::ElasticsearchService::DescribeElasticsearchDomainConfigResponse, "GET", "/2015-01-01/es/domain/{DomainName}/config", path_shape: "DescribeElasticsearchDomainConfigRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns domain configuration information about the specified
    # Elasticsearch domains, including the domain ID, domain endpoint, and
    # domain ARN.
    rest_operation describe_elasticsearch_domains, "DescribeElasticsearchDomains", ::AWS::ElasticsearchService::DescribeElasticsearchDomainsRequest, ::AWS::ElasticsearchService::DescribeElasticsearchDomainsResponse, "POST", "/2015-01-01/es/domain-info",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ValidationException]

    # Describe Elasticsearch Limits for a given InstanceType and
    # ElasticsearchVersion. When modifying existing Domain, specify the
    # `DomainName` to know what Limits are supported for modifying.
    rest_operation describe_elasticsearch_instance_type_limits, "DescribeElasticsearchInstanceTypeLimits", ::AWS::ElasticsearchService::DescribeElasticsearchInstanceTypeLimitsRequest, ::AWS::ElasticsearchService::DescribeElasticsearchInstanceTypeLimitsResponse, "GET", "/2015-01-01/es/instanceTypeLimits/{ElasticsearchVersion}/{InstanceType}", path_shape: "DescribeElasticsearchInstanceTypeLimitsRequest",
      errors: [BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Lists all the inbound cross-cluster search connections for a
    # destination domain.
    rest_operation describe_inbound_cross_cluster_search_connections, "DescribeInboundCrossClusterSearchConnections", ::AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsRequest, ::AWS::ElasticsearchService::DescribeInboundCrossClusterSearchConnectionsResponse, "POST", "/2015-01-01/es/ccs/inboundConnection/search",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InvalidPaginationTokenException]

    # Lists all the outbound cross-cluster search connections for a source
    # domain.
    rest_operation describe_outbound_cross_cluster_search_connections, "DescribeOutboundCrossClusterSearchConnections", ::AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsRequest, ::AWS::ElasticsearchService::DescribeOutboundCrossClusterSearchConnectionsResponse, "POST", "/2015-01-01/es/ccs/outboundConnection/search",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InvalidPaginationTokenException]

    # Describes all packages available to Amazon ES. Includes options for
    # filtering, limiting the number of results, and pagination.
    rest_operation describe_packages, "DescribePackages", ::AWS::ElasticsearchService::DescribePackagesRequest, ::AWS::ElasticsearchService::DescribePackagesResponse, "POST", "/2015-01-01/packages/describe",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists available reserved Elasticsearch instance offerings.
    rest_operation describe_reserved_elasticsearch_instance_offerings, "DescribeReservedElasticsearchInstanceOfferings", ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsRequest, ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstanceOfferingsResponse, "GET", "/2015-01-01/es/reservedInstanceOfferings",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns information about reserved Elasticsearch instances for this
    # account.
    rest_operation describe_reserved_elasticsearch_instances, "DescribeReservedElasticsearchInstances", ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesRequest, ::AWS::ElasticsearchService::DescribeReservedElasticsearchInstancesResponse, "GET", "/2015-01-01/es/reservedInstances",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes one or more Amazon OpenSearch Service-managed VPC endpoints.
    rest_operation describe_vpc_endpoints, "DescribeVpcEndpoints", ::AWS::ElasticsearchService::DescribeVpcEndpointsRequest, ::AWS::ElasticsearchService::DescribeVpcEndpointsResponse, "POST", "/2015-01-01/es/vpcEndpoints/describe",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ValidationException]

    # Dissociates a package from the Amazon ES domain.
    rest_operation dissociate_package, "DissociatePackage", ::AWS::ElasticsearchService::DissociatePackageRequest, ::AWS::ElasticsearchService::DissociatePackageResponse, "POST", "/2015-01-01/packages/dissociate/{PackageID}/{DomainName}", path_shape: "DissociatePackageRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a list of upgrade compatible Elastisearch versions. You can
    # optionally pass a `DomainName` to get all upgrade compatible
    # Elasticsearch versions for that specific domain.
    rest_operation get_compatible_elasticsearch_versions, "GetCompatibleElasticsearchVersions", ::AWS::ElasticsearchService::GetCompatibleElasticsearchVersionsRequest, ::AWS::ElasticsearchService::GetCompatibleElasticsearchVersionsResponse, "GET", "/2015-01-01/es/compatibleVersions",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a list of versions of the package, along with their creation
    # time and commit message.
    rest_operation get_package_version_history, "GetPackageVersionHistory", ::AWS::ElasticsearchService::GetPackageVersionHistoryRequest, ::AWS::ElasticsearchService::GetPackageVersionHistoryResponse, "GET", "/2015-01-01/packages/{PackageID}/history", path_shape: "GetPackageVersionHistoryRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves the complete history of the last 10 upgrades that were
    # performed on the domain.
    rest_operation get_upgrade_history, "GetUpgradeHistory", ::AWS::ElasticsearchService::GetUpgradeHistoryRequest, ::AWS::ElasticsearchService::GetUpgradeHistoryResponse, "GET", "/2015-01-01/es/upgradeDomain/{DomainName}/history", path_shape: "GetUpgradeHistoryRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves the latest status of the last upgrade or upgrade eligibility
    # check that was performed on the domain.
    rest_operation get_upgrade_status, "GetUpgradeStatus", ::AWS::ElasticsearchService::GetUpgradeStatusRequest, ::AWS::ElasticsearchService::GetUpgradeStatusResponse, "GET", "/2015-01-01/es/upgradeDomain/{DomainName}/status", path_shape: "GetUpgradeStatusRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the name of all Elasticsearch domains owned by the current
    # user's account.
    rest_operation list_domain_names, "ListDomainNames", ::AWS::ElasticsearchService::ListDomainNamesRequest, ::AWS::ElasticsearchService::ListDomainNamesResponse, "GET", "/2015-01-01/domain",
      errors: [BaseException, ValidationException]

    # Lists all Amazon ES domains associated with the package.
    rest_operation list_domains_for_package, "ListDomainsForPackage", ::AWS::ElasticsearchService::ListDomainsForPackageRequest, ::AWS::ElasticsearchService::ListDomainsForPackageResponse, "GET", "/2015-01-01/packages/{PackageID}/domains", path_shape: "ListDomainsForPackageRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # List all Elasticsearch instance types that are supported for given
    # ElasticsearchVersion
    rest_operation list_elasticsearch_instance_types, "ListElasticsearchInstanceTypes", ::AWS::ElasticsearchService::ListElasticsearchInstanceTypesRequest, ::AWS::ElasticsearchService::ListElasticsearchInstanceTypesResponse, "GET", "/2015-01-01/es/instanceTypes/{ElasticsearchVersion}", path_shape: "ListElasticsearchInstanceTypesRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # List all supported Elasticsearch versions
    rest_operation list_elasticsearch_versions, "ListElasticsearchVersions", ::AWS::ElasticsearchService::ListElasticsearchVersionsRequest, ::AWS::ElasticsearchService::ListElasticsearchVersionsResponse, "GET", "/2015-01-01/es/versions",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists all packages associated with the Amazon ES domain.
    rest_operation list_packages_for_domain, "ListPackagesForDomain", ::AWS::ElasticsearchService::ListPackagesForDomainRequest, ::AWS::ElasticsearchService::ListPackagesForDomainResponse, "GET", "/2015-01-01/domain/{DomainName}/packages", path_shape: "ListPackagesForDomainRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns all tags for the given Elasticsearch domain.
    rest_operation list_tags, "ListTags", ::AWS::ElasticsearchService::ListTagsRequest, ::AWS::ElasticsearchService::ListTagsResponse, "GET", "/2015-01-01/tags",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about each principal that is allowed to access a
    # given Amazon OpenSearch Service domain through the use of an interface
    # VPC endpoint.
    rest_operation list_vpc_endpoint_access, "ListVpcEndpointAccess", ::AWS::ElasticsearchService::ListVpcEndpointAccessRequest, ::AWS::ElasticsearchService::ListVpcEndpointAccessResponse, "GET", "/2015-01-01/es/domain/{DomainName}/listVpcEndpointAccess", path_shape: "ListVpcEndpointAccessRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Retrieves all Amazon OpenSearch Service-managed VPC endpoints in the
    # current account and Region.
    rest_operation list_vpc_endpoints, "ListVpcEndpoints", ::AWS::ElasticsearchService::ListVpcEndpointsRequest, ::AWS::ElasticsearchService::ListVpcEndpointsResponse, "GET", "/2015-01-01/es/vpcEndpoints",
      errors: [BaseException, DisabledOperationException, InternalException]

    # Retrieves all Amazon OpenSearch Service-managed VPC endpoints
    # associated with a particular domain.
    rest_operation list_vpc_endpoints_for_domain, "ListVpcEndpointsForDomain", ::AWS::ElasticsearchService::ListVpcEndpointsForDomainRequest, ::AWS::ElasticsearchService::ListVpcEndpointsForDomainResponse, "GET", "/2015-01-01/es/domain/{DomainName}/vpcEndpoints", path_shape: "ListVpcEndpointsForDomainRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Allows you to purchase reserved Elasticsearch instances.
    rest_operation purchase_reserved_elasticsearch_instance_offering, "PurchaseReservedElasticsearchInstanceOffering", ::AWS::ElasticsearchService::PurchaseReservedElasticsearchInstanceOfferingRequest, ::AWS::ElasticsearchService::PurchaseReservedElasticsearchInstanceOfferingResponse, "POST", "/2015-01-01/es/purchaseReservedInstanceOffering",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ValidationException]

    # Allows the destination domain owner to reject an inbound cross-cluster
    # search connection request.
    rest_operation reject_inbound_cross_cluster_search_connection, "RejectInboundCrossClusterSearchConnection", ::AWS::ElasticsearchService::RejectInboundCrossClusterSearchConnectionRequest, ::AWS::ElasticsearchService::RejectInboundCrossClusterSearchConnectionResponse, "PUT", "/2015-01-01/es/ccs/inboundConnection/{CrossClusterSearchConnectionId}/reject", path_shape: "RejectInboundCrossClusterSearchConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Removes the specified set of tags from the specified Elasticsearch
    # domain.
    rest_operation remove_tags, "RemoveTags", ::AWS::ElasticsearchService::RemoveTagsRequest, nil, "POST", "/2015-01-01/tags-removal", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ValidationException]

    # Revokes access to an Amazon OpenSearch Service domain that was
    # provided through an interface VPC endpoint.
    rest_operation revoke_vpc_endpoint_access, "RevokeVpcEndpointAccess", ::AWS::ElasticsearchService::RevokeVpcEndpointAccessRequest, ::AWS::ElasticsearchService::RevokeVpcEndpointAccessResponse, "POST", "/2015-01-01/es/domain/{DomainName}/revokeVpcEndpointAccess", path_shape: "RevokeVpcEndpointAccessRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Schedules a service software update for an Amazon ES domain.
    rest_operation start_elasticsearch_service_software_update, "StartElasticsearchServiceSoftwareUpdate", ::AWS::ElasticsearchService::StartElasticsearchServiceSoftwareUpdateRequest, ::AWS::ElasticsearchService::StartElasticsearchServiceSoftwareUpdateResponse, "POST", "/2015-01-01/es/serviceSoftwareUpdate/start",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Manages a cloned blue/green upgrade that is in progress on a domain.
    # Use it to shift a percentage of search traffic to the cloned cluster,
    # to cut over to the cloned cluster or back to the primary cluster, or
    # to change the retention period. Specify exactly one of
    # `TrafficSplitOptions`, `CutoverOptions`, or `RetentionOptions` in each
    # request.
    rest_operation update_clone, "UpdateClone", ::AWS::ElasticsearchService::UpdateCloneRequest, ::AWS::ElasticsearchService::UpdateCloneResponse, "POST", "/2015-01-01/es/domain/{DomainName}/clone", path_shape: "UpdateCloneRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Modifies the cluster configuration of the specified Elasticsearch
    # domain, setting as setting the instance type and the number of
    # instances.
    rest_operation update_elasticsearch_domain_config, "UpdateElasticsearchDomainConfig", ::AWS::ElasticsearchService::UpdateElasticsearchDomainConfigRequest, ::AWS::ElasticsearchService::UpdateElasticsearchDomainConfigResponse, "POST", "/2015-01-01/es/domain/{DomainName}/config", path_shape: "UpdateElasticsearchDomainConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Updates a package for use with Amazon ES domains.
    rest_operation update_package, "UpdatePackage", ::AWS::ElasticsearchService::UpdatePackageRequest, ::AWS::ElasticsearchService::UpdatePackageResponse, "POST", "/2015-01-01/packages/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Modifies an Amazon OpenSearch Service-managed interface VPC endpoint.
    rest_operation update_vpc_endpoint, "UpdateVpcEndpoint", ::AWS::ElasticsearchService::UpdateVpcEndpointRequest, ::AWS::ElasticsearchService::UpdateVpcEndpointResponse, "POST", "/2015-01-01/es/vpcEndpoints/update",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Allows you to either upgrade your domain or perform an Upgrade
    # eligibility check to a compatible Elasticsearch version.
    rest_operation upgrade_elasticsearch_domain, "UpgradeElasticsearchDomain", ::AWS::ElasticsearchService::UpgradeElasticsearchDomainRequest, ::AWS::ElasticsearchService::UpgradeElasticsearchDomainResponse, "POST", "/2015-01-01/es/upgradeDomain",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceAlreadyExistsException, ResourceNotFoundException, ValidationException]

    def describe_domain_auto_tunes_pages(input : DescribeDomainAutoTunesRequest) : ::Iterator(DescribeDomainAutoTunesResponse)
      Paginators::DescribeDomainAutoTunes.new(self, input)
    end

    define_kwargs_overload(:describe_domain_auto_tunes_pages, DescribeDomainAutoTunesRequest, ::Iterator(DescribeDomainAutoTunesResponse))

    def describe_domain_auto_tunes_each_item(input : DescribeDomainAutoTunesRequest) : ::Iterator(AutoTune)
      describe_domain_auto_tunes_pages(input).flat_map do |page|
        page.auto_tunes || ::Array(AutoTune?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_domain_auto_tunes_each_item, DescribeDomainAutoTunesRequest, ::Iterator(AutoTune))

    def describe_inbound_cross_cluster_search_connections_pages(input : DescribeInboundCrossClusterSearchConnectionsRequest) : ::Iterator(DescribeInboundCrossClusterSearchConnectionsResponse)
      Paginators::DescribeInboundCrossClusterSearchConnections.new(self, input)
    end

    define_kwargs_overload(:describe_inbound_cross_cluster_search_connections_pages, DescribeInboundCrossClusterSearchConnectionsRequest, ::Iterator(DescribeInboundCrossClusterSearchConnectionsResponse))

    def describe_inbound_cross_cluster_search_connections_each_item(input : DescribeInboundCrossClusterSearchConnectionsRequest) : ::Iterator(InboundCrossClusterSearchConnection)
      describe_inbound_cross_cluster_search_connections_pages(input).flat_map do |page|
        page.cross_cluster_search_connections || ::Array(InboundCrossClusterSearchConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_inbound_cross_cluster_search_connections_each_item, DescribeInboundCrossClusterSearchConnectionsRequest, ::Iterator(InboundCrossClusterSearchConnection))

    def describe_outbound_cross_cluster_search_connections_pages(input : DescribeOutboundCrossClusterSearchConnectionsRequest) : ::Iterator(DescribeOutboundCrossClusterSearchConnectionsResponse)
      Paginators::DescribeOutboundCrossClusterSearchConnections.new(self, input)
    end

    define_kwargs_overload(:describe_outbound_cross_cluster_search_connections_pages, DescribeOutboundCrossClusterSearchConnectionsRequest, ::Iterator(DescribeOutboundCrossClusterSearchConnectionsResponse))

    def describe_outbound_cross_cluster_search_connections_each_item(input : DescribeOutboundCrossClusterSearchConnectionsRequest) : ::Iterator(OutboundCrossClusterSearchConnection)
      describe_outbound_cross_cluster_search_connections_pages(input).flat_map do |page|
        page.cross_cluster_search_connections || ::Array(OutboundCrossClusterSearchConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_outbound_cross_cluster_search_connections_each_item, DescribeOutboundCrossClusterSearchConnectionsRequest, ::Iterator(OutboundCrossClusterSearchConnection))

    def describe_packages_pages(input : DescribePackagesRequest) : ::Iterator(DescribePackagesResponse)
      Paginators::DescribePackages.new(self, input)
    end

    define_kwargs_overload(:describe_packages_pages, DescribePackagesRequest, ::Iterator(DescribePackagesResponse))

    def describe_packages_each_item(input : DescribePackagesRequest) : ::Iterator(PackageDetails)
      describe_packages_pages(input).flat_map do |page|
        page.package_details_list || ::Array(PackageDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_packages_each_item, DescribePackagesRequest, ::Iterator(PackageDetails))

    def describe_reserved_elasticsearch_instance_offerings_pages(input : DescribeReservedElasticsearchInstanceOfferingsRequest) : ::Iterator(DescribeReservedElasticsearchInstanceOfferingsResponse)
      Paginators::DescribeReservedElasticsearchInstanceOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_elasticsearch_instance_offerings_pages, DescribeReservedElasticsearchInstanceOfferingsRequest, ::Iterator(DescribeReservedElasticsearchInstanceOfferingsResponse))

    def describe_reserved_elasticsearch_instance_offerings_each_item(input : DescribeReservedElasticsearchInstanceOfferingsRequest) : ::Iterator(ReservedElasticsearchInstanceOffering)
      describe_reserved_elasticsearch_instance_offerings_pages(input).flat_map do |page|
        page.reserved_elasticsearch_instance_offerings || ::Array(ReservedElasticsearchInstanceOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_elasticsearch_instance_offerings_each_item, DescribeReservedElasticsearchInstanceOfferingsRequest, ::Iterator(ReservedElasticsearchInstanceOffering))

    def describe_reserved_elasticsearch_instances_pages(input : DescribeReservedElasticsearchInstancesRequest) : ::Iterator(DescribeReservedElasticsearchInstancesResponse)
      Paginators::DescribeReservedElasticsearchInstances.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_elasticsearch_instances_pages, DescribeReservedElasticsearchInstancesRequest, ::Iterator(DescribeReservedElasticsearchInstancesResponse))

    def describe_reserved_elasticsearch_instances_each_item(input : DescribeReservedElasticsearchInstancesRequest) : ::Iterator(ReservedElasticsearchInstance)
      describe_reserved_elasticsearch_instances_pages(input).flat_map do |page|
        page.reserved_elasticsearch_instances || ::Array(ReservedElasticsearchInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_elasticsearch_instances_each_item, DescribeReservedElasticsearchInstancesRequest, ::Iterator(ReservedElasticsearchInstance))

    def get_package_version_history_pages(input : GetPackageVersionHistoryRequest) : ::Iterator(GetPackageVersionHistoryResponse)
      Paginators::GetPackageVersionHistory.new(self, input)
    end

    define_kwargs_overload(:get_package_version_history_pages, GetPackageVersionHistoryRequest, ::Iterator(GetPackageVersionHistoryResponse))

    def get_package_version_history_each_item(input : GetPackageVersionHistoryRequest) : ::Iterator(PackageVersionHistory)
      get_package_version_history_pages(input).flat_map do |page|
        page.package_version_history_list || ::Array(PackageVersionHistory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_package_version_history_each_item, GetPackageVersionHistoryRequest, ::Iterator(PackageVersionHistory))

    def get_upgrade_history_pages(input : GetUpgradeHistoryRequest) : ::Iterator(GetUpgradeHistoryResponse)
      Paginators::GetUpgradeHistory.new(self, input)
    end

    define_kwargs_overload(:get_upgrade_history_pages, GetUpgradeHistoryRequest, ::Iterator(GetUpgradeHistoryResponse))

    def get_upgrade_history_each_item(input : GetUpgradeHistoryRequest) : ::Iterator(UpgradeHistory)
      get_upgrade_history_pages(input).flat_map do |page|
        page.upgrade_histories || ::Array(UpgradeHistory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_upgrade_history_each_item, GetUpgradeHistoryRequest, ::Iterator(UpgradeHistory))

    def list_domains_for_package_pages(input : ListDomainsForPackageRequest) : ::Iterator(ListDomainsForPackageResponse)
      Paginators::ListDomainsForPackage.new(self, input)
    end

    define_kwargs_overload(:list_domains_for_package_pages, ListDomainsForPackageRequest, ::Iterator(ListDomainsForPackageResponse))

    def list_domains_for_package_each_item(input : ListDomainsForPackageRequest) : ::Iterator(DomainPackageDetails)
      list_domains_for_package_pages(input).flat_map do |page|
        page.domain_package_details_list || ::Array(DomainPackageDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_for_package_each_item, ListDomainsForPackageRequest, ::Iterator(DomainPackageDetails))

    def list_elasticsearch_instance_types_pages(input : ListElasticsearchInstanceTypesRequest) : ::Iterator(ListElasticsearchInstanceTypesResponse)
      Paginators::ListElasticsearchInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:list_elasticsearch_instance_types_pages, ListElasticsearchInstanceTypesRequest, ::Iterator(ListElasticsearchInstanceTypesResponse))

    def list_elasticsearch_instance_types_each_item(input : ListElasticsearchInstanceTypesRequest) : ::Iterator((ESPartitionInstanceType | ::String))
      list_elasticsearch_instance_types_pages(input).flat_map do |page|
        page.elasticsearch_instance_types || ::Array((ESPartitionInstanceType | ::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_elasticsearch_instance_types_each_item, ListElasticsearchInstanceTypesRequest, ::Iterator((ESPartitionInstanceType | ::String)))

    def list_elasticsearch_versions_pages(input : ListElasticsearchVersionsRequest) : ::Iterator(ListElasticsearchVersionsResponse)
      Paginators::ListElasticsearchVersions.new(self, input)
    end

    define_kwargs_overload(:list_elasticsearch_versions_pages, ListElasticsearchVersionsRequest, ::Iterator(ListElasticsearchVersionsResponse))

    def list_elasticsearch_versions_each_item(input : ListElasticsearchVersionsRequest) : ::Iterator(::String)
      list_elasticsearch_versions_pages(input).flat_map do |page|
        page.elasticsearch_versions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_elasticsearch_versions_each_item, ListElasticsearchVersionsRequest, ::Iterator(::String))

    def list_packages_for_domain_pages(input : ListPackagesForDomainRequest) : ::Iterator(ListPackagesForDomainResponse)
      Paginators::ListPackagesForDomain.new(self, input)
    end

    define_kwargs_overload(:list_packages_for_domain_pages, ListPackagesForDomainRequest, ::Iterator(ListPackagesForDomainResponse))

    def list_packages_for_domain_each_item(input : ListPackagesForDomainRequest) : ::Iterator(DomainPackageDetails)
      list_packages_for_domain_pages(input).flat_map do |page|
        page.domain_package_details_list || ::Array(DomainPackageDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packages_for_domain_each_item, ListPackagesForDomainRequest, ::Iterator(DomainPackageDetails))
    OPERATIONS = {
      {name: :accept_inbound_cross_cluster_search_connection, input: AcceptInboundCrossClusterSearchConnectionRequest, output: AcceptInboundCrossClusterSearchConnectionResponse, kind: :request},
      {name: :add_tags, input: AddTagsRequest, output: Nil, kind: :request},
      {name: :associate_package, input: AssociatePackageRequest, output: AssociatePackageResponse, kind: :request},
      {name: :authorize_vpc_endpoint_access, input: AuthorizeVpcEndpointAccessRequest, output: AuthorizeVpcEndpointAccessResponse, kind: :request},
      {name: :cancel_domain_config_change, input: CancelDomainConfigChangeRequest, output: CancelDomainConfigChangeResponse, kind: :request},
      {name: :cancel_elasticsearch_service_software_update, input: CancelElasticsearchServiceSoftwareUpdateRequest, output: CancelElasticsearchServiceSoftwareUpdateResponse, kind: :request},
      {name: :create_elasticsearch_domain, input: CreateElasticsearchDomainRequest, output: CreateElasticsearchDomainResponse, kind: :request},
      {name: :create_outbound_cross_cluster_search_connection, input: CreateOutboundCrossClusterSearchConnectionRequest, output: CreateOutboundCrossClusterSearchConnectionResponse, kind: :request},
      {name: :create_package, input: CreatePackageRequest, output: CreatePackageResponse, kind: :request},
      {name: :create_vpc_endpoint, input: CreateVpcEndpointRequest, output: CreateVpcEndpointResponse, kind: :request},
      {name: :delete_elasticsearch_domain, input: DeleteElasticsearchDomainRequest, output: DeleteElasticsearchDomainResponse, kind: :request},
      {name: :delete_elasticsearch_service_role, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :delete_inbound_cross_cluster_search_connection, input: DeleteInboundCrossClusterSearchConnectionRequest, output: DeleteInboundCrossClusterSearchConnectionResponse, kind: :request},
      {name: :delete_outbound_cross_cluster_search_connection, input: DeleteOutboundCrossClusterSearchConnectionRequest, output: DeleteOutboundCrossClusterSearchConnectionResponse, kind: :request},
      {name: :delete_package, input: DeletePackageRequest, output: DeletePackageResponse, kind: :request},
      {name: :delete_vpc_endpoint, input: DeleteVpcEndpointRequest, output: DeleteVpcEndpointResponse, kind: :request},
      {name: :describe_domain_auto_tunes, input: DescribeDomainAutoTunesRequest, output: DescribeDomainAutoTunesResponse, kind: :request},
      {name: :describe_domain_change_progress, input: DescribeDomainChangeProgressRequest, output: DescribeDomainChangeProgressResponse, kind: :request},
      {name: :describe_elasticsearch_domain, input: DescribeElasticsearchDomainRequest, output: DescribeElasticsearchDomainResponse, kind: :request},
      {name: :describe_elasticsearch_domain_config, input: DescribeElasticsearchDomainConfigRequest, output: DescribeElasticsearchDomainConfigResponse, kind: :request},
      {name: :describe_elasticsearch_domains, input: DescribeElasticsearchDomainsRequest, output: DescribeElasticsearchDomainsResponse, kind: :request},
      {name: :describe_elasticsearch_instance_type_limits, input: DescribeElasticsearchInstanceTypeLimitsRequest, output: DescribeElasticsearchInstanceTypeLimitsResponse, kind: :request},
      {name: :describe_inbound_cross_cluster_search_connections, input: DescribeInboundCrossClusterSearchConnectionsRequest, output: DescribeInboundCrossClusterSearchConnectionsResponse, kind: :request},
      {name: :describe_outbound_cross_cluster_search_connections, input: DescribeOutboundCrossClusterSearchConnectionsRequest, output: DescribeOutboundCrossClusterSearchConnectionsResponse, kind: :request},
      {name: :describe_packages, input: DescribePackagesRequest, output: DescribePackagesResponse, kind: :request},
      {name: :describe_reserved_elasticsearch_instance_offerings, input: DescribeReservedElasticsearchInstanceOfferingsRequest, output: DescribeReservedElasticsearchInstanceOfferingsResponse, kind: :request},
      {name: :describe_reserved_elasticsearch_instances, input: DescribeReservedElasticsearchInstancesRequest, output: DescribeReservedElasticsearchInstancesResponse, kind: :request},
      {name: :describe_vpc_endpoints, input: DescribeVpcEndpointsRequest, output: DescribeVpcEndpointsResponse, kind: :request},
      {name: :dissociate_package, input: DissociatePackageRequest, output: DissociatePackageResponse, kind: :request},
      {name: :get_compatible_elasticsearch_versions, input: GetCompatibleElasticsearchVersionsRequest, output: GetCompatibleElasticsearchVersionsResponse, kind: :request},
      {name: :get_package_version_history, input: GetPackageVersionHistoryRequest, output: GetPackageVersionHistoryResponse, kind: :request},
      {name: :get_upgrade_history, input: GetUpgradeHistoryRequest, output: GetUpgradeHistoryResponse, kind: :request},
      {name: :get_upgrade_status, input: GetUpgradeStatusRequest, output: GetUpgradeStatusResponse, kind: :request},
      {name: :list_domain_names, input: ListDomainNamesRequest, output: ListDomainNamesResponse, kind: :request},
      {name: :list_domains_for_package, input: ListDomainsForPackageRequest, output: ListDomainsForPackageResponse, kind: :request},
      {name: :list_elasticsearch_instance_types, input: ListElasticsearchInstanceTypesRequest, output: ListElasticsearchInstanceTypesResponse, kind: :request},
      {name: :list_elasticsearch_versions, input: ListElasticsearchVersionsRequest, output: ListElasticsearchVersionsResponse, kind: :request},
      {name: :list_packages_for_domain, input: ListPackagesForDomainRequest, output: ListPackagesForDomainResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_vpc_endpoint_access, input: ListVpcEndpointAccessRequest, output: ListVpcEndpointAccessResponse, kind: :request},
      {name: :list_vpc_endpoints, input: ListVpcEndpointsRequest, output: ListVpcEndpointsResponse, kind: :request},
      {name: :list_vpc_endpoints_for_domain, input: ListVpcEndpointsForDomainRequest, output: ListVpcEndpointsForDomainResponse, kind: :request},
      {name: :purchase_reserved_elasticsearch_instance_offering, input: PurchaseReservedElasticsearchInstanceOfferingRequest, output: PurchaseReservedElasticsearchInstanceOfferingResponse, kind: :request},
      {name: :reject_inbound_cross_cluster_search_connection, input: RejectInboundCrossClusterSearchConnectionRequest, output: RejectInboundCrossClusterSearchConnectionResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: Nil, kind: :request},
      {name: :revoke_vpc_endpoint_access, input: RevokeVpcEndpointAccessRequest, output: RevokeVpcEndpointAccessResponse, kind: :request},
      {name: :start_elasticsearch_service_software_update, input: StartElasticsearchServiceSoftwareUpdateRequest, output: StartElasticsearchServiceSoftwareUpdateResponse, kind: :request},
      {name: :update_clone, input: UpdateCloneRequest, output: UpdateCloneResponse, kind: :request},
      {name: :update_elasticsearch_domain_config, input: UpdateElasticsearchDomainConfigRequest, output: UpdateElasticsearchDomainConfigResponse, kind: :request},
      {name: :update_package, input: UpdatePackageRequest, output: UpdatePackageResponse, kind: :request},
      {name: :update_vpc_endpoint, input: UpdateVpcEndpointRequest, output: UpdateVpcEndpointResponse, kind: :request},
      {name: :upgrade_elasticsearch_domain, input: UpgradeElasticsearchDomainRequest, output: UpgradeElasticsearchDomainResponse, kind: :request},
    }
  end
end
