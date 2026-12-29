require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::TimestreamInfluxDB
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonTimestreamInfluxDB", "timestream-influxdb", "1.0", config, sdk_id: "Timestream InfluxDB")
    end

    private RETRYABLE_ERRORS_CREATEDBBACKUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDBBACKUP               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDBBACKUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDBBACKUPS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_RESTOREFROMDBBACKUP       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDBCLUSTER           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDBCLUSTER              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDBCLUSTER           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDBCLUSTER           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDBCLUSTERS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDBINSTANCESFORCLUSTER = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REBOOTDBCLUSTER           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDBINSTANCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDBINSTANCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDBINSTANCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDBINSTANCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDBINSTANCES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REBOOTDBINSTANCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDBPARAMETERGROUP    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDBPARAMETERGROUP       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDBPARAMETERGROUPS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # A list of tags applied to the resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::TimestreamInfluxDB::ListTagsForResourceRequest, ::AWS::TimestreamInfluxDB::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Tags are composed of a Key/Value pairs. You can use tags to categorize
    # and track your Timestream for InfluxDB resources.
    json_operation tag_resource, "TagResource", ::AWS::TimestreamInfluxDB::TagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException]

    # Removes the tag from the specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::TimestreamInfluxDB::UntagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException]

    # Creates a new on-demand backup of a Timestream for InfluxDB resource.
    json_operation create_db_backup, "CreateDbBackup", ::AWS::TimestreamInfluxDB::CreateDbBackupRequest, ::AWS::TimestreamInfluxDB::CreateDbBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDBBACKUP}

    # Returns information about a specific Timestream for InfluxDB backup.
    json_operation get_db_backup, "GetDbBackup", ::AWS::TimestreamInfluxDB::GetDbBackupRequest, ::AWS::TimestreamInfluxDB::GetDbBackupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBBACKUP}

    # Deletes a Timestream for InfluxDB backup.
    json_operation delete_db_backup, "DeleteDbBackup", ::AWS::TimestreamInfluxDB::DeleteDbBackupRequest, ::AWS::TimestreamInfluxDB::DeleteDbBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDBBACKUP}

    # Returns a list of Timestream for InfluxDB backups.
    json_operation list_db_backups, "ListDbBackups", ::AWS::TimestreamInfluxDB::ListDbBackupsRequest, ::AWS::TimestreamInfluxDB::ListDbBackupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBBACKUPS}

    # Restores a Timestream for InfluxDB resource from a backup. By default,
    # a new resource is created. You can optionally restore to the same
    # resource using the REPLACE_EXISTING restore mode.
    json_operation restore_from_db_backup, "RestoreFromDbBackup", ::AWS::TimestreamInfluxDB::RestoreFromDbBackupRequest, ::AWS::TimestreamInfluxDB::RestoreFromDbBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTOREFROMDBBACKUP}

    # Creates a new Timestream for InfluxDB cluster.
    json_operation create_db_cluster, "CreateDbCluster", ::AWS::TimestreamInfluxDB::CreateDbClusterRequest, ::AWS::TimestreamInfluxDB::CreateDbClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDBCLUSTER}

    # Retrieves information about a Timestream for InfluxDB cluster.
    json_operation get_db_cluster, "GetDbCluster", ::AWS::TimestreamInfluxDB::GetDbClusterRequest, ::AWS::TimestreamInfluxDB::GetDbClusterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBCLUSTER}

    # Updates a Timestream for InfluxDB cluster.
    json_operation update_db_cluster, "UpdateDbCluster", ::AWS::TimestreamInfluxDB::UpdateDbClusterRequest, ::AWS::TimestreamInfluxDB::UpdateDbClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDBCLUSTER}

    # Deletes a Timestream for InfluxDB cluster.
    json_operation delete_db_cluster, "DeleteDbCluster", ::AWS::TimestreamInfluxDB::DeleteDbClusterRequest, ::AWS::TimestreamInfluxDB::DeleteDbClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDBCLUSTER}

    # Returns a list of Timestream for InfluxDB DB clusters.
    json_operation list_db_clusters, "ListDbClusters", ::AWS::TimestreamInfluxDB::ListDbClustersRequest, ::AWS::TimestreamInfluxDB::ListDbClustersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBCLUSTERS}

    # Returns a list of Timestream for InfluxDB clusters.
    json_operation list_db_instances_for_cluster, "ListDbInstancesForCluster", ::AWS::TimestreamInfluxDB::ListDbInstancesForClusterRequest, ::AWS::TimestreamInfluxDB::ListDbInstancesForClusterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBINSTANCESFORCLUSTER}

    # Reboots a Timestream for InfluxDB cluster.
    json_operation reboot_db_cluster, "RebootDbCluster", ::AWS::TimestreamInfluxDB::RebootDbClusterRequest, ::AWS::TimestreamInfluxDB::RebootDbClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REBOOTDBCLUSTER}

    # Creates a new Timestream for InfluxDB DB instance.
    json_operation create_db_instance, "CreateDbInstance", ::AWS::TimestreamInfluxDB::CreateDbInstanceRequest, ::AWS::TimestreamInfluxDB::CreateDbInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDBINSTANCE}

    # Returns a Timestream for InfluxDB DB instance.
    json_operation get_db_instance, "GetDbInstance", ::AWS::TimestreamInfluxDB::GetDbInstanceRequest, ::AWS::TimestreamInfluxDB::GetDbInstanceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBINSTANCE}

    # Updates a Timestream for InfluxDB DB instance.
    json_operation update_db_instance, "UpdateDbInstance", ::AWS::TimestreamInfluxDB::UpdateDbInstanceRequest, ::AWS::TimestreamInfluxDB::UpdateDbInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDBINSTANCE}

    # Deletes a Timestream for InfluxDB DB instance.
    json_operation delete_db_instance, "DeleteDbInstance", ::AWS::TimestreamInfluxDB::DeleteDbInstanceRequest, ::AWS::TimestreamInfluxDB::DeleteDbInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDBINSTANCE}

    # Returns a list of Timestream for InfluxDB DB instances.
    json_operation list_db_instances, "ListDbInstances", ::AWS::TimestreamInfluxDB::ListDbInstancesRequest, ::AWS::TimestreamInfluxDB::ListDbInstancesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBINSTANCES}

    # Reboots a Timestream for InfluxDB instance.
    json_operation reboot_db_instance, "RebootDbInstance", ::AWS::TimestreamInfluxDB::RebootDbInstanceRequest, ::AWS::TimestreamInfluxDB::RebootDbInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REBOOTDBINSTANCE}

    # Creates a new Timestream for InfluxDB DB parameter group to associate
    # with DB instances.
    json_operation create_db_parameter_group, "CreateDbParameterGroup", ::AWS::TimestreamInfluxDB::CreateDbParameterGroupRequest, ::AWS::TimestreamInfluxDB::CreateDbParameterGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDBPARAMETERGROUP}

    # Returns a Timestream for InfluxDB DB parameter group.
    json_operation get_db_parameter_group, "GetDbParameterGroup", ::AWS::TimestreamInfluxDB::GetDbParameterGroupRequest, ::AWS::TimestreamInfluxDB::GetDbParameterGroupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBPARAMETERGROUP}

    # Returns a list of Timestream for InfluxDB DB parameter groups.
    json_operation list_db_parameter_groups, "ListDbParameterGroups", ::AWS::TimestreamInfluxDB::ListDbParameterGroupsRequest, ::AWS::TimestreamInfluxDB::ListDbParameterGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBPARAMETERGROUPS}

    def list_db_backups_pages(input : ListDbBackupsRequest) : ::Iterator(ListDbBackupsResponse)
      Paginators::ListDbBackups.new(self, input)
    end

    define_kwargs_overload(:list_db_backups_pages, ListDbBackupsRequest, ::Iterator(ListDbBackupsResponse))

    def list_db_backups_each_item(input : ListDbBackupsRequest) : ::Iterator(DbBackupSummary)
      list_db_backups_pages(input).flat_map do |page|
        page.items || ::Array(DbBackupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_backups_each_item, ListDbBackupsRequest, ::Iterator(DbBackupSummary))

    def list_db_clusters_pages(input : ListDbClustersRequest) : ::Iterator(ListDbClustersResponse)
      Paginators::ListDbClusters.new(self, input)
    end

    define_kwargs_overload(:list_db_clusters_pages, ListDbClustersRequest, ::Iterator(ListDbClustersResponse))

    def list_db_clusters_each_item(input : ListDbClustersRequest) : ::Iterator(DbClusterSummary)
      list_db_clusters_pages(input).flat_map do |page|
        page.items || ::Array(DbClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_clusters_each_item, ListDbClustersRequest, ::Iterator(DbClusterSummary))

    def list_db_instances_for_cluster_pages(input : ListDbInstancesForClusterRequest) : ::Iterator(ListDbInstancesForClusterResponse)
      Paginators::ListDbInstancesForCluster.new(self, input)
    end

    define_kwargs_overload(:list_db_instances_for_cluster_pages, ListDbInstancesForClusterRequest, ::Iterator(ListDbInstancesForClusterResponse))

    def list_db_instances_for_cluster_each_item(input : ListDbInstancesForClusterRequest) : ::Iterator(DbInstanceForClusterSummary)
      list_db_instances_for_cluster_pages(input).flat_map do |page|
        page.items || ::Array(DbInstanceForClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_instances_for_cluster_each_item, ListDbInstancesForClusterRequest, ::Iterator(DbInstanceForClusterSummary))

    def list_db_instances_pages(input : ListDbInstancesRequest) : ::Iterator(ListDbInstancesResponse)
      Paginators::ListDbInstances.new(self, input)
    end

    define_kwargs_overload(:list_db_instances_pages, ListDbInstancesRequest, ::Iterator(ListDbInstancesResponse))

    def list_db_instances_each_item(input : ListDbInstancesRequest) : ::Iterator(DbInstanceSummary)
      list_db_instances_pages(input).flat_map do |page|
        page.items || ::Array(DbInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_instances_each_item, ListDbInstancesRequest, ::Iterator(DbInstanceSummary))

    def list_db_parameter_groups_pages(input : ListDbParameterGroupsRequest) : ::Iterator(ListDbParameterGroupsResponse)
      Paginators::ListDbParameterGroups.new(self, input)
    end

    define_kwargs_overload(:list_db_parameter_groups_pages, ListDbParameterGroupsRequest, ::Iterator(ListDbParameterGroupsResponse))

    def list_db_parameter_groups_each_item(input : ListDbParameterGroupsRequest) : ::Iterator(DbParameterGroupSummary)
      list_db_parameter_groups_pages(input).flat_map do |page|
        page.items || ::Array(DbParameterGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_parameter_groups_each_item, ListDbParameterGroupsRequest, ::Iterator(DbParameterGroupSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_db_backup, input: CreateDbBackupRequest, output: CreateDbBackupResponse, kind: :request},
      {name: :get_db_backup, input: GetDbBackupRequest, output: GetDbBackupResponse, kind: :request},
      {name: :delete_db_backup, input: DeleteDbBackupRequest, output: DeleteDbBackupResponse, kind: :request},
      {name: :list_db_backups, input: ListDbBackupsRequest, output: ListDbBackupsResponse, kind: :request},
      {name: :restore_from_db_backup, input: RestoreFromDbBackupRequest, output: RestoreFromDbBackupResponse, kind: :request},
      {name: :create_db_cluster, input: CreateDbClusterRequest, output: CreateDbClusterResponse, kind: :request},
      {name: :get_db_cluster, input: GetDbClusterRequest, output: GetDbClusterResponse, kind: :request},
      {name: :update_db_cluster, input: UpdateDbClusterRequest, output: UpdateDbClusterResponse, kind: :request},
      {name: :delete_db_cluster, input: DeleteDbClusterRequest, output: DeleteDbClusterResponse, kind: :request},
      {name: :list_db_clusters, input: ListDbClustersRequest, output: ListDbClustersResponse, kind: :request},
      {name: :list_db_instances_for_cluster, input: ListDbInstancesForClusterRequest, output: ListDbInstancesForClusterResponse, kind: :request},
      {name: :reboot_db_cluster, input: RebootDbClusterRequest, output: RebootDbClusterResponse, kind: :request},
      {name: :create_db_instance, input: CreateDbInstanceRequest, output: CreateDbInstanceResponse, kind: :request},
      {name: :get_db_instance, input: GetDbInstanceRequest, output: GetDbInstanceResponse, kind: :request},
      {name: :update_db_instance, input: UpdateDbInstanceRequest, output: UpdateDbInstanceResponse, kind: :request},
      {name: :delete_db_instance, input: DeleteDbInstanceRequest, output: DeleteDbInstanceResponse, kind: :request},
      {name: :list_db_instances, input: ListDbInstancesRequest, output: ListDbInstancesResponse, kind: :request},
      {name: :reboot_db_instance, input: RebootDbInstanceRequest, output: RebootDbInstanceResponse, kind: :request},
      {name: :create_db_parameter_group, input: CreateDbParameterGroupRequest, output: CreateDbParameterGroupResponse, kind: :request},
      {name: :get_db_parameter_group, input: GetDbParameterGroupRequest, output: GetDbParameterGroupResponse, kind: :request},
      {name: :list_db_parameter_groups, input: ListDbParameterGroupsRequest, output: ListDbParameterGroupsResponse, kind: :request},
    }
  end
end
