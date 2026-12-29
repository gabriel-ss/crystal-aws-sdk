require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EMR
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("ElasticMapReduce", "elasticmapreduce", "1.1", config, sdk_id: "EMR")
    end

    # Adds an instance fleet to a running cluster.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x.
    json_operation add_instance_fleet, "AddInstanceFleet", ::AWS::EMR::AddInstanceFleetRequest, ::AWS::EMR::AddInstanceFleetResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Adds one or more instance groups to a running cluster.
    json_operation add_instance_groups, "AddInstanceGroups", ::AWS::EMR::AddInstanceGroupsRequest, ::AWS::EMR::AddInstanceGroupsResponse,
      errors: [InternalServerError]

    # AddJobFlowSteps adds new steps to a running cluster. A maximum of 256
    # steps are allowed in each job flow.
    #
    # If your cluster is long-running (such as a Hive data warehouse) or
    # complex, you may require more than 256 steps to process your data. You
    # can bypass the 256-step limitation in various ways, including using
    # SSH to connect to the master node and submitting queries directly to
    # the software running on the master node, such as Hive and Hadoop.
    #
    # A step specifies the location of a JAR file stored either on the
    # master node of the cluster or in Amazon S3. Each step is performed by
    # the main function of the main class of the JAR file. The main class
    # can be specified either in the manifest of the JAR or by using the
    # MainFunction parameter of the step.
    #
    # Amazon EMR executes each step in the order listed. For a step to be
    # considered complete, the main function must exit with a zero exit code
    # and all Hadoop jobs started while the step was running must have
    # completed and run successfully.
    #
    # You can only add steps to a cluster that is in one of the following
    # states: STARTING, BOOTSTRAPPING, RUNNING, or WAITING.
    #
    # **Note:**
    #
    # The string values passed into `HadoopJarStep` object cannot exceed a
    # total of 10240 characters.
    json_operation add_job_flow_steps, "AddJobFlowSteps", ::AWS::EMR::AddJobFlowStepsRequest, ::AWS::EMR::AddJobFlowStepsResponse,
      errors: [InternalServerError]

    # Adds tags to an Amazon EMR resource, such as a cluster or an Amazon
    # EMR Studio. Tags make it easier to associate resources in various
    # ways, such as grouping clusters to track your Amazon EMR resource
    # allocation costs. For more information, see [Tag
    # Clusters](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-tags.html).
    json_operation add_tags, "AddTags", ::AWS::EMR::AddTagsRequest, ::AWS::EMR::AddTagsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Cancels a pending step or steps in a running cluster. Available only
    # in Amazon EMR versions 4.8.0 and later, excluding version 5.0.0. A
    # maximum of 256 steps are allowed in each CancelSteps request.
    # CancelSteps is idempotent but asynchronous; it does not guarantee that
    # a step will be canceled, even if the request is successfully
    # submitted. When you use Amazon EMR releases 5.28.0 and later, you can
    # cancel steps that are in a `PENDING` or `RUNNING` state. In earlier
    # versions of Amazon EMR, you can only cancel steps that are in a
    # `PENDING` state.
    json_operation cancel_steps, "CancelSteps", ::AWS::EMR::CancelStepsRequest, ::AWS::EMR::CancelStepsResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Creates a persistent application user interface.
    json_operation create_persistent_app_ui, "CreatePersistentAppUI", ::AWS::EMR::CreatePersistentAppUIRequest, ::AWS::EMR::CreatePersistentAppUIResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Creates a security configuration, which is stored in the service and
    # can be specified when a cluster is created.
    json_operation create_security_configuration, "CreateSecurityConfiguration", ::AWS::EMR::CreateSecurityConfigurationRequest, ::AWS::EMR::CreateSecurityConfigurationResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Creates a new Amazon EMR Studio.
    json_operation create_studio, "CreateStudio", ::AWS::EMR::CreateStudioRequest, ::AWS::EMR::CreateStudioResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Maps a user or group to the Amazon EMR Studio specified by `StudioId`,
    # and applies a session policy to refine Studio permissions for that
    # user or group. Use `CreateStudioSessionMapping` to assign users to a
    # Studio when you use IAM Identity Center authentication. For
    # instructions on how to assign users to a Studio when you use IAM
    # authentication, see [Assign a user or group to your EMR
    # Studio](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-studio-manage-users.html#emr-studio-assign-users-groups).
    json_operation create_studio_session_mapping, "CreateStudioSessionMapping", ::AWS::EMR::CreateStudioSessionMappingRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidRequestException]

    # Deletes a security configuration.
    json_operation delete_security_configuration, "DeleteSecurityConfiguration", ::AWS::EMR::DeleteSecurityConfigurationRequest, ::AWS::EMR::DeleteSecurityConfigurationResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Removes an Amazon EMR Studio from the Studio metadata store.
    json_operation delete_studio, "DeleteStudio", ::AWS::EMR::DeleteStudioRequest, nil, return_type: Nil,
      errors: [InternalServerException, InvalidRequestException]

    # Removes a user or group from an Amazon EMR Studio.
    json_operation delete_studio_session_mapping, "DeleteStudioSessionMapping", ::AWS::EMR::DeleteStudioSessionMappingRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidRequestException]

    # Provides cluster-level details including status, hardware and software
    # configuration, VPC settings, and so on.
    json_operation describe_cluster, "DescribeCluster", ::AWS::EMR::DescribeClusterRequest, ::AWS::EMR::DescribeClusterResponse,
      errors: [InternalServerException, InvalidRequestException]

    # **Deprecated.**
    #
    # This API is no longer supported and will eventually be removed. We
    # recommend you use ListClusters, DescribeCluster, ListSteps,
    # ListInstanceGroups and ListBootstrapActions instead.
    #
    # DescribeJobFlows returns a list of job flows that match all of the
    # supplied parameters. The parameters can include a list of job flow
    # IDs, job flow states, and restrictions on job flow creation date and
    # time.
    #
    # Regardless of supplied parameters, only job flows created within the
    # last two months are returned.
    #
    # If no parameters are supplied, then job flows matching either of the
    # following criteria are returned:
    #
    # - Job flows created and completed in the last two weeks
    # - Job flows created within the last two months that are in one of the
    #   following states: `RUNNING`, `WAITING`, `SHUTTING_DOWN`, `STARTING`
    #
    # Amazon EMR can return a maximum of 512 job flow descriptions.
    @[Deprecated("deprecated")]
    json_operation describe_job_flows, "DescribeJobFlows", ::AWS::EMR::DescribeJobFlowsRequest, ::AWS::EMR::DescribeJobFlowsResponse,
      errors: [InternalServerError]

    # Provides details of a notebook execution.
    json_operation describe_notebook_execution, "DescribeNotebookExecution", ::AWS::EMR::DescribeNotebookExecutionRequest, ::AWS::EMR::DescribeNotebookExecutionResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Describes a persistent application user interface.
    json_operation describe_persistent_app_ui, "DescribePersistentAppUI", ::AWS::EMR::DescribePersistentAppUIRequest, ::AWS::EMR::DescribePersistentAppUIResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides Amazon EMR release label details, such as the releases
    # available the Region where the API request is run, and the available
    # applications for a specific Amazon EMR release label. Can also list
    # Amazon EMR releases that support a specified version of Spark.
    json_operation describe_release_label, "DescribeReleaseLabel", ::AWS::EMR::DescribeReleaseLabelRequest, ::AWS::EMR::DescribeReleaseLabelResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides the details of a security configuration by returning the
    # configuration JSON.
    json_operation describe_security_configuration, "DescribeSecurityConfiguration", ::AWS::EMR::DescribeSecurityConfigurationRequest, ::AWS::EMR::DescribeSecurityConfigurationResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides more detail about the cluster step.
    json_operation describe_step, "DescribeStep", ::AWS::EMR::DescribeStepRequest, ::AWS::EMR::DescribeStepResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Returns details for the specified Amazon EMR Studio including ID,
    # Name, VPC, Studio access URL, and so on.
    json_operation describe_studio, "DescribeStudio", ::AWS::EMR::DescribeStudioRequest, ::AWS::EMR::DescribeStudioResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Returns the auto-termination policy for an Amazon EMR cluster.
    json_operation get_auto_termination_policy, "GetAutoTerminationPolicy", ::AWS::EMR::GetAutoTerminationPolicyRequest, ::AWS::EMR::GetAutoTerminationPolicyResponse

    # Returns the Amazon EMR block public access configuration for your
    # Amazon Web Services account in the current Region. For more
    # information see [Configure Block Public Access for Amazon
    # EMR](https://docs.aws.amazon.com/emr/latest/ManagementGuide/configure-block-public-access.html)
    # in the *Amazon EMR Management Guide*.
    json_operation get_block_public_access_configuration, "GetBlockPublicAccessConfiguration", ::AWS::EMR::GetBlockPublicAccessConfigurationRequest, ::AWS::EMR::GetBlockPublicAccessConfigurationResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides temporary, HTTP basic credentials that are associated with a
    # given runtime IAM role and used by a cluster with fine-grained access
    # control activated. You can use these credentials to connect to cluster
    # endpoints that support username and password authentication.
    json_operation get_cluster_session_credentials, "GetClusterSessionCredentials", ::AWS::EMR::GetClusterSessionCredentialsRequest, ::AWS::EMR::GetClusterSessionCredentialsResponse,
      errors: [InternalServerError, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Fetches the attached managed scaling policy for an Amazon EMR cluster.
    json_operation get_managed_scaling_policy, "GetManagedScalingPolicy", ::AWS::EMR::GetManagedScalingPolicyRequest, ::AWS::EMR::GetManagedScalingPolicyResponse

    # The presigned URL properties for the cluster's application user
    # interface.
    json_operation get_on_cluster_app_ui_presigned_url, "GetOnClusterAppUIPresignedURL", ::AWS::EMR::GetOnClusterAppUIPresignedURLRequest, ::AWS::EMR::GetOnClusterAppUIPresignedURLResponse,
      errors: [InternalServerError, InvalidRequestException]

    # The presigned URL properties for the cluster's application user
    # interface.
    json_operation get_persistent_app_ui_presigned_url, "GetPersistentAppUIPresignedURL", ::AWS::EMR::GetPersistentAppUIPresignedURLRequest, ::AWS::EMR::GetPersistentAppUIPresignedURLResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Returns detailed information about a session.
    json_operation get_session, "GetSession", ::AWS::EMR::GetSessionRequest, ::AWS::EMR::GetSessionResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Returns the Spark Connect endpoint URL and a time-limited
    # authentication token for the specified session. Use the endpoint and
    # token to connect a PySpark client to the session. Call this operation
    # again when the token expires to obtain a new one.
    json_operation get_session_endpoint, "GetSessionEndpoint", ::AWS::EMR::GetSessionEndpointRequest, ::AWS::EMR::GetSessionEndpointResponse,
      errors: [InternalServerException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Fetches mapping details for the specified Amazon EMR Studio and
    # identity (user or group).
    json_operation get_studio_session_mapping, "GetStudioSessionMapping", ::AWS::EMR::GetStudioSessionMappingRequest, ::AWS::EMR::GetStudioSessionMappingResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Returns the system tables configuration of your account in the current
    # Region. For each Amazon EMR platform, the response shows which system
    # tables are enabled, how they are encrypted, and the status of each
    # table. You can request a single platform.
    json_operation get_system_tables_configuration, "GetSystemTablesConfiguration", ::AWS::EMR::GetSystemTablesConfigurationRequest, ::AWS::EMR::GetSystemTablesConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides information about the bootstrap actions associated with a
    # cluster.
    json_operation list_bootstrap_actions, "ListBootstrapActions", ::AWS::EMR::ListBootstrapActionsRequest, ::AWS::EMR::ListBootstrapActionsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides the status of all clusters visible to this Amazon Web
    # Services account. Allows you to filter the list of clusters based on
    # certain criteria; for example, filtering by cluster creation date and
    # time or by status. This call returns a maximum of 50 clusters in
    # unsorted order per call, but returns a marker to track the paging of
    # the cluster list across multiple ListClusters calls.
    json_operation list_clusters, "ListClusters", ::AWS::EMR::ListClustersRequest, ::AWS::EMR::ListClustersResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Lists all available details about the instance fleets in a cluster.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    json_operation list_instance_fleets, "ListInstanceFleets", ::AWS::EMR::ListInstanceFleetsRequest, ::AWS::EMR::ListInstanceFleetsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides all available details about the instance groups in a cluster.
    json_operation list_instance_groups, "ListInstanceGroups", ::AWS::EMR::ListInstanceGroupsRequest, ::AWS::EMR::ListInstanceGroupsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides information for all active Amazon EC2 instances and Amazon
    # EC2 instances terminated in the last 30 days, up to a maximum of
    # 2,000. Amazon EC2 instances in any of the following states are
    # considered active: AWAITING_FULFILLMENT, PROVISIONING, BOOTSTRAPPING,
    # RUNNING.
    json_operation list_instances, "ListInstances", ::AWS::EMR::ListInstancesRequest, ::AWS::EMR::ListInstancesResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides summaries of all notebook executions. You can filter the list
    # based on multiple criteria such as status, time range, and editor id.
    # Returns a maximum of 50 notebook executions and a marker to track the
    # paging of a longer notebook execution list across multiple
    # `ListNotebookExecutions` calls.
    json_operation list_notebook_executions, "ListNotebookExecutions", ::AWS::EMR::ListNotebookExecutionsRequest, ::AWS::EMR::ListNotebookExecutionsResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Retrieves release labels of Amazon EMR services in the Region where
    # the API is called.
    json_operation list_release_labels, "ListReleaseLabels", ::AWS::EMR::ListReleaseLabelsRequest, ::AWS::EMR::ListReleaseLabelsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Lists all the security configurations visible to this account,
    # providing their creation dates and times, and their names. This call
    # returns a maximum of 50 clusters per call, but returns a marker to
    # track the paging of the cluster list across multiple
    # ListSecurityConfigurations calls.
    json_operation list_security_configurations, "ListSecurityConfigurations", ::AWS::EMR::ListSecurityConfigurationsRequest, ::AWS::EMR::ListSecurityConfigurationsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Lists the sessions on a cluster. You can filter the results by session
    # state. Newer sessions are returned first.
    json_operation list_sessions, "ListSessions", ::AWS::EMR::ListSessionsRequest, ::AWS::EMR::ListSessionsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Provides a list of steps for the cluster in reverse order unless you
    # specify `stepIds` with the request or filter by `StepStates`. You can
    # specify a maximum of 10 `stepIDs`. The CLI automatically paginates
    # results to return a list greater than 50 steps. To return more than 50
    # steps using the CLI, specify a `Marker`, which is a pagination token
    # that indicates the next set of steps to retrieve.
    json_operation list_steps, "ListSteps", ::AWS::EMR::ListStepsRequest, ::AWS::EMR::ListStepsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Returns a list of all Amazon EMR Studios associated with the Amazon
    # Web Services account. The list includes details such as ID, Studio
    # Access URL, and creation time for each Studio.
    json_operation list_studios, "ListStudios", ::AWS::EMR::ListStudiosRequest, ::AWS::EMR::ListStudiosResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Returns a list of all user or group session mappings for the Amazon
    # EMR Studio specified by `StudioId`.
    json_operation list_studio_session_mappings, "ListStudioSessionMappings", ::AWS::EMR::ListStudioSessionMappingsRequest, ::AWS::EMR::ListStudioSessionMappingsResponse,
      errors: [InternalServerError, InvalidRequestException]

    # A list of the instance types that Amazon EMR supports. You can filter
    # the list by Amazon Web Services Region and Amazon EMR release.
    json_operation list_supported_instance_types, "ListSupportedInstanceTypes", ::AWS::EMR::ListSupportedInstanceTypesRequest, ::AWS::EMR::ListSupportedInstanceTypesResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Modifies the number of steps that can be executed concurrently for the
    # cluster specified using ClusterID.
    json_operation modify_cluster, "ModifyCluster", ::AWS::EMR::ModifyClusterRequest, ::AWS::EMR::ModifyClusterResponse,
      errors: [InternalServerError, InvalidRequestException]

    # Modifies the target On-Demand and target Spot capacities for the
    # instance fleet with the specified InstanceFleetID within the cluster
    # specified using ClusterID. The call either succeeds or fails
    # atomically.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    json_operation modify_instance_fleet, "ModifyInstanceFleet", ::AWS::EMR::ModifyInstanceFleetRequest, nil, return_type: Nil,
      errors: [InternalServerException, InvalidRequestException]

    # ModifyInstanceGroups modifies the number of nodes and configuration
    # settings of an instance group. The input parameters include the new
    # target instance count for the group and the instance group ID. The
    # call will either succeed or fail atomically.
    json_operation modify_instance_groups, "ModifyInstanceGroups", ::AWS::EMR::ModifyInstanceGroupsRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # Creates or updates an automatic scaling policy for a core instance
    # group or task instance group in an Amazon EMR cluster. The automatic
    # scaling policy defines how an instance group dynamically adds and
    # terminates Amazon EC2 instances in response to the value of a
    # CloudWatch metric.
    json_operation put_auto_scaling_policy, "PutAutoScalingPolicy", ::AWS::EMR::PutAutoScalingPolicyRequest, ::AWS::EMR::PutAutoScalingPolicyResponse

    # **Note:**
    #
    # Auto-termination is supported in Amazon EMR releases 5.30.0 and 6.1.0
    # and later. For more information, see [Using an auto-termination
    # policy](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-auto-termination-policy.html).
    #
    # Creates or updates an auto-termination policy for an Amazon EMR
    # cluster. An auto-termination policy defines the amount of idle time in
    # seconds after which a cluster automatically terminates. For
    # alternative cluster termination options, see [Control cluster
    # termination](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-termination.html).
    json_operation put_auto_termination_policy, "PutAutoTerminationPolicy", ::AWS::EMR::PutAutoTerminationPolicyRequest, ::AWS::EMR::PutAutoTerminationPolicyResponse

    # Creates or updates an Amazon EMR block public access configuration for
    # your Amazon Web Services account in the current Region. For more
    # information see [Configure Block Public Access for Amazon
    # EMR](https://docs.aws.amazon.com/emr/latest/ManagementGuide/configure-block-public-access.html)
    # in the *Amazon EMR Management Guide*.
    json_operation put_block_public_access_configuration, "PutBlockPublicAccessConfiguration", ::AWS::EMR::PutBlockPublicAccessConfigurationRequest, ::AWS::EMR::PutBlockPublicAccessConfigurationResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Creates or updates a managed scaling policy for an Amazon EMR cluster.
    # The managed scaling policy defines the limits for resources, such as
    # Amazon EC2 instances that can be added or terminated from a cluster.
    # The policy only applies to the core and task nodes. The master node
    # cannot be scaled after initial configuration.
    json_operation put_managed_scaling_policy, "PutManagedScalingPolicy", ::AWS::EMR::PutManagedScalingPolicyRequest, ::AWS::EMR::PutManagedScalingPolicyResponse

    # Enables or disables system tables for one or more Amazon EMR platforms
    # in your account in the current Region. System tables store Amazon EMR
    # operational data as Apache Iceberg tables in Amazon S3 Tables in your
    # account. For each platform in the request, the operation replaces that
    # platform's system tables configuration; platforms that you don't
    # specify are unchanged. The operation isn't atomic across platforms: if
    # it returns an error, some of the platforms in the request might
    # already be updated. Call `GetSystemTablesConfiguration` to see the
    # current configuration of each platform before you retry. Tables are
    # set up asynchronously: a table that you enable reports `PROVISIONING`
    # until it is ready. Use `GetSystemTablesConfiguration` to check its
    # status. If the storage for your system tables is still transitioning
    # after a recent deletion, the operation returns a `ConflictException`.
    # Wait a few minutes and retry.
    json_operation put_system_tables_configuration, "PutSystemTablesConfiguration", ::AWS::EMR::PutSystemTablesConfigurationRequest, ::AWS::EMR::PutSystemTablesConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Removes an automatic scaling policy from a specified instance group
    # within an Amazon EMR cluster.
    json_operation remove_auto_scaling_policy, "RemoveAutoScalingPolicy", ::AWS::EMR::RemoveAutoScalingPolicyRequest, ::AWS::EMR::RemoveAutoScalingPolicyResponse

    # Removes an auto-termination policy from an Amazon EMR cluster.
    json_operation remove_auto_termination_policy, "RemoveAutoTerminationPolicy", ::AWS::EMR::RemoveAutoTerminationPolicyRequest, ::AWS::EMR::RemoveAutoTerminationPolicyResponse

    # Removes a managed scaling policy from a specified Amazon EMR cluster.
    json_operation remove_managed_scaling_policy, "RemoveManagedScalingPolicy", ::AWS::EMR::RemoveManagedScalingPolicyRequest, ::AWS::EMR::RemoveManagedScalingPolicyResponse

    # Removes tags from an Amazon EMR resource, such as a cluster or Amazon
    # EMR Studio. Tags make it easier to associate resources in various
    # ways, such as grouping clusters to track your Amazon EMR resource
    # allocation costs. For more information, see [Tag
    # Clusters](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-tags.html).
    #
    # The following example removes the stack tag with value Prod from a
    # cluster:
    json_operation remove_tags, "RemoveTags", ::AWS::EMR::RemoveTagsRequest, ::AWS::EMR::RemoveTagsResponse,
      errors: [InternalServerException, InvalidRequestException]

    # RunJobFlow creates and starts running a new cluster (job flow). The
    # cluster runs the steps specified. After the steps complete, the
    # cluster stops and the HDFS partition is lost. To prevent loss of data,
    # configure the last step of the job flow to store results in Amazon S3.
    # If the JobFlowInstancesConfig `KeepJobFlowAliveWhenNoSteps` parameter
    # is set to `TRUE`, the cluster transitions to the WAITING state rather
    # than shutting down after the steps have completed.
    #
    # For additional protection, you can set the JobFlowInstancesConfig
    # `TerminationProtected` parameter to `TRUE` to lock the cluster and
    # prevent it from being terminated by API call, user intervention, or in
    # the event of a job flow error.
    #
    # A maximum of 256 steps are allowed in each job flow.
    #
    # If your cluster is long-running (such as a Hive data warehouse) or
    # complex, you may require more than 256 steps to process your data. You
    # can bypass the 256-step limitation in various ways, including using
    # the SSH shell to connect to the master node and submitting queries
    # directly to the software running on the master node, such as Hive and
    # Hadoop.
    #
    # For long-running clusters, we recommend that you periodically store
    # your results.
    #
    # **Note:**
    #
    # The instance fleets configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions. The RunJobFlow
    # request can contain InstanceFleets parameters or InstanceGroups
    # parameters, but not both.
    json_operation run_job_flow, "RunJobFlow", ::AWS::EMR::RunJobFlowRequest, ::AWS::EMR::RunJobFlowResponse,
      errors: [InternalServerError]

    # You can use the `SetKeepJobFlowAliveWhenNoSteps` to configure a
    # cluster (job flow) to terminate after the step execution, i.e., all
    # your steps are executed. If you want a transient cluster that shuts
    # down after the last of the current executing steps are completed, you
    # can configure `SetKeepJobFlowAliveWhenNoSteps` to false. If you want a
    # long running cluster, configure `SetKeepJobFlowAliveWhenNoSteps` to
    # true.
    #
    # For more information, see [Managing Cluster
    # Termination](https://docs.aws.amazon.com/emr/latest/ManagementGuide/UsingEMR_TerminationProtection.html)
    # in the *Amazon EMR Management Guide*.
    json_operation set_keep_job_flow_alive_when_no_steps, "SetKeepJobFlowAliveWhenNoSteps", ::AWS::EMR::SetKeepJobFlowAliveWhenNoStepsRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # SetTerminationProtection locks a cluster (job flow) so the Amazon EC2
    # instances in the cluster cannot be terminated by user intervention, an
    # API call, or in the event of a job-flow error. The cluster still
    # terminates upon successful completion of the job flow. Calling
    # `SetTerminationProtection` on a cluster is similar to calling the
    # Amazon EC2 `DisableAPITermination` API on all Amazon EC2 instances in
    # a cluster.
    #
    # `SetTerminationProtection` is used to prevent accidental termination
    # of a cluster and to ensure that in the event of an error, the
    # instances persist so that you can recover any data stored in their
    # ephemeral instance storage.
    #
    # To terminate a cluster that has been locked by setting
    # `SetTerminationProtection` to `true`, you must first unlock the job
    # flow by a subsequent call to `SetTerminationProtection` in which you
    # set the value to `false`.
    #
    # For more information, see [Managing Cluster
    # Termination](https://docs.aws.amazon.com/emr/latest/ManagementGuide/UsingEMR_TerminationProtection.html)
    # in the *Amazon EMR Management Guide*.
    json_operation set_termination_protection, "SetTerminationProtection", ::AWS::EMR::SetTerminationProtectionRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # Specify whether to enable unhealthy node replacement, which lets
    # Amazon EMR gracefully replace core nodes on a cluster if any nodes
    # become unhealthy. For example, a node becomes unhealthy if disk usage
    # is above 90%. If unhealthy node replacement is on and
    # `TerminationProtected` are off, Amazon EMR immediately terminates the
    # unhealthy core nodes. To use unhealthy node replacement and retain
    # unhealthy core nodes, use to turn on termination protection. In such
    # cases, Amazon EMR adds the unhealthy nodes to a denylist, reducing job
    # interruptions and failures.
    #
    # If unhealthy node replacement is on, Amazon EMR notifies YARN and
    # other applications on the cluster to stop scheduling tasks with these
    # nodes, moves the data, and then terminates the nodes.
    #
    # For more information, see [graceful node
    # replacement](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-node-replacement.html)
    # in the *Amazon EMR Management Guide*.
    json_operation set_unhealthy_node_replacement, "SetUnhealthyNodeReplacement", ::AWS::EMR::SetUnhealthyNodeReplacementRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # **Important:**
    #
    # The SetVisibleToAllUsers parameter is no longer supported. Your
    # cluster may be visible to all users in your account. To restrict
    # cluster access using an IAM policy, see [Identity and Access
    # Management for Amazon
    # EMR](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-access-IAM.html).
    #
    # Sets the Cluster$VisibleToAllUsers value for an Amazon EMR cluster.
    # When `true`, IAM principals in the Amazon Web Services account can
    # perform Amazon EMR cluster actions that their IAM policies allow. When
    # `false`, only the IAM principal that created the cluster and the
    # Amazon Web Services account root user can perform Amazon EMR actions
    # on the cluster, regardless of IAM permissions policies attached to
    # other IAM principals.
    #
    # This action works on running clusters. When you create a cluster, use
    # the RunJobFlowInput$VisibleToAllUsers parameter.
    #
    # For more information, see [Understanding the Amazon EMR Cluster
    # VisibleToAllUsers
    # Setting](https://docs.aws.amazon.com/emr/latest/ManagementGuide/security_IAM_emr-with-IAM.html#security_set_visible_to_all_users)
    # in the *Amazon EMR Management Guide*.
    json_operation set_visible_to_all_users, "SetVisibleToAllUsers", ::AWS::EMR::SetVisibleToAllUsersRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # Starts a notebook execution.
    json_operation start_notebook_execution, "StartNotebookExecution", ::AWS::EMR::StartNotebookExecutionRequest, ::AWS::EMR::StartNotebookExecutionResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Creates and starts a new Spark Connect session on the specified
    # cluster. The cluster must be in the `RUNNING` or `WAITING` state and
    # have sessions enabled. This operation is supported in Amazon EMR Spark
    # 8.0.0 and later.
    json_operation start_session, "StartSession", ::AWS::EMR::StartSessionRequest, ::AWS::EMR::StartSessionResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Stops a notebook execution.
    json_operation stop_notebook_execution, "StopNotebookExecution", ::AWS::EMR::StopNotebookExecutionRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidRequestException]

    # TerminateJobFlows shuts a list of clusters (job flows) down. When a
    # job flow is shut down, any step not yet completed is canceled and the
    # Amazon EC2 instances on which the cluster is running are stopped. Any
    # log files not already saved are uploaded to Amazon S3 if a LogUri was
    # specified when the cluster was created.
    #
    # The maximum number of clusters allowed is 10. The call to
    # `TerminateJobFlows` is asynchronous. Depending on the configuration of
    # the cluster, it may take up to 1-5 minutes for the cluster to
    # completely terminate and release allocated resources, such as Amazon
    # EC2 instances.
    json_operation terminate_job_flows, "TerminateJobFlows", ::AWS::EMR::TerminateJobFlowsRequest, nil, return_type: Nil,
      errors: [InternalServerError]

    # Terminates an active session. After you call this operation, the
    # session enters the `TERMINATING` state and then transitions to
    # `TERMINATED`.
    json_operation terminate_session, "TerminateSession", ::AWS::EMR::TerminateSessionRequest, ::AWS::EMR::TerminateSessionResponse,
      errors: [InternalServerException, InvalidRequestException]

    # Updates an Amazon EMR Studio configuration, including attributes such
    # as name, description, and subnets.
    json_operation update_studio, "UpdateStudio", ::AWS::EMR::UpdateStudioRequest, nil, return_type: Nil,
      errors: [InternalServerException, InvalidRequestException]

    # Updates the session policy attached to the user or group for the
    # specified Amazon EMR Studio.
    json_operation update_studio_session_mapping, "UpdateStudioSessionMapping", ::AWS::EMR::UpdateStudioSessionMappingRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidRequestException]

    def list_bootstrap_actions_pages(input : ListBootstrapActionsRequest) : ::Iterator(ListBootstrapActionsResponse)
      Paginators::ListBootstrapActions.new(self, input)
    end

    define_kwargs_overload(:list_bootstrap_actions_pages, ListBootstrapActionsRequest, ::Iterator(ListBootstrapActionsResponse))

    def list_bootstrap_actions_each_item(input : ListBootstrapActionsRequest) : ::Iterator(Command)
      list_bootstrap_actions_pages(input).flat_map do |page|
        page.bootstrap_actions || ::Array(Command?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bootstrap_actions_each_item, ListBootstrapActionsRequest, ::Iterator(Command))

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

    def list_instance_fleets_pages(input : ListInstanceFleetsRequest) : ::Iterator(ListInstanceFleetsResponse)
      Paginators::ListInstanceFleets.new(self, input)
    end

    define_kwargs_overload(:list_instance_fleets_pages, ListInstanceFleetsRequest, ::Iterator(ListInstanceFleetsResponse))

    def list_instance_fleets_each_item(input : ListInstanceFleetsRequest) : ::Iterator(InstanceFleet)
      list_instance_fleets_pages(input).flat_map do |page|
        page.instance_fleets || ::Array(InstanceFleet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_fleets_each_item, ListInstanceFleetsRequest, ::Iterator(InstanceFleet))

    def list_instance_groups_pages(input : ListInstanceGroupsRequest) : ::Iterator(ListInstanceGroupsResponse)
      Paginators::ListInstanceGroups.new(self, input)
    end

    define_kwargs_overload(:list_instance_groups_pages, ListInstanceGroupsRequest, ::Iterator(ListInstanceGroupsResponse))

    def list_instance_groups_each_item(input : ListInstanceGroupsRequest) : ::Iterator(InstanceGroup)
      list_instance_groups_pages(input).flat_map do |page|
        page.instance_groups || ::Array(InstanceGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_groups_each_item, ListInstanceGroupsRequest, ::Iterator(InstanceGroup))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(Instance)
      list_instances_pages(input).flat_map do |page|
        page.instances || ::Array(Instance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(Instance))

    def list_notebook_executions_pages(input : ListNotebookExecutionsRequest) : ::Iterator(ListNotebookExecutionsResponse)
      Paginators::ListNotebookExecutions.new(self, input)
    end

    define_kwargs_overload(:list_notebook_executions_pages, ListNotebookExecutionsRequest, ::Iterator(ListNotebookExecutionsResponse))

    def list_notebook_executions_each_item(input : ListNotebookExecutionsRequest) : ::Iterator(NotebookExecutionSummary)
      list_notebook_executions_pages(input).flat_map do |page|
        page.notebook_executions || ::Array(NotebookExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notebook_executions_each_item, ListNotebookExecutionsRequest, ::Iterator(NotebookExecutionSummary))

    def list_release_labels_pages(input : ListReleaseLabelsRequest) : ::Iterator(ListReleaseLabelsResponse)
      Paginators::ListReleaseLabels.new(self, input)
    end

    define_kwargs_overload(:list_release_labels_pages, ListReleaseLabelsRequest, ::Iterator(ListReleaseLabelsResponse))

    def list_release_labels_each_item(input : ListReleaseLabelsRequest) : ::Iterator(::String)
      list_release_labels_pages(input).flat_map do |page|
        page.release_labels || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_release_labels_each_item, ListReleaseLabelsRequest, ::Iterator(::String))

    def list_security_configurations_pages(input : ListSecurityConfigurationsRequest) : ::Iterator(ListSecurityConfigurationsResponse)
      Paginators::ListSecurityConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_security_configurations_pages, ListSecurityConfigurationsRequest, ::Iterator(ListSecurityConfigurationsResponse))

    def list_security_configurations_each_item(input : ListSecurityConfigurationsRequest) : ::Iterator(SecurityConfigurationSummary)
      list_security_configurations_pages(input).flat_map do |page|
        page.security_configurations || ::Array(SecurityConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_configurations_each_item, ListSecurityConfigurationsRequest, ::Iterator(SecurityConfigurationSummary))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(Session)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(Session?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(Session))

    def list_steps_pages(input : ListStepsRequest) : ::Iterator(ListStepsResponse)
      Paginators::ListSteps.new(self, input)
    end

    define_kwargs_overload(:list_steps_pages, ListStepsRequest, ::Iterator(ListStepsResponse))

    def list_steps_each_item(input : ListStepsRequest) : ::Iterator(StepSummary)
      list_steps_pages(input).flat_map do |page|
        page.steps || ::Array(StepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_steps_each_item, ListStepsRequest, ::Iterator(StepSummary))

    def list_studios_pages(input : ListStudiosRequest) : ::Iterator(ListStudiosResponse)
      Paginators::ListStudios.new(self, input)
    end

    define_kwargs_overload(:list_studios_pages, ListStudiosRequest, ::Iterator(ListStudiosResponse))

    def list_studios_each_item(input : ListStudiosRequest) : ::Iterator(StudioSummary)
      list_studios_pages(input).flat_map do |page|
        page.studios || ::Array(StudioSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_studios_each_item, ListStudiosRequest, ::Iterator(StudioSummary))

    def list_studio_session_mappings_pages(input : ListStudioSessionMappingsRequest) : ::Iterator(ListStudioSessionMappingsResponse)
      Paginators::ListStudioSessionMappings.new(self, input)
    end

    define_kwargs_overload(:list_studio_session_mappings_pages, ListStudioSessionMappingsRequest, ::Iterator(ListStudioSessionMappingsResponse))

    def list_studio_session_mappings_each_item(input : ListStudioSessionMappingsRequest) : ::Iterator(SessionMappingSummary)
      list_studio_session_mappings_pages(input).flat_map do |page|
        page.session_mappings || ::Array(SessionMappingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_studio_session_mappings_each_item, ListStudioSessionMappingsRequest, ::Iterator(SessionMappingSummary))

    def list_supported_instance_types_pages(input : ListSupportedInstanceTypesRequest) : ::Iterator(ListSupportedInstanceTypesResponse)
      Paginators::ListSupportedInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:list_supported_instance_types_pages, ListSupportedInstanceTypesRequest, ::Iterator(ListSupportedInstanceTypesResponse))

    def list_supported_instance_types_each_item(input : ListSupportedInstanceTypesRequest) : ::Iterator(SupportedInstanceType)
      list_supported_instance_types_pages(input).flat_map do |page|
        page.supported_instance_types || ::Array(SupportedInstanceType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supported_instance_types_each_item, ListSupportedInstanceTypesRequest, ::Iterator(SupportedInstanceType))

    def wait_until_cluster_running(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "WAITING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "TERMINATING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "TERMINATED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "TERMINATED_WITH_ERRORS" }))))
          __matched_state = "failure"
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
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_running, DescribeClusterRequest, DescribeClusterResponse)

    def wait_until_cluster_terminated(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterTerminated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "TERMINATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try(&.state).try { |__v| __v.to_s == "TERMINATED_WITH_ERRORS" }))))
          __matched_state = "failure"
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
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_terminated, DescribeClusterRequest, DescribeClusterResponse)

    def wait_until_step_complete(input : DescribeStepRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeStepResponse
      AWS::Waiters.poll(
        waiter_name: "StepComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeStepResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_step(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.step).try(&.status).try(&.state).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.step).try(&.status).try(&.state).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.step).try(&.status).try(&.state).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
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
      end.as(DescribeStepResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_step_complete, DescribeStepRequest, DescribeStepResponse)
    OPERATIONS = {
      {name: :add_instance_fleet, input: AddInstanceFleetRequest, output: AddInstanceFleetResponse, kind: :request},
      {name: :add_instance_groups, input: AddInstanceGroupsRequest, output: AddInstanceGroupsResponse, kind: :request},
      {name: :add_job_flow_steps, input: AddJobFlowStepsRequest, output: AddJobFlowStepsResponse, kind: :request},
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :cancel_steps, input: CancelStepsRequest, output: CancelStepsResponse, kind: :request},
      {name: :create_persistent_app_ui, input: CreatePersistentAppUIRequest, output: CreatePersistentAppUIResponse, kind: :request},
      {name: :create_security_configuration, input: CreateSecurityConfigurationRequest, output: CreateSecurityConfigurationResponse, kind: :request},
      {name: :create_studio, input: CreateStudioRequest, output: CreateStudioResponse, kind: :request},
      {name: :create_studio_session_mapping, input: CreateStudioSessionMappingRequest, output: Nil, kind: :request},
      {name: :delete_security_configuration, input: DeleteSecurityConfigurationRequest, output: DeleteSecurityConfigurationResponse, kind: :request},
      {name: :delete_studio, input: DeleteStudioRequest, output: Nil, kind: :request},
      {name: :delete_studio_session_mapping, input: DeleteStudioSessionMappingRequest, output: Nil, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_job_flows, input: DescribeJobFlowsRequest, output: DescribeJobFlowsResponse, kind: :request},
      {name: :describe_notebook_execution, input: DescribeNotebookExecutionRequest, output: DescribeNotebookExecutionResponse, kind: :request},
      {name: :describe_persistent_app_ui, input: DescribePersistentAppUIRequest, output: DescribePersistentAppUIResponse, kind: :request},
      {name: :describe_release_label, input: DescribeReleaseLabelRequest, output: DescribeReleaseLabelResponse, kind: :request},
      {name: :describe_security_configuration, input: DescribeSecurityConfigurationRequest, output: DescribeSecurityConfigurationResponse, kind: :request},
      {name: :describe_step, input: DescribeStepRequest, output: DescribeStepResponse, kind: :request},
      {name: :describe_studio, input: DescribeStudioRequest, output: DescribeStudioResponse, kind: :request},
      {name: :get_auto_termination_policy, input: GetAutoTerminationPolicyRequest, output: GetAutoTerminationPolicyResponse, kind: :request},
      {name: :get_block_public_access_configuration, input: GetBlockPublicAccessConfigurationRequest, output: GetBlockPublicAccessConfigurationResponse, kind: :request},
      {name: :get_cluster_session_credentials, input: GetClusterSessionCredentialsRequest, output: GetClusterSessionCredentialsResponse, kind: :request},
      {name: :get_managed_scaling_policy, input: GetManagedScalingPolicyRequest, output: GetManagedScalingPolicyResponse, kind: :request},
      {name: :get_on_cluster_app_ui_presigned_url, input: GetOnClusterAppUIPresignedURLRequest, output: GetOnClusterAppUIPresignedURLResponse, kind: :request},
      {name: :get_persistent_app_ui_presigned_url, input: GetPersistentAppUIPresignedURLRequest, output: GetPersistentAppUIPresignedURLResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :get_session_endpoint, input: GetSessionEndpointRequest, output: GetSessionEndpointResponse, kind: :request},
      {name: :get_studio_session_mapping, input: GetStudioSessionMappingRequest, output: GetStudioSessionMappingResponse, kind: :request},
      {name: :get_system_tables_configuration, input: GetSystemTablesConfigurationRequest, output: GetSystemTablesConfigurationResponse, kind: :request},
      {name: :list_bootstrap_actions, input: ListBootstrapActionsRequest, output: ListBootstrapActionsResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_instance_fleets, input: ListInstanceFleetsRequest, output: ListInstanceFleetsResponse, kind: :request},
      {name: :list_instance_groups, input: ListInstanceGroupsRequest, output: ListInstanceGroupsResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
      {name: :list_notebook_executions, input: ListNotebookExecutionsRequest, output: ListNotebookExecutionsResponse, kind: :request},
      {name: :list_release_labels, input: ListReleaseLabelsRequest, output: ListReleaseLabelsResponse, kind: :request},
      {name: :list_security_configurations, input: ListSecurityConfigurationsRequest, output: ListSecurityConfigurationsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_steps, input: ListStepsRequest, output: ListStepsResponse, kind: :request},
      {name: :list_studios, input: ListStudiosRequest, output: ListStudiosResponse, kind: :request},
      {name: :list_studio_session_mappings, input: ListStudioSessionMappingsRequest, output: ListStudioSessionMappingsResponse, kind: :request},
      {name: :list_supported_instance_types, input: ListSupportedInstanceTypesRequest, output: ListSupportedInstanceTypesResponse, kind: :request},
      {name: :modify_cluster, input: ModifyClusterRequest, output: ModifyClusterResponse, kind: :request},
      {name: :modify_instance_fleet, input: ModifyInstanceFleetRequest, output: Nil, kind: :request},
      {name: :modify_instance_groups, input: ModifyInstanceGroupsRequest, output: Nil, kind: :request},
      {name: :put_auto_scaling_policy, input: PutAutoScalingPolicyRequest, output: PutAutoScalingPolicyResponse, kind: :request},
      {name: :put_auto_termination_policy, input: PutAutoTerminationPolicyRequest, output: PutAutoTerminationPolicyResponse, kind: :request},
      {name: :put_block_public_access_configuration, input: PutBlockPublicAccessConfigurationRequest, output: PutBlockPublicAccessConfigurationResponse, kind: :request},
      {name: :put_managed_scaling_policy, input: PutManagedScalingPolicyRequest, output: PutManagedScalingPolicyResponse, kind: :request},
      {name: :put_system_tables_configuration, input: PutSystemTablesConfigurationRequest, output: PutSystemTablesConfigurationResponse, kind: :request},
      {name: :remove_auto_scaling_policy, input: RemoveAutoScalingPolicyRequest, output: RemoveAutoScalingPolicyResponse, kind: :request},
      {name: :remove_auto_termination_policy, input: RemoveAutoTerminationPolicyRequest, output: RemoveAutoTerminationPolicyResponse, kind: :request},
      {name: :remove_managed_scaling_policy, input: RemoveManagedScalingPolicyRequest, output: RemoveManagedScalingPolicyResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: RemoveTagsResponse, kind: :request},
      {name: :run_job_flow, input: RunJobFlowRequest, output: RunJobFlowResponse, kind: :request},
      {name: :set_keep_job_flow_alive_when_no_steps, input: SetKeepJobFlowAliveWhenNoStepsRequest, output: Nil, kind: :request},
      {name: :set_termination_protection, input: SetTerminationProtectionRequest, output: Nil, kind: :request},
      {name: :set_unhealthy_node_replacement, input: SetUnhealthyNodeReplacementRequest, output: Nil, kind: :request},
      {name: :set_visible_to_all_users, input: SetVisibleToAllUsersRequest, output: Nil, kind: :request},
      {name: :start_notebook_execution, input: StartNotebookExecutionRequest, output: StartNotebookExecutionResponse, kind: :request},
      {name: :start_session, input: StartSessionRequest, output: StartSessionResponse, kind: :request},
      {name: :stop_notebook_execution, input: StopNotebookExecutionRequest, output: Nil, kind: :request},
      {name: :terminate_job_flows, input: TerminateJobFlowsRequest, output: Nil, kind: :request},
      {name: :terminate_session, input: TerminateSessionRequest, output: TerminateSessionResponse, kind: :request},
      {name: :update_studio, input: UpdateStudioRequest, output: Nil, kind: :request},
      {name: :update_studio_session_mapping, input: UpdateStudioSessionMappingRequest, output: Nil, kind: :request},
    }
  end
end
