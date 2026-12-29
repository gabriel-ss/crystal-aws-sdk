require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DAX
  ::AWS::Core.define_aws_enum(::AWS::DAX::ChangeType, ChangeType,
    {Immediate, "IMMEDIATE", ""},
    {RequiresReboot, "REQUIRES_REBOOT", ""},
  )

  # Contains all of the attributes of a specific DAX cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DAX cluster.
    member cluster_name : ::String, "ClusterName"

    # The description of the cluster.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn"

    # The total number of nodes in the cluster.
    member total_nodes : ::Int32, "TotalNodes"

    # The number of nodes in the cluster that are active (i.e., capable of
    # serving requests).
    member active_nodes : ::Int32, "ActiveNodes"

    # The node type for the nodes in the cluster. (All nodes in a DAX
    # cluster are of the same type.)
    member node_type : ::String, "NodeType"

    # The current status of the cluster.
    member status : ::String, "Status"

    # The endpoint for this DAX cluster, consisting of a DNS name, a port
    # number, and a URL. Applications should use the URL to configure the
    # DAX client to find their cluster.
    member cluster_discovery_endpoint : AWS::DAX::Endpoint, "ClusterDiscoveryEndpoint"

    # A list of nodes to be removed from the cluster.
    member node_ids_to_remove : ::Array(::String), "NodeIdsToRemove"

    # A list of nodes that are currently in the cluster.
    member nodes : ::Array(AWS::DAX::Node), "Nodes"

    # A range of time when maintenance of DAX cluster software will be
    # performed. For example: `sun:01:00-sun:09:00`. Cluster maintenance
    # normally takes less than 30 minutes, and is performed automatically
    # within the maintenance window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # Describes a notification topic and its status. Notification topics are
    # used for publishing DAX events to subscribers using Amazon Simple
    # Notification Service (SNS).
    member notification_configuration : AWS::DAX::NotificationConfiguration, "NotificationConfiguration"

    # The subnet group where the DAX cluster is running.
    member subnet_group : ::String, "SubnetGroup"

    # A list of security groups, and the status of each, for the nodes in
    # the cluster.
    member security_groups : ::Array(AWS::DAX::SecurityGroupMembership), "SecurityGroups"

    # A valid Amazon Resource Name (ARN) that identifies an IAM role. At
    # runtime, DAX will assume this role and use the role's permissions to
    # access DynamoDB on your behalf.
    member iam_role_arn : ::String, "IamRoleArn"

    # The parameter group being used by nodes in the cluster.
    member parameter_group : AWS::DAX::ParameterGroupStatus, "ParameterGroup"

    # The description of the server-side encryption status on the specified
    # DAX cluster.
    member sse_description : AWS::DAX::SSEDescription, "SSEDescription"

    # The type of encryption supported by the cluster's endpoint. Values
    # are:
    #
    # - `NONE` for no encryption `TLS` for Transport Layer Security
    member cluster_endpoint_encryption_type : (AWS::DAX::ClusterEndpointEncryptionType | ::String), "ClusterEndpointEncryptionType", converter: AWS::DAX::Converters::ClusterEndpointEncryptionType

    # The IP address type of the cluster. Values are:
    #
    # - `ipv4` - IPv4 addresses only
    # - `ipv6` - IPv6 addresses only
    # - `dual_stack` - Both IPv4 and IPv6 addresses
    member network_type : (AWS::DAX::NetworkType | ::String), "NetworkType", converter: AWS::DAX::Converters::NetworkType

    define_shape_methods
  end

  struct ClusterAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You already have a DAX cluster with the given identifier.
  class ClusterAlreadyExistsFault < ServiceError
    json_error ClusterAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::ClusterEndpointEncryptionType, ClusterEndpointEncryptionType,
    {None, "NONE", ""},
    {Tls, "TLS", ""},
  )

  struct ClusterNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested cluster ID does not refer to an existing DAX cluster.
  class ClusterNotFoundFault < ServiceError
    json_error ClusterNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct ClusterQuotaForCustomerExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted to exceed the maximum number of DAX clusters for your
  # Amazon Web Services account.
  class ClusterQuotaForCustomerExceededFault < ServiceError
    json_error ClusterQuotaForCustomerExceededFaultPayload, message: message, message_key: "message"
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster identifier. This parameter is stored as a lowercase
    # string.
    #
    # **Constraints:**
    #
    # - A name must contain from 1 to 20 alphanumeric characters or hyphens.
    # - The first character must be a letter.
    # - A name cannot end with a hyphen or contain two consecutive hyphens.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The compute and memory capacity of the nodes in the cluster.
    member node_type : ::String, "NodeType", required: true

    # A description of the cluster.
    member description : ::String, "Description"

    # **Required.**
    # The number of nodes in the DAX cluster. A replication factor of 1 will
    # create a single-node cluster, without any read replicas. For
    # additional fault tolerance, you can create a multiple node cluster
    # with one or more read replicas. To do this, set `ReplicationFactor` to
    # a number between 3 (one primary and two read replicas) and 10 (one
    # primary and nine read replicas). `If the AvailabilityZones` parameter
    # is provided, its length must equal the `ReplicationFactor`.
    #
    # **Note:**
    #
    # Amazon Web Services recommends that you have at least two read
    # replicas per cluster.
    member replication_factor : ::Int32, "ReplicationFactor", required: true

    # The Availability Zones (AZs) in which the cluster nodes will reside
    # after the cluster has been created or updated. If provided, the length
    # of this list must equal the `ReplicationFactor` parameter. If you omit
    # this parameter, DAX will spread the nodes across Availability Zones
    # for the highest availability.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The name of the subnet group to be used for the replication group.
    #
    # **Important:**
    #
    # DAX clusters can only run in an Amazon VPC environment. All of the
    # subnets that you specify in a subnet group must exist in the same VPC.
    member subnet_group_name : ::String, "SubnetGroupName"

    # A list of security group IDs to be assigned to each node in the DAX
    # cluster. (Each of the security group ID is system-generated.)
    #
    # If this parameter is not specified, DAX assigns the default VPC
    # security group to each node.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Specifies the weekly time range during which maintenance on the DAX
    # cluster is performed. It is specified as a range in the format
    # ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance
    # window is a 60 minute period. Valid values for `ddd` are:
    #
    # - `sun`
    # - `mon`
    # - `tue`
    # - `wed`
    # - `thu`
    # - `fri`
    # - `sat`
    #
    # Example: `sun:05:00-sun:09:00`
    #
    # **Note:**
    #
    # If you don't specify a preferred maintenance window when you create or
    # modify a cache cluster, DAX assigns a 60-minute maintenance window on
    # a randomly selected day of the week.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to which
    # notifications will be sent.
    #
    # **Note:**
    #
    # The Amazon SNS topic owner must be same as the DAX cluster owner.
    member notification_topic_arn : ::String, "NotificationTopicArn"

    # **Required.**
    # A valid Amazon Resource Name (ARN) that identifies an IAM role. At
    # runtime, DAX will assume this role and use the role's permissions to
    # access DynamoDB on your behalf.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # The parameter group to be associated with the DAX cluster.
    member parameter_group_name : ::String, "ParameterGroupName"

    # A set of tags to associate with the DAX cluster.
    member tags : ::Array(AWS::DAX::Tag), "Tags"

    # Represents the settings used to enable server-side encryption on the
    # cluster.
    member sse_specification : AWS::DAX::SSESpecification, "SSESpecification"

    # The type of encryption the cluster's endpoint should support. Values
    # are:
    #
    # - `NONE` for no encryption
    # - `TLS` for Transport Layer Security
    member cluster_endpoint_encryption_type : (AWS::DAX::ClusterEndpointEncryptionType | ::String), "ClusterEndpointEncryptionType", converter: AWS::DAX::Converters::ClusterEndpointEncryptionType

    # Specifies the IP protocol(s) the cluster uses for network
    # communications. Values are:
    #
    # - `ipv4` - The cluster is accessible only through IPv4 addresses
    # - `ipv6` - The cluster is accessible only through IPv6 addresses
    # - `dual_stack` - The cluster is accessible through both IPv4 and IPv6
    #   addresses.
    #
    # **Note:**
    #
    # If no explicit `NetworkType` is provided, the network type is derived
    # based on the subnet group's configuration.
    member network_type : (AWS::DAX::NetworkType | ::String), "NetworkType", converter: AWS::DAX::Converters::NetworkType

    define_shape_methods
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster that you have created.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  class CreateParameterGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter group to apply to all of the clusters in
    # this replication group.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # A description of the parameter group.
    member description : ::String, "Description"

    define_shape_methods
  end

  class CreateParameterGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the output of a *CreateParameterGroup* action.
    member parameter_group : AWS::DAX::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  class CreateSubnetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the subnet group. This value is stored as a lowercase
    # string.
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    # A description for the subnet group
    member description : ::String, "Description"

    # **Required.**
    # A list of VPC subnet IDs for the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    define_shape_methods
  end

  class CreateSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the output of a *CreateSubnetGroup* operation.
    member subnet_group : AWS::DAX::SubnetGroup, "SubnetGroup"

    define_shape_methods
  end

  class DecreaseReplicationFactorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX cluster from which you want to remove nodes.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The new number of nodes for the DAX cluster.
    member new_replication_factor : ::Int32, "NewReplicationFactor", required: true

    # The Availability Zone(s) from which to remove nodes.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The unique identifiers of the nodes to be removed from the cluster.
    member node_ids_to_remove : ::Array(::String), "NodeIdsToRemove"

    define_shape_methods
  end

  class DecreaseReplicationFactorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster, after you have decreased its
    # replication factor.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the cluster to be deleted.
    member cluster_name : ::String, "ClusterName", required: true

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster that is being deleted.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  class DeleteParameterGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter group to delete.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    define_shape_methods
  end

  class DeleteParameterGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-specified message for this action (i.e., a reason for deleting
    # the parameter group).
    member deletion_message : ::String, "DeletionMessage"

    define_shape_methods
  end

  class DeleteSubnetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the subnet group to delete.
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    define_shape_methods
  end

  class DeleteSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-specified message for this action (i.e., a reason for deleting
    # the subnet group).
    member deletion_message : ::String, "DeletionMessage"

    define_shape_methods
  end

  class DescribeClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the DAX clusters being described.
    member cluster_names : ::Array(::String), "ClusterNames"

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # The descriptions of your DAX clusters, in response to a
    # *DescribeClusters* request.
    member clusters : ::Array(AWS::DAX::Cluster), "Clusters"

    define_shape_methods
  end

  class DescribeDefaultParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDefaultParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # A list of parameters. Each element in the list represents one
    # parameter.
    member parameters : ::Array(AWS::DAX::Parameter), "Parameters"

    define_shape_methods
  end

  class DescribeEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the event source for which events will be returned.
    # If not specified, then all sources are included in the response.
    member source_name : ::String, "SourceName"

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    member source_type : (AWS::DAX::SourceType | ::String), "SourceType", converter: AWS::DAX::Converters::SourceType

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of minutes' worth of events to retrieve.
    member duration : ::Int32, "Duration"

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # An array of events. Each element in the array represents one event.
    member events : ::Array(AWS::DAX::Event), "Events"

    define_shape_methods
  end

  class DescribeParameterGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the parameter groups.
    member parameter_group_names : ::Array(::String), "ParameterGroupNames"

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeParameterGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # An array of parameter groups. Each element in the array represents one
    # parameter group.
    member parameter_groups : ::Array(AWS::DAX::ParameterGroup), "ParameterGroups"

    define_shape_methods
  end

  class DescribeParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter group.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # How the parameter is defined. For example, `system` denotes a
    # system-defined parameter.
    member source : ::String, "Source"

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # A list of parameters within a parameter group. Each element in the
    # list represents one parameter.
    member parameters : ::Array(AWS::DAX::Parameter), "Parameters"

    define_shape_methods
  end

  class DescribeSubnetGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the subnet group.
    member subnet_group_names : ::Array(::String), "SubnetGroupNames"

    # The maximum number of results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # The value for `MaxResults` must be between 20 and 100.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSubnetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # An array of subnet groups. Each element in the array represents a
    # single subnet group.
    member subnet_groups : ::Array(AWS::DAX::SubnetGroup), "SubnetGroups"

    define_shape_methods
  end

  # Represents the information required for client programs to connect to
  # the endpoint for a DAX cluster.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS hostname of the endpoint.
    member address : ::String, "Address"

    # The port number that applications should use to connect to the
    # endpoint.
    member port : ::Int32, "Port", default: 0

    # The URL that applications should use to connect to the endpoint. The
    # default ports are 8111 for the "dax" protocol and 9111 for the "daxs"
    # protocol.
    member url : ::String, "URL"

    define_shape_methods
  end

  # Represents a single occurrence of something interesting within the
  # system. Some examples of events are creating a DAX cluster, adding or
  # removing a node, or rebooting a node.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the event. For example, if the event occurred at the
    # node level, the source would be the node ID.
    member source_name : ::String, "SourceName"

    # Specifies the origin of this event - a cluster, a parameter group, a
    # node ID, etc.
    member source_type : (AWS::DAX::SourceType | ::String), "SourceType", converter: AWS::DAX::Converters::SourceType

    # A user-defined message associated with the event.
    member message : ::String, "Message"

    # The date and time when the event occurred.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class IncreaseReplicationFactorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX cluster that will receive additional nodes.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The new number of nodes for the DAX cluster.
    member new_replication_factor : ::Int32, "NewReplicationFactor", required: true

    # The Availability Zones (AZs) in which the cluster nodes will be
    # created. All nodes belonging to the cluster are placed in these
    # Availability Zones. Use this parameter if you want to distribute the
    # nodes across multiple AZs.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    define_shape_methods
  end

  class IncreaseReplicationFactorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster, with its new replication factor.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  struct InsufficientClusterCapacityFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There are not enough system resources to create the cluster you
  # requested (or to resize an already-existing cluster).
  class InsufficientClusterCapacityFault < ServiceError
    json_error InsufficientClusterCapacityFaultPayload, message: message, message_key: "message"
  end

  struct InvalidARNFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) supplied in the request is not valid.
  class InvalidARNFault < ServiceError
    json_error InvalidARNFaultPayload, message: message, message_key: "message"
  end

  struct InvalidClusterStateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested DAX cluster is not in the *available* state.
  class InvalidClusterStateFault < ServiceError
    json_error InvalidClusterStateFaultPayload, message: message, message_key: "message"
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Two or more incompatible parameters were specified.
  class InvalidParameterCombinationException < ServiceError
    json_error InvalidParameterCombinationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterGroupStateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters in a parameter group are in an invalid state.
  class InvalidParameterGroupStateFault < ServiceError
    json_error InvalidParameterGroupStateFaultPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The value for a parameter is invalid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSubnetPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid subnet identifier was specified.
  class InvalidSubnet < ServiceError
    json_error InvalidSubnetPayload, message: message, message_key: "message"
  end

  struct InvalidVPCNetworkStateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The VPC network is in an invalid state.
  class InvalidVPCNetworkStateFault < ServiceError
    json_error InvalidVPCNetworkStateFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::IsModifiable, IsModifiable,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
    {Conditional, "CONDITIONAL", ""},
  )

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX resource to which the tags belong.
    member resource_name : ::String, "ResourceName", required: true

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags currently associated with the DAX cluster.
    member tags : ::Array(AWS::DAX::Tag), "Tags"

    # If this value is present, there are additional results to be
    # displayed. To retrieve them, call `ListTags` again, with `NextToken`
    # set to this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::NetworkType, NetworkType,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
    {DualStack, "dual_stack", ""},
  )

  # Represents an individual node within a DAX cluster.
  class Node
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A system-generated identifier for the node.
    member node_id : ::String, "NodeId"

    # The endpoint for the node, consisting of a DNS name and a port number.
    # Client applications can connect directly to a node endpoint, if
    # desired (as an alternative to allowing DAX client software to
    # intelligently route requests and responses to nodes in the DAX
    # cluster.
    member endpoint : AWS::DAX::Endpoint, "Endpoint"

    # The date and time (in UNIX epoch format) when the node was launched.
    member node_create_time : ::Time, "NodeCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The Availability Zone (AZ) in which the node has been deployed.
    member availability_zone : ::String, "AvailabilityZone"

    # The current status of the node. For example: `available`.
    member node_status : ::String, "NodeStatus"

    # The status of the parameter group associated with this node. For
    # example, `in-sync`.
    member parameter_group_status : ::String, "ParameterGroupStatus"

    define_shape_methods
  end

  struct NodeNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # None of the nodes in the cluster have the given node ID.
  class NodeNotFoundFault < ServiceError
    json_error NodeNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct NodeQuotaForClusterExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted to exceed the maximum number of nodes for a DAX
  # cluster.
  class NodeQuotaForClusterExceededFault < ServiceError
    json_error NodeQuotaForClusterExceededFaultPayload, message: message, message_key: "message"
  end

  struct NodeQuotaForCustomerExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted to exceed the maximum number of nodes for your Amazon
  # Web Services account.
  class NodeQuotaForCustomerExceededFault < ServiceError
    json_error NodeQuotaForCustomerExceededFaultPayload, message: message, message_key: "message"
  end

  # Represents a parameter value that is applicable to a particular node
  # type.
  class NodeTypeSpecificValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A node type to which the parameter value applies.
    member node_type : ::String, "NodeType"

    # The parameter value for this node type.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Describes a notification topic and its status. Notification topics are
  # used for publishing DAX events to subscribers using Amazon Simple
  # Notification Service (SNS).
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the topic.
    member topic_arn : ::String, "TopicArn"

    # The current state of the topic. A value of “active” means that
    # notifications will be sent to the topic. A value of “inactive”
    # means that notifications will not be sent to the topic.
    member topic_status : ::String, "TopicStatus"

    define_shape_methods
  end

  # Describes an individual setting that controls some aspect of DAX
  # behavior.
  class Parameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName"

    # Determines whether the parameter can be applied to any nodes, or only
    # nodes of a particular type.
    member parameter_type : (AWS::DAX::ParameterType | ::String), "ParameterType", converter: AWS::DAX::Converters::ParameterType

    # The value for the parameter.
    member parameter_value : ::String, "ParameterValue"

    # A list of node types, and specific parameter values for each node.
    member node_type_specific_values : ::Array(AWS::DAX::NodeTypeSpecificValue), "NodeTypeSpecificValues"

    # A description of the parameter
    member description : ::String, "Description"

    # How the parameter is defined. For example, `system` denotes a
    # system-defined parameter.
    member source : ::String, "Source"

    # The data type of the parameter. For example, `integer`:
    member data_type : ::String, "DataType"

    # A range of values within which the parameter can be set.
    member allowed_values : ::String, "AllowedValues"

    # Whether the customer is allowed to modify the parameter.
    member is_modifiable : (AWS::DAX::IsModifiable | ::String), "IsModifiable", converter: AWS::DAX::Converters::IsModifiable

    # The conditions under which changes to this parameter can be applied.
    # For example, `requires-reboot` indicates that a new value for this
    # parameter will only take effect if a node is rebooted.
    member change_type : (AWS::DAX::ChangeType | ::String), "ChangeType", converter: AWS::DAX::Converters::ChangeType

    define_shape_methods
  end

  # A named set of parameters that are applied to all of the nodes in a DAX
  # cluster.
  class ParameterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter group.
    member parameter_group_name : ::String, "ParameterGroupName"

    # A description of the parameter group.
    member description : ::String, "Description"

    define_shape_methods
  end

  struct ParameterGroupAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter group already exists.
  class ParameterGroupAlreadyExistsFault < ServiceError
    json_error ParameterGroupAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  struct ParameterGroupNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter group does not exist.
  class ParameterGroupNotFoundFault < ServiceError
    json_error ParameterGroupNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct ParameterGroupQuotaExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted to exceed the maximum number of parameter groups.
  class ParameterGroupQuotaExceededFault < ServiceError
    json_error ParameterGroupQuotaExceededFaultPayload, message: message, message_key: "message"
  end

  # The status of a parameter group.
  class ParameterGroupStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter group.
    member parameter_group_name : ::String, "ParameterGroupName"

    # The status of parameter updates.
    member parameter_apply_status : ::String, "ParameterApplyStatus"

    # The node IDs of one or more nodes to be rebooted.
    member node_ids_to_reboot : ::Array(::String), "NodeIdsToReboot"

    define_shape_methods
  end

  # An individual DAX parameter.
  class ParameterNameValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName"

    # The value of the parameter.
    member parameter_value : ::String, "ParameterValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::ParameterType, ParameterType,
    {Default, "DEFAULT", ""},
    {NodeTypeSpecific, "NODE_TYPE_SPECIFIC", ""},
  )

  class RebootNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX cluster containing the node to be rebooted.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The system-assigned ID of the node to be rebooted.
    member node_id : ::String, "NodeId", required: true

    define_shape_methods
  end

  class RebootNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster after a node has been rebooted.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  # The description of the server-side encryption status on the specified
  # DAX cluster.
  class SSEDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of server-side encryption:
    #
    # - `ENABLING` - Server-side encryption is being enabled.
    # - `ENABLED` - Server-side encryption is enabled.
    # - `DISABLING` - Server-side encryption is being disabled.
    # - `DISABLED` - Server-side encryption is disabled.
    member status : (AWS::DAX::SSEStatus | ::String), "Status", converter: AWS::DAX::Converters::SSEStatus

    define_shape_methods
  end

  # Represents the settings used to enable server-side encryption.
  class SSESpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether server-side encryption is enabled (true) or disabled
    # (false) on the cluster.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::SSEStatus, SSEStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
  )

  # An individual VPC security group and its status.
  class SecurityGroupMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID for this security group.
    member security_group_identifier : ::String, "SecurityGroupIdentifier"

    # The status of this security group.
    member status : ::String, "Status"

    define_shape_methods
  end

  struct ServiceLinkedRoleNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified service linked role (SLR) was not found.
  class ServiceLinkedRoleNotFoundFault < ServiceError
    json_error ServiceLinkedRoleNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # You have reached the maximum number of x509 certificates that can be
  # created for encrypted clusters in a 30 day period. Contact Amazon Web
  # Services customer support to discuss options for continuing to create
  # encrypted clusters.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::DAX::SourceType, SourceType,
    {Cluster, "CLUSTER", ""},
    {ParameterGroup, "PARAMETER_GROUP", ""},
    {SubnetGroup, "SUBNET_GROUP", ""},
  )

  # Represents the subnet associated with a DAX cluster. This parameter
  # refers to subnets defined in Amazon Virtual Private Cloud (Amazon VPC)
  # and used with DAX.
  class Subnet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-assigned identifier for the subnet.
    member subnet_identifier : ::String, "SubnetIdentifier"

    # The Availability Zone (AZ) for the subnet.
    member subnet_availability_zone : ::String, "SubnetAvailabilityZone"

    # The network types supported by this subnet. Returns an array of
    # strings that can include `ipv4`, `ipv6`, or both, indicating whether
    # the subnet supports IPv4 only, IPv6 only, or dual-stack deployments.
    member supported_network_types : ::Array((AWS::DAX::NetworkType | ::String)), "SupportedNetworkTypes", converter: ::JSON::ArrayConverter(AWS::DAX::Converters::NetworkType)

    define_shape_methods
  end

  # Represents the output of one of the following actions:
  #
  # - *CreateSubnetGroup*
  # - *ModifySubnetGroup*
  class SubnetGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the subnet group.
    member subnet_group_name : ::String, "SubnetGroupName"

    # The description of the subnet group.
    member description : ::String, "Description"

    # The Amazon Virtual Private Cloud identifier (VPC ID) of the subnet
    # group.
    member vpc_id : ::String, "VpcId"

    # A list of subnets associated with the subnet group.
    member subnets : ::Array(AWS::DAX::Subnet), "Subnets"

    # The network types supported by this subnet. Returns an array of
    # strings that can include `ipv4`, `ipv6`, or both, indicating whether
    # the subnet group supports IPv4 only, IPv6 only, or dual-stack
    # deployments.
    member supported_network_types : ::Array((AWS::DAX::NetworkType | ::String)), "SupportedNetworkTypes", converter: ::JSON::ArrayConverter(AWS::DAX::Converters::NetworkType)

    define_shape_methods
  end

  struct SubnetGroupAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet group already exists.
  class SubnetGroupAlreadyExistsFault < ServiceError
    json_error SubnetGroupAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  struct SubnetGroupInUseFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet group is currently in use.
  class SubnetGroupInUseFault < ServiceError
    json_error SubnetGroupInUseFaultPayload, message: message, message_key: "message"
  end

  struct SubnetGroupNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested subnet group name does not refer to an existing subnet
  # group.
  class SubnetGroupNotFoundFault < ServiceError
    json_error SubnetGroupNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct SubnetGroupQuotaExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the allowed
  # number of subnets in a subnet group.
  class SubnetGroupQuotaExceededFault < ServiceError
    json_error SubnetGroupQuotaExceededFaultPayload, message: message, message_key: "message"
  end

  struct SubnetInUsePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested subnet is being used by another subnet group.
  class SubnetInUse < ServiceError
    json_error SubnetInUsePayload, message: message, message_key: "message"
  end

  struct SubnetNotAllowedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet can't be used for the requested network type. This
  # error occurs when either there aren't enough subnets of the required
  # network type to create the cluster, or when you try to use a subnet that
  # doesn't support the requested network type (for example, trying to
  # create a dual-stack cluster with a subnet that doesn't have IPv6 CIDR).
  class SubnetNotAllowedFault < ServiceError
    json_error SubnetNotAllowedFaultPayload, message: message, message_key: "message"
  end

  struct SubnetQuotaExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the allowed
  # number of subnets in a subnet group.
  class SubnetQuotaExceededFault < ServiceError
    json_error SubnetQuotaExceededFaultPayload, message: message, message_key: "message"
  end

  # A description of a tag. Every tag is a key-value pair. You can add up to
  # 50 tags to a single DAX cluster.
  #
  # Amazon Web Services-assigned tag names and values are automatically
  # assigned the `aws:` prefix, which the user cannot assign. Amazon Web
  # Services-assigned tag names do not count towards the tag limit of 50.
  # User-assigned tag names have the prefix `user:`.
  #
  # You cannot backdate the application of a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the tag. Tag keys are case sensitive. Every DAX cluster
    # can only have one tag with the same key. If you try to add an existing
    # tag (same key), the existing tag value will be updated to the new
    # value.
    member key : ::String, "Key"

    # The value of the tag. Tag values are case-sensitive and can be null.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct TagNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The tag does not exist.
  class TagNotFoundFault < ServiceError
    json_error TagNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct TagQuotaPerResourceExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded the maximum number of tags for this DAX cluster.
  class TagQuotaPerResourceExceeded < ServiceError
    json_error TagQuotaPerResourceExceededPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX resource to which tags should be added.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The tags to be assigned to the DAX resource.
    member tags : ::Array(AWS::DAX::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags that are associated with the DAX resource.
    member tags : ::Array(AWS::DAX::Tag), "Tags"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX resource from which the tags should be removed.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # A list of tag keys. If the DAX cluster has any tags with these keys,
    # then the tags are removed from the cluster.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag keys that have been removed from the cluster.
    member tags : ::Array(AWS::DAX::Tag), "Tags"

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DAX cluster to be modified.
    member cluster_name : ::String, "ClusterName", required: true

    # A description of the changes being made to the cluster.
    member description : ::String, "Description"

    # A range of time when maintenance of DAX cluster software will be
    # performed. For example: `sun:01:00-sun:09:00`. Cluster maintenance
    # normally takes less than 30 minutes, and is performed automatically
    # within the maintenance window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # The Amazon Resource Name (ARN) that identifies the topic.
    member notification_topic_arn : ::String, "NotificationTopicArn"

    # The current state of the topic. A value of “active” means that
    # notifications will be sent to the topic. A value of “inactive”
    # means that notifications will not be sent to the topic.
    member notification_topic_status : ::String, "NotificationTopicStatus"

    # The name of a parameter group for this cluster.
    member parameter_group_name : ::String, "ParameterGroupName"

    # A list of user-specified security group IDs to be assigned to each
    # node in the DAX cluster. If this parameter is not specified, DAX
    # assigns the default VPC security group to each node.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the DAX cluster, after it has been modified.
    member cluster : AWS::DAX::Cluster, "Cluster"

    define_shape_methods
  end

  class UpdateParameterGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter group.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # **Required.**
    # An array of name-value pairs for the parameters in the group. Each
    # element in the array represents a single parameter.
    #
    # **Note:**
    #
    # `record-ttl-millis` and `query-ttl-millis` are the only supported
    # parameter names. For more details, see [Configuring TTL
    # Settings](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/DAX.cluster-management.html#DAX.cluster-management.custom-settings.ttl).
    member parameter_name_values : ::Array(AWS::DAX::ParameterNameValue), "ParameterNameValues", required: true

    define_shape_methods
  end

  class UpdateParameterGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter group that has been modified.
    member parameter_group : AWS::DAX::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  class UpdateSubnetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the subnet group.
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    # A description of the subnet group.
    member description : ::String, "Description"

    # A list of subnet IDs in the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds"

    define_shape_methods
  end

  class UpdateSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subnet group that has been modified.
    member subnet_group : AWS::DAX::SubnetGroup, "SubnetGroup"

    define_shape_methods
  end
end
