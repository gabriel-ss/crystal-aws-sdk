require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::OpenSearch
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("es", config, sdk_id: "OpenSearch")
    end

    # Allows the destination Amazon OpenSearch Service domain owner to
    # accept an inbound cross-cluster search connection request. For more
    # information, see [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation accept_inbound_connection, "AcceptInboundConnection", ::AWS::OpenSearch::AcceptInboundConnectionRequest, ::AWS::OpenSearch::AcceptInboundConnectionResponse, "PUT", "/2021-01-01/opensearch/cc/inboundConnection/{ConnectionId}/accept", path_shape: "AcceptInboundConnectionRequest",
      errors: [DisabledOperationException, LimitExceededException, ResourceNotFoundException]

    # Creates a new direct-query data source to the specified domain. For
    # more information, see [Creating Amazon OpenSearch Service data source
    # integrations with Amazon
    # S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html).
    rest_operation add_data_source, "AddDataSource", ::AWS::OpenSearch::AddDataSourceRequest, ::AWS::OpenSearch::AddDataSourceResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/dataSource", path_shape: "AddDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Adds a new data source in Amazon OpenSearch Service so that you can
    # perform direct queries on external data.
    rest_operation add_direct_query_data_source, "AddDirectQueryDataSource", ::AWS::OpenSearch::AddDirectQueryDataSourceRequest, ::AWS::OpenSearch::AddDirectQueryDataSourceResponse, "POST", "/2021-01-01/opensearch/directQueryDataSource",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Starts replicating a domain to a peer domain in another AWS Region. A
    # domain can have one peer. The domain you call becomes the primary and
    # the peer becomes the secondary, which receives a copy of the primary's
    # indexes and serves read requests.
    #
    # Replication is established asynchronously. Use the
    # `DescribeDomainReplication` operation to check whether the
    # relationship has reached the `ACTIVE` state.
    rest_operation add_replication_peer, "AddReplicationPeer", ::AWS::OpenSearch::AddReplicationPeerRequest, ::AWS::OpenSearch::AddReplicationPeerResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/replication/addPeer", path_shape: "AddReplicationPeerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, ResourceAlreadyExistsException, ResourceNotFoundException, ValidationException]

    # Attaches tags to an existing Amazon OpenSearch Service domain, data
    # source, or application.
    #
    # Tags are a set of case-sensitive key-value pairs. A domain, data
    # source, or application can have up to 10 tags. For more information,
    # see [Tagging Amazon OpenSearch Service
    # resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-awsresourcetagging.html).
    rest_operation add_tags, "AddTags", ::AWS::OpenSearch::AddTagsRequest, nil, "POST", "/2021-01-01/tags", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, LimitExceededException, ValidationException]

    # Associates a package with an Amazon OpenSearch Service domain. For
    # more information, see [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation associate_package, "AssociatePackage", ::AWS::OpenSearch::AssociatePackageRequest, ::AWS::OpenSearch::AssociatePackageResponse, "POST", "/2021-01-01/packages/associate/{PackageID}/{DomainName}", path_shape: "AssociatePackageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Operation in the Amazon OpenSearch Service API for associating
    # multiple packages with a domain simultaneously.
    rest_operation associate_packages, "AssociatePackages", ::AWS::OpenSearch::AssociatePackagesRequest, ::AWS::OpenSearch::AssociatePackagesResponse, "POST", "/2021-01-01/packages/associateMultiple",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Attaches a data source to an OpenSearch application. The data source
    # must be an Amazon OpenSearch Service domain. If both the application
    # and the data source are active, the attachment completes immediately
    # with a status of `ATTACHED`. Otherwise, the operation returns
    # `PENDING` and completes the attachment automatically once both become
    # active. If the attachment cannot be completed, its status becomes
    # `FAILED`. This operation is idempotent: If the data source is already
    # attached or pending, the operation returns the existing attachment.
    rest_operation attach_data_source, "AttachDataSource", ::AWS::OpenSearch::AttachDataSourceRequest, ::AWS::OpenSearch::AttachDataSourceResponse, "POST", "/2021-01-01/opensearch/application/{id}/attachDataSource", path_shape: "AttachDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Provides access to an Amazon OpenSearch Service domain through the use
    # of an interface VPC endpoint.
    rest_operation authorize_vpc_endpoint_access, "AuthorizeVpcEndpointAccess", ::AWS::OpenSearch::AuthorizeVpcEndpointAccessRequest, ::AWS::OpenSearch::AuthorizeVpcEndpointAccessResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/authorizeVpcEndpointAccess", path_shape: "AuthorizeVpcEndpointAccessRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Cancels a pending configuration change on an Amazon OpenSearch Service
    # domain.
    rest_operation cancel_domain_config_change, "CancelDomainConfigChange", ::AWS::OpenSearch::CancelDomainConfigChangeRequest, ::AWS::OpenSearch::CancelDomainConfigChangeResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/config/cancel", path_shape: "CancelDomainConfigChangeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Cancels an in-progress ingestion job. Documents that were already
    # indexed before the cancellation remain in the index.
    rest_operation cancel_ingestion_job, "CancelIngestionJob", ::AWS::OpenSearch::CancelIngestionJobRequest, ::AWS::OpenSearch::CancelIngestionJobResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/ingestionJob/{IngestionJobId}/cancel", path_shape: "CancelIngestionJobRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels a scheduled service software update for an Amazon OpenSearch
    # Service domain. You can only perform this operation before the
    # `AutomatedUpdateDate` and when the domain's `UpdateStatus` is
    # `PENDING_UPDATE`. For more information, see [Service software updates
    # in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
    rest_operation cancel_service_software_update, "CancelServiceSoftwareUpdate", ::AWS::OpenSearch::CancelServiceSoftwareUpdateRequest, ::AWS::OpenSearch::CancelServiceSoftwareUpdateResponse, "POST", "/2021-01-01/opensearch/serviceSoftwareUpdate/cancel",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Compares the metadata of two domains and reports where they differ.
    # Use this operation to check that a secondary domain is configured
    # consistently with its primary before you rely on it, because
    # replication copies index data but does not copy domain metadata such
    # as index templates, ingest pipelines, or security roles.
    #
    # You choose which categories to compare. The response reports, for each
    # category, how many items match, how many exist on only one domain, and
    # which fields diverge.
    rest_operation compare_domain_configuration, "CompareDomainConfiguration", ::AWS::OpenSearch::CompareDomainConfigurationRequest, ::AWS::OpenSearch::CompareDomainConfigurationResponse, "POST", "/2021-01-01/opensearch/compareDomainConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Creates an OpenSearch UI application. For more information, see [Using
    # the OpenSearch user interface in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html).
    rest_operation create_application, "CreateApplication", ::AWS::OpenSearch::CreateApplicationRequest, ::AWS::OpenSearch::CreateApplicationResponse, "POST", "/2021-01-01/opensearch/application",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, ConflictException, DisabledOperationException, InternalException, ValidationException],
      idempotency_token: true

    # Creates an Amazon OpenSearch Service domain. For more information, see
    # [Creating and managing Amazon OpenSearch Service
    # domains](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html).
    rest_operation create_domain, "CreateDomain", ::AWS::OpenSearch::CreateDomainRequest, ::AWS::OpenSearch::CreateDomainResponse, "POST", "/2021-01-01/opensearch/domain",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, InvalidTypeException, LimitExceededException, ResourceAlreadyExistsException, ValidationException]

    # Creates an OpenSearch index with optional automatic semantic
    # enrichment for specified text fields. Automatic semantic enrichment
    # enables semantic search capabilities without requiring machine
    # learning expertise, improving search relevance by up to 20% by
    # understanding search intent and contextual meaning beyond keyword
    # matching. The semantic enrichment process has zero impact on search
    # latency as sparse encodings are stored directly within the index
    # during indexing. For more information, see [Automatic semantic
    # enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/opensearch-semantic-enrichment.html).
    rest_operation create_index, "CreateIndex", ::AWS::OpenSearch::CreateIndexRequest, ::AWS::OpenSearch::CreateIndexResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/index", path_shape: "CreateIndexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DependencyFailureException, DisabledOperationException, InternalException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an ingestion job that performs a one-time bulk ingestion of
    # data from an Amazon S3 bucket into an index in an OpenSearch Service
    # domain. An ingestion job scans the source bucket, indexes the
    # documents it finds, and then completes. To continuously ingest new
    # data as it arrives, use `CreateIngestionStream` instead.
    rest_operation create_ingestion_job, "CreateIngestionJob", ::AWS::OpenSearch::CreateIngestionJobRequest, ::AWS::OpenSearch::CreateIngestionJobResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/ingestionJob", path_shape: "CreateIngestionJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyFailureException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an ingestion stream that continuously ingests data from Amazon
    # S3 buckets into an index in an OpenSearch Service domain. An ingestion
    # stream processes Amazon S3 event notifications delivered to an Amazon
    # SQS queue and ingests new objects as they arrive. The stream continues
    # to ingest data until you delete it. To perform a one-time bulk
    # ingestion instead, use `CreateIngestionJob`.
    rest_operation create_ingestion_stream, "CreateIngestionStream", ::AWS::OpenSearch::CreateIngestionStreamRequest, ::AWS::OpenSearch::CreateIngestionStreamResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/ingestionStream", path_shape: "CreateIngestionStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyFailureException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new cross-cluster search connection from a source Amazon
    # OpenSearch Service domain to a destination domain. For more
    # information, see [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation create_outbound_connection, "CreateOutboundConnection", ::AWS::OpenSearch::CreateOutboundConnectionRequest, ::AWS::OpenSearch::CreateOutboundConnectionResponse, "POST", "/2021-01-01/opensearch/cc/outboundConnection",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, LimitExceededException, ResourceAlreadyExistsException]

    # Creates a package for use with Amazon OpenSearch Service domains. For
    # more information, see [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation create_package, "CreatePackage", ::AWS::OpenSearch::CreatePackageRequest, ::AWS::OpenSearch::CreatePackageResponse, "POST", "/2021-01-01/packages",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceAlreadyExistsException, ValidationException]

    # Creates an Amazon OpenSearch Service-managed VPC endpoint.
    rest_operation create_vpc_endpoint, "CreateVpcEndpoint", ::AWS::OpenSearch::CreateVpcEndpointRequest, ::AWS::OpenSearch::CreateVpcEndpointResponse, "POST", "/2021-01-01/opensearch/vpcEndpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, LimitExceededException, ValidationException]

    # Deletes a specified OpenSearch application.
    rest_operation delete_application, "DeleteApplication", ::AWS::OpenSearch::DeleteApplicationRequest, ::AWS::OpenSearch::DeleteApplicationResponse, "DELETE", "/2021-01-01/opensearch/application/{id}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes a direct-query data source. For more information, see
    # [Deleting an Amazon OpenSearch Service data source with Amazon
    # S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-delete.html).
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::OpenSearch::DeleteDataSourceRequest, ::AWS::OpenSearch::DeleteDataSourceResponse, "DELETE", "/2021-01-01/opensearch/domain/{DomainName}/dataSource/{Name}", path_shape: "DeleteDataSourceRequest",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes a previously configured direct query data source from Amazon
    # OpenSearch Service.
    rest_operation delete_direct_query_data_source, "DeleteDirectQueryDataSource", ::AWS::OpenSearch::DeleteDirectQueryDataSourceRequest, nil, "DELETE", "/2021-01-01/opensearch/directQueryDataSource/{DataSourceName}", return_type: Nil, path_shape: "DeleteDirectQueryDataSourceRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes an Amazon OpenSearch Service domain and all of its data. You
    # can't recover a domain after you delete it.
    rest_operation delete_domain, "DeleteDomain", ::AWS::OpenSearch::DeleteDomainRequest, ::AWS::OpenSearch::DeleteDomainResponse, "DELETE", "/2021-01-01/opensearch/domain/{DomainName}", path_shape: "DeleteDomainRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Allows the destination Amazon OpenSearch Service domain owner to
    # delete an existing inbound cross-cluster search connection. For more
    # information, see [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation delete_inbound_connection, "DeleteInboundConnection", ::AWS::OpenSearch::DeleteInboundConnectionRequest, ::AWS::OpenSearch::DeleteInboundConnectionResponse, "DELETE", "/2021-01-01/opensearch/cc/inboundConnection/{ConnectionId}", path_shape: "DeleteInboundConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Deletes an OpenSearch index. This operation permanently removes the
    # index and cannot be undone.
    rest_operation delete_index, "DeleteIndex", ::AWS::OpenSearch::DeleteIndexRequest, ::AWS::OpenSearch::DeleteIndexResponse, "DELETE", "/2021-01-01/opensearch/domain/{DomainName}/index/{IndexName}", path_shape: "DeleteIndexRequest",
      errors: [AccessDeniedException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an ingestion stream. Documents that were already indexed by
    # the stream remain in the index.
    rest_operation delete_ingestion_stream, "DeleteIngestionStream", ::AWS::OpenSearch::DeleteIngestionStreamRequest, ::AWS::OpenSearch::DeleteIngestionStreamResponse, "DELETE", "/2021-01-01/opensearch/domain/{DomainName}/ingestionStream/{IngestionStreamId}", path_shape: "DeleteIngestionStreamRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows the source Amazon OpenSearch Service domain owner to delete an
    # existing outbound cross-cluster search connection. For more
    # information, see [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation delete_outbound_connection, "DeleteOutboundConnection", ::AWS::OpenSearch::DeleteOutboundConnectionRequest, ::AWS::OpenSearch::DeleteOutboundConnectionResponse, "DELETE", "/2021-01-01/opensearch/cc/outboundConnection/{ConnectionId}", path_shape: "DeleteOutboundConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Deletes an Amazon OpenSearch Service package. For more information,
    # see [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation delete_package, "DeletePackage", ::AWS::OpenSearch::DeletePackageRequest, ::AWS::OpenSearch::DeletePackageResponse, "DELETE", "/2021-01-01/packages/{PackageID}", path_shape: "DeletePackageRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes an Amazon OpenSearch Service-managed interface VPC endpoint.
    rest_operation delete_vpc_endpoint, "DeleteVpcEndpoint", ::AWS::OpenSearch::DeleteVpcEndpointRequest, ::AWS::OpenSearch::DeleteVpcEndpointResponse, "DELETE", "/2021-01-01/opensearch/vpcEndpoints/{VpcEndpointId}", path_shape: "DeleteVpcEndpointRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Deregisters a capability from an OpenSearch UI application. This
    # operation removes the capability and its associated configuration.
    rest_operation deregister_capability, "DeregisterCapability", ::AWS::OpenSearch::DeregisterCapabilityRequest, ::AWS::OpenSearch::DeregisterCapabilityResponse, "DELETE", "/2021-01-01/opensearch/application/{applicationId}/capability/deregister/{capabilityName}", path_shape: "DeregisterCapabilityRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the current status and details of a specific data source
    # attachment for an OpenSearch application. Throws a
    # `ResourceNotFoundException` if no attachment record exists for the
    # specified application and data source combination.
    rest_operation describe_data_source_attachment, "DescribeDataSourceAttachment", ::AWS::OpenSearch::DescribeDataSourceAttachmentRequest, ::AWS::OpenSearch::DescribeDataSourceAttachmentResponse, "POST", "/2021-01-01/opensearch/application/{id}/describeDataSourceAttachment", path_shape: "DescribeDataSourceAttachmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes the domain configuration for the specified Amazon OpenSearch
    # Service domain, including the domain ID, domain service endpoint, and
    # domain ARN.
    rest_operation describe_domain, "DescribeDomain", ::AWS::OpenSearch::DescribeDomainRequest, ::AWS::OpenSearch::DescribeDomainResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}", path_shape: "DescribeDomainRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the list of optimizations that Auto-Tune has made to an Amazon
    # OpenSearch Service domain. For more information, see [Auto-Tune for
    # Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
    rest_operation describe_domain_auto_tunes, "DescribeDomainAutoTunes", ::AWS::OpenSearch::DescribeDomainAutoTunesRequest, ::AWS::OpenSearch::DescribeDomainAutoTunesResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/autoTunes", path_shape: "DescribeDomainAutoTunesRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns information about the current blue/green deployment happening
    # on an Amazon OpenSearch Service domain. For more information, see
    # [Making configuration changes in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes.html).
    rest_operation describe_domain_change_progress, "DescribeDomainChangeProgress", ::AWS::OpenSearch::DescribeDomainChangeProgressRequest, ::AWS::OpenSearch::DescribeDomainChangeProgressResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/progress", path_shape: "DescribeDomainChangeProgressRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the configuration of an Amazon OpenSearch Service domain.
    rest_operation describe_domain_config, "DescribeDomainConfig", ::AWS::OpenSearch::DescribeDomainConfigRequest, ::AWS::OpenSearch::DescribeDomainConfigResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/config", path_shape: "DescribeDomainConfigRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns information about domain and node health, the standby
    # Availability Zone, number of nodes per Availability Zone, and shard
    # count per node.
    rest_operation describe_domain_health, "DescribeDomainHealth", ::AWS::OpenSearch::DescribeDomainHealthRequest, ::AWS::OpenSearch::DescribeDomainHealthResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/health", path_shape: "DescribeDomainHealthRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns information about domain and nodes, including data nodes,
    # master nodes, ultrawarm nodes, Availability Zone(s), standby nodes,
    # node configurations, and node states.
    rest_operation describe_domain_nodes, "DescribeDomainNodes", ::AWS::OpenSearch::DescribeDomainNodesRequest, ::AWS::OpenSearch::DescribeDomainNodesResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/nodes", path_shape: "DescribeDomainNodesRequest",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes the replication arrangement that a domain participates in,
    # including the domain's role and the state of its relationship with
    # each peer.
    #
    # A domain that is not replicating is returned with an empty `Peers`
    # list and no `Role`. Returns `ResourceNotFoundException` if the domain
    # does not exist.
    rest_operation describe_domain_replication, "DescribeDomainReplication", ::AWS::OpenSearch::DescribeDomainReplicationRequest, ::AWS::OpenSearch::DescribeDomainReplicationResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/replication", path_shape: "DescribeDomainReplicationRequest",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns domain configuration information about the specified Amazon
    # OpenSearch Service domains.
    rest_operation describe_domains, "DescribeDomains", ::AWS::OpenSearch::DescribeDomainsRequest, ::AWS::OpenSearch::DescribeDomainsResponse, "POST", "/2021-01-01/opensearch/domain-info",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ValidationException]

    # Describes the progress of a pre-update dry run analysis on an Amazon
    # OpenSearch Service domain. For more information, see [Determining
    # whether a change will cause a blue/green
    # deployment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#dryrun).
    rest_operation describe_dry_run_progress, "DescribeDryRunProgress", ::AWS::OpenSearch::DescribeDryRunProgressRequest, ::AWS::OpenSearch::DescribeDryRunProgressResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/dryRun", path_shape: "DescribeDryRunProgressRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists all the inbound cross-cluster search connections for a
    # destination (remote) Amazon OpenSearch Service domain. For more
    # information, see [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation describe_inbound_connections, "DescribeInboundConnections", ::AWS::OpenSearch::DescribeInboundConnectionsRequest, ::AWS::OpenSearch::DescribeInboundConnectionsResponse, "POST", "/2021-01-01/opensearch/cc/inboundConnection/search",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InvalidPaginationTokenException]

    # Describes the details of an existing insight for an Amazon OpenSearch
    # Service domain. Returns detailed fields associated with the specified
    # insight, such as text descriptions and metric data.
    rest_operation describe_insight_details, "DescribeInsightDetails", ::AWS::OpenSearch::DescribeInsightDetailsRequest, ::AWS::OpenSearch::DescribeInsightDetailsResponse, "POST", "/2021-01-01/opensearch/insight-details",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Describes the instance count, storage, and master node limits for a
    # given OpenSearch or Elasticsearch version and instance type.
    rest_operation describe_instance_type_limits, "DescribeInstanceTypeLimits", ::AWS::OpenSearch::DescribeInstanceTypeLimitsRequest, ::AWS::OpenSearch::DescribeInstanceTypeLimitsResponse, "GET", "/2021-01-01/opensearch/instanceTypeLimits/{EngineVersion}/{InstanceType}", path_shape: "DescribeInstanceTypeLimitsRequest",
      errors: [BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Lists all the outbound cross-cluster connections for a local (source)
    # Amazon OpenSearch Service domain. For more information, see
    # [Cross-cluster search for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
    rest_operation describe_outbound_connections, "DescribeOutboundConnections", ::AWS::OpenSearch::DescribeOutboundConnectionsRequest, ::AWS::OpenSearch::DescribeOutboundConnectionsResponse, "POST", "/2021-01-01/opensearch/cc/outboundConnection/search",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InvalidPaginationTokenException]

    # Describes all packages available to OpenSearch Service. For more
    # information, see [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation describe_packages, "DescribePackages", ::AWS::OpenSearch::DescribePackagesRequest, ::AWS::OpenSearch::DescribePackagesResponse, "POST", "/2021-01-01/packages/describe",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes the available Amazon OpenSearch Service Reserved Instance
    # offerings for a given Region. For more information, see [Reserved
    # Instances in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ri.html).
    rest_operation describe_reserved_instance_offerings, "DescribeReservedInstanceOfferings", ::AWS::OpenSearch::DescribeReservedInstanceOfferingsRequest, ::AWS::OpenSearch::DescribeReservedInstanceOfferingsResponse, "GET", "/2021-01-01/opensearch/reservedInstanceOfferings",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes the Amazon OpenSearch Service instances that you have
    # reserved in a given Region. For more information, see [Reserved
    # Instances in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ri.html).
    rest_operation describe_reserved_instances, "DescribeReservedInstances", ::AWS::OpenSearch::DescribeReservedInstancesRequest, ::AWS::OpenSearch::DescribeReservedInstancesResponse, "GET", "/2021-01-01/opensearch/reservedInstances",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Describes one or more Amazon OpenSearch Service-managed VPC endpoints.
    rest_operation describe_vpc_endpoints, "DescribeVpcEndpoints", ::AWS::OpenSearch::DescribeVpcEndpointsRequest, ::AWS::OpenSearch::DescribeVpcEndpointsResponse, "POST", "/2021-01-01/opensearch/vpcEndpoints/describe",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ValidationException]

    # Removes a data source from an OpenSearch application. The application
    # must be in the `ACTIVE` state. This operation removes the data source
    # saved object from the application and deletes the attachment record.
    # Throws a `ConflictException` if the specified data source has a
    # `PENDING` attachment, and a `ResourceNotFoundException` if the data
    # source is not currently attached to the application.
    rest_operation detach_data_source, "DetachDataSource", ::AWS::OpenSearch::DetachDataSourceRequest, ::AWS::OpenSearch::DetachDataSourceResponse, "POST", "/2021-01-01/opensearch/application/{id}/detachDataSource", path_shape: "DetachDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Removes a package from the specified Amazon OpenSearch Service domain.
    # The package can't be in use with any OpenSearch index for the
    # dissociation to succeed. The package is still available in OpenSearch
    # Service for association later. For more information, see [Custom
    # packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation dissociate_package, "DissociatePackage", ::AWS::OpenSearch::DissociatePackageRequest, ::AWS::OpenSearch::DissociatePackageResponse, "POST", "/2021-01-01/packages/dissociate/{PackageID}/{DomainName}", path_shape: "DissociatePackageRequest",
      errors: [AccessDeniedException, BaseException, ConflictException, InternalException, ResourceNotFoundException, ValidationException]

    # Dissociates multiple packages from a domain simultaneously.
    rest_operation dissociate_packages, "DissociatePackages", ::AWS::OpenSearch::DissociatePackagesRequest, ::AWS::OpenSearch::DissociatePackagesResponse, "POST", "/2021-01-01/packages/dissociateMultiple",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Promotes a secondary domain to primary without coordinating with the
    # current primary. Use this operation when the primary is unreachable
    # and you cannot wait for it to recover.
    #
    # Writes that had not yet replicated when the primary became unreachable
    # are lost. You must set `AllowDataLoss` to acknowledge this. To promote
    # a domain without losing writes, use the `SwitchoverReplication`
    # operation instead.
    #
    # Call this operation in the Region of the domain you want to promote.
    rest_operation failover_replication, "FailoverReplication", ::AWS::OpenSearch::FailoverReplicationRequest, ::AWS::OpenSearch::FailoverReplicationResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/replication/failover", path_shape: "FailoverReplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves the configuration and status of an existing OpenSearch
    # application.
    rest_operation get_application, "GetApplication", ::AWS::OpenSearch::GetApplicationRequest, ::AWS::OpenSearch::GetApplicationResponse, "GET", "/2021-01-01/opensearch/application/{id}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about a registered capability for an OpenSearch
    # UI application, including its configuration and current status.
    rest_operation get_capability, "GetCapability", ::AWS::OpenSearch::GetCapabilityRequest, ::AWS::OpenSearch::GetCapabilityResponse, "GET", "/2021-01-01/opensearch/application/{applicationId}/capability/{capabilityName}", path_shape: "GetCapabilityRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a map of OpenSearch or Elasticsearch versions and the versions
    # you can upgrade them to.
    rest_operation get_compatible_versions, "GetCompatibleVersions", ::AWS::OpenSearch::GetCompatibleVersionsRequest, ::AWS::OpenSearch::GetCompatibleVersionsResponse, "GET", "/2021-01-01/opensearch/compatibleVersions",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about a direct query data source.
    rest_operation get_data_source, "GetDataSource", ::AWS::OpenSearch::GetDataSourceRequest, ::AWS::OpenSearch::GetDataSourceResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/dataSource/{Name}", path_shape: "GetDataSourceRequest",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Gets the ARN of the current default application.
    #
    # If the default application isn't set, the operation returns a resource
    # not found error.
    rest_operation get_default_application_setting, "GetDefaultApplicationSetting", ::AWS::OpenSearch::GetDefaultApplicationSettingRequest, ::AWS::OpenSearch::GetDefaultApplicationSettingResponse, "GET", "/2021-01-01/opensearch/defaultApplicationSetting",
      errors: [AccessDeniedException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns detailed configuration information for a specific direct query
    # data source in Amazon OpenSearch Service.
    rest_operation get_direct_query_data_source, "GetDirectQueryDataSource", ::AWS::OpenSearch::GetDirectQueryDataSourceRequest, ::AWS::OpenSearch::GetDirectQueryDataSourceResponse, "GET", "/2021-01-01/opensearch/directQueryDataSource/{DataSourceName}", path_shape: "GetDirectQueryDataSourceRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # The status of the maintenance action.
    rest_operation get_domain_maintenance_status, "GetDomainMaintenanceStatus", ::AWS::OpenSearch::GetDomainMaintenanceStatusRequest, ::AWS::OpenSearch::GetDomainMaintenanceStatusResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/domainMaintenance", path_shape: "GetDomainMaintenanceStatusRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about an OpenSearch index including its schema
    # and semantic enrichment configuration. Use this operation to view the
    # current index structure and semantic search settings.
    rest_operation get_index, "GetIndex", ::AWS::OpenSearch::GetIndexRequest, ::AWS::OpenSearch::GetIndexResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/index/{IndexName}", path_shape: "GetIndexRequest",
      errors: [AccessDeniedException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an ingestion job, including its
    # configuration, status, and processing state.
    rest_operation get_ingestion_job, "GetIngestionJob", ::AWS::OpenSearch::GetIngestionJobRequest, ::AWS::OpenSearch::GetIngestionJobResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/ingestionJob/{IngestionJobId}", path_shape: "GetIngestionJobRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about an ingestion stream, including its
    # configuration, status, and processing state.
    rest_operation get_ingestion_stream, "GetIngestionStream", ::AWS::OpenSearch::GetIngestionStreamRequest, ::AWS::OpenSearch::GetIngestionStreamResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/ingestionStream/{IngestionStreamId}", path_shape: "GetIngestionStreamRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the current status and progress of a migration job,
    # including the number of exported and imported objects and error
    # details if the migration failed.
    rest_operation get_migration, "GetMigration", ::AWS::OpenSearch::GetMigrationRequest, ::AWS::OpenSearch::GetMigrationResponse, "GET", "/2021-01-01/opensearch/app-migrations/{migrationId}", path_shape: "GetMigrationRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a list of Amazon OpenSearch Service package versions, along
    # with their creation time, commit message, and plugin properties (if
    # the package is a zip plugin package). For more information, see
    # [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation get_package_version_history, "GetPackageVersionHistory", ::AWS::OpenSearch::GetPackageVersionHistoryRequest, ::AWS::OpenSearch::GetPackageVersionHistoryResponse, "GET", "/2021-01-01/packages/{PackageID}/history", path_shape: "GetPackageVersionHistoryRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves the complete history of the last 10 upgrades performed on an
    # Amazon OpenSearch Service domain.
    rest_operation get_upgrade_history, "GetUpgradeHistory", ::AWS::OpenSearch::GetUpgradeHistoryRequest, ::AWS::OpenSearch::GetUpgradeHistoryResponse, "GET", "/2021-01-01/opensearch/upgradeDomain/{DomainName}/history", path_shape: "GetUpgradeHistoryRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the most recent status of the last upgrade or upgrade
    # eligibility check performed on an Amazon OpenSearch Service domain.
    rest_operation get_upgrade_status, "GetUpgradeStatus", ::AWS::OpenSearch::GetUpgradeStatusRequest, ::AWS::OpenSearch::GetUpgradeStatusResponse, "GET", "/2021-01-01/opensearch/upgradeDomain/{DomainName}/status", path_shape: "GetUpgradeStatusRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Submits feedback for an existing insight in an Amazon OpenSearch
    # Service domain. Allows users to provide a thumbs up or thumbs down
    # rating and optional text feedback for a specific insight.
    rest_operation insight_feedback, "InsightFeedback", ::AWS::OpenSearch::InsightFeedbackRequest, ::AWS::OpenSearch::InsightFeedbackResponse, "POST", "/2021-01-01/opensearch/insight-feedback",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Lists all OpenSearch applications under your account.
    rest_operation list_applications, "ListApplications", ::AWS::OpenSearch::ListApplicationsRequest, ::AWS::OpenSearch::ListApplicationsResponse, "GET", "/2021-01-01/opensearch/list-applications",
      errors: [AccessDeniedException, BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a paginated list of all data source attachments for an
    # OpenSearch application, including attachments in all states
    # (`PENDING`, `ATTACHED`, and `FAILED`).
    rest_operation list_data_source_attachments, "ListDataSourceAttachments", ::AWS::OpenSearch::ListDataSourceAttachmentsRequest, ::AWS::OpenSearch::ListDataSourceAttachmentsResponse, "POST", "/2021-01-01/opensearch/application/{id}/listDataSourceAttachments", path_shape: "ListDataSourceAttachmentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists direct-query data sources for a specific domain. For more
    # information, see For more information, see [Working with Amazon
    # OpenSearch Service direct queries with Amazon
    # S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3.html).
    rest_operation list_data_sources, "ListDataSources", ::AWS::OpenSearch::ListDataSourcesRequest, ::AWS::OpenSearch::ListDataSourcesResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/dataSource", path_shape: "ListDataSourcesRequest",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists an inventory of all the direct query data sources that you have
    # configured within Amazon OpenSearch Service.
    rest_operation list_direct_query_data_sources, "ListDirectQueryDataSources", ::AWS::OpenSearch::ListDirectQueryDataSourcesRequest, ::AWS::OpenSearch::ListDirectQueryDataSourcesResponse, "GET", "/2021-01-01/opensearch/directQueryDataSource",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # A list of maintenance actions for the domain.
    rest_operation list_domain_maintenances, "ListDomainMaintenances", ::AWS::OpenSearch::ListDomainMaintenancesRequest, ::AWS::OpenSearch::ListDomainMaintenancesResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/domainMaintenances", path_shape: "ListDomainMaintenancesRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns the names of all Amazon OpenSearch Service domains owned by
    # the current user in the active Region.
    rest_operation list_domain_names, "ListDomainNames", ::AWS::OpenSearch::ListDomainNamesRequest, ::AWS::OpenSearch::ListDomainNamesResponse, "GET", "/2021-01-01/domain",
      errors: [BaseException, ValidationException]

    # Lists all Amazon OpenSearch Service domains associated with a given
    # package. For more information, see [Custom packages for Amazon
    # OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation list_domains_for_package, "ListDomainsForPackage", ::AWS::OpenSearch::ListDomainsForPackageRequest, ::AWS::OpenSearch::ListDomainsForPackageResponse, "GET", "/2021-01-01/packages/{PackageID}/domains", path_shape: "ListDomainsForPackageRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns a list of ingestion jobs in a domain.
    rest_operation list_ingestion_jobs, "ListIngestionJobs", ::AWS::OpenSearch::ListIngestionJobsRequest, ::AWS::OpenSearch::ListIngestionJobsResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/ingestionJobs", path_shape: "ListIngestionJobsRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of ingestion streams in a domain.
    rest_operation list_ingestion_streams, "ListIngestionStreams", ::AWS::OpenSearch::ListIngestionStreamsRequest, ::AWS::OpenSearch::ListIngestionStreamsResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/ingestionStreams", path_shape: "ListIngestionStreamsRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists insights for an Amazon OpenSearch Service domain or Amazon Web
    # Services account. Returns a paginated list of insights based on the
    # specified entity, filters, time range, and sort order.
    rest_operation list_insights, "ListInsights", ::AWS::OpenSearch::ListInsightsRequest, ::AWS::OpenSearch::ListInsightsResponse, "POST", "/2021-01-01/opensearch/insights",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Lists all instance types and available features for a given OpenSearch
    # or Elasticsearch version.
    rest_operation list_instance_type_details, "ListInstanceTypeDetails", ::AWS::OpenSearch::ListInstanceTypeDetailsRequest, ::AWS::OpenSearch::ListInstanceTypeDetailsResponse, "GET", "/2021-01-01/opensearch/instanceTypeDetails/{EngineVersion}", path_shape: "ListInstanceTypeDetailsRequest",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists migration jobs for an Amazon OpenSearch Service application. You
    # can filter results by migration status. Use pagination to ensure that
    # the operation returns quickly and successfully.
    rest_operation list_migrations, "ListMigrations", ::AWS::OpenSearch::ListMigrationsRequest, ::AWS::OpenSearch::ListMigrationsResponse, "GET", "/2021-01-01/opensearch/app-migrations",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ValidationException]

    # Lists all packages associated with an Amazon OpenSearch Service
    # domain. For more information, see [Custom packages for Amazon
    # OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation list_packages_for_domain, "ListPackagesForDomain", ::AWS::OpenSearch::ListPackagesForDomainRequest, ::AWS::OpenSearch::ListPackagesForDomainResponse, "GET", "/2021-01-01/domain/{DomainName}/packages", path_shape: "ListPackagesForDomainRequest",
      errors: [AccessDeniedException, BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves a list of configuration changes that are scheduled for a
    # domain. These changes can be [service software
    # updates](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html)
    # or [blue/green Auto-Tune
    # enhancements](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types).
    rest_operation list_scheduled_actions, "ListScheduledActions", ::AWS::OpenSearch::ListScheduledActionsRequest, ::AWS::OpenSearch::ListScheduledActionsResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/scheduledActions", path_shape: "ListScheduledActionsRequest",
      errors: [BaseException, InternalException, InvalidPaginationTokenException, ResourceNotFoundException, ValidationException]

    # Returns all resource tags for an Amazon OpenSearch Service domain,
    # data source, or application. For more information, see [Tagging Amazon
    # OpenSearch Service
    # resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-awsresourcetagging.html).
    rest_operation list_tags, "ListTags", ::AWS::OpenSearch::ListTagsRequest, ::AWS::OpenSearch::ListTagsResponse, "GET", "/2021-01-01/tags",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Lists all versions of OpenSearch and Elasticsearch that Amazon
    # OpenSearch Service supports.
    rest_operation list_versions, "ListVersions", ::AWS::OpenSearch::ListVersionsRequest, ::AWS::OpenSearch::ListVersionsResponse, "GET", "/2021-01-01/opensearch/versions",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about each Amazon Web Services principal that is
    # allowed to access a given Amazon OpenSearch Service domain through the
    # use of an interface VPC endpoint.
    rest_operation list_vpc_endpoint_access, "ListVpcEndpointAccess", ::AWS::OpenSearch::ListVpcEndpointAccessRequest, ::AWS::OpenSearch::ListVpcEndpointAccessResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/listVpcEndpointAccess", path_shape: "ListVpcEndpointAccessRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Retrieves all Amazon OpenSearch Service-managed VPC endpoints in the
    # current Amazon Web Services account and Region.
    rest_operation list_vpc_endpoints, "ListVpcEndpoints", ::AWS::OpenSearch::ListVpcEndpointsRequest, ::AWS::OpenSearch::ListVpcEndpointsResponse, "GET", "/2021-01-01/opensearch/vpcEndpoints",
      errors: [BaseException, DisabledOperationException, InternalException]

    # Retrieves all Amazon OpenSearch Service-managed VPC endpoints
    # associated with a particular domain.
    rest_operation list_vpc_endpoints_for_domain, "ListVpcEndpointsForDomain", ::AWS::OpenSearch::ListVpcEndpointsForDomainRequest, ::AWS::OpenSearch::ListVpcEndpointsForDomainResponse, "GET", "/2021-01-01/opensearch/domain/{DomainName}/vpcEndpoints", path_shape: "ListVpcEndpointsForDomainRequest",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException]

    # Allows you to purchase Amazon OpenSearch Service Reserved Instances.
    rest_operation purchase_reserved_instance_offering, "PurchaseReservedInstanceOffering", ::AWS::OpenSearch::PurchaseReservedInstanceOfferingRequest, ::AWS::OpenSearch::PurchaseReservedInstanceOfferingResponse, "POST", "/2021-01-01/opensearch/purchaseReservedInstanceOffering",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ValidationException]

    # Sets the default application to the application with the specified
    # ARN.
    #
    # To remove the default application, use the
    # `GetDefaultApplicationSetting` operation to get the current default
    # and then call the `PutDefaultApplicationSetting` with the current
    # applications ARN and the `setAsDefault` parameter set to `false`.
    rest_operation put_default_application_setting, "PutDefaultApplicationSetting", ::AWS::OpenSearch::PutDefaultApplicationSettingRequest, ::AWS::OpenSearch::PutDefaultApplicationSettingResponse, "PUT", "/2021-01-01/opensearch/defaultApplicationSetting",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, ResourceNotFoundException, ValidationException]

    # Registers a capability for an OpenSearch UI application. Use this
    # operation to enable specific capabilities, such as AI features, for a
    # given application. The capability configuration defines the type and
    # settings of the capability to register. For more information about the
    # AI features, see [Agentic AI for OpenSearch
    # UI](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application-ai-assistant.html).
    rest_operation register_capability, "RegisterCapability", ::AWS::OpenSearch::RegisterCapabilityRequest, ::AWS::OpenSearch::RegisterCapabilityResponse, "POST", "/2021-01-01/opensearch/application/{applicationId}/capability/register", path_shape: "RegisterCapabilityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Allows the remote Amazon OpenSearch Service domain owner to reject an
    # inbound cross-cluster connection request.
    rest_operation reject_inbound_connection, "RejectInboundConnection", ::AWS::OpenSearch::RejectInboundConnectionRequest, ::AWS::OpenSearch::RejectInboundConnectionResponse, "PUT", "/2021-01-01/opensearch/cc/inboundConnection/{ConnectionId}/reject", path_shape: "RejectInboundConnectionRequest",
      errors: [DisabledOperationException, ResourceNotFoundException]

    # Stops replicating a domain to its peer. Replication ends for both
    # domains, and each domain keeps the data it holds at that point.
    # Neither domain is deleted.
    rest_operation remove_replication_peer, "RemoveReplicationPeer", ::AWS::OpenSearch::RemoveReplicationPeerRequest, ::AWS::OpenSearch::RemoveReplicationPeerResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/replication/removePeer", path_shape: "RemoveReplicationPeerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Removes the specified set of tags from an Amazon OpenSearch Service
    # domain, data source, or application. For more information, see
    # [Tagging Amazon OpenSearch Service
    # resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains.html#managedomains-awsresorcetagging).
    rest_operation remove_tags, "RemoveTags", ::AWS::OpenSearch::RemoveTagsRequest, nil, "POST", "/2021-01-01/tags-removal", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ValidationException]

    # Revokes access to an Amazon OpenSearch Service domain that was
    # provided through an interface VPC endpoint.
    rest_operation revoke_vpc_endpoint_access, "RevokeVpcEndpointAccess", ::AWS::OpenSearch::RevokeVpcEndpointAccessRequest, ::AWS::OpenSearch::RevokeVpcEndpointAccessResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/revokeVpcEndpointAccess", path_shape: "RevokeVpcEndpointAccessRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Rolls back a service software update for a domain to the previous
    # version. For more information, see [Service software updates in Amazon
    # OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
    rest_operation rollback_service_software_update, "RollbackServiceSoftwareUpdate", ::AWS::OpenSearch::RollbackServiceSoftwareUpdateRequest, ::AWS::OpenSearch::RollbackServiceSoftwareUpdateResponse, "POST", "/2021-01-01/opensearch/serviceSoftwareUpdate/rollback",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Starts the node maintenance process on the data node. These processes
    # can include a node reboot, an Opensearch or Elasticsearch process
    # restart, or a Dashboard or Kibana restart.
    rest_operation start_domain_maintenance, "StartDomainMaintenance", ::AWS::OpenSearch::StartDomainMaintenanceRequest, ::AWS::OpenSearch::StartDomainMaintenanceResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/domainMaintenance", path_shape: "StartDomainMaintenanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Initiates a migration job to migrate saved objects from a data source
    # to an Amazon OpenSearch Service application workspace. Saved objects
    # include dashboards, visualizations, index patterns, and searches. You
    # can specify export filters to control the scope of the migration and a
    # conflict resolution strategy for handling existing objects in the
    # target workspace.
    rest_operation start_migration, "StartMigration", ::AWS::OpenSearch::StartMigrationRequest, ::AWS::OpenSearch::StartMigrationResponse, "POST", "/2021-01-01/opensearch/app-migrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Schedules a service software update for an Amazon OpenSearch Service
    # domain. For more information, see [Service software updates in Amazon
    # OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
    rest_operation start_service_software_update, "StartServiceSoftwareUpdate", ::AWS::OpenSearch::StartServiceSoftwareUpdateRequest, ::AWS::OpenSearch::StartServiceSoftwareUpdateResponse, "POST", "/2021-01-01/opensearch/serviceSoftwareUpdate/start",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, ResourceNotFoundException, ValidationException]

    # Promotes a secondary domain to primary, coordinating with the current
    # primary so that no writes are lost. Use this operation for planned
    # role changes, such as testing your recovery procedure or moving write
    # traffic to another Region.
    #
    # Call this operation in the Region of the domain you want to promote.
    # If the current primary is unreachable, use the `FailoverReplication`
    # operation instead.
    rest_operation switchover_replication, "SwitchoverReplication", ::AWS::OpenSearch::SwitchoverReplicationRequest, ::AWS::OpenSearch::SwitchoverReplicationResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/replication/switchover", path_shape: "SwitchoverReplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Updates the configuration and settings of an existing OpenSearch
    # application.
    rest_operation update_application, "UpdateApplication", ::AWS::OpenSearch::UpdateApplicationRequest, ::AWS::OpenSearch::UpdateApplicationResponse, "PUT", "/2021-01-01/opensearch/application/{id}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Manages a cloned blue/green upgrade that is in progress on a domain.
    # Use it to shift a percentage of search traffic to the cloned cluster,
    # to cut over to the cloned cluster or back to the primary cluster, or
    # to change the retention period. Specify exactly one of
    # `TrafficSplitOptions`, `CutoverOptions`, or `RetentionOptions` in each
    # request.
    rest_operation update_clone, "UpdateClone", ::AWS::OpenSearch::UpdateCloneRequest, ::AWS::OpenSearch::UpdateCloneResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/clone", path_shape: "UpdateCloneRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Updates a direct-query data source. For more information, see [Working
    # with Amazon OpenSearch Service data source integrations with Amazon
    # S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html).
    rest_operation update_data_source, "UpdateDataSource", ::AWS::OpenSearch::UpdateDataSourceRequest, ::AWS::OpenSearch::UpdateDataSourceResponse, "PUT", "/2021-01-01/opensearch/domain/{DomainName}/dataSource/{Name}", path_shape: "UpdateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Updates the configuration or properties of an existing direct query
    # data source in Amazon OpenSearch Service.
    rest_operation update_direct_query_data_source, "UpdateDirectQueryDataSource", ::AWS::OpenSearch::UpdateDirectQueryDataSourceRequest, ::AWS::OpenSearch::UpdateDirectQueryDataSourceResponse, "PUT", "/2021-01-01/opensearch/directQueryDataSource/{DataSourceName}", path_shape: "UpdateDirectQueryDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Modifies the cluster configuration of the specified Amazon OpenSearch
    # Service domain.
    rest_operation update_domain_config, "UpdateDomainConfig", ::AWS::OpenSearch::UpdateDomainConfigRequest, ::AWS::OpenSearch::UpdateDomainConfigResponse, "POST", "/2021-01-01/opensearch/domain/{DomainName}/config", path_shape: "UpdateDomainConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, InternalException, InvalidTypeException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Updates an existing OpenSearch index schema and semantic enrichment
    # configuration. This operation allows modification of field mappings
    # and semantic search settings for text fields. Changes to semantic
    # enrichment configuration will apply to newly ingested documents.
    rest_operation update_index, "UpdateIndex", ::AWS::OpenSearch::UpdateIndexRequest, ::AWS::OpenSearch::UpdateIndexResponse, "PUT", "/2021-01-01/opensearch/domain/{DomainName}/index/{IndexName}", path_shape: "UpdateIndexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DependencyFailureException, DisabledOperationException, InternalException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a package for use with Amazon OpenSearch Service domains. For
    # more information, see [Custom packages for Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
    rest_operation update_package, "UpdatePackage", ::AWS::OpenSearch::UpdatePackageRequest, ::AWS::OpenSearch::UpdatePackageResponse, "POST", "/2021-01-01/packages/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BaseException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Updates the scope of a package. Scope of the package defines users who
    # can view and associate a package.
    rest_operation update_package_scope, "UpdatePackageScope", ::AWS::OpenSearch::UpdatePackageScopeRequest, ::AWS::OpenSearch::UpdatePackageScopeResponse, "POST", "/2021-01-01/packages/updateScope",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Reschedules a planned domain configuration change for a later time.
    # This change can be a scheduled [service software
    # update](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html)
    # or a [blue/green Auto-Tune
    # enhancement](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types).
    rest_operation update_scheduled_action, "UpdateScheduledAction", ::AWS::OpenSearch::UpdateScheduledActionRequest, ::AWS::OpenSearch::UpdateScheduledActionResponse, "PUT", "/2021-01-01/opensearch/domain/{DomainName}/scheduledAction/update", path_shape: "UpdateScheduledActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, InternalException, LimitExceededException, ResourceNotFoundException, SlotNotAvailableException, ValidationException]

    # Modifies an Amazon OpenSearch Service-managed interface VPC endpoint.
    rest_operation update_vpc_endpoint, "UpdateVpcEndpoint", ::AWS::OpenSearch::UpdateVpcEndpointRequest, ::AWS::OpenSearch::UpdateVpcEndpointResponse, "POST", "/2021-01-01/opensearch/vpcEndpoints/update",
      body: input.to_json, content_type: "application/json",
      errors: [BaseException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Allows you to either upgrade your Amazon OpenSearch Service domain or
    # perform an upgrade eligibility check to a compatible version of
    # OpenSearch or Elasticsearch.
    rest_operation upgrade_domain, "UpgradeDomain", ::AWS::OpenSearch::UpgradeDomainRequest, ::AWS::OpenSearch::UpgradeDomainResponse, "POST", "/2021-01-01/opensearch/upgradeDomain",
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

    def describe_inbound_connections_pages(input : DescribeInboundConnectionsRequest) : ::Iterator(DescribeInboundConnectionsResponse)
      Paginators::DescribeInboundConnections.new(self, input)
    end

    define_kwargs_overload(:describe_inbound_connections_pages, DescribeInboundConnectionsRequest, ::Iterator(DescribeInboundConnectionsResponse))

    def describe_inbound_connections_each_item(input : DescribeInboundConnectionsRequest) : ::Iterator(InboundConnection)
      describe_inbound_connections_pages(input).flat_map do |page|
        page.connections || ::Array(InboundConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_inbound_connections_each_item, DescribeInboundConnectionsRequest, ::Iterator(InboundConnection))

    def describe_outbound_connections_pages(input : DescribeOutboundConnectionsRequest) : ::Iterator(DescribeOutboundConnectionsResponse)
      Paginators::DescribeOutboundConnections.new(self, input)
    end

    define_kwargs_overload(:describe_outbound_connections_pages, DescribeOutboundConnectionsRequest, ::Iterator(DescribeOutboundConnectionsResponse))

    def describe_outbound_connections_each_item(input : DescribeOutboundConnectionsRequest) : ::Iterator(OutboundConnection)
      describe_outbound_connections_pages(input).flat_map do |page|
        page.connections || ::Array(OutboundConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_outbound_connections_each_item, DescribeOutboundConnectionsRequest, ::Iterator(OutboundConnection))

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

    def describe_reserved_instance_offerings_pages(input : DescribeReservedInstanceOfferingsRequest) : ::Iterator(DescribeReservedInstanceOfferingsResponse)
      Paginators::DescribeReservedInstanceOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_instance_offerings_pages, DescribeReservedInstanceOfferingsRequest, ::Iterator(DescribeReservedInstanceOfferingsResponse))

    def describe_reserved_instance_offerings_each_item(input : DescribeReservedInstanceOfferingsRequest) : ::Iterator(ReservedInstanceOffering)
      describe_reserved_instance_offerings_pages(input).flat_map do |page|
        page.reserved_instance_offerings || ::Array(ReservedInstanceOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_instance_offerings_each_item, DescribeReservedInstanceOfferingsRequest, ::Iterator(ReservedInstanceOffering))

    def describe_reserved_instances_pages(input : DescribeReservedInstancesRequest) : ::Iterator(DescribeReservedInstancesResponse)
      Paginators::DescribeReservedInstances.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_instances_pages, DescribeReservedInstancesRequest, ::Iterator(DescribeReservedInstancesResponse))

    def describe_reserved_instances_each_item(input : DescribeReservedInstancesRequest) : ::Iterator(ReservedInstance)
      describe_reserved_instances_pages(input).flat_map do |page|
        page.reserved_instances || ::Array(ReservedInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_instances_each_item, DescribeReservedInstancesRequest, ::Iterator(ReservedInstance))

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

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.application_summaries || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_domain_maintenances_pages(input : ListDomainMaintenancesRequest) : ::Iterator(ListDomainMaintenancesResponse)
      Paginators::ListDomainMaintenances.new(self, input)
    end

    define_kwargs_overload(:list_domain_maintenances_pages, ListDomainMaintenancesRequest, ::Iterator(ListDomainMaintenancesResponse))

    def list_domain_maintenances_each_item(input : ListDomainMaintenancesRequest) : ::Iterator(DomainMaintenanceDetails)
      list_domain_maintenances_pages(input).flat_map do |page|
        page.domain_maintenances || ::Array(DomainMaintenanceDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_maintenances_each_item, ListDomainMaintenancesRequest, ::Iterator(DomainMaintenanceDetails))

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

    def list_ingestion_jobs_pages(input : ListIngestionJobsRequest) : ::Iterator(ListIngestionJobsResponse)
      Paginators::ListIngestionJobs.new(self, input)
    end

    define_kwargs_overload(:list_ingestion_jobs_pages, ListIngestionJobsRequest, ::Iterator(ListIngestionJobsResponse))

    def list_ingestion_jobs_each_item(input : ListIngestionJobsRequest) : ::Iterator(IngestionJobSummary)
      list_ingestion_jobs_pages(input).flat_map do |page|
        page.ingestion_job_summaries || ::Array(IngestionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestion_jobs_each_item, ListIngestionJobsRequest, ::Iterator(IngestionJobSummary))

    def list_ingestion_streams_pages(input : ListIngestionStreamsRequest) : ::Iterator(ListIngestionStreamsResponse)
      Paginators::ListIngestionStreams.new(self, input)
    end

    define_kwargs_overload(:list_ingestion_streams_pages, ListIngestionStreamsRequest, ::Iterator(ListIngestionStreamsResponse))

    def list_ingestion_streams_each_item(input : ListIngestionStreamsRequest) : ::Iterator(IngestionStreamSummary)
      list_ingestion_streams_pages(input).flat_map do |page|
        page.ingestion_stream_summaries || ::Array(IngestionStreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestion_streams_each_item, ListIngestionStreamsRequest, ::Iterator(IngestionStreamSummary))

    def list_instance_type_details_pages(input : ListInstanceTypeDetailsRequest) : ::Iterator(ListInstanceTypeDetailsResponse)
      Paginators::ListInstanceTypeDetails.new(self, input)
    end

    define_kwargs_overload(:list_instance_type_details_pages, ListInstanceTypeDetailsRequest, ::Iterator(ListInstanceTypeDetailsResponse))

    def list_instance_type_details_each_item(input : ListInstanceTypeDetailsRequest) : ::Iterator(InstanceTypeDetails)
      list_instance_type_details_pages(input).flat_map do |page|
        page.instance_type_details || ::Array(InstanceTypeDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_type_details_each_item, ListInstanceTypeDetailsRequest, ::Iterator(InstanceTypeDetails))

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

    def list_scheduled_actions_pages(input : ListScheduledActionsRequest) : ::Iterator(ListScheduledActionsResponse)
      Paginators::ListScheduledActions.new(self, input)
    end

    define_kwargs_overload(:list_scheduled_actions_pages, ListScheduledActionsRequest, ::Iterator(ListScheduledActionsResponse))

    def list_scheduled_actions_each_item(input : ListScheduledActionsRequest) : ::Iterator(ScheduledAction)
      list_scheduled_actions_pages(input).flat_map do |page|
        page.scheduled_actions || ::Array(ScheduledAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduled_actions_each_item, ListScheduledActionsRequest, ::Iterator(ScheduledAction))

    def list_versions_pages(input : ListVersionsRequest) : ::Iterator(ListVersionsResponse)
      Paginators::ListVersions.new(self, input)
    end

    define_kwargs_overload(:list_versions_pages, ListVersionsRequest, ::Iterator(ListVersionsResponse))

    def list_versions_each_item(input : ListVersionsRequest) : ::Iterator(::String)
      list_versions_pages(input).flat_map do |page|
        page.versions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_versions_each_item, ListVersionsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :accept_inbound_connection, input: AcceptInboundConnectionRequest, output: AcceptInboundConnectionResponse, kind: :request},
      {name: :add_data_source, input: AddDataSourceRequest, output: AddDataSourceResponse, kind: :request},
      {name: :add_direct_query_data_source, input: AddDirectQueryDataSourceRequest, output: AddDirectQueryDataSourceResponse, kind: :request},
      {name: :add_replication_peer, input: AddReplicationPeerRequest, output: AddReplicationPeerResponse, kind: :request},
      {name: :add_tags, input: AddTagsRequest, output: Nil, kind: :request},
      {name: :associate_package, input: AssociatePackageRequest, output: AssociatePackageResponse, kind: :request},
      {name: :associate_packages, input: AssociatePackagesRequest, output: AssociatePackagesResponse, kind: :request},
      {name: :attach_data_source, input: AttachDataSourceRequest, output: AttachDataSourceResponse, kind: :request},
      {name: :authorize_vpc_endpoint_access, input: AuthorizeVpcEndpointAccessRequest, output: AuthorizeVpcEndpointAccessResponse, kind: :request},
      {name: :cancel_domain_config_change, input: CancelDomainConfigChangeRequest, output: CancelDomainConfigChangeResponse, kind: :request},
      {name: :cancel_ingestion_job, input: CancelIngestionJobRequest, output: CancelIngestionJobResponse, kind: :request},
      {name: :cancel_service_software_update, input: CancelServiceSoftwareUpdateRequest, output: CancelServiceSoftwareUpdateResponse, kind: :request},
      {name: :compare_domain_configuration, input: CompareDomainConfigurationRequest, output: CompareDomainConfigurationResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :create_ingestion_job, input: CreateIngestionJobRequest, output: CreateIngestionJobResponse, kind: :request},
      {name: :create_ingestion_stream, input: CreateIngestionStreamRequest, output: CreateIngestionStreamResponse, kind: :request},
      {name: :create_outbound_connection, input: CreateOutboundConnectionRequest, output: CreateOutboundConnectionResponse, kind: :request},
      {name: :create_package, input: CreatePackageRequest, output: CreatePackageResponse, kind: :request},
      {name: :create_vpc_endpoint, input: CreateVpcEndpointRequest, output: CreateVpcEndpointResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :delete_direct_query_data_source, input: DeleteDirectQueryDataSourceRequest, output: Nil, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_inbound_connection, input: DeleteInboundConnectionRequest, output: DeleteInboundConnectionResponse, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: DeleteIndexResponse, kind: :request},
      {name: :delete_ingestion_stream, input: DeleteIngestionStreamRequest, output: DeleteIngestionStreamResponse, kind: :request},
      {name: :delete_outbound_connection, input: DeleteOutboundConnectionRequest, output: DeleteOutboundConnectionResponse, kind: :request},
      {name: :delete_package, input: DeletePackageRequest, output: DeletePackageResponse, kind: :request},
      {name: :delete_vpc_endpoint, input: DeleteVpcEndpointRequest, output: DeleteVpcEndpointResponse, kind: :request},
      {name: :deregister_capability, input: DeregisterCapabilityRequest, output: DeregisterCapabilityResponse, kind: :request},
      {name: :describe_data_source_attachment, input: DescribeDataSourceAttachmentRequest, output: DescribeDataSourceAttachmentResponse, kind: :request},
      {name: :describe_domain, input: DescribeDomainRequest, output: DescribeDomainResponse, kind: :request},
      {name: :describe_domain_auto_tunes, input: DescribeDomainAutoTunesRequest, output: DescribeDomainAutoTunesResponse, kind: :request},
      {name: :describe_domain_change_progress, input: DescribeDomainChangeProgressRequest, output: DescribeDomainChangeProgressResponse, kind: :request},
      {name: :describe_domain_config, input: DescribeDomainConfigRequest, output: DescribeDomainConfigResponse, kind: :request},
      {name: :describe_domain_health, input: DescribeDomainHealthRequest, output: DescribeDomainHealthResponse, kind: :request},
      {name: :describe_domain_nodes, input: DescribeDomainNodesRequest, output: DescribeDomainNodesResponse, kind: :request},
      {name: :describe_domain_replication, input: DescribeDomainReplicationRequest, output: DescribeDomainReplicationResponse, kind: :request},
      {name: :describe_domains, input: DescribeDomainsRequest, output: DescribeDomainsResponse, kind: :request},
      {name: :describe_dry_run_progress, input: DescribeDryRunProgressRequest, output: DescribeDryRunProgressResponse, kind: :request},
      {name: :describe_inbound_connections, input: DescribeInboundConnectionsRequest, output: DescribeInboundConnectionsResponse, kind: :request},
      {name: :describe_insight_details, input: DescribeInsightDetailsRequest, output: DescribeInsightDetailsResponse, kind: :request},
      {name: :describe_instance_type_limits, input: DescribeInstanceTypeLimitsRequest, output: DescribeInstanceTypeLimitsResponse, kind: :request},
      {name: :describe_outbound_connections, input: DescribeOutboundConnectionsRequest, output: DescribeOutboundConnectionsResponse, kind: :request},
      {name: :describe_packages, input: DescribePackagesRequest, output: DescribePackagesResponse, kind: :request},
      {name: :describe_reserved_instance_offerings, input: DescribeReservedInstanceOfferingsRequest, output: DescribeReservedInstanceOfferingsResponse, kind: :request},
      {name: :describe_reserved_instances, input: DescribeReservedInstancesRequest, output: DescribeReservedInstancesResponse, kind: :request},
      {name: :describe_vpc_endpoints, input: DescribeVpcEndpointsRequest, output: DescribeVpcEndpointsResponse, kind: :request},
      {name: :detach_data_source, input: DetachDataSourceRequest, output: DetachDataSourceResponse, kind: :request},
      {name: :dissociate_package, input: DissociatePackageRequest, output: DissociatePackageResponse, kind: :request},
      {name: :dissociate_packages, input: DissociatePackagesRequest, output: DissociatePackagesResponse, kind: :request},
      {name: :failover_replication, input: FailoverReplicationRequest, output: FailoverReplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_capability, input: GetCapabilityRequest, output: GetCapabilityResponse, kind: :request},
      {name: :get_compatible_versions, input: GetCompatibleVersionsRequest, output: GetCompatibleVersionsResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :get_default_application_setting, input: GetDefaultApplicationSettingRequest, output: GetDefaultApplicationSettingResponse, kind: :request},
      {name: :get_direct_query_data_source, input: GetDirectQueryDataSourceRequest, output: GetDirectQueryDataSourceResponse, kind: :request},
      {name: :get_domain_maintenance_status, input: GetDomainMaintenanceStatusRequest, output: GetDomainMaintenanceStatusResponse, kind: :request},
      {name: :get_index, input: GetIndexRequest, output: GetIndexResponse, kind: :request},
      {name: :get_ingestion_job, input: GetIngestionJobRequest, output: GetIngestionJobResponse, kind: :request},
      {name: :get_ingestion_stream, input: GetIngestionStreamRequest, output: GetIngestionStreamResponse, kind: :request},
      {name: :get_migration, input: GetMigrationRequest, output: GetMigrationResponse, kind: :request},
      {name: :get_package_version_history, input: GetPackageVersionHistoryRequest, output: GetPackageVersionHistoryResponse, kind: :request},
      {name: :get_upgrade_history, input: GetUpgradeHistoryRequest, output: GetUpgradeHistoryResponse, kind: :request},
      {name: :get_upgrade_status, input: GetUpgradeStatusRequest, output: GetUpgradeStatusResponse, kind: :request},
      {name: :insight_feedback, input: InsightFeedbackRequest, output: InsightFeedbackResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_data_source_attachments, input: ListDataSourceAttachmentsRequest, output: ListDataSourceAttachmentsResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :list_direct_query_data_sources, input: ListDirectQueryDataSourcesRequest, output: ListDirectQueryDataSourcesResponse, kind: :request},
      {name: :list_domain_maintenances, input: ListDomainMaintenancesRequest, output: ListDomainMaintenancesResponse, kind: :request},
      {name: :list_domain_names, input: ListDomainNamesRequest, output: ListDomainNamesResponse, kind: :request},
      {name: :list_domains_for_package, input: ListDomainsForPackageRequest, output: ListDomainsForPackageResponse, kind: :request},
      {name: :list_ingestion_jobs, input: ListIngestionJobsRequest, output: ListIngestionJobsResponse, kind: :request},
      {name: :list_ingestion_streams, input: ListIngestionStreamsRequest, output: ListIngestionStreamsResponse, kind: :request},
      {name: :list_insights, input: ListInsightsRequest, output: ListInsightsResponse, kind: :request},
      {name: :list_instance_type_details, input: ListInstanceTypeDetailsRequest, output: ListInstanceTypeDetailsResponse, kind: :request},
      {name: :list_migrations, input: ListMigrationsRequest, output: ListMigrationsResponse, kind: :request},
      {name: :list_packages_for_domain, input: ListPackagesForDomainRequest, output: ListPackagesForDomainResponse, kind: :request},
      {name: :list_scheduled_actions, input: ListScheduledActionsRequest, output: ListScheduledActionsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_versions, input: ListVersionsRequest, output: ListVersionsResponse, kind: :request},
      {name: :list_vpc_endpoint_access, input: ListVpcEndpointAccessRequest, output: ListVpcEndpointAccessResponse, kind: :request},
      {name: :list_vpc_endpoints, input: ListVpcEndpointsRequest, output: ListVpcEndpointsResponse, kind: :request},
      {name: :list_vpc_endpoints_for_domain, input: ListVpcEndpointsForDomainRequest, output: ListVpcEndpointsForDomainResponse, kind: :request},
      {name: :purchase_reserved_instance_offering, input: PurchaseReservedInstanceOfferingRequest, output: PurchaseReservedInstanceOfferingResponse, kind: :request},
      {name: :put_default_application_setting, input: PutDefaultApplicationSettingRequest, output: PutDefaultApplicationSettingResponse, kind: :request},
      {name: :register_capability, input: RegisterCapabilityRequest, output: RegisterCapabilityResponse, kind: :request},
      {name: :reject_inbound_connection, input: RejectInboundConnectionRequest, output: RejectInboundConnectionResponse, kind: :request},
      {name: :remove_replication_peer, input: RemoveReplicationPeerRequest, output: RemoveReplicationPeerResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: Nil, kind: :request},
      {name: :revoke_vpc_endpoint_access, input: RevokeVpcEndpointAccessRequest, output: RevokeVpcEndpointAccessResponse, kind: :request},
      {name: :rollback_service_software_update, input: RollbackServiceSoftwareUpdateRequest, output: RollbackServiceSoftwareUpdateResponse, kind: :request},
      {name: :start_domain_maintenance, input: StartDomainMaintenanceRequest, output: StartDomainMaintenanceResponse, kind: :request},
      {name: :start_migration, input: StartMigrationRequest, output: StartMigrationResponse, kind: :request},
      {name: :start_service_software_update, input: StartServiceSoftwareUpdateRequest, output: StartServiceSoftwareUpdateResponse, kind: :request},
      {name: :switchover_replication, input: SwitchoverReplicationRequest, output: SwitchoverReplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_clone, input: UpdateCloneRequest, output: UpdateCloneResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :update_direct_query_data_source, input: UpdateDirectQueryDataSourceRequest, output: UpdateDirectQueryDataSourceResponse, kind: :request},
      {name: :update_domain_config, input: UpdateDomainConfigRequest, output: UpdateDomainConfigResponse, kind: :request},
      {name: :update_index, input: UpdateIndexRequest, output: UpdateIndexResponse, kind: :request},
      {name: :update_package, input: UpdatePackageRequest, output: UpdatePackageResponse, kind: :request},
      {name: :update_package_scope, input: UpdatePackageScopeRequest, output: UpdatePackageScopeResponse, kind: :request},
      {name: :update_scheduled_action, input: UpdateScheduledActionRequest, output: UpdateScheduledActionResponse, kind: :request},
      {name: :update_vpc_endpoint, input: UpdateVpcEndpointRequest, output: UpdateVpcEndpointResponse, kind: :request},
      {name: :upgrade_domain, input: UpgradeDomainRequest, output: UpgradeDomainResponse, kind: :request},
    }
  end
end
