require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Kafka
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kafka", config, sdk_id: "Kafka")
    end

    # Associates one or more Scram Secrets with an Amazon MSK cluster.
    rest_operation batch_associate_scram_secret, "BatchAssociateScramSecret", ::AWS::Kafka::BatchAssociateScramSecretRequest, ::AWS::Kafka::BatchAssociateScramSecretResponse, "POST", "/v1/clusters/{ClusterArn}/scram-secrets", path_shape: "BatchAssociateScramSecretRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Disassociates one or more Scram Secrets from an Amazon MSK cluster.
    rest_operation batch_disassociate_scram_secret, "BatchDisassociateScramSecret", ::AWS::Kafka::BatchDisassociateScramSecretRequest, ::AWS::Kafka::BatchDisassociateScramSecretResponse, "PATCH", "/v1/clusters/{ClusterArn}/scram-secrets", path_shape: "BatchDisassociateScramSecretRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a new assessment for the specified cluster. Kicks off an
    # asynchronous scan.
    rest_operation create_assessment, "CreateAssessment", ::AWS::Kafka::CreateAssessmentRequest, ::AWS::Kafka::CreateAssessmentResponse, "POST", "/v1/clusters/{ClusterArn}/assessments", path_shape: "CreateAssessmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a Channel that streams records from an Amazon MSK Express
    # cluster topic to Amazon S3 or Apache Iceberg.
    rest_operation create_channel, "CreateChannel", ::AWS::Kafka::CreateChannelRequest, ::AWS::Kafka::CreateChannelResponse, "POST", "/v1/clusters/{ClusterArn}/channels", path_shape: "CreateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a new MSK cluster.
    rest_operation create_cluster, "CreateCluster", ::AWS::Kafka::CreateClusterRequest, ::AWS::Kafka::CreateClusterResponse, "POST", "/v1/clusters",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a new MSK cluster.
    rest_operation create_cluster_v2, "CreateClusterV2", ::AWS::Kafka::CreateClusterV2Request, ::AWS::Kafka::CreateClusterV2Response, "POST", "/api/v2/clusters",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a new MSK configuration.
    rest_operation create_configuration, "CreateConfiguration", ::AWS::Kafka::CreateConfigurationRequest, ::AWS::Kafka::CreateConfigurationResponse, "POST", "/v1/configurations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates the replicator.
    rest_operation create_replicator, "CreateReplicator", ::AWS::Kafka::CreateReplicatorRequest, ::AWS::Kafka::CreateReplicatorResponse, "POST", "/replication/v1/replicators",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a topic in the specified MSK cluster.
    rest_operation create_topic, "CreateTopic", ::AWS::Kafka::CreateTopicRequest, ::AWS::Kafka::CreateTopicResponse, "POST", "/v1/clusters/{ClusterArn}/topics", path_shape: "CreateTopicRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClusterConnectivityException, ConflictException, ControllerMovedException, ForbiddenException, GroupSubscribedToTopicException, InternalServerErrorException, KafkaRequestException, KafkaTimeoutException, NotControllerException, ReassignmentInProgressException, ServiceUnavailableException, TooManyRequestsException, TopicExistsException, UnauthorizedException, UnknownTopicOrPartitionException]

    # Creates a new MSK VPC connection.
    rest_operation create_vpc_connection, "CreateVpcConnection", ::AWS::Kafka::CreateVpcConnectionRequest, ::AWS::Kafka::CreateVpcConnectionResponse, "POST", "/v1/vpc-connection",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes an assessment and its findings. Frees one slot against the
    # cluster's assessment quota.
    rest_operation delete_assessment, "DeleteAssessment", ::AWS::Kafka::DeleteAssessmentRequest, ::AWS::Kafka::DeleteAssessmentResponse, "DELETE", "/v1/clusters/{ClusterArn}/assessments/{AssessmentArn}", path_shape: "DeleteAssessmentRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes the channel specified by channelArn from the cluster specified
    # by clusterArn. The channel transitions through DELETING and is removed
    # when the asynchronous delete completes.
    rest_operation delete_channel, "DeleteChannel", ::AWS::Kafka::DeleteChannelRequest, ::AWS::Kafka::DeleteChannelResponse, "DELETE", "/v1/clusters/{ClusterArn}/channels/{ChannelArn}", path_shape: "DeleteChannelRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes the MSK cluster specified by the Amazon Resource Name (ARN) in
    # the request.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::Kafka::DeleteClusterRequest, ::AWS::Kafka::DeleteClusterResponse, "DELETE", "/v1/clusters/{ClusterArn}", path_shape: "DeleteClusterRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes the MSK cluster policy specified by the Amazon Resource Name
    # (ARN) in the request.
    rest_operation delete_cluster_policy, "DeleteClusterPolicy", ::AWS::Kafka::DeleteClusterPolicyRequest, ::AWS::Kafka::DeleteClusterPolicyResponse, "DELETE", "/v1/clusters/{ClusterArn}/policy", path_shape: "DeleteClusterPolicyRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes an MSK Configuration.
    rest_operation delete_configuration, "DeleteConfiguration", ::AWS::Kafka::DeleteConfigurationRequest, ::AWS::Kafka::DeleteConfigurationResponse, "DELETE", "/v1/configurations/{Arn}", path_shape: "DeleteConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes a replicator.
    rest_operation delete_replicator, "DeleteReplicator", ::AWS::Kafka::DeleteReplicatorRequest, ::AWS::Kafka::DeleteReplicatorResponse, "DELETE", "/replication/v1/replicators/{ReplicatorArn}", path_shape: "DeleteReplicatorRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes a topic in the specified MSK cluster.
    rest_operation delete_topic, "DeleteTopic", ::AWS::Kafka::DeleteTopicRequest, ::AWS::Kafka::DeleteTopicResponse, "DELETE", "/v1/clusters/{ClusterArn}/topics/{TopicName}", path_shape: "DeleteTopicRequest",
      errors: [BadRequestException, ClusterConnectivityException, ControllerMovedException, ForbiddenException, GroupSubscribedToTopicException, InternalServerErrorException, KafkaRequestException, KafkaTimeoutException, NotControllerException, NotFoundException, ReassignmentInProgressException, UnknownTopicOrPartitionException]

    # Deletes a MSK VPC connection.
    rest_operation delete_vpc_connection, "DeleteVpcConnection", ::AWS::Kafka::DeleteVpcConnectionRequest, ::AWS::Kafka::DeleteVpcConnectionResponse, "DELETE", "/v1/vpc-connection/{Arn}", path_shape: "DeleteVpcConnectionRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns the status and summary of an assessment.
    rest_operation describe_assessment, "DescribeAssessment", ::AWS::Kafka::DescribeAssessmentRequest, ::AWS::Kafka::DescribeAssessmentResponse, "GET", "/v1/clusters/{ClusterArn}/assessments/{AssessmentArn}", path_shape: "DescribeAssessmentRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns the current configuration and state of a channel.
    rest_operation describe_channel, "DescribeChannel", ::AWS::Kafka::DescribeChannelRequest, ::AWS::Kafka::DescribeChannelResponse, "GET", "/v1/clusters/{ClusterArn}/channels/{ChannelArn}", path_shape: "DescribeChannelRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a description of the MSK cluster whose Amazon Resource Name
    # (ARN) is specified in the request.
    rest_operation describe_cluster, "DescribeCluster", ::AWS::Kafka::DescribeClusterRequest, ::AWS::Kafka::DescribeClusterResponse, "GET", "/v1/clusters/{ClusterArn}", path_shape: "DescribeClusterRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, UnauthorizedException]

    # Returns a description of the cluster operation specified by the ARN.
    rest_operation describe_cluster_operation, "DescribeClusterOperation", ::AWS::Kafka::DescribeClusterOperationRequest, ::AWS::Kafka::DescribeClusterOperationResponse, "GET", "/v1/operations/{ClusterOperationArn}", path_shape: "DescribeClusterOperationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, UnauthorizedException]

    # Returns a description of the cluster operation specified by the ARN.
    rest_operation describe_cluster_operation_v2, "DescribeClusterOperationV2", ::AWS::Kafka::DescribeClusterOperationV2Request, ::AWS::Kafka::DescribeClusterOperationV2Response, "GET", "/api/v2/operations/{ClusterOperationArn}", path_shape: "DescribeClusterOperationV2Request",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a description of the MSK cluster whose Amazon Resource Name
    # (ARN) is specified in the request.
    rest_operation describe_cluster_v2, "DescribeClusterV2", ::AWS::Kafka::DescribeClusterV2Request, ::AWS::Kafka::DescribeClusterV2Response, "GET", "/api/v2/clusters/{ClusterArn}", path_shape: "DescribeClusterV2Request",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, UnauthorizedException]

    # Returns a description of this MSK configuration.
    rest_operation describe_configuration, "DescribeConfiguration", ::AWS::Kafka::DescribeConfigurationRequest, ::AWS::Kafka::DescribeConfigurationResponse, "GET", "/v1/configurations/{Arn}", path_shape: "DescribeConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Returns a description of this revision of the configuration.
    rest_operation describe_configuration_revision, "DescribeConfigurationRevision", ::AWS::Kafka::DescribeConfigurationRevisionRequest, ::AWS::Kafka::DescribeConfigurationRevisionResponse, "GET", "/v1/configurations/{Arn}/revisions/{Revision}", path_shape: "DescribeConfigurationRevisionRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Describes a replicator.
    rest_operation describe_replicator, "DescribeReplicator", ::AWS::Kafka::DescribeReplicatorRequest, ::AWS::Kafka::DescribeReplicatorResponse, "GET", "/replication/v1/replicators/{ReplicatorArn}", path_shape: "DescribeReplicatorRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns topic details of this topic on a MSK cluster.
    rest_operation describe_topic, "DescribeTopic", ::AWS::Kafka::DescribeTopicRequest, ::AWS::Kafka::DescribeTopicResponse, "GET", "/v1/clusters/{ClusterArn}/topics/{TopicName}", path_shape: "DescribeTopicRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, UnauthorizedException]

    # Returns partition details of this topic on a MSK cluster.
    rest_operation describe_topic_partitions, "DescribeTopicPartitions", ::AWS::Kafka::DescribeTopicPartitionsRequest, ::AWS::Kafka::DescribeTopicPartitionsResponse, "GET", "/v1/clusters/{ClusterArn}/topics/{TopicName}/partitions", path_shape: "DescribeTopicPartitionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, UnauthorizedException]

    # Returns the status and progress of a topic reassignment operation.
    rest_operation describe_topic_reassignment, "DescribeTopicReassignment", ::AWS::Kafka::DescribeTopicReassignmentRequest, ::AWS::Kafka::DescribeTopicReassignmentResponse, "GET", "/v1/clusters/{ClusterArn}/topic-reassignments/{TopicReassignmentOperationArn}", path_shape: "DescribeTopicReassignmentRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a description of this MSK VPC connection.
    rest_operation describe_vpc_connection, "DescribeVpcConnection", ::AWS::Kafka::DescribeVpcConnectionRequest, ::AWS::Kafka::DescribeVpcConnectionResponse, "GET", "/v1/vpc-connection/{Arn}", path_shape: "DescribeVpcConnectionRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # A list of brokers that a client application can use to bootstrap. This
    # list doesn't necessarily include all of the brokers in the cluster.
    # The following Python 3.6 example shows how you can use the Amazon
    # Resource Name (ARN) of a cluster to get its bootstrap brokers. If you
    # don't know the ARN of your cluster, you can use the `ListClusters`
    # operation to get the ARNs of all the clusters in this account and
    # Region.
    rest_operation get_bootstrap_brokers, "GetBootstrapBrokers", ::AWS::Kafka::GetBootstrapBrokersRequest, ::AWS::Kafka::GetBootstrapBrokersResponse, "GET", "/v1/clusters/{ClusterArn}/bootstrap-brokers", path_shape: "GetBootstrapBrokersRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, UnauthorizedException]

    # Get the MSK cluster policy specified by the Amazon Resource Name (ARN)
    # in the request.
    rest_operation get_cluster_policy, "GetClusterPolicy", ::AWS::Kafka::GetClusterPolicyRequest, ::AWS::Kafka::GetClusterPolicyResponse, "GET", "/v1/clusters/{ClusterArn}/policy", path_shape: "GetClusterPolicyRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Gets the Apache Kafka versions to which you can update the MSK
    # cluster.
    rest_operation get_compatible_kafka_versions, "GetCompatibleKafkaVersions", ::AWS::Kafka::GetCompatibleKafkaVersionsRequest, ::AWS::Kafka::GetCompatibleKafkaVersionsResponse, "GET", "/v1/compatible-kafka-versions",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns the findings for a completed assessment. Paginated.
    rest_operation list_assessment_findings, "ListAssessmentFindings", ::AWS::Kafka::ListAssessmentFindingsRequest, ::AWS::Kafka::ListAssessmentFindingsResponse, "GET", "/v1/clusters/{ClusterArn}/assessments/{AssessmentArn}/findings", path_shape: "ListAssessmentFindingsRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of assessments for the specified cluster. Optionally
    # filterable by assessment type.
    rest_operation list_assessments, "ListAssessments", ::AWS::Kafka::ListAssessmentsRequest, ::AWS::Kafka::ListAssessmentsResponse, "GET", "/v1/clusters/{ClusterArn}/assessments", path_shape: "ListAssessmentsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns the list of channels in a cluster.
    rest_operation list_channels, "ListChannels", ::AWS::Kafka::ListChannelsRequest, ::AWS::Kafka::ListChannelsResponse, "GET", "/v1/clusters/{ClusterArn}/channels", path_shape: "ListChannelsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of all the VPC connections in this Region.
    rest_operation list_client_vpc_connections, "ListClientVpcConnections", ::AWS::Kafka::ListClientVpcConnectionsRequest, ::AWS::Kafka::ListClientVpcConnectionsResponse, "GET", "/v1/clusters/{ClusterArn}/client-vpc-connections", path_shape: "ListClientVpcConnectionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Returns a list of all the operations that have been performed on the
    # specified MSK cluster.
    rest_operation list_cluster_operations, "ListClusterOperations", ::AWS::Kafka::ListClusterOperationsRequest, ::AWS::Kafka::ListClusterOperationsResponse, "GET", "/v1/clusters/{ClusterArn}/operations", path_shape: "ListClusterOperationsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, UnauthorizedException]

    # Returns a list of all the operations that have been performed on the
    # specified MSK cluster.
    rest_operation list_cluster_operations_v2, "ListClusterOperationsV2", ::AWS::Kafka::ListClusterOperationsV2Request, ::AWS::Kafka::ListClusterOperationsV2Response, "GET", "/api/v2/clusters/{ClusterArn}/operations", path_shape: "ListClusterOperationsV2Request",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of all the MSK clusters in the current Region.
    rest_operation list_clusters, "ListClusters", ::AWS::Kafka::ListClustersRequest, ::AWS::Kafka::ListClustersResponse, "GET", "/v1/clusters",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, UnauthorizedException]

    # Returns a list of all the MSK clusters in the current Region.
    rest_operation list_clusters_v2, "ListClustersV2", ::AWS::Kafka::ListClustersV2Request, ::AWS::Kafka::ListClustersV2Response, "GET", "/api/v2/clusters",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, UnauthorizedException]

    # Returns a list of all the MSK configurations in this Region.
    rest_operation list_configuration_revisions, "ListConfigurationRevisions", ::AWS::Kafka::ListConfigurationRevisionsRequest, ::AWS::Kafka::ListConfigurationRevisionsResponse, "GET", "/v1/configurations/{Arn}/revisions", path_shape: "ListConfigurationRevisionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Returns a list of all the MSK configurations in this Region.
    rest_operation list_configurations, "ListConfigurations", ::AWS::Kafka::ListConfigurationsRequest, ::AWS::Kafka::ListConfigurationsResponse, "GET", "/v1/configurations",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Returns a list of Apache Kafka versions.
    rest_operation list_kafka_versions, "ListKafkaVersions", ::AWS::Kafka::ListKafkaVersionsRequest, ::AWS::Kafka::ListKafkaVersionsResponse, "GET", "/v1/kafka-versions",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, UnauthorizedException]

    # Returns a list of the broker nodes in the cluster.
    rest_operation list_nodes, "ListNodes", ::AWS::Kafka::ListNodesRequest, ::AWS::Kafka::ListNodesResponse, "GET", "/v1/clusters/{ClusterArn}/nodes", path_shape: "ListNodesRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Lists the replicators.
    rest_operation list_replicators, "ListReplicators", ::AWS::Kafka::ListReplicatorsRequest, ::AWS::Kafka::ListReplicatorsResponse, "GET", "/replication/v1/replicators",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of the Scram Secrets associated with an Amazon MSK
    # cluster.
    rest_operation list_scram_secrets, "ListScramSecrets", ::AWS::Kafka::ListScramSecretsRequest, ::AWS::Kafka::ListScramSecretsResponse, "GET", "/v1/clusters/{ClusterArn}/scram-secrets", path_shape: "ListScramSecretsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of the tags associated with the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Kafka::ListTagsForResourceRequest, ::AWS::Kafka::ListTagsForResourceResponse, "GET", "/v1/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException]

    # Lists topic reassignment operations for a cluster.
    rest_operation list_topic_reassignments, "ListTopicReassignments", ::AWS::Kafka::ListTopicReassignmentsRequest, ::AWS::Kafka::ListTopicReassignmentsResponse, "GET", "/v1/clusters/{ClusterArn}/topic-reassignments", path_shape: "ListTopicReassignmentsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # List topics in a MSK cluster.
    rest_operation list_topics, "ListTopics", ::AWS::Kafka::ListTopicsRequest, ::AWS::Kafka::ListTopicsResponse, "GET", "/v1/clusters/{ClusterArn}/topics", path_shape: "ListTopicsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Returns a list of all the VPC connections in this Region.
    rest_operation list_vpc_connections, "ListVpcConnections", ::AWS::Kafka::ListVpcConnectionsRequest, ::AWS::Kafka::ListVpcConnectionsResponse, "GET", "/v1/vpc-connections",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Creates or updates the MSK cluster policy specified by the cluster
    # Amazon Resource Name (ARN) in the request.
    rest_operation put_cluster_policy, "PutClusterPolicy", ::AWS::Kafka::PutClusterPolicyRequest, ::AWS::Kafka::PutClusterPolicyResponse, "PUT", "/v1/clusters/{ClusterArn}/policy", path_shape: "PutClusterPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException]

    # Reboots brokers.
    rest_operation reboot_broker, "RebootBroker", ::AWS::Kafka::RebootBrokerRequest, ::AWS::Kafka::RebootBrokerResponse, "PUT", "/v1/clusters/{ClusterArn}/reboot-broker", path_shape: "RebootBrokerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns empty response.
    rest_operation reject_client_vpc_connection, "RejectClientVpcConnection", ::AWS::Kafka::RejectClientVpcConnectionRequest, ::AWS::Kafka::RejectClientVpcConnectionResponse, "PUT", "/v1/clusters/{ClusterArn}/client-vpc-connection", path_shape: "RejectClientVpcConnectionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Initiates topic partition reassignment between broker types in a
    # mixed-mode cluster.
    rest_operation start_topic_reassignment, "StartTopicReassignment", ::AWS::Kafka::StartTopicReassignmentRequest, ::AWS::Kafka::StartTopicReassignmentResponse, "POST", "/v1/clusters/{ClusterArn}/topic-reassignments", path_shape: "StartTopicReassignmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Stops an active topic reassignment operation.
    rest_operation stop_topic_reassignment, "StopTopicReassignment", ::AWS::Kafka::StopTopicReassignmentRequest, ::AWS::Kafka::StopTopicReassignmentResponse, "POST", "/v1/clusters/{ClusterArn}/topic-reassignments/{TopicReassignmentOperationArn}/stop", path_shape: "StopTopicReassignmentRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Adds tags to the specified MSK resource.
    rest_operation tag_resource, "TagResource", ::AWS::Kafka::TagResourceRequest, nil, "POST", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException]

    # Removes the tags associated with the keys that are provided in the
    # query.
    rest_operation untag_resource, "UntagResource", ::AWS::Kafka::UntagResourceRequest, nil, "DELETE", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalServerErrorException, NotFoundException]

    # Updates the number of broker nodes in the cluster.
    rest_operation update_broker_count, "UpdateBrokerCount", ::AWS::Kafka::UpdateBrokerCountRequest, ::AWS::Kafka::UpdateBrokerCountResponse, "PUT", "/v1/clusters/{ClusterArn}/nodes/count", path_shape: "UpdateBrokerCountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Updates the EBS storage associated with MSK brokers.
    rest_operation update_broker_storage, "UpdateBrokerStorage", ::AWS::Kafka::UpdateBrokerStorageRequest, ::AWS::Kafka::UpdateBrokerStorageResponse, "PUT", "/v1/clusters/{ClusterArn}/nodes/storage", path_shape: "UpdateBrokerStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Updates EC2 instance type.
    rest_operation update_broker_type, "UpdateBrokerType", ::AWS::Kafka::UpdateBrokerTypeRequest, ::AWS::Kafka::UpdateBrokerTypeResponse, "PUT", "/v1/clusters/{ClusterArn}/nodes/type", path_shape: "UpdateBrokerTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates the destination configuration of an existing channel. Exactly
    # one of icebergDestinationUpdate or s3DestinationUpdate must be
    # supplied.
    rest_operation update_channel, "UpdateChannel", ::AWS::Kafka::UpdateChannelRequest, ::AWS::Kafka::UpdateChannelResponse, "PUT", "/v1/clusters/{ClusterArn}/channels/{ChannelArn}", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates the cluster with the configuration that is specified in the
    # request body.
    rest_operation update_cluster_configuration, "UpdateClusterConfiguration", ::AWS::Kafka::UpdateClusterConfigurationRequest, ::AWS::Kafka::UpdateClusterConfigurationResponse, "PUT", "/v1/clusters/{ClusterArn}/configuration", path_shape: "UpdateClusterConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Updates the Apache Kafka version for the cluster.
    rest_operation update_cluster_kafka_version, "UpdateClusterKafkaVersion", ::AWS::Kafka::UpdateClusterKafkaVersionRequest, ::AWS::Kafka::UpdateClusterKafkaVersionResponse, "PUT", "/v1/clusters/{ClusterArn}/version", path_shape: "UpdateClusterKafkaVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates an MSK configuration.
    rest_operation update_configuration, "UpdateConfiguration", ::AWS::Kafka::UpdateConfigurationRequest, ::AWS::Kafka::UpdateConfigurationResponse, "PUT", "/v1/configurations/{Arn}", path_shape: "UpdateConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Updates the cluster's connectivity configuration.
    rest_operation update_connectivity, "UpdateConnectivity", ::AWS::Kafka::UpdateConnectivityRequest, ::AWS::Kafka::UpdateConnectivityResponse, "PUT", "/v1/clusters/{ClusterArn}/connectivity", path_shape: "UpdateConnectivityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Updates the monitoring settings for the cluster. You can use this
    # operation to specify which Apache Kafka metrics you want Amazon MSK to
    # send to Amazon CloudWatch. You can also specify settings for open
    # monitoring with Prometheus.
    rest_operation update_monitoring, "UpdateMonitoring", ::AWS::Kafka::UpdateMonitoringRequest, ::AWS::Kafka::UpdateMonitoringResponse, "PUT", "/v1/clusters/{ClusterArn}/monitoring", path_shape: "UpdateMonitoringRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Use this resource to update the intelligent rebalancing status of an
    # Amazon MSK Provisioned cluster with Express brokers.
    rest_operation update_rebalancing, "UpdateRebalancing", ::AWS::Kafka::UpdateRebalancingRequest, ::AWS::Kafka::UpdateRebalancingResponse, "PUT", "/v1/clusters/{ClusterArn}/rebalancing", path_shape: "UpdateRebalancingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates replication info of a replicator.
    rest_operation update_replication_info, "UpdateReplicationInfo", ::AWS::Kafka::UpdateReplicationInfoRequest, ::AWS::Kafka::UpdateReplicationInfoResponse, "PUT", "/replication/v1/replicators/{ReplicatorArn}/replication-info", path_shape: "UpdateReplicationInfoRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates the security settings for the cluster. You can use this
    # operation to specify encryption and authentication on existing
    # clusters.
    rest_operation update_security, "UpdateSecurity", ::AWS::Kafka::UpdateSecurityRequest, ::AWS::Kafka::UpdateSecurityResponse, "PATCH", "/v1/clusters/{ClusterArn}/security", path_shape: "UpdateSecurityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates cluster broker volume size (or) sets cluster storage mode to
    # TIERED.
    rest_operation update_storage, "UpdateStorage", ::AWS::Kafka::UpdateStorageRequest, ::AWS::Kafka::UpdateStorageResponse, "PUT", "/v1/clusters/{ClusterArn}/storage", path_shape: "UpdateStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates the configuration of the specified topic.
    rest_operation update_topic, "UpdateTopic", ::AWS::Kafka::UpdateTopicRequest, ::AWS::Kafka::UpdateTopicResponse, "PUT", "/v1/clusters/{ClusterArn}/topics/{TopicName}", path_shape: "UpdateTopicRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClusterConnectivityException, ControllerMovedException, ForbiddenException, GroupSubscribedToTopicException, InternalServerErrorException, KafkaRequestException, KafkaTimeoutException, NotControllerException, NotFoundException, ReassignmentInProgressException, ServiceUnavailableException, UnauthorizedException, UnknownTopicOrPartitionException]

    def describe_topic_partitions_pages(input : DescribeTopicPartitionsRequest) : ::Iterator(DescribeTopicPartitionsResponse)
      Paginators::DescribeTopicPartitions.new(self, input)
    end

    define_kwargs_overload(:describe_topic_partitions_pages, DescribeTopicPartitionsRequest, ::Iterator(DescribeTopicPartitionsResponse))

    def describe_topic_partitions_each_item(input : DescribeTopicPartitionsRequest) : ::Iterator(TopicPartitionInfo)
      describe_topic_partitions_pages(input).flat_map do |page|
        page.partitions || ::Array(TopicPartitionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_topic_partitions_each_item, DescribeTopicPartitionsRequest, ::Iterator(TopicPartitionInfo))

    def list_assessment_findings_pages(input : ListAssessmentFindingsRequest) : ::Iterator(ListAssessmentFindingsResponse)
      Paginators::ListAssessmentFindings.new(self, input)
    end

    define_kwargs_overload(:list_assessment_findings_pages, ListAssessmentFindingsRequest, ::Iterator(ListAssessmentFindingsResponse))

    def list_assessment_findings_each_item(input : ListAssessmentFindingsRequest) : ::Iterator(AssessmentFinding)
      list_assessment_findings_pages(input).flat_map do |page|
        page.findings || ::Array(AssessmentFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_findings_each_item, ListAssessmentFindingsRequest, ::Iterator(AssessmentFinding))

    def list_assessments_pages(input : ListAssessmentsRequest) : ::Iterator(ListAssessmentsResponse)
      Paginators::ListAssessments.new(self, input)
    end

    define_kwargs_overload(:list_assessments_pages, ListAssessmentsRequest, ::Iterator(ListAssessmentsResponse))

    def list_assessments_each_item(input : ListAssessmentsRequest) : ::Iterator(AssessmentInfo)
      list_assessments_pages(input).flat_map do |page|
        page.assessments || ::Array(AssessmentInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessments_each_item, ListAssessmentsRequest, ::Iterator(AssessmentInfo))

    def list_client_vpc_connections_pages(input : ListClientVpcConnectionsRequest) : ::Iterator(ListClientVpcConnectionsResponse)
      Paginators::ListClientVpcConnections.new(self, input)
    end

    define_kwargs_overload(:list_client_vpc_connections_pages, ListClientVpcConnectionsRequest, ::Iterator(ListClientVpcConnectionsResponse))

    def list_client_vpc_connections_each_item(input : ListClientVpcConnectionsRequest) : ::Iterator(ClientVpcConnection)
      list_client_vpc_connections_pages(input).flat_map do |page|
        page.client_vpc_connections || ::Array(ClientVpcConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_client_vpc_connections_each_item, ListClientVpcConnectionsRequest, ::Iterator(ClientVpcConnection))

    def list_cluster_operations_pages(input : ListClusterOperationsRequest) : ::Iterator(ListClusterOperationsResponse)
      Paginators::ListClusterOperations.new(self, input)
    end

    define_kwargs_overload(:list_cluster_operations_pages, ListClusterOperationsRequest, ::Iterator(ListClusterOperationsResponse))

    def list_cluster_operations_each_item(input : ListClusterOperationsRequest) : ::Iterator(ClusterOperationInfo)
      list_cluster_operations_pages(input).flat_map do |page|
        page.cluster_operation_info_list || ::Array(ClusterOperationInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_operations_each_item, ListClusterOperationsRequest, ::Iterator(ClusterOperationInfo))

    def list_cluster_operations_v2_pages(input : ListClusterOperationsV2Request) : ::Iterator(ListClusterOperationsV2Response)
      Paginators::ListClusterOperationsV2.new(self, input)
    end

    define_kwargs_overload(:list_cluster_operations_v2_pages, ListClusterOperationsV2Request, ::Iterator(ListClusterOperationsV2Response))

    def list_cluster_operations_v2_each_item(input : ListClusterOperationsV2Request) : ::Iterator(ClusterOperationV2Summary)
      list_cluster_operations_v2_pages(input).flat_map do |page|
        page.cluster_operation_info_list || ::Array(ClusterOperationV2Summary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cluster_operations_v2_each_item, ListClusterOperationsV2Request, ::Iterator(ClusterOperationV2Summary))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(ClusterInfo)
      list_clusters_pages(input).flat_map do |page|
        page.cluster_info_list || ::Array(ClusterInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(ClusterInfo))

    def list_clusters_v2_pages(input : ListClustersV2Request) : ::Iterator(ListClustersV2Response)
      Paginators::ListClustersV2.new(self, input)
    end

    define_kwargs_overload(:list_clusters_v2_pages, ListClustersV2Request, ::Iterator(ListClustersV2Response))

    def list_clusters_v2_each_item(input : ListClustersV2Request) : ::Iterator(Cluster)
      list_clusters_v2_pages(input).flat_map do |page|
        page.cluster_info_list || ::Array(Cluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_v2_each_item, ListClustersV2Request, ::Iterator(Cluster))

    def list_configuration_revisions_pages(input : ListConfigurationRevisionsRequest) : ::Iterator(ListConfigurationRevisionsResponse)
      Paginators::ListConfigurationRevisions.new(self, input)
    end

    define_kwargs_overload(:list_configuration_revisions_pages, ListConfigurationRevisionsRequest, ::Iterator(ListConfigurationRevisionsResponse))

    def list_configuration_revisions_each_item(input : ListConfigurationRevisionsRequest) : ::Iterator(ConfigurationRevision)
      list_configuration_revisions_pages(input).flat_map do |page|
        page.revisions || ::Array(ConfigurationRevision?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_revisions_each_item, ListConfigurationRevisionsRequest, ::Iterator(ConfigurationRevision))

    def list_configurations_pages(input : ListConfigurationsRequest) : ::Iterator(ListConfigurationsResponse)
      Paginators::ListConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_configurations_pages, ListConfigurationsRequest, ::Iterator(ListConfigurationsResponse))

    def list_configurations_each_item(input : ListConfigurationsRequest) : ::Iterator(Configuration)
      list_configurations_pages(input).flat_map do |page|
        page.configurations || ::Array(Configuration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configurations_each_item, ListConfigurationsRequest, ::Iterator(Configuration))

    def list_kafka_versions_pages(input : ListKafkaVersionsRequest) : ::Iterator(ListKafkaVersionsResponse)
      Paginators::ListKafkaVersions.new(self, input)
    end

    define_kwargs_overload(:list_kafka_versions_pages, ListKafkaVersionsRequest, ::Iterator(ListKafkaVersionsResponse))

    def list_kafka_versions_each_item(input : ListKafkaVersionsRequest) : ::Iterator(KafkaVersion)
      list_kafka_versions_pages(input).flat_map do |page|
        page.kafka_versions || ::Array(KafkaVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_kafka_versions_each_item, ListKafkaVersionsRequest, ::Iterator(KafkaVersion))

    def list_nodes_pages(input : ListNodesRequest) : ::Iterator(ListNodesResponse)
      Paginators::ListNodes.new(self, input)
    end

    define_kwargs_overload(:list_nodes_pages, ListNodesRequest, ::Iterator(ListNodesResponse))

    def list_nodes_each_item(input : ListNodesRequest) : ::Iterator(NodeInfo)
      list_nodes_pages(input).flat_map do |page|
        page.node_info_list || ::Array(NodeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_each_item, ListNodesRequest, ::Iterator(NodeInfo))

    def list_replicators_pages(input : ListReplicatorsRequest) : ::Iterator(ListReplicatorsResponse)
      Paginators::ListReplicators.new(self, input)
    end

    define_kwargs_overload(:list_replicators_pages, ListReplicatorsRequest, ::Iterator(ListReplicatorsResponse))

    def list_replicators_each_item(input : ListReplicatorsRequest) : ::Iterator(ReplicatorSummary)
      list_replicators_pages(input).flat_map do |page|
        page.replicators || ::Array(ReplicatorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_replicators_each_item, ListReplicatorsRequest, ::Iterator(ReplicatorSummary))

    def list_scram_secrets_pages(input : ListScramSecretsRequest) : ::Iterator(ListScramSecretsResponse)
      Paginators::ListScramSecrets.new(self, input)
    end

    define_kwargs_overload(:list_scram_secrets_pages, ListScramSecretsRequest, ::Iterator(ListScramSecretsResponse))

    def list_scram_secrets_each_item(input : ListScramSecretsRequest) : ::Iterator(::String)
      list_scram_secrets_pages(input).flat_map do |page|
        page.secret_arn_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scram_secrets_each_item, ListScramSecretsRequest, ::Iterator(::String))

    def list_topic_reassignments_pages(input : ListTopicReassignmentsRequest) : ::Iterator(ListTopicReassignmentsResponse)
      Paginators::ListTopicReassignments.new(self, input)
    end

    define_kwargs_overload(:list_topic_reassignments_pages, ListTopicReassignmentsRequest, ::Iterator(ListTopicReassignmentsResponse))

    def list_topic_reassignments_each_item(input : ListTopicReassignmentsRequest) : ::Iterator(TopicReassignmentInfo)
      list_topic_reassignments_pages(input).flat_map do |page|
        page.reassignments || ::Array(TopicReassignmentInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topic_reassignments_each_item, ListTopicReassignmentsRequest, ::Iterator(TopicReassignmentInfo))

    def list_topics_pages(input : ListTopicsRequest) : ::Iterator(ListTopicsResponse)
      Paginators::ListTopics.new(self, input)
    end

    define_kwargs_overload(:list_topics_pages, ListTopicsRequest, ::Iterator(ListTopicsResponse))

    def list_topics_each_item(input : ListTopicsRequest) : ::Iterator(TopicInfo)
      list_topics_pages(input).flat_map do |page|
        page.topics || ::Array(TopicInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topics_each_item, ListTopicsRequest, ::Iterator(TopicInfo))

    def list_vpc_connections_pages(input : ListVpcConnectionsRequest) : ::Iterator(ListVpcConnectionsResponse)
      Paginators::ListVpcConnections.new(self, input)
    end

    define_kwargs_overload(:list_vpc_connections_pages, ListVpcConnectionsRequest, ::Iterator(ListVpcConnectionsResponse))

    def list_vpc_connections_each_item(input : ListVpcConnectionsRequest) : ::Iterator(VpcConnection)
      list_vpc_connections_pages(input).flat_map do |page|
        page.vpc_connections || ::Array(VpcConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_connections_each_item, ListVpcConnectionsRequest, ::Iterator(VpcConnection))
    OPERATIONS = {
      {name: :batch_associate_scram_secret, input: BatchAssociateScramSecretRequest, output: BatchAssociateScramSecretResponse, kind: :request},
      {name: :batch_disassociate_scram_secret, input: BatchDisassociateScramSecretRequest, output: BatchDisassociateScramSecretResponse, kind: :request},
      {name: :create_assessment, input: CreateAssessmentRequest, output: CreateAssessmentResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_cluster_v2, input: CreateClusterV2Request, output: CreateClusterV2Response, kind: :request},
      {name: :create_configuration, input: CreateConfigurationRequest, output: CreateConfigurationResponse, kind: :request},
      {name: :create_replicator, input: CreateReplicatorRequest, output: CreateReplicatorResponse, kind: :request},
      {name: :create_topic, input: CreateTopicRequest, output: CreateTopicResponse, kind: :request},
      {name: :create_vpc_connection, input: CreateVpcConnectionRequest, output: CreateVpcConnectionResponse, kind: :request},
      {name: :delete_assessment, input: DeleteAssessmentRequest, output: DeleteAssessmentResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_cluster_policy, input: DeleteClusterPolicyRequest, output: DeleteClusterPolicyResponse, kind: :request},
      {name: :delete_configuration, input: DeleteConfigurationRequest, output: DeleteConfigurationResponse, kind: :request},
      {name: :delete_replicator, input: DeleteReplicatorRequest, output: DeleteReplicatorResponse, kind: :request},
      {name: :delete_topic, input: DeleteTopicRequest, output: DeleteTopicResponse, kind: :request},
      {name: :delete_vpc_connection, input: DeleteVpcConnectionRequest, output: DeleteVpcConnectionResponse, kind: :request},
      {name: :describe_assessment, input: DescribeAssessmentRequest, output: DescribeAssessmentResponse, kind: :request},
      {name: :describe_channel, input: DescribeChannelRequest, output: DescribeChannelResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_cluster_operation, input: DescribeClusterOperationRequest, output: DescribeClusterOperationResponse, kind: :request},
      {name: :describe_cluster_operation_v2, input: DescribeClusterOperationV2Request, output: DescribeClusterOperationV2Response, kind: :request},
      {name: :describe_cluster_v2, input: DescribeClusterV2Request, output: DescribeClusterV2Response, kind: :request},
      {name: :describe_configuration, input: DescribeConfigurationRequest, output: DescribeConfigurationResponse, kind: :request},
      {name: :describe_configuration_revision, input: DescribeConfigurationRevisionRequest, output: DescribeConfigurationRevisionResponse, kind: :request},
      {name: :describe_replicator, input: DescribeReplicatorRequest, output: DescribeReplicatorResponse, kind: :request},
      {name: :describe_topic, input: DescribeTopicRequest, output: DescribeTopicResponse, kind: :request},
      {name: :describe_topic_partitions, input: DescribeTopicPartitionsRequest, output: DescribeTopicPartitionsResponse, kind: :request},
      {name: :describe_topic_reassignment, input: DescribeTopicReassignmentRequest, output: DescribeTopicReassignmentResponse, kind: :request},
      {name: :describe_vpc_connection, input: DescribeVpcConnectionRequest, output: DescribeVpcConnectionResponse, kind: :request},
      {name: :get_bootstrap_brokers, input: GetBootstrapBrokersRequest, output: GetBootstrapBrokersResponse, kind: :request},
      {name: :get_cluster_policy, input: GetClusterPolicyRequest, output: GetClusterPolicyResponse, kind: :request},
      {name: :get_compatible_kafka_versions, input: GetCompatibleKafkaVersionsRequest, output: GetCompatibleKafkaVersionsResponse, kind: :request},
      {name: :list_assessment_findings, input: ListAssessmentFindingsRequest, output: ListAssessmentFindingsResponse, kind: :request},
      {name: :list_assessments, input: ListAssessmentsRequest, output: ListAssessmentsResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_client_vpc_connections, input: ListClientVpcConnectionsRequest, output: ListClientVpcConnectionsResponse, kind: :request},
      {name: :list_cluster_operations, input: ListClusterOperationsRequest, output: ListClusterOperationsResponse, kind: :request},
      {name: :list_cluster_operations_v2, input: ListClusterOperationsV2Request, output: ListClusterOperationsV2Response, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_clusters_v2, input: ListClustersV2Request, output: ListClustersV2Response, kind: :request},
      {name: :list_configuration_revisions, input: ListConfigurationRevisionsRequest, output: ListConfigurationRevisionsResponse, kind: :request},
      {name: :list_configurations, input: ListConfigurationsRequest, output: ListConfigurationsResponse, kind: :request},
      {name: :list_kafka_versions, input: ListKafkaVersionsRequest, output: ListKafkaVersionsResponse, kind: :request},
      {name: :list_nodes, input: ListNodesRequest, output: ListNodesResponse, kind: :request},
      {name: :list_replicators, input: ListReplicatorsRequest, output: ListReplicatorsResponse, kind: :request},
      {name: :list_scram_secrets, input: ListScramSecretsRequest, output: ListScramSecretsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_topic_reassignments, input: ListTopicReassignmentsRequest, output: ListTopicReassignmentsResponse, kind: :request},
      {name: :list_topics, input: ListTopicsRequest, output: ListTopicsResponse, kind: :request},
      {name: :list_vpc_connections, input: ListVpcConnectionsRequest, output: ListVpcConnectionsResponse, kind: :request},
      {name: :put_cluster_policy, input: PutClusterPolicyRequest, output: PutClusterPolicyResponse, kind: :request},
      {name: :reboot_broker, input: RebootBrokerRequest, output: RebootBrokerResponse, kind: :request},
      {name: :reject_client_vpc_connection, input: RejectClientVpcConnectionRequest, output: RejectClientVpcConnectionResponse, kind: :request},
      {name: :start_topic_reassignment, input: StartTopicReassignmentRequest, output: StartTopicReassignmentResponse, kind: :request},
      {name: :stop_topic_reassignment, input: StopTopicReassignmentRequest, output: StopTopicReassignmentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_broker_count, input: UpdateBrokerCountRequest, output: UpdateBrokerCountResponse, kind: :request},
      {name: :update_broker_storage, input: UpdateBrokerStorageRequest, output: UpdateBrokerStorageResponse, kind: :request},
      {name: :update_broker_type, input: UpdateBrokerTypeRequest, output: UpdateBrokerTypeResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_cluster_configuration, input: UpdateClusterConfigurationRequest, output: UpdateClusterConfigurationResponse, kind: :request},
      {name: :update_cluster_kafka_version, input: UpdateClusterKafkaVersionRequest, output: UpdateClusterKafkaVersionResponse, kind: :request},
      {name: :update_configuration, input: UpdateConfigurationRequest, output: UpdateConfigurationResponse, kind: :request},
      {name: :update_connectivity, input: UpdateConnectivityRequest, output: UpdateConnectivityResponse, kind: :request},
      {name: :update_monitoring, input: UpdateMonitoringRequest, output: UpdateMonitoringResponse, kind: :request},
      {name: :update_rebalancing, input: UpdateRebalancingRequest, output: UpdateRebalancingResponse, kind: :request},
      {name: :update_replication_info, input: UpdateReplicationInfoRequest, output: UpdateReplicationInfoResponse, kind: :request},
      {name: :update_security, input: UpdateSecurityRequest, output: UpdateSecurityResponse, kind: :request},
      {name: :update_storage, input: UpdateStorageRequest, output: UpdateStorageResponse, kind: :request},
      {name: :update_topic, input: UpdateTopicRequest, output: UpdateTopicResponse, kind: :request},
    }
  end
end
