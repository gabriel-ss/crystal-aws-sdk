require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DSQL
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("dsql", config, sdk_id: "DSQL")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECLUSTER              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECLUSTER             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCLUSTER                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECLUSTER              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECLUSTER             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECLUSTER              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECLUSTER             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCLUSTERS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCLUSTERS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECLUSTERPOLICY        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECLUSTERPOLICY       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTERPOLICY           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCLUSTERPOLICY          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVPCENDPOINTSERVICENAME  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVPCENDPOINTSERVICENAME = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTCLUSTERPOLICY           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTCLUSTERPOLICY          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTREAM               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTREAM              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTREAM                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTREAM                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESTREAM               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESTREAM              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTREAMS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTREAMS               = ::Set(::String){"ThrottlingException"}
    # Lists all of the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DSQL::ListTagsForResourceRequest, ::AWS::DSQL::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Tags a resource with a map of key and value pairs.
    rest_operation tag_resource, "TagResource", ::AWS::DSQL::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::DSQL::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # The CreateCluster API allows you to create both single-Region clusters
    # and multi-Region clusters. Use the *multiRegionProperties* parameter
    # to create a cluster that is part of a multi-Region cluster. A
    # multi-Region cluster has either two peer Regions and a witness Region,
    # or three peer Regions and no witness Region.
    #
    # **Note:**
    #
    # Creating multi-Region clusters requires additional IAM permissions
    # beyond those needed for single-Region clusters, as detailed in the
    # **Required permissions** section below.
    #
    # **Required permissions**
    #
    # dsql:CreateCluster
    #
    # Required to create a cluster.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/*`
    #
    # dsql:TagResource
    #
    # Permission to add tags to a resource.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/*`
    #
    # dsql:PutMultiRegionProperties
    #
    # Permission to configure multi-Region properties for a cluster.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/*`
    #
    # dsql:AddPeerCluster
    #
    # When specifying `multiRegionProperties.clusters`, permission to add
    # peer clusters.
    #
    # Resources:
    #
    # - Local cluster: `arn:aws:dsql:region:account-id:cluster/*`
    # - Each peer cluster: exact ARN of each specified peer cluster
    #
    # dsql:UpdateClusterRecoveryConfiguration
    #
    # With this permission, you can set the cluster's recovery period. You
    # need this permission when you specify `recoveryPeriodInDays`.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/*`
    #
    # dsql:CreateClusterFromSource
    #
    # With this permission, you can create a cluster from a source cluster's
    # data. You need this permission when you specify `source`.
    #
    # Resources: exact ARN of the source cluster
    #
    # dsql:PutWitnessRegion
    #
    # When specifying `multiRegionProperties.witnessRegion`, permission to
    # set a witness Region. This permission is checked both in the cluster
    # Region and in the witness Region.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/*`
    #
    # Condition Keys: `dsql:WitnessRegion` (matching the specified witness
    # region)
    #
    # **Important:**
    #
    # - The witness Region specified in
    #   `multiRegionProperties.witnessRegion` cannot be the same as the
    #   cluster's Region.
    rest_operation create_cluster, "CreateCluster", ::AWS::DSQL::CreateClusterRequest, ::AWS::DSQL::CreateClusterResponse, "POST", "/cluster",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLUSTER, throttling_error_codes: THROTTLING_ERRORS_CREATECLUSTER},
      idempotency_token: true

    # Retrieves information about a cluster.
    rest_operation get_cluster, "GetCluster", ::AWS::DSQL::GetClusterRequest, ::AWS::DSQL::GetClusterResponse, "GET", "/cluster/{identifier}", path_shape: "GetClusterInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTER, throttling_error_codes: THROTTLING_ERRORS_GETCLUSTER}

    # The *UpdateCluster* API allows you to modify both single-Region and
    # multi-Region cluster configurations. Use the *multiRegionProperties*
    # parameter to set the peer clusters of a multi-Region cluster. For a
    # cluster that has a witness Region, you can also set the witness
    # Region.
    #
    # **Note:**
    #
    # *UpdateCluster* accepts *multiRegionProperties* when a multi-Region
    # cluster is in the `PENDING_SETUP` state. After peering completes,
    # *UpdateCluster* rejects any request that includes
    # *multiRegionProperties*. To use a different witness Region or peer
    # clusters, create a new multi-Region cluster.
    #
    # Note that updating multi-Region clusters requires additional IAM
    # permissions beyond those needed for standard cluster updates, as
    # detailed in the Permissions section.
    #
    # **Required permissions**
    #
    # dsql:UpdateCluster
    #
    # Permission to update a DSQL cluster.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # dsql:UpdateClusterRecoveryConfiguration
    #
    # With this permission, you can set the cluster's recovery period. You
    # need this permission when you specify `recoveryPeriodInDays`.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # dsql:PutMultiRegionProperties
    #
    # Permission to configure multi-Region properties for a cluster.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # dsql:GetCluster
    #
    # Permission to retrieve cluster information.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # dsql:AddPeerCluster
    #
    # Permission to add peer clusters.
    #
    # Resources:
    #
    # - Local cluster: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    # - Each peer cluster: exact ARN of each specified peer cluster
    #
    # dsql:RemovePeerCluster
    #
    # Permission to remove peer clusters. When you list peer clusters in
    # `multiRegionProperties.clusters`, you need this permission for each
    # current peer cluster that your list omits.
    #
    # Resources:
    #
    # - Each removed peer cluster: exact ARN of each removed peer cluster,
    #   in its own Region
    #
    # dsql:PutWitnessRegion
    #
    # Permission to set a witness Region.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # Condition Keys: dsql:WitnessRegion (matching the specified witness
    # Region)
    #
    # **This permission is checked both in the cluster Region and in the
    # witness Region.**
    #
    # **Important:**
    #
    # - The witness Region specified in
    #   `multiRegionProperties.witnessRegion` cannot be the same as the
    #   cluster's Region.
    # - When you list peer clusters in `multiRegionProperties.clusters`, you
    #   need `dsql:AddPeerCluster` for every peer cluster in your request.
    #   You need `dsql:RemovePeerCluster` only for the peer clusters that
    #   the update removes.
    rest_operation update_cluster, "UpdateCluster", ::AWS::DSQL::UpdateClusterRequest, ::AWS::DSQL::UpdateClusterResponse, "POST", "/cluster/{identifier}", path_shape: "UpdateClusterInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLUSTER, throttling_error_codes: THROTTLING_ERRORS_UPDATECLUSTER},
      idempotency_token: true

    # Deletes a cluster in Amazon Aurora DSQL.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::DSQL::DeleteClusterRequest, ::AWS::DSQL::DeleteClusterResponse, "DELETE", "/cluster/{identifier}", path_shape: "DeleteClusterInput",
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLUSTER, throttling_error_codes: THROTTLING_ERRORS_DELETECLUSTER},
      idempotency_token: true

    # Retrieves information about a list of clusters.
    rest_operation list_clusters, "ListClusters", ::AWS::DSQL::ListClustersRequest, ::AWS::DSQL::ListClustersResponse, "GET", "/cluster",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCLUSTERS, throttling_error_codes: THROTTLING_ERRORS_LISTCLUSTERS}

    # Deletes the resource-based policy attached to a cluster. This removes
    # all access permissions defined by the policy, reverting to default
    # access controls.
    rest_operation delete_cluster_policy, "DeleteClusterPolicy", ::AWS::DSQL::DeleteClusterPolicyRequest, ::AWS::DSQL::DeleteClusterPolicyResponse, "DELETE", "/cluster/{identifier}/policy", path_shape: "DeleteClusterPolicyInput",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLUSTERPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETECLUSTERPOLICY},
      idempotency_token: true

    # Retrieves the resource-based policy document attached to a cluster.
    # This policy defines the access permissions and conditions for the
    # cluster.
    rest_operation get_cluster_policy, "GetClusterPolicy", ::AWS::DSQL::GetClusterPolicyRequest, ::AWS::DSQL::GetClusterPolicyResponse, "GET", "/cluster/{identifier}/policy", path_shape: "GetClusterPolicyInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTERPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETCLUSTERPOLICY}

    # Retrieves the VPC endpoint service name.
    rest_operation get_vpc_endpoint_service_name, "GetVpcEndpointServiceName", ::AWS::DSQL::GetVpcEndpointServiceNameRequest, ::AWS::DSQL::GetVpcEndpointServiceNameResponse, "GET", "/clusters/{identifier}/vpc-endpoint-service-name", path_shape: "GetVpcEndpointServiceNameInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, AccessDeniedException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVPCENDPOINTSERVICENAME, throttling_error_codes: THROTTLING_ERRORS_GETVPCENDPOINTSERVICENAME}

    # Attaches a resource-based policy to a cluster. This policy defines
    # access permissions and conditions for the cluster, allowing you to
    # control which principals can perform actions on the cluster.
    rest_operation put_cluster_policy, "PutClusterPolicy", ::AWS::DSQL::PutClusterPolicyRequest, ::AWS::DSQL::PutClusterPolicyResponse, "POST", "/cluster/{identifier}/policy", path_shape: "PutClusterPolicyInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTCLUSTERPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTCLUSTERPOLICY},
      idempotency_token: true

    # Creates a new change data capture (CDC) stream for an Aurora DSQL
    # cluster. The stream captures database changes and delivers them to the
    # specified target destination.
    #
    # **Required permissions**
    #
    # dsql:CreateStream
    #
    # Permission to create a new stream.
    #
    # Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`
    #
    # iam:PassRole
    #
    # Permission to pass the IAM role specified in the target definition to
    # the Aurora DSQL service.
    #
    # Resources: ARN of the IAM role specified in
    # `targetDefinition.kinesis.roleArn`
    #
    # kms:Decrypt
    #
    # Required when the cluster uses a customer managed KMS key (CMK).
    # Permission to decrypt data using the cluster's CMK.
    #
    # Resources: ARN of the KMS key used by the cluster
    rest_operation create_stream, "CreateStream", ::AWS::DSQL::CreateStreamRequest, ::AWS::DSQL::CreateStreamResponse, "POST", "/stream/{clusterIdentifier}", path_shape: "CreateStreamInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESTREAM, throttling_error_codes: THROTTLING_ERRORS_CREATESTREAM},
      idempotency_token: true

    # Retrieves information about a stream.
    rest_operation get_stream, "GetStream", ::AWS::DSQL::GetStreamRequest, ::AWS::DSQL::GetStreamResponse, "GET", "/stream/{clusterIdentifier}/{streamIdentifier}", path_shape: "GetStreamInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSTREAM, throttling_error_codes: THROTTLING_ERRORS_GETSTREAM}

    # Deletes a stream from a cluster.
    rest_operation delete_stream, "DeleteStream", ::AWS::DSQL::DeleteStreamRequest, ::AWS::DSQL::DeleteStreamResponse, "DELETE", "/stream/{clusterIdentifier}/{streamIdentifier}", path_shape: "DeleteStreamInput",
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESTREAM, throttling_error_codes: THROTTLING_ERRORS_DELETESTREAM},
      idempotency_token: true

    # Retrieves information about a list of streams for a cluster.
    rest_operation list_streams, "ListStreams", ::AWS::DSQL::ListStreamsRequest, ::AWS::DSQL::ListStreamsResponse, "GET", "/stream/{clusterIdentifier}", path_shape: "ListStreamsInput",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTREAMS, throttling_error_codes: THROTTLING_ERRORS_LISTSTREAMS}

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(ClusterSummary)
      list_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(ClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(ClusterSummary))

    def list_streams_pages(input : ListStreamsRequest) : ::Iterator(ListStreamsResponse)
      Paginators::ListStreams.new(self, input)
    end

    define_kwargs_overload(:list_streams_pages, ListStreamsRequest, ::Iterator(ListStreamsResponse))

    def list_streams_each_item(input : ListStreamsRequest) : ::Iterator(StreamSummary)
      list_streams_pages(input).flat_map do |page|
        page.streams || ::Array(StreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streams_each_item, ListStreamsRequest, ::Iterator(StreamSummary))

    # Wait until a Cluster is ACTIVE
    def wait_until_cluster_active(input : GetClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_active, GetClusterRequest, GetClusterResponse)

    # Wait until a Cluster is gone
    def wait_until_cluster_not_exists(input : GetClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ClusterNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_not_exists, GetClusterRequest, ::Nil)

    # Wait until a Stream is ACTIVE
    def wait_until_stream_active(input : GetStreamRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetStreamResponse
      AWS::Waiters.poll(
        waiter_name: "StreamActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetStreamResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_stream(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetStreamResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stream_active, GetStreamRequest, GetStreamResponse)

    # Wait until a Stream is gone
    def wait_until_stream_not_exists(input : GetStreamRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "StreamNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetStreamResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_stream(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_stream_not_exists, GetStreamRequest, ::Nil)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :get_cluster, input: GetClusterRequest, output: GetClusterResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :delete_cluster_policy, input: DeleteClusterPolicyRequest, output: DeleteClusterPolicyResponse, kind: :request},
      {name: :get_cluster_policy, input: GetClusterPolicyRequest, output: GetClusterPolicyResponse, kind: :request},
      {name: :get_vpc_endpoint_service_name, input: GetVpcEndpointServiceNameRequest, output: GetVpcEndpointServiceNameResponse, kind: :request},
      {name: :put_cluster_policy, input: PutClusterPolicyRequest, output: PutClusterPolicyResponse, kind: :request},
      {name: :create_stream, input: CreateStreamRequest, output: CreateStreamResponse, kind: :request},
      {name: :get_stream, input: GetStreamRequest, output: GetStreamResponse, kind: :request},
      {name: :delete_stream, input: DeleteStreamRequest, output: DeleteStreamResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
    }
  end
end
