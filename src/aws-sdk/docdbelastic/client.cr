require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DocDBElastic
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "docdb-elastic", sdk_id: "DocDB Elastic")
    end

    private RETRYABLE_ERRORS_APPLYPENDINGMAINTENANCEACTION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_COPYCLUSTERSNAPSHOT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECLUSTER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECLUSTERSNAPSHOT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECLUSTER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECLUSTERSNAPSHOT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCLUSTERSNAPSHOT            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPENDINGMAINTENANCEACTION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCLUSTERS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCLUSTERSNAPSHOTS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPENDINGMAINTENANCEACTIONS = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_RESTORECLUSTERFROMSNAPSHOT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCLUSTER                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STOPCLUSTER                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECLUSTER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # The type of pending maintenance action to be applied to the resource.
    rest_operation apply_pending_maintenance_action, "ApplyPendingMaintenanceAction", ::AWS::DocDBElastic::ApplyPendingMaintenanceActionRequest, ::AWS::DocDBElastic::ApplyPendingMaintenanceActionResponse, "POST", "/pending-action",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_APPLYPENDINGMAINTENANCEACTION}

    # Copies a snapshot of an elastic cluster.
    rest_operation copy_cluster_snapshot, "CopyClusterSnapshot", ::AWS::DocDBElastic::CopyClusterSnapshotRequest, ::AWS::DocDBElastic::CopyClusterSnapshotResponse, "POST", "/cluster-snapshot/{snapshotArn}/copy", path_shape: "CopyClusterSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_COPYCLUSTERSNAPSHOT}

    # Creates a new Amazon DocumentDB elastic cluster and returns its
    # cluster structure.
    rest_operation create_cluster, "CreateCluster", ::AWS::DocDBElastic::CreateClusterRequest, ::AWS::DocDBElastic::CreateClusterResponse, "POST", "/cluster",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLUSTER},
      idempotency_token: true

    # Creates a snapshot of an elastic cluster.
    rest_operation create_cluster_snapshot, "CreateClusterSnapshot", ::AWS::DocDBElastic::CreateClusterSnapshotRequest, ::AWS::DocDBElastic::CreateClusterSnapshotResponse, "POST", "/cluster-snapshot",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLUSTERSNAPSHOT}

    # Delete an elastic cluster.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::DocDBElastic::DeleteClusterRequest, ::AWS::DocDBElastic::DeleteClusterResponse, "DELETE", "/cluster/{clusterArn}", path_shape: "DeleteClusterInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLUSTER}

    # Delete an elastic cluster snapshot.
    rest_operation delete_cluster_snapshot, "DeleteClusterSnapshot", ::AWS::DocDBElastic::DeleteClusterSnapshotRequest, ::AWS::DocDBElastic::DeleteClusterSnapshotResponse, "DELETE", "/cluster-snapshot/{snapshotArn}", path_shape: "DeleteClusterSnapshotInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLUSTERSNAPSHOT}

    # Returns information about a specific elastic cluster.
    rest_operation get_cluster, "GetCluster", ::AWS::DocDBElastic::GetClusterRequest, ::AWS::DocDBElastic::GetClusterResponse, "GET", "/cluster/{clusterArn}", path_shape: "GetClusterInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTER}

    # Returns information about a specific elastic cluster snapshot
    rest_operation get_cluster_snapshot, "GetClusterSnapshot", ::AWS::DocDBElastic::GetClusterSnapshotRequest, ::AWS::DocDBElastic::GetClusterSnapshotResponse, "GET", "/cluster-snapshot/{snapshotArn}", path_shape: "GetClusterSnapshotInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLUSTERSNAPSHOT}

    # Retrieves all maintenance actions that are pending.
    rest_operation get_pending_maintenance_action, "GetPendingMaintenanceAction", ::AWS::DocDBElastic::GetPendingMaintenanceActionRequest, ::AWS::DocDBElastic::GetPendingMaintenanceActionResponse, "GET", "/pending-action/{resourceArn}", path_shape: "GetPendingMaintenanceActionInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPENDINGMAINTENANCEACTION}

    # Returns information about provisioned Amazon DocumentDB elastic
    # clusters.
    rest_operation list_clusters, "ListClusters", ::AWS::DocDBElastic::ListClustersRequest, ::AWS::DocDBElastic::ListClustersResponse, "GET", "/clusters",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCLUSTERS}

    # Returns information about snapshots for a specified elastic cluster.
    rest_operation list_cluster_snapshots, "ListClusterSnapshots", ::AWS::DocDBElastic::ListClusterSnapshotsRequest, ::AWS::DocDBElastic::ListClusterSnapshotsResponse, "GET", "/cluster-snapshots",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCLUSTERSNAPSHOTS}

    # Retrieves a list of all maintenance actions that are pending.
    rest_operation list_pending_maintenance_actions, "ListPendingMaintenanceActions", ::AWS::DocDBElastic::ListPendingMaintenanceActionsRequest, ::AWS::DocDBElastic::ListPendingMaintenanceActionsResponse, "GET", "/pending-actions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPENDINGMAINTENANCEACTIONS}

    # Lists all tags on a elastic cluster resource
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DocDBElastic::ListTagsForResourceRequest, ::AWS::DocDBElastic::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Restores an elastic cluster from a snapshot.
    rest_operation restore_cluster_from_snapshot, "RestoreClusterFromSnapshot", ::AWS::DocDBElastic::RestoreClusterFromSnapshotRequest, ::AWS::DocDBElastic::RestoreClusterFromSnapshotResponse, "POST", "/cluster-snapshot/{snapshotArn}/restore", path_shape: "RestoreClusterFromSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTORECLUSTERFROMSNAPSHOT}

    # Restarts the stopped elastic cluster that is specified by
    # `clusterARN`.
    rest_operation start_cluster, "StartCluster", ::AWS::DocDBElastic::StartClusterRequest, ::AWS::DocDBElastic::StartClusterResponse, "POST", "/cluster/{clusterArn}/start", path_shape: "StartClusterInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCLUSTER}

    # Stops the running elastic cluster that is specified by `clusterArn`.
    # The elastic cluster must be in the *available* state.
    rest_operation stop_cluster, "StopCluster", ::AWS::DocDBElastic::StopClusterRequest, ::AWS::DocDBElastic::StopClusterResponse, "POST", "/cluster/{clusterArn}/stop", path_shape: "StopClusterInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPCLUSTER}

    # Adds metadata tags to an elastic cluster resource
    rest_operation tag_resource, "TagResource", ::AWS::DocDBElastic::TagResourceRequest, ::AWS::DocDBElastic::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes metadata tags from an elastic cluster resource
    rest_operation untag_resource, "UntagResource", ::AWS::DocDBElastic::UntagResourceRequest, ::AWS::DocDBElastic::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Modifies an elastic cluster. This includes updating
    # admin-username/password, upgrading the API version, and setting up a
    # backup window and maintenance window
    rest_operation update_cluster, "UpdateCluster", ::AWS::DocDBElastic::UpdateClusterRequest, ::AWS::DocDBElastic::UpdateClusterResponse, "PUT", "/cluster/{clusterArn}", path_shape: "UpdateClusterInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLUSTER},
      idempotency_token: true

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(ClusterInList)
      list_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(ClusterInList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(ClusterInList))

    def list_cluster_snapshots_pages(input : ListClusterSnapshotsRequest) : ::Iterator(ListClusterSnapshotsResponse)
      Paginators::ListClusterSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_cluster_snapshots_pages, ListClusterSnapshotsRequest, ::Iterator(ListClusterSnapshotsResponse))

    def list_cluster_snapshots_each_item(input : ListClusterSnapshotsRequest) : ::Iterator(ClusterSnapshotInList)
      list_cluster_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(ClusterSnapshotInList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_snapshots_each_item, ListClusterSnapshotsRequest, ::Iterator(ClusterSnapshotInList))

    def list_pending_maintenance_actions_pages(input : ListPendingMaintenanceActionsRequest) : ::Iterator(ListPendingMaintenanceActionsResponse)
      Paginators::ListPendingMaintenanceActions.new(self, input)
    end

    define_kwargs_overload(:list_pending_maintenance_actions_pages, ListPendingMaintenanceActionsRequest, ::Iterator(ListPendingMaintenanceActionsResponse))

    def list_pending_maintenance_actions_each_item(input : ListPendingMaintenanceActionsRequest) : ::Iterator(ResourcePendingMaintenanceAction)
      list_pending_maintenance_actions_pages(input).flat_map do |page|
        page.resource_pending_maintenance_actions || ::Array(ResourcePendingMaintenanceAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pending_maintenance_actions_each_item, ListPendingMaintenanceActionsRequest, ::Iterator(ResourcePendingMaintenanceAction))
    OPERATIONS = {
      {name: :apply_pending_maintenance_action, input: ApplyPendingMaintenanceActionRequest, output: ApplyPendingMaintenanceActionResponse, kind: :request},
      {name: :copy_cluster_snapshot, input: CopyClusterSnapshotRequest, output: CopyClusterSnapshotResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_cluster_snapshot, input: CreateClusterSnapshotRequest, output: CreateClusterSnapshotResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_cluster_snapshot, input: DeleteClusterSnapshotRequest, output: DeleteClusterSnapshotResponse, kind: :request},
      {name: :get_cluster, input: GetClusterRequest, output: GetClusterResponse, kind: :request},
      {name: :get_cluster_snapshot, input: GetClusterSnapshotRequest, output: GetClusterSnapshotResponse, kind: :request},
      {name: :get_pending_maintenance_action, input: GetPendingMaintenanceActionRequest, output: GetPendingMaintenanceActionResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_cluster_snapshots, input: ListClusterSnapshotsRequest, output: ListClusterSnapshotsResponse, kind: :request},
      {name: :list_pending_maintenance_actions, input: ListPendingMaintenanceActionsRequest, output: ListPendingMaintenanceActionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :restore_cluster_from_snapshot, input: RestoreClusterFromSnapshotRequest, output: RestoreClusterFromSnapshotResponse, kind: :request},
      {name: :start_cluster, input: StartClusterRequest, output: StartClusterResponse, kind: :request},
      {name: :stop_cluster, input: StopClusterRequest, output: StopClusterResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
    }
  end
end
