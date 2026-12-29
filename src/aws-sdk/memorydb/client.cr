require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::MemoryDB
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AmazonMemoryDB", "memory-db", config, signing_name: "memorydb", sdk_id: "MemoryDB")
    end

    # Apply the service update to a list of clusters supplied. For more
    # information on service updates and applying them, see [Applying the
    # service
    # updates](https://docs.aws.amazon.com/MemoryDB/latest/devguide/managing-updates.html#applying-updates).
    cbor_operation batch_update_cluster, "BatchUpdateCluster", ::AWS::MemoryDB::BatchUpdateClusterRequest, ::AWS::MemoryDB::BatchUpdateClusterResponse,
      errors: [InvalidParameterValueException, ServiceUpdateNotFoundFault]

    # Makes a copy of an existing snapshot.
    cbor_operation copy_snapshot, "CopySnapshot", ::AWS::MemoryDB::CopySnapshotRequest, ::AWS::MemoryDB::CopySnapshotResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, InvalidSnapshotStateFault, ServiceLinkedRoleNotFoundFault, SnapshotAlreadyExistsFault, SnapshotNotFoundFault, SnapshotQuotaExceededFault, TagQuotaPerResourceExceeded]

    # Creates an Access Control List. For more information, see
    # [Authenticating users with Access Contol Lists
    # (ACLs)](https://docs.aws.amazon.com/MemoryDB/latest/devguide/clusters.acls.html).
    cbor_operation create_acl, "CreateACL", ::AWS::MemoryDB::CreateACLRequest, ::AWS::MemoryDB::CreateACLResponse,
      errors: [ACLAlreadyExistsFault, ACLQuotaExceededFault, DefaultUserRequired, DuplicateUserNameFault, InvalidParameterValueException, TagQuotaPerResourceExceeded, UserNotFoundFault]

    # Creates a cluster. All nodes in the cluster run the same
    # protocol-compliant engine software.
    cbor_operation create_cluster, "CreateCluster", ::AWS::MemoryDB::CreateClusterRequest, ::AWS::MemoryDB::CreateClusterResponse,
      errors: [ACLNotFoundFault, ClusterAlreadyExistsFault, ClusterQuotaForCustomerExceededFault, InsufficientClusterCapacityFault, InvalidACLStateFault, InvalidCredentialsException, InvalidMultiRegionClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, InvalidVPCNetworkStateFault, MultiRegionClusterNotFoundFault, NodeQuotaForClusterExceededFault, NodeQuotaForCustomerExceededFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, ShardsPerClusterQuotaExceededFault, SubnetGroupNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a new multi-Region cluster.
    cbor_operation create_multi_region_cluster, "CreateMultiRegionCluster", ::AWS::MemoryDB::CreateMultiRegionClusterRequest, ::AWS::MemoryDB::CreateMultiRegionClusterResponse,
      errors: [ClusterQuotaForCustomerExceededFault, InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionClusterAlreadyExistsFault, MultiRegionParameterGroupNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a new MemoryDB parameter group. A parameter group is a
    # collection of parameters and their values that are applied to all of
    # the nodes in any cluster. For more information, see [Configuring
    # engine parameters using parameter
    # groups](https://docs.aws.amazon.com/MemoryDB/latest/devguide/parametergroups.html).
    cbor_operation create_parameter_group, "CreateParameterGroup", ::AWS::MemoryDB::CreateParameterGroupRequest, ::AWS::MemoryDB::CreateParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupAlreadyExistsFault, ParameterGroupQuotaExceededFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a copy of an entire cluster at a specific moment in time.
    cbor_operation create_snapshot, "CreateSnapshot", ::AWS::MemoryDB::CreateSnapshotRequest, ::AWS::MemoryDB::CreateSnapshotResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault, SnapshotAlreadyExistsFault, SnapshotQuotaExceededFault, TagQuotaPerResourceExceeded]

    # Creates a subnet group. A subnet group is a collection of subnets
    # (typically private) that you can designate for your clusters running
    # in an Amazon Virtual Private Cloud (VPC) environment.
    #
    # When you create a cluster in an Amazon VPC, you must specify a subnet
    # group. MemoryDB uses that subnet group to choose a subnet and IP
    # addresses within that subnet to associate with your nodes. For more
    # information, see [Subnets and subnet
    # groups](https://docs.aws.amazon.com/MemoryDB/latest/devguide/subnetgroups.html).
    cbor_operation create_subnet_group, "CreateSubnetGroup", ::AWS::MemoryDB::CreateSubnetGroupRequest, ::AWS::MemoryDB::CreateSubnetGroupResponse,
      errors: [InvalidSubnet, ServiceLinkedRoleNotFoundFault, SubnetGroupAlreadyExistsFault, SubnetGroupQuotaExceededFault, SubnetNotAllowedFault, SubnetQuotaExceededFault, TagQuotaPerResourceExceeded]

    # Creates a MemoryDB user. For more information, see [Authenticating
    # users with Access Contol Lists
    # (ACLs)](https://docs.aws.amazon.com/MemoryDB/latest/devguide/clusters.acls.html).
    cbor_operation create_user, "CreateUser", ::AWS::MemoryDB::CreateUserRequest, ::AWS::MemoryDB::CreateUserResponse,
      errors: [DuplicateUserNameFault, InvalidParameterCombinationException, InvalidParameterValueException, TagQuotaPerResourceExceeded, UserAlreadyExistsFault, UserQuotaExceededFault]

    # Deletes an Access Control List. The ACL must first be disassociated
    # from the cluster before it can be deleted. For more information, see
    # [Authenticating users with Access Contol Lists
    # (ACLs)](https://docs.aws.amazon.com/MemoryDB/latest/devguide/clusters.acls.html).
    cbor_operation delete_acl, "DeleteACL", ::AWS::MemoryDB::DeleteACLRequest, ::AWS::MemoryDB::DeleteACLResponse,
      errors: [ACLNotFoundFault, InvalidACLStateFault, InvalidParameterValueException]

    # Deletes a cluster. It also deletes all associated nodes and node
    # endpoints.
    #
    # **Note:**
    #
    # `CreateSnapshot` permission is required to create a final snapshot.
    # Without this permission, the API call will fail with an `Access
    # Denied` exception.
    cbor_operation delete_cluster, "DeleteCluster", ::AWS::MemoryDB::DeleteClusterRequest, ::AWS::MemoryDB::DeleteClusterResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault, SnapshotAlreadyExistsFault]

    # Deletes an existing multi-Region cluster.
    cbor_operation delete_multi_region_cluster, "DeleteMultiRegionCluster", ::AWS::MemoryDB::DeleteMultiRegionClusterRequest, ::AWS::MemoryDB::DeleteMultiRegionClusterResponse,
      errors: [InvalidMultiRegionClusterStateFault, InvalidParameterValueException, MultiRegionClusterNotFoundFault]

    # Deletes the specified parameter group. You cannot delete a parameter
    # group if it is associated with any clusters. You cannot delete the
    # default parameter groups in your account.
    cbor_operation delete_parameter_group, "DeleteParameterGroup", ::AWS::MemoryDB::DeleteParameterGroupRequest, ::AWS::MemoryDB::DeleteParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Deletes an existing snapshot. When you receive a successful response
    # from this operation, MemoryDB immediately begins deleting the
    # snapshot; you cannot cancel or revert this operation.
    cbor_operation delete_snapshot, "DeleteSnapshot", ::AWS::MemoryDB::DeleteSnapshotRequest, ::AWS::MemoryDB::DeleteSnapshotResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, InvalidSnapshotStateFault, ServiceLinkedRoleNotFoundFault, SnapshotNotFoundFault]

    # Deletes a subnet group. You cannot delete a default subnet group or
    # one that is associated with any clusters.
    cbor_operation delete_subnet_group, "DeleteSubnetGroup", ::AWS::MemoryDB::DeleteSubnetGroupRequest, ::AWS::MemoryDB::DeleteSubnetGroupResponse,
      errors: [ServiceLinkedRoleNotFoundFault, SubnetGroupInUseFault, SubnetGroupNotFoundFault]

    # Deletes a user. The user will be removed from all ACLs and in turn
    # removed from all clusters.
    cbor_operation delete_user, "DeleteUser", ::AWS::MemoryDB::DeleteUserRequest, ::AWS::MemoryDB::DeleteUserResponse,
      errors: [InvalidParameterValueException, InvalidUserStateFault, UserNotFoundFault]

    # Returns a list of ACLs.
    cbor_operation describe_ac_ls, "DescribeACLs", ::AWS::MemoryDB::DescribeACLsRequest, ::AWS::MemoryDB::DescribeACLsResponse,
      errors: [ACLNotFoundFault, InvalidParameterCombinationException]

    # Returns information about all provisioned clusters if no cluster
    # identifier is specified, or about a specific cluster if a cluster name
    # is supplied.
    cbor_operation describe_clusters, "DescribeClusters", ::AWS::MemoryDB::DescribeClustersRequest, ::AWS::MemoryDB::DescribeClustersResponse,
      errors: [ClusterNotFoundFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns a list of the available Redis OSS engine versions.
    cbor_operation describe_engine_versions, "DescribeEngineVersions", ::AWS::MemoryDB::DescribeEngineVersionsRequest, ::AWS::MemoryDB::DescribeEngineVersionsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns events related to clusters, security groups, and parameter
    # groups. You can obtain events specific to a particular cluster,
    # security group, or parameter group by providing the name as a
    # parameter.
    #
    # By default, only the events occurring within the last hour are
    # returned; however, you can retrieve up to 14 days' worth of events if
    # necessary.
    cbor_operation describe_events, "DescribeEvents", ::AWS::MemoryDB::DescribeEventsRequest, ::AWS::MemoryDB::DescribeEventsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns details about one or more multi-Region clusters.
    cbor_operation describe_multi_region_clusters, "DescribeMultiRegionClusters", ::AWS::MemoryDB::DescribeMultiRegionClustersRequest, ::AWS::MemoryDB::DescribeMultiRegionClustersResponse,
      errors: [ClusterNotFoundFault, InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionClusterNotFoundFault]

    # Returns a list of multi-region parameter groups.
    cbor_operation describe_multi_region_parameter_groups, "DescribeMultiRegionParameterGroups", ::AWS::MemoryDB::DescribeMultiRegionParameterGroupsRequest, ::AWS::MemoryDB::DescribeMultiRegionParameterGroupsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns the detailed parameter list for a particular multi-region
    # parameter group.
    cbor_operation describe_multi_region_parameters, "DescribeMultiRegionParameters", ::AWS::MemoryDB::DescribeMultiRegionParametersRequest, ::AWS::MemoryDB::DescribeMultiRegionParametersResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns a list of parameter group descriptions. If a parameter group
    # name is specified, the list contains only the descriptions for that
    # group.
    cbor_operation describe_parameter_groups, "DescribeParameterGroups", ::AWS::MemoryDB::DescribeParameterGroupsRequest, ::AWS::MemoryDB::DescribeParameterGroupsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns the detailed parameter list for a particular parameter group.
    cbor_operation describe_parameters, "DescribeParameters", ::AWS::MemoryDB::DescribeParametersRequest, ::AWS::MemoryDB::DescribeParametersResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns information about reserved nodes for this account, or about a
    # specified reserved node.
    cbor_operation describe_reserved_nodes, "DescribeReservedNodes", ::AWS::MemoryDB::DescribeReservedNodesRequest, ::AWS::MemoryDB::DescribeReservedNodesResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ReservedNodeNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Lists available reserved node offerings.
    cbor_operation describe_reserved_nodes_offerings, "DescribeReservedNodesOfferings", ::AWS::MemoryDB::DescribeReservedNodesOfferingsRequest, ::AWS::MemoryDB::DescribeReservedNodesOfferingsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ReservedNodesOfferingNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns details of the service updates.
    cbor_operation describe_service_updates, "DescribeServiceUpdates", ::AWS::MemoryDB::DescribeServiceUpdatesRequest, ::AWS::MemoryDB::DescribeServiceUpdatesResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException]

    # Returns information about cluster snapshots. By default,
    # DescribeSnapshots lists all of your snapshots; it can optionally
    # describe a single snapshot, or just the snapshots associated with a
    # particular cluster.
    cbor_operation describe_snapshots, "DescribeSnapshots", ::AWS::MemoryDB::DescribeSnapshotsRequest, ::AWS::MemoryDB::DescribeSnapshotsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault, SnapshotNotFoundFault]

    # Returns a list of subnet group descriptions. If a subnet group name is
    # specified, the list contains only the description of that group.
    cbor_operation describe_subnet_groups, "DescribeSubnetGroups", ::AWS::MemoryDB::DescribeSubnetGroupsRequest, ::AWS::MemoryDB::DescribeSubnetGroupsResponse,
      errors: [ServiceLinkedRoleNotFoundFault, SubnetGroupNotFoundFault]

    # Returns a list of users.
    cbor_operation describe_users, "DescribeUsers", ::AWS::MemoryDB::DescribeUsersRequest, ::AWS::MemoryDB::DescribeUsersResponse,
      errors: [InvalidParameterCombinationException, UserNotFoundFault]

    # Used to failover a shard. This API is designed for testing the
    # behavior of your application in case of MemoryDB failover. It is not
    # designed to be used as a production-level tool for initiating a
    # failover to overcome a problem you may have with the cluster.
    # Moreover, in certain conditions such as large scale operational
    # events, Amazon may block this API.
    cbor_operation failover_shard, "FailoverShard", ::AWS::MemoryDB::FailoverShardRequest, ::AWS::MemoryDB::FailoverShardResponse,
      errors: [APICallRateForCustomerExceededFault, ClusterNotFoundFault, InvalidClusterStateFault, InvalidKMSKeyFault, InvalidParameterCombinationException, InvalidParameterValueException, ShardNotFoundFault, TestFailoverNotAvailableFault]

    # Lists the allowed updates for a multi-Region cluster.
    cbor_operation list_allowed_multi_region_cluster_updates, "ListAllowedMultiRegionClusterUpdates", ::AWS::MemoryDB::ListAllowedMultiRegionClusterUpdatesRequest, ::AWS::MemoryDB::ListAllowedMultiRegionClusterUpdatesResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionClusterNotFoundFault]

    # Lists all available node types that you can scale to from your
    # cluster's current node type.
    #
    # When you use the UpdateCluster operation to scale your cluster, the
    # value of the NodeType parameter must be one of the node types returned
    # by this operation.
    cbor_operation list_allowed_node_type_updates, "ListAllowedNodeTypeUpdates", ::AWS::MemoryDB::ListAllowedNodeTypeUpdatesRequest, ::AWS::MemoryDB::ListAllowedNodeTypeUpdatesResponse,
      errors: [ClusterNotFoundFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Lists all tags currently on a named resource. A tag is a key-value
    # pair where the key and value are case-sensitive. You can use tags to
    # categorize and track your MemoryDB resources. For more information,
    # see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    #
    # When you add or remove tags from multi region clusters, you might not
    # immediately see the latest effective tags in the ListTags API response
    # due to it being eventually consistent specifically for multi region
    # clusters. For more information, see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    cbor_operation list_tags, "ListTags", ::AWS::MemoryDB::ListTagsRequest, ::AWS::MemoryDB::ListTagsResponse,
      errors: [ACLNotFoundFault, ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, MultiRegionClusterNotFoundFault, MultiRegionParameterGroupNotFoundFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, SnapshotNotFoundFault, SubnetGroupNotFoundFault, UserNotFoundFault]

    # Allows you to purchase a reserved node offering. Reserved nodes are
    # not eligible for cancellation and are non-refundable.
    cbor_operation purchase_reserved_nodes_offering, "PurchaseReservedNodesOffering", ::AWS::MemoryDB::PurchaseReservedNodesOfferingRequest, ::AWS::MemoryDB::PurchaseReservedNodesOfferingResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ReservedNodeAlreadyExistsFault, ReservedNodeQuotaExceededFault, ReservedNodesOfferingNotFoundFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Modifies the parameters of a parameter group to the engine or system
    # default value. You can reset specific parameters by submitting a list
    # of parameter names. To reset the entire parameter group, specify the
    # AllParameters and ParameterGroupName parameters.
    cbor_operation reset_parameter_group, "ResetParameterGroup", ::AWS::MemoryDB::ResetParameterGroupRequest, ::AWS::MemoryDB::ResetParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Use this operation to add tags to a resource. A tag is a key-value
    # pair where the key and value are case-sensitive. You can use tags to
    # categorize and track all your MemoryDB resources. For more
    # information, see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    #
    # When you add tags to multi region clusters, you might not immediately
    # see the latest effective tags in the ListTags API response due to it
    # being eventually consistent specifically for multi region clusters.
    # For more information, see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    #
    # You can specify cost-allocation tags for your MemoryDB resources,
    # Amazon generates a cost allocation report as a comma-separated value
    # (CSV) file with your usage and costs aggregated by your tags. You can
    # apply tags that represent business categories (such as cost centers,
    # application names, or owners) to organize your costs across multiple
    # services.
    #
    # For more information, see [Using Cost Allocation
    # Tags](https://docs.aws.amazon.com/MemoryDB/latest/devguide/tagging.html).
    cbor_operation tag_resource, "TagResource", ::AWS::MemoryDB::TagResourceRequest, ::AWS::MemoryDB::TagResourceResponse,
      errors: [ACLNotFoundFault, ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, InvalidParameterValueException, MultiRegionClusterNotFoundFault, MultiRegionParameterGroupNotFoundFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, SnapshotNotFoundFault, SubnetGroupNotFoundFault, TagQuotaPerResourceExceeded, UserNotFoundFault]

    # Use this operation to remove tags on a resource. A tag is a key-value
    # pair where the key and value are case-sensitive. You can use tags to
    # categorize and track all your MemoryDB resources. For more
    # information, see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    #
    # When you remove tags from multi region clusters, you might not
    # immediately see the latest effective tags in the ListTags API response
    # due to it being eventually consistent specifically for multi region
    # clusters. For more information, see [Tagging your MemoryDB
    # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/Tagging-Resources.html).
    #
    # You can specify cost-allocation tags for your MemoryDB resources,
    # Amazon generates a cost allocation report as a comma-separated value
    # (CSV) file with your usage and costs aggregated by your tags. You can
    # apply tags that represent business categories (such as cost centers,
    # application names, or owners) to organize your costs across multiple
    # services.
    #
    # For more information, see [Using Cost Allocation
    # Tags](https://docs.aws.amazon.com/MemoryDB/latest/devguide/tagging.html).
    cbor_operation untag_resource, "UntagResource", ::AWS::MemoryDB::UntagResourceRequest, ::AWS::MemoryDB::UntagResourceResponse,
      errors: [ACLNotFoundFault, ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, InvalidParameterValueException, MultiRegionClusterNotFoundFault, MultiRegionParameterGroupNotFoundFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, SnapshotNotFoundFault, SubnetGroupNotFoundFault, TagNotFoundFault, UserNotFoundFault]

    # Changes the list of users that belong to the Access Control List.
    cbor_operation update_acl, "UpdateACL", ::AWS::MemoryDB::UpdateACLRequest, ::AWS::MemoryDB::UpdateACLResponse,
      errors: [ACLNotFoundFault, DefaultUserRequired, DuplicateUserNameFault, InvalidACLStateFault, InvalidParameterCombinationException, InvalidParameterValueException, UserNotFoundFault]

    # Modifies the settings for a cluster. You can use this operation to
    # change one or more cluster configuration settings by specifying the
    # settings and the new values.
    cbor_operation update_cluster, "UpdateCluster", ::AWS::MemoryDB::UpdateClusterRequest, ::AWS::MemoryDB::UpdateClusterResponse,
      errors: [ACLNotFoundFault, ClusterNotFoundFault, ClusterQuotaForCustomerExceededFault, InvalidACLStateFault, InvalidClusterStateFault, InvalidKMSKeyFault, InvalidNodeStateFault, InvalidParameterCombinationException, InvalidParameterValueException, InvalidVPCNetworkStateFault, NodeQuotaForClusterExceededFault, NodeQuotaForCustomerExceededFault, NoOperationFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, ShardsPerClusterQuotaExceededFault]

    # Updates the configuration of an existing multi-Region cluster.
    cbor_operation update_multi_region_cluster, "UpdateMultiRegionCluster", ::AWS::MemoryDB::UpdateMultiRegionClusterRequest, ::AWS::MemoryDB::UpdateMultiRegionClusterResponse,
      errors: [InvalidMultiRegionClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, MultiRegionClusterNotFoundFault, MultiRegionParameterGroupNotFoundFault]

    # Updates the parameters of a parameter group. You can modify up to 20
    # parameters in a single request by submitting a list parameter name and
    # value pairs.
    cbor_operation update_parameter_group, "UpdateParameterGroup", ::AWS::MemoryDB::UpdateParameterGroupRequest, ::AWS::MemoryDB::UpdateParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Updates a subnet group. For more information, see [Updating a subnet
    # group](https://docs.aws.amazon.com/MemoryDB/latest/devguide/ubnetGroups.Modifying.html)
    cbor_operation update_subnet_group, "UpdateSubnetGroup", ::AWS::MemoryDB::UpdateSubnetGroupRequest, ::AWS::MemoryDB::UpdateSubnetGroupResponse,
      errors: [InvalidSubnet, ServiceLinkedRoleNotFoundFault, SubnetGroupNotFoundFault, SubnetInUse, SubnetNotAllowedFault, SubnetQuotaExceededFault]

    # Changes user password(s) and/or access string.
    cbor_operation update_user, "UpdateUser", ::AWS::MemoryDB::UpdateUserRequest, ::AWS::MemoryDB::UpdateUserResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, InvalidUserStateFault, UserNotFoundFault]

    def describe_ac_ls_pages(input : DescribeACLsRequest) : ::Iterator(DescribeACLsResponse)
      Paginators::DescribeACLs.new(self, input)
    end

    define_kwargs_overload(:describe_ac_ls_pages, DescribeACLsRequest, ::Iterator(DescribeACLsResponse))

    def describe_ac_ls_each_item(input : DescribeACLsRequest) : ::Iterator(ACL)
      describe_ac_ls_pages(input).flat_map do |page|
        page.ac_ls || ::Array(ACL?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ac_ls_each_item, DescribeACLsRequest, ::Iterator(ACL))

    def describe_clusters_pages(input : DescribeClustersRequest) : ::Iterator(DescribeClustersResponse)
      Paginators::DescribeClusters.new(self, input)
    end

    define_kwargs_overload(:describe_clusters_pages, DescribeClustersRequest, ::Iterator(DescribeClustersResponse))

    def describe_clusters_each_item(input : DescribeClustersRequest) : ::Iterator(Cluster)
      describe_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(Cluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_clusters_each_item, DescribeClustersRequest, ::Iterator(Cluster))

    def describe_engine_versions_pages(input : DescribeEngineVersionsRequest) : ::Iterator(DescribeEngineVersionsResponse)
      Paginators::DescribeEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_engine_versions_pages, DescribeEngineVersionsRequest, ::Iterator(DescribeEngineVersionsResponse))

    def describe_engine_versions_each_item(input : DescribeEngineVersionsRequest) : ::Iterator(EngineVersionInfo)
      describe_engine_versions_pages(input).flat_map do |page|
        page.engine_versions || ::Array(EngineVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_engine_versions_each_item, DescribeEngineVersionsRequest, ::Iterator(EngineVersionInfo))

    def describe_events_pages(input : DescribeEventsRequest) : ::Iterator(DescribeEventsResponse)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsRequest, ::Iterator(DescribeEventsResponse))

    def describe_events_each_item(input : DescribeEventsRequest) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsRequest, ::Iterator(Event))

    def describe_multi_region_clusters_pages(input : DescribeMultiRegionClustersRequest) : ::Iterator(DescribeMultiRegionClustersResponse)
      Paginators::DescribeMultiRegionClusters.new(self, input)
    end

    define_kwargs_overload(:describe_multi_region_clusters_pages, DescribeMultiRegionClustersRequest, ::Iterator(DescribeMultiRegionClustersResponse))

    def describe_multi_region_clusters_each_item(input : DescribeMultiRegionClustersRequest) : ::Iterator(MultiRegionCluster)
      describe_multi_region_clusters_pages(input).flat_map do |page|
        page.multi_region_clusters || ::Array(MultiRegionCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_multi_region_clusters_each_item, DescribeMultiRegionClustersRequest, ::Iterator(MultiRegionCluster))

    def describe_parameter_groups_pages(input : DescribeParameterGroupsRequest) : ::Iterator(DescribeParameterGroupsResponse)
      Paginators::DescribeParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_parameter_groups_pages, DescribeParameterGroupsRequest, ::Iterator(DescribeParameterGroupsResponse))

    def describe_parameter_groups_each_item(input : DescribeParameterGroupsRequest) : ::Iterator(ParameterGroup)
      describe_parameter_groups_pages(input).flat_map do |page|
        page.parameter_groups || ::Array(ParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_parameter_groups_each_item, DescribeParameterGroupsRequest, ::Iterator(ParameterGroup))

    def describe_parameters_pages(input : DescribeParametersRequest) : ::Iterator(DescribeParametersResponse)
      Paginators::DescribeParameters.new(self, input)
    end

    define_kwargs_overload(:describe_parameters_pages, DescribeParametersRequest, ::Iterator(DescribeParametersResponse))

    def describe_parameters_each_item(input : DescribeParametersRequest) : ::Iterator(Parameter)
      describe_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_parameters_each_item, DescribeParametersRequest, ::Iterator(Parameter))

    def describe_reserved_nodes_pages(input : DescribeReservedNodesRequest) : ::Iterator(DescribeReservedNodesResponse)
      Paginators::DescribeReservedNodes.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_nodes_pages, DescribeReservedNodesRequest, ::Iterator(DescribeReservedNodesResponse))

    def describe_reserved_nodes_each_item(input : DescribeReservedNodesRequest) : ::Iterator(ReservedNode)
      describe_reserved_nodes_pages(input).flat_map do |page|
        page.reserved_nodes || ::Array(ReservedNode?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_nodes_each_item, DescribeReservedNodesRequest, ::Iterator(ReservedNode))

    def describe_reserved_nodes_offerings_pages(input : DescribeReservedNodesOfferingsRequest) : ::Iterator(DescribeReservedNodesOfferingsResponse)
      Paginators::DescribeReservedNodesOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_nodes_offerings_pages, DescribeReservedNodesOfferingsRequest, ::Iterator(DescribeReservedNodesOfferingsResponse))

    def describe_reserved_nodes_offerings_each_item(input : DescribeReservedNodesOfferingsRequest) : ::Iterator(ReservedNodesOffering)
      describe_reserved_nodes_offerings_pages(input).flat_map do |page|
        page.reserved_nodes_offerings || ::Array(ReservedNodesOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_nodes_offerings_each_item, DescribeReservedNodesOfferingsRequest, ::Iterator(ReservedNodesOffering))

    def describe_service_updates_pages(input : DescribeServiceUpdatesRequest) : ::Iterator(DescribeServiceUpdatesResponse)
      Paginators::DescribeServiceUpdates.new(self, input)
    end

    define_kwargs_overload(:describe_service_updates_pages, DescribeServiceUpdatesRequest, ::Iterator(DescribeServiceUpdatesResponse))

    def describe_service_updates_each_item(input : DescribeServiceUpdatesRequest) : ::Iterator(ServiceUpdate)
      describe_service_updates_pages(input).flat_map do |page|
        page.service_updates || ::Array(ServiceUpdate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_service_updates_each_item, DescribeServiceUpdatesRequest, ::Iterator(ServiceUpdate))

    def describe_snapshots_pages(input : DescribeSnapshotsRequest) : ::Iterator(DescribeSnapshotsResponse)
      Paginators::DescribeSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_snapshots_pages, DescribeSnapshotsRequest, ::Iterator(DescribeSnapshotsResponse))

    def describe_snapshots_each_item(input : DescribeSnapshotsRequest) : ::Iterator(Snapshot)
      describe_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshots_each_item, DescribeSnapshotsRequest, ::Iterator(Snapshot))

    def describe_subnet_groups_pages(input : DescribeSubnetGroupsRequest) : ::Iterator(DescribeSubnetGroupsResponse)
      Paginators::DescribeSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_subnet_groups_pages, DescribeSubnetGroupsRequest, ::Iterator(DescribeSubnetGroupsResponse))

    def describe_subnet_groups_each_item(input : DescribeSubnetGroupsRequest) : ::Iterator(SubnetGroup)
      describe_subnet_groups_pages(input).flat_map do |page|
        page.subnet_groups || ::Array(SubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_subnet_groups_each_item, DescribeSubnetGroupsRequest, ::Iterator(SubnetGroup))

    def describe_users_pages(input : DescribeUsersRequest) : ::Iterator(DescribeUsersResponse)
      Paginators::DescribeUsers.new(self, input)
    end

    define_kwargs_overload(:describe_users_pages, DescribeUsersRequest, ::Iterator(DescribeUsersResponse))

    def describe_users_each_item(input : DescribeUsersRequest) : ::Iterator(User)
      describe_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_users_each_item, DescribeUsersRequest, ::Iterator(User))
    OPERATIONS = {
      {name: :batch_update_cluster, input: BatchUpdateClusterRequest, output: BatchUpdateClusterResponse, kind: :request},
      {name: :copy_snapshot, input: CopySnapshotRequest, output: CopySnapshotResponse, kind: :request},
      {name: :create_acl, input: CreateACLRequest, output: CreateACLResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_multi_region_cluster, input: CreateMultiRegionClusterRequest, output: CreateMultiRegionClusterResponse, kind: :request},
      {name: :create_parameter_group, input: CreateParameterGroupRequest, output: CreateParameterGroupResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :create_subnet_group, input: CreateSubnetGroupRequest, output: CreateSubnetGroupResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_acl, input: DeleteACLRequest, output: DeleteACLResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_multi_region_cluster, input: DeleteMultiRegionClusterRequest, output: DeleteMultiRegionClusterResponse, kind: :request},
      {name: :delete_parameter_group, input: DeleteParameterGroupRequest, output: DeleteParameterGroupResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: DeleteSnapshotResponse, kind: :request},
      {name: :delete_subnet_group, input: DeleteSubnetGroupRequest, output: DeleteSubnetGroupResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :describe_ac_ls, input: DescribeACLsRequest, output: DescribeACLsResponse, kind: :request},
      {name: :describe_clusters, input: DescribeClustersRequest, output: DescribeClustersResponse, kind: :request},
      {name: :describe_engine_versions, input: DescribeEngineVersionsRequest, output: DescribeEngineVersionsResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsRequest, output: DescribeEventsResponse, kind: :request},
      {name: :describe_multi_region_clusters, input: DescribeMultiRegionClustersRequest, output: DescribeMultiRegionClustersResponse, kind: :request},
      {name: :describe_multi_region_parameter_groups, input: DescribeMultiRegionParameterGroupsRequest, output: DescribeMultiRegionParameterGroupsResponse, kind: :request},
      {name: :describe_multi_region_parameters, input: DescribeMultiRegionParametersRequest, output: DescribeMultiRegionParametersResponse, kind: :request},
      {name: :describe_parameter_groups, input: DescribeParameterGroupsRequest, output: DescribeParameterGroupsResponse, kind: :request},
      {name: :describe_parameters, input: DescribeParametersRequest, output: DescribeParametersResponse, kind: :request},
      {name: :describe_reserved_nodes, input: DescribeReservedNodesRequest, output: DescribeReservedNodesResponse, kind: :request},
      {name: :describe_reserved_nodes_offerings, input: DescribeReservedNodesOfferingsRequest, output: DescribeReservedNodesOfferingsResponse, kind: :request},
      {name: :describe_service_updates, input: DescribeServiceUpdatesRequest, output: DescribeServiceUpdatesResponse, kind: :request},
      {name: :describe_snapshots, input: DescribeSnapshotsRequest, output: DescribeSnapshotsResponse, kind: :request},
      {name: :describe_subnet_groups, input: DescribeSubnetGroupsRequest, output: DescribeSubnetGroupsResponse, kind: :request},
      {name: :describe_users, input: DescribeUsersRequest, output: DescribeUsersResponse, kind: :request},
      {name: :failover_shard, input: FailoverShardRequest, output: FailoverShardResponse, kind: :request},
      {name: :list_allowed_multi_region_cluster_updates, input: ListAllowedMultiRegionClusterUpdatesRequest, output: ListAllowedMultiRegionClusterUpdatesResponse, kind: :request},
      {name: :list_allowed_node_type_updates, input: ListAllowedNodeTypeUpdatesRequest, output: ListAllowedNodeTypeUpdatesResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :purchase_reserved_nodes_offering, input: PurchaseReservedNodesOfferingRequest, output: PurchaseReservedNodesOfferingResponse, kind: :request},
      {name: :reset_parameter_group, input: ResetParameterGroupRequest, output: ResetParameterGroupResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_acl, input: UpdateACLRequest, output: UpdateACLResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_multi_region_cluster, input: UpdateMultiRegionClusterRequest, output: UpdateMultiRegionClusterResponse, kind: :request},
      {name: :update_parameter_group, input: UpdateParameterGroupRequest, output: UpdateParameterGroupResponse, kind: :request},
      {name: :update_subnet_group, input: UpdateSubnetGroupRequest, output: UpdateSubnetGroupResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
    }
  end
end
