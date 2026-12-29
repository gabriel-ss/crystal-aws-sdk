require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DAX
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonDAXV3", "dax", "1.1", config, sdk_id: "DAX")
    end

    # Creates a DAX cluster. All nodes in the cluster run the same DAX
    # caching software.
    json_operation create_cluster, "CreateCluster", ::AWS::DAX::CreateClusterRequest, ::AWS::DAX::CreateClusterResponse,
      errors: [ClusterAlreadyExistsFault, ClusterQuotaForCustomerExceededFault, InsufficientClusterCapacityFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, InvalidVPCNetworkStateFault, NodeQuotaForClusterExceededFault, NodeQuotaForCustomerExceededFault, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, ServiceQuotaExceededException, SubnetGroupNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a new parameter group. A parameter group is a collection of
    # parameters that you apply to all of the nodes in a DAX cluster.
    json_operation create_parameter_group, "CreateParameterGroup", ::AWS::DAX::CreateParameterGroupRequest, ::AWS::DAX::CreateParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupAlreadyExistsFault, ParameterGroupQuotaExceededFault, ServiceLinkedRoleNotFoundFault]

    # Creates a new subnet group.
    json_operation create_subnet_group, "CreateSubnetGroup", ::AWS::DAX::CreateSubnetGroupRequest, ::AWS::DAX::CreateSubnetGroupResponse,
      errors: [InvalidSubnet, ServiceLinkedRoleNotFoundFault, SubnetGroupAlreadyExistsFault, SubnetGroupQuotaExceededFault, SubnetNotAllowedFault, SubnetQuotaExceededFault]

    # Removes one or more nodes from a DAX cluster.
    #
    # **Note:**
    #
    # You cannot use `DecreaseReplicationFactor` to remove the last node in
    # a DAX cluster. If you need to do this, use `DeleteCluster` instead.
    json_operation decrease_replication_factor, "DecreaseReplicationFactor", ::AWS::DAX::DecreaseReplicationFactorRequest, ::AWS::DAX::DecreaseReplicationFactorResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, NodeNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Deletes a previously provisioned DAX cluster. *DeleteCluster* deletes
    # all associated nodes, node endpoints and the DAX cluster itself. When
    # you receive a successful response from this action, DAX immediately
    # begins deleting the cluster; you cannot cancel or revert this action.
    json_operation delete_cluster, "DeleteCluster", ::AWS::DAX::DeleteClusterRequest, ::AWS::DAX::DeleteClusterResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Deletes the specified parameter group. You cannot delete a parameter
    # group if it is associated with any DAX clusters.
    json_operation delete_parameter_group, "DeleteParameterGroup", ::AWS::DAX::DeleteParameterGroupRequest, ::AWS::DAX::DeleteParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Deletes a subnet group.
    #
    # **Note:**
    #
    # You cannot delete a subnet group if it is associated with any DAX
    # clusters.
    json_operation delete_subnet_group, "DeleteSubnetGroup", ::AWS::DAX::DeleteSubnetGroupRequest, ::AWS::DAX::DeleteSubnetGroupResponse,
      errors: [ServiceLinkedRoleNotFoundFault, SubnetGroupInUseFault, SubnetGroupNotFoundFault]

    # Returns information about all provisioned DAX clusters if no cluster
    # identifier is specified, or about a specific DAX cluster if a cluster
    # identifier is supplied.
    #
    # If the cluster is in the CREATING state, only cluster level
    # information will be displayed until all of the nodes are successfully
    # provisioned.
    #
    # If the cluster is in the DELETING state, only cluster level
    # information will be displayed.
    #
    # If nodes are currently being added to the DAX cluster, node endpoint
    # information and creation time for the additional nodes will not be
    # displayed until they are completely provisioned. When the DAX cluster
    # state is *available*, the cluster is ready for use.
    #
    # If nodes are currently being removed from the DAX cluster, no endpoint
    # information for the removed nodes is displayed.
    json_operation describe_clusters, "DescribeClusters", ::AWS::DAX::DescribeClustersRequest, ::AWS::DAX::DescribeClustersResponse,
      errors: [ClusterNotFoundFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns the default system parameter information for the DAX caching
    # software.
    json_operation describe_default_parameters, "DescribeDefaultParameters", ::AWS::DAX::DescribeDefaultParametersRequest, ::AWS::DAX::DescribeDefaultParametersResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns events related to DAX clusters and parameter groups. You can
    # obtain events specific to a particular DAX cluster or parameter group
    # by providing the name as a parameter.
    #
    # By default, only the events occurring within the last 24 hours are
    # returned; however, you can retrieve up to 14 days' worth of events if
    # necessary.
    json_operation describe_events, "DescribeEvents", ::AWS::DAX::DescribeEventsRequest, ::AWS::DAX::DescribeEventsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Returns a list of parameter group descriptions. If a parameter group
    # name is specified, the list will contain only the descriptions for
    # that group.
    json_operation describe_parameter_groups, "DescribeParameterGroups", ::AWS::DAX::DescribeParameterGroupsRequest, ::AWS::DAX::DescribeParameterGroupsResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns the detailed parameter list for a particular parameter group.
    json_operation describe_parameters, "DescribeParameters", ::AWS::DAX::DescribeParametersRequest, ::AWS::DAX::DescribeParametersResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Returns a list of subnet group descriptions. If a subnet group name is
    # specified, the list will contain only the description of that group.
    json_operation describe_subnet_groups, "DescribeSubnetGroups", ::AWS::DAX::DescribeSubnetGroupsRequest, ::AWS::DAX::DescribeSubnetGroupsResponse,
      errors: [ServiceLinkedRoleNotFoundFault, SubnetGroupNotFoundFault]

    # Adds one or more nodes to a DAX cluster.
    json_operation increase_replication_factor, "IncreaseReplicationFactor", ::AWS::DAX::IncreaseReplicationFactorRequest, ::AWS::DAX::IncreaseReplicationFactorResponse,
      errors: [ClusterNotFoundFault, InsufficientClusterCapacityFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, InvalidVPCNetworkStateFault, NodeQuotaForClusterExceededFault, NodeQuotaForCustomerExceededFault, ServiceLinkedRoleNotFoundFault]

    # List all of the tags for a DAX cluster. You can call `ListTags` up to
    # 10 times per second, per account.
    json_operation list_tags, "ListTags", ::AWS::DAX::ListTagsRequest, ::AWS::DAX::ListTagsResponse,
      errors: [ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault]

    # Reboots a single node of a DAX cluster. The reboot action takes place
    # as soon as possible. During the reboot, the node status is set to
    # REBOOTING.
    #
    # **Note:**
    #
    # `RebootNode` restarts the DAX engine process and does not remove the
    # contents of the cache.
    json_operation reboot_node, "RebootNode", ::AWS::DAX::RebootNodeRequest, ::AWS::DAX::RebootNodeResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, NodeNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Associates a set of tags with a DAX resource. You can call
    # `TagResource` up to 5 times per second, per account.
    json_operation tag_resource, "TagResource", ::AWS::DAX::TagResourceRequest, ::AWS::DAX::TagResourceResponse,
      errors: [ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Removes the association of tags from a DAX resource. You can call
    # `UntagResource` up to 5 times per second, per account.
    json_operation untag_resource, "UntagResource", ::AWS::DAX::UntagResourceRequest, ::AWS::DAX::UntagResourceResponse,
      errors: [ClusterNotFoundFault, InvalidARNFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterValueException, ServiceLinkedRoleNotFoundFault, TagNotFoundFault]

    # Modifies the settings for a DAX cluster. You can use this action to
    # change one or more cluster configuration parameters by specifying the
    # parameters and the new values.
    json_operation update_cluster, "UpdateCluster", ::AWS::DAX::UpdateClusterRequest, ::AWS::DAX::UpdateClusterResponse,
      errors: [ClusterNotFoundFault, InvalidClusterStateFault, InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Modifies the parameters of a parameter group. You can modify up to 20
    # parameters in a single request by submitting a list parameter name and
    # value pairs.
    json_operation update_parameter_group, "UpdateParameterGroup", ::AWS::DAX::UpdateParameterGroupRequest, ::AWS::DAX::UpdateParameterGroupResponse,
      errors: [InvalidParameterCombinationException, InvalidParameterGroupStateFault, InvalidParameterValueException, ParameterGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Modifies an existing subnet group.
    json_operation update_subnet_group, "UpdateSubnetGroup", ::AWS::DAX::UpdateSubnetGroupRequest, ::AWS::DAX::UpdateSubnetGroupResponse,
      errors: [InvalidSubnet, ServiceLinkedRoleNotFoundFault, SubnetGroupNotFoundFault, SubnetInUse, SubnetNotAllowedFault, SubnetQuotaExceededFault]

    OPERATIONS = {
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_parameter_group, input: CreateParameterGroupRequest, output: CreateParameterGroupResponse, kind: :request},
      {name: :create_subnet_group, input: CreateSubnetGroupRequest, output: CreateSubnetGroupResponse, kind: :request},
      {name: :decrease_replication_factor, input: DecreaseReplicationFactorRequest, output: DecreaseReplicationFactorResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_parameter_group, input: DeleteParameterGroupRequest, output: DeleteParameterGroupResponse, kind: :request},
      {name: :delete_subnet_group, input: DeleteSubnetGroupRequest, output: DeleteSubnetGroupResponse, kind: :request},
      {name: :describe_clusters, input: DescribeClustersRequest, output: DescribeClustersResponse, kind: :request},
      {name: :describe_default_parameters, input: DescribeDefaultParametersRequest, output: DescribeDefaultParametersResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsRequest, output: DescribeEventsResponse, kind: :request},
      {name: :describe_parameter_groups, input: DescribeParameterGroupsRequest, output: DescribeParameterGroupsResponse, kind: :request},
      {name: :describe_parameters, input: DescribeParametersRequest, output: DescribeParametersResponse, kind: :request},
      {name: :describe_subnet_groups, input: DescribeSubnetGroupsRequest, output: DescribeSubnetGroupsResponse, kind: :request},
      {name: :increase_replication_factor, input: IncreaseReplicationFactorRequest, output: IncreaseReplicationFactorResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :reboot_node, input: RebootNodeRequest, output: RebootNodeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_parameter_group, input: UpdateParameterGroupRequest, output: UpdateParameterGroupResponse, kind: :request},
      {name: :update_subnet_group, input: UpdateSubnetGroupRequest, output: UpdateSubnetGroupResponse, kind: :request},
    }
  end
end
