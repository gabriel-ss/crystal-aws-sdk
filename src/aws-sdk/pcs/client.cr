require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PCS
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSParallelComputingService", "pcs", "1.0", config, sdk_id: "PCS")
    end

    private RETRYABLE_ERRORS_CREATECLUSTER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECLUSTER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECLUSTER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERCOMPUTENODEGROUPINSTANCE = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCLUSTERS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECOMPUTENODEGROUP           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECOMPUTENODEGROUP           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECOMPUTENODEGROUP           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCOMPUTENODEGROUP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPUTENODEGROUPS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQUEUE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQUEUE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQUEUE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUEUE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUES                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns a list of all tags on an PCS resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PCS::ListTagsForResourceRequest, ::AWS::PCS::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Adds or edits tags on an PCS resource. Each tag consists of a tag key
    # and a tag value. The tag key and tag value are case-sensitive strings.
    # The tag value can be an empty (null) string. To add a tag, specify a
    # new tag key and a tag value. To edit a tag, specify an existing tag
    # key and a new tag value.
    json_operation tag_resource, "TagResource", ::AWS::PCS::TagResourceRequest, ::AWS::PCS::TagResourceResponse,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException]

    # Deletes tags from an PCS resource. To delete a tag, specify the tag
    # key and the Amazon Resource Name (ARN) of the PCS resource.
    json_operation untag_resource, "UntagResource", ::AWS::PCS::UntagResourceRequest, ::AWS::PCS::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    # Creates a cluster in your account. PCS creates the cluster controller
    # in a service-owned account. The cluster controller communicates with
    # the cluster resources in your account. The subnets and security groups
    # for the cluster must already exist before you use this API action.
    #
    # **Note:**
    #
    # It takes time for PCS to create the cluster. The cluster is in a
    # `Creating` state until it is ready to use. There can only be 1 cluster
    # in a `Creating` state per Amazon Web Services Region per Amazon Web
    # Services account. `CreateCluster` fails with a
    # `ServiceQuotaExceededException` if there is already a cluster in a
    # `Creating` state.
    json_operation create_cluster, "CreateCluster", ::AWS::PCS::CreateClusterRequest, ::AWS::PCS::CreateClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLUSTER},
      idempotency_token: true

    # Updates a cluster configuration. You can update the scheduler version,
    # modify scheduler settings, and update accounting configuration for an
    # existing cluster. For more information about updating the scheduler
    # version, see [Updating the scheduler version on a
    # cluster](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_clusters_version_update.html)
    # in the *PCS User Guide*.
    #
    # **Note:**
    #
    # You can only update clusters that are in `ACTIVE`, `UPDATE_FAILED`, or
    # `SUSPENDED` state. All associated resources (queues and compute node
    # groups) must be in `ACTIVE` state before you can update the cluster.
    json_operation update_cluster, "UpdateCluster", ::AWS::PCS::UpdateClusterRequest, ::AWS::PCS::UpdateClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLUSTER},
      idempotency_token: true

    # Deletes a cluster and all its linked resources. You must delete all
    # queues and compute node groups associated with the cluster before you
    # can delete the cluster.
    json_operation delete_cluster, "DeleteCluster", ::AWS::PCS::DeleteClusterRequest, ::AWS::PCS::DeleteClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLUSTER},
      idempotency_token: true

    # Returns detailed information about a running cluster in your account.
    # This API action provides networking information, endpoint information
    # for communication with the scheduler, and provisioning status.
    json_operation get_cluster, "GetCluster", ::AWS::PCS::GetClusterRequest, ::AWS::PCS::GetClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTER}

    # **Important:**
    #
    # This API action isn't intended for you to use.
    #
    # PCS uses this API action to register the compute nodes it launches in
    # your account.
    json_operation register_compute_node_group_instance, "RegisterComputeNodeGroupInstance", ::AWS::PCS::RegisterComputeNodeGroupInstanceRequest, ::AWS::PCS::RegisterComputeNodeGroupInstanceResponse,
      errors: [AccessDeniedException, InternalServerException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REGISTERCOMPUTENODEGROUPINSTANCE}

    # Returns a list of running clusters in your account.
    json_operation list_clusters, "ListClusters", ::AWS::PCS::ListClustersRequest, ::AWS::PCS::ListClustersResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCLUSTERS}

    # Creates a managed set of compute nodes. You associate a compute node
    # group with a cluster through 1 or more PCS queues or as part of the
    # login fleet. A compute node group includes the definition of the
    # compute properties and lifecycle management. PCS uses the information
    # you provide to this API action to launch compute nodes in your
    # account. You can only specify subnets in the same Amazon VPC as your
    # cluster. You receive billing charges for the compute nodes that PCS
    # launches in your account. You can configure common instance settings,
    # such as the AMI, security groups, and SSH key pair, directly on the
    # compute node group, or you can provide a custom EC2 launch template.
    # To use a launch template that PCS manages, set `launchTemplateMode` to
    # `MANAGED` and don't provide `customLaunchTemplate`. In this case, you
    # must specify `amiId` and `securityGroupIds`. For more information, see
    # [Configuring instance settings for compute node groups in
    # PCS](https://docs.aws.amazon.com/pcs/latest/userguide/working-with_cng_instance-settings.html)
    # in the *PCS User Guide*.
    json_operation create_compute_node_group, "CreateComputeNodeGroup", ::AWS::PCS::CreateComputeNodeGroupRequest, ::AWS::PCS::CreateComputeNodeGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECOMPUTENODEGROUP},
      idempotency_token: true

    # Updates a compute node group. You can update many of the fields
    # related to your compute node group including the configurations for
    # networking, compute nodes, and settings specific to your scheduler
    # (such as Slurm).
    json_operation update_compute_node_group, "UpdateComputeNodeGroup", ::AWS::PCS::UpdateComputeNodeGroupRequest, ::AWS::PCS::UpdateComputeNodeGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECOMPUTENODEGROUP},
      idempotency_token: true

    # Deletes a compute node group. You must delete all queues associated
    # with the compute node group first.
    json_operation delete_compute_node_group, "DeleteComputeNodeGroup", ::AWS::PCS::DeleteComputeNodeGroupRequest, ::AWS::PCS::DeleteComputeNodeGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECOMPUTENODEGROUP},
      idempotency_token: true

    # Returns detailed information about a compute node group. This API
    # action provides networking information, EC2 instance type, compute
    # node group status, and scheduler (such as Slurm) configuration.
    json_operation get_compute_node_group, "GetComputeNodeGroup", ::AWS::PCS::GetComputeNodeGroupRequest, ::AWS::PCS::GetComputeNodeGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCOMPUTENODEGROUP}

    # Returns a list of all compute node groups associated with a cluster.
    json_operation list_compute_node_groups, "ListComputeNodeGroups", ::AWS::PCS::ListComputeNodeGroupsRequest, ::AWS::PCS::ListComputeNodeGroupsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPUTENODEGROUPS}

    # Creates a job queue. You must associate 1 or more compute node groups
    # with the queue. You can associate 1 compute node group with multiple
    # queues.
    json_operation create_queue, "CreateQueue", ::AWS::PCS::CreateQueueRequest, ::AWS::PCS::CreateQueueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUEUE},
      idempotency_token: true

    # Updates the compute node group configuration of a queue. Use this API
    # to change the compute node groups that the queue can send jobs to.
    json_operation update_queue, "UpdateQueue", ::AWS::PCS::UpdateQueueRequest, ::AWS::PCS::UpdateQueueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUEUE},
      idempotency_token: true

    # Deletes a job queue. If the compute node group associated with this
    # queue isn't associated with any other queues, PCS terminates all the
    # compute nodes for this queue.
    json_operation delete_queue, "DeleteQueue", ::AWS::PCS::DeleteQueueRequest, ::AWS::PCS::DeleteQueueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUEUE},
      idempotency_token: true

    # Returns detailed information about a queue. The information includes
    # the compute node groups that the queue uses to schedule jobs.
    json_operation get_queue, "GetQueue", ::AWS::PCS::GetQueueRequest, ::AWS::PCS::GetQueueResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUEUE}

    # Returns a list of all queues associated with a cluster.
    json_operation list_queues, "ListQueues", ::AWS::PCS::ListQueuesRequest, ::AWS::PCS::ListQueuesResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUES}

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

    def list_compute_node_groups_pages(input : ListComputeNodeGroupsRequest) : ::Iterator(ListComputeNodeGroupsResponse)
      Paginators::ListComputeNodeGroups.new(self, input)
    end

    define_kwargs_overload(:list_compute_node_groups_pages, ListComputeNodeGroupsRequest, ::Iterator(ListComputeNodeGroupsResponse))

    def list_compute_node_groups_each_item(input : ListComputeNodeGroupsRequest) : ::Iterator(ComputeNodeGroupSummary)
      list_compute_node_groups_pages(input).flat_map do |page|
        page.compute_node_groups || ::Array(ComputeNodeGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compute_node_groups_each_item, ListComputeNodeGroupsRequest, ::Iterator(ComputeNodeGroupSummary))

    def list_queues_pages(input : ListQueuesRequest) : ::Iterator(ListQueuesResponse)
      Paginators::ListQueues.new(self, input)
    end

    define_kwargs_overload(:list_queues_pages, ListQueuesRequest, ::Iterator(ListQueuesResponse))

    def list_queues_each_item(input : ListQueuesRequest) : ::Iterator(QueueSummary)
      list_queues_pages(input).flat_map do |page|
        page.queues || ::Array(QueueSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queues_each_item, ListQueuesRequest, ::Iterator(QueueSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :get_cluster, input: GetClusterRequest, output: GetClusterResponse, kind: :request},
      {name: :register_compute_node_group_instance, input: RegisterComputeNodeGroupInstanceRequest, output: RegisterComputeNodeGroupInstanceResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :create_compute_node_group, input: CreateComputeNodeGroupRequest, output: CreateComputeNodeGroupResponse, kind: :request},
      {name: :update_compute_node_group, input: UpdateComputeNodeGroupRequest, output: UpdateComputeNodeGroupResponse, kind: :request},
      {name: :delete_compute_node_group, input: DeleteComputeNodeGroupRequest, output: DeleteComputeNodeGroupResponse, kind: :request},
      {name: :get_compute_node_group, input: GetComputeNodeGroupRequest, output: GetComputeNodeGroupResponse, kind: :request},
      {name: :list_compute_node_groups, input: ListComputeNodeGroupsRequest, output: ListComputeNodeGroupsResponse, kind: :request},
      {name: :create_queue, input: CreateQueueRequest, output: CreateQueueResponse, kind: :request},
      {name: :update_queue, input: UpdateQueueRequest, output: UpdateQueueResponse, kind: :request},
      {name: :delete_queue, input: DeleteQueueRequest, output: DeleteQueueResponse, kind: :request},
      {name: :get_queue, input: GetQueueRequest, output: GetQueueResponse, kind: :request},
      {name: :list_queues, input: ListQueuesRequest, output: ListQueuesResponse, kind: :request},
    }
  end
end
