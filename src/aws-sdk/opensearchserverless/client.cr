require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::OpenSearchServerless
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("OpenSearchServerless", "aoss", "1.0", config, sdk_id: "OpenSearchServerless")
    end

    # Returns attributes for one or more collections, including the
    # collection endpoint, the OpenSearch Dashboards endpoint, and
    # FIPS-compliant endpoints. For more information, see [Creating and
    # managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation batch_get_collection, "BatchGetCollection", ::AWS::OpenSearchServerless::BatchGetCollectionRequest, ::AWS::OpenSearchServerless::BatchGetCollectionResponse,
      errors: [InternalServerException, ValidationException]

    # Returns attributes for one or more collection groups, including
    # capacity limits and the number of collections in each group. For more
    # information, see [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation batch_get_collection_group, "BatchGetCollectionGroup", ::AWS::OpenSearchServerless::BatchGetCollectionGroupRequest, ::AWS::OpenSearchServerless::BatchGetCollectionGroupResponse,
      errors: [InternalServerException, ValidationException]

    # Returns a list of successful and failed retrievals for the OpenSearch
    # Serverless indexes. For more information, see [Viewing data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-list).
    json_operation batch_get_effective_lifecycle_policy, "BatchGetEffectiveLifecyclePolicy", ::AWS::OpenSearchServerless::BatchGetEffectiveLifecyclePolicyRequest, ::AWS::OpenSearchServerless::BatchGetEffectiveLifecyclePolicyResponse,
      errors: [InternalServerException, ValidationException]

    # Returns one or more configured OpenSearch Serverless lifecycle
    # policies. For more information, see [Viewing data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-list).
    json_operation batch_get_lifecycle_policy, "BatchGetLifecyclePolicy", ::AWS::OpenSearchServerless::BatchGetLifecyclePolicyRequest, ::AWS::OpenSearchServerless::BatchGetLifecyclePolicyResponse,
      errors: [InternalServerException, ValidationException]

    # Returns attributes for one or more VPC endpoints associated with the
    # current account. For more information, see [Access Amazon OpenSearch
    # Serverless using an interface
    # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
    json_operation batch_get_vpc_endpoint, "BatchGetVpcEndpoint", ::AWS::OpenSearchServerless::BatchGetVpcEndpointRequest, ::AWS::OpenSearchServerless::BatchGetVpcEndpointResponse,
      errors: [InternalServerException, ValidationException]

    # Creates a lifecyle policy to be applied to OpenSearch Serverless
    # indexes. Lifecycle policies define the number of days or hours to
    # retain the data on an OpenSearch Serverless index. For more
    # information, see [Creating data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-create).
    json_operation create_lifecycle_policy, "CreateLifecyclePolicy", ::AWS::OpenSearchServerless::CreateLifecyclePolicyRequest, ::AWS::OpenSearchServerless::CreateLifecyclePolicyResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Creates a security policy to be used by one or more OpenSearch
    # Serverless collections. Security policies provide access to a
    # collection and its OpenSearch Dashboards endpoint from public networks
    # or specific VPC endpoints. They also allow you to secure a collection
    # with a KMS encryption key. For more information, see [Network access
    # for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-network.html)
    # and [Encryption at rest for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-encryption.html).
    json_operation create_security_policy, "CreateSecurityPolicy", ::AWS::OpenSearchServerless::CreateSecurityPolicyRequest, ::AWS::OpenSearchServerless::CreateSecurityPolicyResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Returns account-level settings related to OpenSearch Serverless.
    json_operation get_account_settings, "GetAccountSettings", ::AWS::OpenSearchServerless::GetAccountSettingsRequest, ::AWS::OpenSearchServerless::GetAccountSettingsResponse,
      errors: [InternalServerException, ValidationException]

    # Returns statistical information about your OpenSearch Serverless
    # access policies, security configurations, and security policies.
    json_operation get_policies_stats, "GetPoliciesStats", ::AWS::OpenSearchServerless::GetPoliciesStatsRequest, ::AWS::OpenSearchServerless::GetPoliciesStatsResponse,
      errors: [InternalServerException]

    # Returns the tags for an OpenSearch Serverless resource. For more
    # information, see [Tagging Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-collection.html).
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::OpenSearchServerless::ListTagsForResourceRequest, ::AWS::OpenSearchServerless::ListTagsForResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Associates tags with an OpenSearch Serverless resource. For more
    # information, see [Tagging Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-collection.html).
    json_operation tag_resource, "TagResource", ::AWS::OpenSearchServerless::TagResourceRequest, ::AWS::OpenSearchServerless::TagResourceResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Removes a tag or set of tags from an OpenSearch Serverless resource.
    # For more information, see [Tagging Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-collection.html).
    json_operation untag_resource, "UntagResource", ::AWS::OpenSearchServerless::UntagResourceRequest, ::AWS::OpenSearchServerless::UntagResourceResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Update the OpenSearch Serverless settings for the current Amazon Web
    # Services account. For more information, see [Managing capacity limits
    # for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-scaling.html).
    json_operation update_account_settings, "UpdateAccountSettings", ::AWS::OpenSearchServerless::UpdateAccountSettingsRequest, ::AWS::OpenSearchServerless::UpdateAccountSettingsResponse,
      errors: [InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Updates an OpenSearch Serverless-managed interface endpoint. For more
    # information, see [Access Amazon OpenSearch Serverless using an
    # interface
    # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
    json_operation update_vpc_endpoint, "UpdateVpcEndpoint", ::AWS::OpenSearchServerless::UpdateVpcEndpointRequest, ::AWS::OpenSearchServerless::UpdateVpcEndpointResponse,
      errors: [ConflictException, InternalServerException, ValidationException],
      idempotency_token: true

    # Returns an OpenSearch Serverless access policy. For more information,
    # see [Data access control for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html).
    json_operation get_access_policy, "GetAccessPolicy", ::AWS::OpenSearchServerless::GetAccessPolicyRequest, ::AWS::OpenSearchServerless::GetAccessPolicyResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an OpenSearch Serverless access policy. For more information,
    # see [Data access control for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html).
    json_operation update_access_policy, "UpdateAccessPolicy", ::AWS::OpenSearchServerless::UpdateAccessPolicyRequest, ::AWS::OpenSearchServerless::UpdateAccessPolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Deletes an OpenSearch Serverless access policy. For more information,
    # see [Data access control for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html).
    json_operation delete_access_policy, "DeleteAccessPolicy", ::AWS::OpenSearchServerless::DeleteAccessPolicyRequest, ::AWS::OpenSearchServerless::DeleteAccessPolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Creates a data access policy for OpenSearch Serverless. Access
    # policies limit access to collections and the resources within them,
    # and allow a user to access that data irrespective of the access
    # mechanism or network source. For more information, see [Data access
    # control for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-data-access.html).
    json_operation create_access_policy, "CreateAccessPolicy", ::AWS::OpenSearchServerless::CreateAccessPolicyRequest, ::AWS::OpenSearchServerless::CreateAccessPolicyResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Returns information about a list of OpenSearch Serverless access
    # policies.
    json_operation list_access_policies, "ListAccessPolicies", ::AWS::OpenSearchServerless::ListAccessPoliciesRequest, ::AWS::OpenSearchServerless::ListAccessPoliciesResponse,
      errors: [InternalServerException, ValidationException]

    # Creates a new OpenSearch Serverless collection. For more information,
    # see [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation create_collection, "CreateCollection", ::AWS::OpenSearchServerless::CreateCollectionRequest, ::AWS::OpenSearchServerless::CreateCollectionResponse,
      errors: [ConflictException, InternalServerException, OcuLimitExceededException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Updates an OpenSearch Serverless collection.
    json_operation update_collection, "UpdateCollection", ::AWS::OpenSearchServerless::UpdateCollectionRequest, ::AWS::OpenSearchServerless::UpdateCollectionResponse,
      errors: [ConflictException, InternalServerException, ValidationException],
      idempotency_token: true

    # Deletes an OpenSearch Serverless collection. For more information, see
    # [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation delete_collection, "DeleteCollection", ::AWS::OpenSearchServerless::DeleteCollectionRequest, ::AWS::OpenSearchServerless::DeleteCollectionResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Lists all OpenSearch Serverless collections. For more information, see
    # [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    #
    # **Note:**
    #
    # Make sure to include an empty request body {} if you don't include any
    # collection filters in the request.
    json_operation list_collections, "ListCollections", ::AWS::OpenSearchServerless::ListCollectionsRequest, ::AWS::OpenSearchServerless::ListCollectionsResponse,
      errors: [InternalServerException, ValidationException]

    # Creates a collection group within OpenSearch Serverless. Collection
    # groups let you manage OpenSearch Compute Units (OCUs) at a group
    # level, with multiple collections sharing the group's capacity limits.
    #
    # For more information, see [Managing collection
    # groups](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-collection-groups.html).
    json_operation create_collection_group, "CreateCollectionGroup", ::AWS::OpenSearchServerless::CreateCollectionGroupRequest, ::AWS::OpenSearchServerless::CreateCollectionGroupResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Updates the description and capacity limits of a collection group.
    json_operation update_collection_group, "UpdateCollectionGroup", ::AWS::OpenSearchServerless::UpdateCollectionGroupRequest, ::AWS::OpenSearchServerless::UpdateCollectionGroupResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes a collection group. You can only delete empty collection
    # groups that contain no collections. For more information, see
    # [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation delete_collection_group, "DeleteCollectionGroup", ::AWS::OpenSearchServerless::DeleteCollectionGroupRequest, ::AWS::OpenSearchServerless::DeleteCollectionGroupResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns a list of collection groups. For more information, see
    # [Creating and managing Amazon OpenSearch Serverless
    # collections](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html).
    json_operation list_collection_groups, "ListCollectionGroups", ::AWS::OpenSearchServerless::ListCollectionGroupsRequest, ::AWS::OpenSearchServerless::ListCollectionGroupsResponse,
      errors: [InternalServerException, ValidationException]

    # Retrieves information about an index in an OpenSearch Serverless
    # collection, including its schema definition. The index might be
    # configured to conduct automatic semantic enrichment ingestion and
    # search. For more information, see [About automatic semantic
    # enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html#serverless-semantic-enrichment).
    json_operation get_index, "GetIndex", ::AWS::OpenSearchServerless::GetIndexRequest, ::AWS::OpenSearchServerless::GetIndexResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing index in an OpenSearch Serverless collection. This
    # operation allows you to modify the index schema, including adding new
    # fields or changing field mappings. You can also enable automatic
    # semantic enrichment ingestion and search. For more information, see
    # [About automatic semantic
    # enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html#serverless-semantic-enrichment).
    json_operation update_index, "UpdateIndex", ::AWS::OpenSearchServerless::UpdateIndexRequest, ::AWS::OpenSearchServerless::UpdateIndexResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an index from an OpenSearch Serverless collection. Be aware
    # that the index might be configured to conduct automatic semantic
    # enrichment ingestion and search. For more information, see [About
    # automatic semantic
    # enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html#serverless-semantic-enrichment).
    json_operation delete_index, "DeleteIndex", ::AWS::OpenSearchServerless::DeleteIndexRequest, ::AWS::OpenSearchServerless::DeleteIndexResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates an index within an OpenSearch Serverless collection. Unlike
    # other OpenSearch indexes, indexes created by this API are
    # automatically configured to conduct automatic semantic enrichment
    # ingestion and search. For more information, see [About automatic
    # semantic
    # enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-manage.html#serverless-semantic-enrichment)
    # in the *OpenSearch User Guide*.
    json_operation create_index, "CreateIndex", ::AWS::OpenSearchServerless::CreateIndexRequest, ::AWS::OpenSearchServerless::CreateIndexResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates an ingestion job that performs a one-time bulk ingestion of
    # data from an Amazon S3 bucket into an index in an OpenSearch
    # Serverless collection. An ingestion job scans the source bucket,
    # indexes the documents it finds, and then completes. To continuously
    # ingest new data as it arrives, use `CreateIngestionStream` instead.
    json_operation create_ingestion_job, "CreateIngestionJob", ::AWS::OpenSearchServerless::CreateIngestionJobRequest, ::AWS::OpenSearchServerless::CreateIngestionJobResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Returns information about an ingestion job, including its
    # configuration, status, and processing state.
    json_operation get_ingestion_job, "GetIngestionJob", ::AWS::OpenSearchServerless::GetIngestionJobRequest, ::AWS::OpenSearchServerless::GetIngestionJobResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of ingestion jobs in a collection.
    json_operation list_ingestion_jobs, "ListIngestionJobs", ::AWS::OpenSearchServerless::ListIngestionJobsRequest, ::AWS::OpenSearchServerless::ListIngestionJobsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Cancels an in-progress ingestion job. Documents that were already
    # indexed before the cancellation remain in the index.
    json_operation cancel_ingestion_job, "CancelIngestionJob", ::AWS::OpenSearchServerless::CancelIngestionJobRequest, ::AWS::OpenSearchServerless::CancelIngestionJobResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Creates an ingestion stream that continuously ingests data from an
    # Amazon S3 bucket into an index in an OpenSearch Serverless collection.
    # An ingestion stream processes Amazon S3 event notifications delivered
    # to an Amazon SQS queue and ingests new objects as they arrive. The
    # stream continues to ingest data until you delete it. To perform a
    # one-time bulk ingestion instead, use `CreateIngestionJob`.
    json_operation create_ingestion_stream, "CreateIngestionStream", ::AWS::OpenSearchServerless::CreateIngestionStreamRequest, ::AWS::OpenSearchServerless::CreateIngestionStreamResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Returns information about an ingestion stream, including its
    # configuration, status, and processing state.
    json_operation get_ingestion_stream, "GetIngestionStream", ::AWS::OpenSearchServerless::GetIngestionStreamRequest, ::AWS::OpenSearchServerless::GetIngestionStreamResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an ingestion stream. Documents that were already indexed by
    # the stream remain in the index.
    json_operation delete_ingestion_stream, "DeleteIngestionStream", ::AWS::OpenSearchServerless::DeleteIngestionStreamRequest, ::AWS::OpenSearchServerless::DeleteIngestionStreamResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns a list of ingestion streams in a collection.
    json_operation list_ingestion_streams, "ListIngestionStreams", ::AWS::OpenSearchServerless::ListIngestionStreamsRequest, ::AWS::OpenSearchServerless::ListIngestionStreamsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an OpenSearch Serverless access policy. For more information,
    # see [Updating data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-update).
    json_operation update_lifecycle_policy, "UpdateLifecyclePolicy", ::AWS::OpenSearchServerless::UpdateLifecyclePolicyRequest, ::AWS::OpenSearchServerless::UpdateLifecyclePolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes an OpenSearch Serverless lifecycle policy. For more
    # information, see [Deleting data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-delete).
    json_operation delete_lifecycle_policy, "DeleteLifecyclePolicy", ::AWS::OpenSearchServerless::DeleteLifecyclePolicyRequest, ::AWS::OpenSearchServerless::DeleteLifecyclePolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns a list of OpenSearch Serverless lifecycle policies. For more
    # information, see [Viewing data lifecycle
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-lifecycle.html#serverless-lifecycle-list).
    json_operation list_lifecycle_policies, "ListLifecyclePolicies", ::AWS::OpenSearchServerless::ListLifecyclePoliciesRequest, ::AWS::OpenSearchServerless::ListLifecyclePoliciesResponse,
      errors: [InternalServerException, ValidationException]

    # Specifies a security configuration for OpenSearch Serverless. For more
    # information, see [SAML authentication for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-saml.html).
    json_operation create_security_config, "CreateSecurityConfig", ::AWS::OpenSearchServerless::CreateSecurityConfigRequest, ::AWS::OpenSearchServerless::CreateSecurityConfigResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Returns information about an OpenSearch Serverless security
    # configuration. For more information, see [SAML authentication for
    # Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-saml.html).
    json_operation get_security_config, "GetSecurityConfig", ::AWS::OpenSearchServerless::GetSecurityConfigRequest, ::AWS::OpenSearchServerless::GetSecurityConfigResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a security configuration for OpenSearch Serverless. For more
    # information, see [SAML authentication for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-saml.html).
    json_operation update_security_config, "UpdateSecurityConfig", ::AWS::OpenSearchServerless::UpdateSecurityConfigRequest, ::AWS::OpenSearchServerless::UpdateSecurityConfigResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Deletes a security configuration for OpenSearch Serverless. For more
    # information, see [SAML authentication for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-saml.html).
    json_operation delete_security_config, "DeleteSecurityConfig", ::AWS::OpenSearchServerless::DeleteSecurityConfigRequest, ::AWS::OpenSearchServerless::DeleteSecurityConfigResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns information about configured OpenSearch Serverless security
    # configurations. For more information, see [SAML authentication for
    # Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-saml.html).
    json_operation list_security_configs, "ListSecurityConfigs", ::AWS::OpenSearchServerless::ListSecurityConfigsRequest, ::AWS::OpenSearchServerless::ListSecurityConfigsResponse,
      errors: [InternalServerException, ValidationException]

    # Returns information about a configured OpenSearch Serverless security
    # policy. For more information, see [Network access for Amazon
    # OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-network.html)
    # and [Encryption at rest for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-encryption.html).
    json_operation get_security_policy, "GetSecurityPolicy", ::AWS::OpenSearchServerless::GetSecurityPolicyRequest, ::AWS::OpenSearchServerless::GetSecurityPolicyResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an OpenSearch Serverless security policy. For more
    # information, see [Network access for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-network.html)
    # and [Encryption at rest for Amazon OpenSearch
    # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-encryption.html).
    json_operation update_security_policy, "UpdateSecurityPolicy", ::AWS::OpenSearchServerless::UpdateSecurityPolicyRequest, ::AWS::OpenSearchServerless::UpdateSecurityPolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes an OpenSearch Serverless security policy.
    json_operation delete_security_policy, "DeleteSecurityPolicy", ::AWS::OpenSearchServerless::DeleteSecurityPolicyRequest, ::AWS::OpenSearchServerless::DeleteSecurityPolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns information about configured OpenSearch Serverless security
    # policies.
    json_operation list_security_policies, "ListSecurityPolicies", ::AWS::OpenSearchServerless::ListSecurityPoliciesRequest, ::AWS::OpenSearchServerless::ListSecurityPoliciesResponse,
      errors: [InternalServerException, ValidationException]

    # Creates an OpenSearch Serverless-managed interface VPC endpoint. For
    # more information, see [Access Amazon OpenSearch Serverless using an
    # interface
    # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
    json_operation create_vpc_endpoint, "CreateVpcEndpoint", ::AWS::OpenSearchServerless::CreateVpcEndpointRequest, ::AWS::OpenSearchServerless::CreateVpcEndpointResponse,
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes an OpenSearch Serverless-managed interface endpoint. For more
    # information, see [Access Amazon OpenSearch Serverless using an
    # interface
    # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
    json_operation delete_vpc_endpoint, "DeleteVpcEndpoint", ::AWS::OpenSearchServerless::DeleteVpcEndpointRequest, ::AWS::OpenSearchServerless::DeleteVpcEndpointResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Returns the OpenSearch Serverless-managed interface VPC endpoints
    # associated with the current account. For more information, see [Access
    # Amazon OpenSearch Serverless using an interface
    # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
    json_operation list_vpc_endpoints, "ListVpcEndpoints", ::AWS::OpenSearchServerless::ListVpcEndpointsRequest, ::AWS::OpenSearchServerless::ListVpcEndpointsResponse,
      errors: [InternalServerException, ValidationException]

    def list_access_policies_pages(input : ListAccessPoliciesRequest) : ::Iterator(ListAccessPoliciesResponse)
      Paginators::ListAccessPolicies.new(self, input)
    end

    define_kwargs_overload(:list_access_policies_pages, ListAccessPoliciesRequest, ::Iterator(ListAccessPoliciesResponse))

    def list_access_policies_each_item(input : ListAccessPoliciesRequest) : ::Iterator(AccessPolicySummary)
      list_access_policies_pages(input).flat_map do |page|
        page.access_policy_summaries || ::Array(AccessPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_policies_each_item, ListAccessPoliciesRequest, ::Iterator(AccessPolicySummary))

    def list_collections_pages(input : ListCollectionsRequest) : ::Iterator(ListCollectionsResponse)
      Paginators::ListCollections.new(self, input)
    end

    define_kwargs_overload(:list_collections_pages, ListCollectionsRequest, ::Iterator(ListCollectionsResponse))

    def list_collections_each_item(input : ListCollectionsRequest) : ::Iterator(CollectionSummary)
      list_collections_pages(input).flat_map do |page|
        page.collection_summaries || ::Array(CollectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collections_each_item, ListCollectionsRequest, ::Iterator(CollectionSummary))

    def list_collection_groups_pages(input : ListCollectionGroupsRequest) : ::Iterator(ListCollectionGroupsResponse)
      Paginators::ListCollectionGroups.new(self, input)
    end

    define_kwargs_overload(:list_collection_groups_pages, ListCollectionGroupsRequest, ::Iterator(ListCollectionGroupsResponse))

    def list_collection_groups_each_item(input : ListCollectionGroupsRequest) : ::Iterator(CollectionGroupSummary)
      list_collection_groups_pages(input).flat_map do |page|
        page.collection_group_summaries || ::Array(CollectionGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collection_groups_each_item, ListCollectionGroupsRequest, ::Iterator(CollectionGroupSummary))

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

    def list_lifecycle_policies_pages(input : ListLifecyclePoliciesRequest) : ::Iterator(ListLifecyclePoliciesResponse)
      Paginators::ListLifecyclePolicies.new(self, input)
    end

    define_kwargs_overload(:list_lifecycle_policies_pages, ListLifecyclePoliciesRequest, ::Iterator(ListLifecyclePoliciesResponse))

    def list_lifecycle_policies_each_item(input : ListLifecyclePoliciesRequest) : ::Iterator(LifecyclePolicySummary)
      list_lifecycle_policies_pages(input).flat_map do |page|
        page.lifecycle_policy_summaries || ::Array(LifecyclePolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lifecycle_policies_each_item, ListLifecyclePoliciesRequest, ::Iterator(LifecyclePolicySummary))

    def list_security_configs_pages(input : ListSecurityConfigsRequest) : ::Iterator(ListSecurityConfigsResponse)
      Paginators::ListSecurityConfigs.new(self, input)
    end

    define_kwargs_overload(:list_security_configs_pages, ListSecurityConfigsRequest, ::Iterator(ListSecurityConfigsResponse))

    def list_security_configs_each_item(input : ListSecurityConfigsRequest) : ::Iterator(SecurityConfigSummary)
      list_security_configs_pages(input).flat_map do |page|
        page.security_config_summaries || ::Array(SecurityConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_configs_each_item, ListSecurityConfigsRequest, ::Iterator(SecurityConfigSummary))

    def list_security_policies_pages(input : ListSecurityPoliciesRequest) : ::Iterator(ListSecurityPoliciesResponse)
      Paginators::ListSecurityPolicies.new(self, input)
    end

    define_kwargs_overload(:list_security_policies_pages, ListSecurityPoliciesRequest, ::Iterator(ListSecurityPoliciesResponse))

    def list_security_policies_each_item(input : ListSecurityPoliciesRequest) : ::Iterator(SecurityPolicySummary)
      list_security_policies_pages(input).flat_map do |page|
        page.security_policy_summaries || ::Array(SecurityPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_policies_each_item, ListSecurityPoliciesRequest, ::Iterator(SecurityPolicySummary))

    def list_vpc_endpoints_pages(input : ListVpcEndpointsRequest) : ::Iterator(ListVpcEndpointsResponse)
      Paginators::ListVpcEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_vpc_endpoints_pages, ListVpcEndpointsRequest, ::Iterator(ListVpcEndpointsResponse))

    def list_vpc_endpoints_each_item(input : ListVpcEndpointsRequest) : ::Iterator(VpcEndpointSummary)
      list_vpc_endpoints_pages(input).flat_map do |page|
        page.vpc_endpoint_summaries || ::Array(VpcEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_endpoints_each_item, ListVpcEndpointsRequest, ::Iterator(VpcEndpointSummary))
    OPERATIONS = {
      {name: :batch_get_collection, input: BatchGetCollectionRequest, output: BatchGetCollectionResponse, kind: :request},
      {name: :batch_get_collection_group, input: BatchGetCollectionGroupRequest, output: BatchGetCollectionGroupResponse, kind: :request},
      {name: :batch_get_effective_lifecycle_policy, input: BatchGetEffectiveLifecyclePolicyRequest, output: BatchGetEffectiveLifecyclePolicyResponse, kind: :request},
      {name: :batch_get_lifecycle_policy, input: BatchGetLifecyclePolicyRequest, output: BatchGetLifecyclePolicyResponse, kind: :request},
      {name: :batch_get_vpc_endpoint, input: BatchGetVpcEndpointRequest, output: BatchGetVpcEndpointResponse, kind: :request},
      {name: :create_lifecycle_policy, input: CreateLifecyclePolicyRequest, output: CreateLifecyclePolicyResponse, kind: :request},
      {name: :create_security_policy, input: CreateSecurityPolicyRequest, output: CreateSecurityPolicyResponse, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :get_policies_stats, input: GetPoliciesStatsRequest, output: GetPoliciesStatsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :update_vpc_endpoint, input: UpdateVpcEndpointRequest, output: UpdateVpcEndpointResponse, kind: :request},
      {name: :get_access_policy, input: GetAccessPolicyRequest, output: GetAccessPolicyResponse, kind: :request},
      {name: :update_access_policy, input: UpdateAccessPolicyRequest, output: UpdateAccessPolicyResponse, kind: :request},
      {name: :delete_access_policy, input: DeleteAccessPolicyRequest, output: DeleteAccessPolicyResponse, kind: :request},
      {name: :create_access_policy, input: CreateAccessPolicyRequest, output: CreateAccessPolicyResponse, kind: :request},
      {name: :list_access_policies, input: ListAccessPoliciesRequest, output: ListAccessPoliciesResponse, kind: :request},
      {name: :create_collection, input: CreateCollectionRequest, output: CreateCollectionResponse, kind: :request},
      {name: :update_collection, input: UpdateCollectionRequest, output: UpdateCollectionResponse, kind: :request},
      {name: :delete_collection, input: DeleteCollectionRequest, output: DeleteCollectionResponse, kind: :request},
      {name: :list_collections, input: ListCollectionsRequest, output: ListCollectionsResponse, kind: :request},
      {name: :create_collection_group, input: CreateCollectionGroupRequest, output: CreateCollectionGroupResponse, kind: :request},
      {name: :update_collection_group, input: UpdateCollectionGroupRequest, output: UpdateCollectionGroupResponse, kind: :request},
      {name: :delete_collection_group, input: DeleteCollectionGroupRequest, output: DeleteCollectionGroupResponse, kind: :request},
      {name: :list_collection_groups, input: ListCollectionGroupsRequest, output: ListCollectionGroupsResponse, kind: :request},
      {name: :get_index, input: GetIndexRequest, output: GetIndexResponse, kind: :request},
      {name: :update_index, input: UpdateIndexRequest, output: UpdateIndexResponse, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: DeleteIndexResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :create_ingestion_job, input: CreateIngestionJobRequest, output: CreateIngestionJobResponse, kind: :request},
      {name: :get_ingestion_job, input: GetIngestionJobRequest, output: GetIngestionJobResponse, kind: :request},
      {name: :list_ingestion_jobs, input: ListIngestionJobsRequest, output: ListIngestionJobsResponse, kind: :request},
      {name: :cancel_ingestion_job, input: CancelIngestionJobRequest, output: CancelIngestionJobResponse, kind: :request},
      {name: :create_ingestion_stream, input: CreateIngestionStreamRequest, output: CreateIngestionStreamResponse, kind: :request},
      {name: :get_ingestion_stream, input: GetIngestionStreamRequest, output: GetIngestionStreamResponse, kind: :request},
      {name: :delete_ingestion_stream, input: DeleteIngestionStreamRequest, output: DeleteIngestionStreamResponse, kind: :request},
      {name: :list_ingestion_streams, input: ListIngestionStreamsRequest, output: ListIngestionStreamsResponse, kind: :request},
      {name: :update_lifecycle_policy, input: UpdateLifecyclePolicyRequest, output: UpdateLifecyclePolicyResponse, kind: :request},
      {name: :delete_lifecycle_policy, input: DeleteLifecyclePolicyRequest, output: DeleteLifecyclePolicyResponse, kind: :request},
      {name: :list_lifecycle_policies, input: ListLifecyclePoliciesRequest, output: ListLifecyclePoliciesResponse, kind: :request},
      {name: :create_security_config, input: CreateSecurityConfigRequest, output: CreateSecurityConfigResponse, kind: :request},
      {name: :get_security_config, input: GetSecurityConfigRequest, output: GetSecurityConfigResponse, kind: :request},
      {name: :update_security_config, input: UpdateSecurityConfigRequest, output: UpdateSecurityConfigResponse, kind: :request},
      {name: :delete_security_config, input: DeleteSecurityConfigRequest, output: DeleteSecurityConfigResponse, kind: :request},
      {name: :list_security_configs, input: ListSecurityConfigsRequest, output: ListSecurityConfigsResponse, kind: :request},
      {name: :get_security_policy, input: GetSecurityPolicyRequest, output: GetSecurityPolicyResponse, kind: :request},
      {name: :update_security_policy, input: UpdateSecurityPolicyRequest, output: UpdateSecurityPolicyResponse, kind: :request},
      {name: :delete_security_policy, input: DeleteSecurityPolicyRequest, output: DeleteSecurityPolicyResponse, kind: :request},
      {name: :list_security_policies, input: ListSecurityPoliciesRequest, output: ListSecurityPoliciesResponse, kind: :request},
      {name: :create_vpc_endpoint, input: CreateVpcEndpointRequest, output: CreateVpcEndpointResponse, kind: :request},
      {name: :delete_vpc_endpoint, input: DeleteVpcEndpointRequest, output: DeleteVpcEndpointResponse, kind: :request},
      {name: :list_vpc_endpoints, input: ListVpcEndpointsRequest, output: ListVpcEndpointsResponse, kind: :request},
    }
  end
end
