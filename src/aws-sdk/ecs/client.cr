require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ECS
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonEC2ContainerServiceV20141113", "ecs", "1.1", config, sdk_id: "ECS")
    end

    # Continues or rolls back an Amazon ECS service deployment that is
    # paused at a lifecycle hook.
    #
    # When a service deployment reaches a lifecycle stage that has a `PAUSE`
    # hook configured, the deployment pauses and waits for an explicit
    # action. Use this API to either continue the deployment to the next
    # stage or roll back to the previous service revision.
    #
    # To find the `hookId` of the paused hook, call
    # [DescribeServiceDeployments](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceDeployments.html)
    # and inspect the `lifecycleHookDetails` field.
    #
    # For more information, see [Continuing Amazon ECS service
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/continue-service-deployment.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation continue_service_deployment, "ContinueServiceDeployment", ::AWS::ECS::ContinueServiceDeploymentRequest, ::AWS::ECS::ContinueServiceDeploymentResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException, ServiceDeploymentNotFoundException, UnsupportedFeatureException]

    # Disables an account setting for a specified user, role, or the root
    # user for an account.
    json_operation delete_account_setting, "DeleteAccountSetting", ::AWS::ECS::DeleteAccountSettingRequest, ::AWS::ECS::DeleteAccountSettingResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Deregisters the specified task definition by family and revision. Upon
    # deregistration, the task definition is marked as `INACTIVE`. Existing
    # tasks and services that reference an `INACTIVE` task definition
    # continue to run without disruption. Existing services that reference
    # an `INACTIVE` task definition can still scale up or down by modifying
    # the service's desired count. If you want to delete a task definition
    # revision, you must first deregister the task definition revision.
    #
    # You can't use an `INACTIVE` task definition to run new tasks or create
    # new services, and you can't update an existing service to reference an
    # `INACTIVE` task definition. However, there may be up to a 10-minute
    # window following deregistration where these restrictions have not yet
    # taken effect.
    #
    # **Note:**
    #
    # At this time, `INACTIVE` task definitions remain discoverable in your
    # account indefinitely. However, this behavior is subject to change in
    # the future. We don't recommend that you rely on `INACTIVE` task
    # definitions persisting beyond the lifecycle of any associated tasks
    # and services.
    #
    # You must deregister a task definition revision before you delete it.
    # For more information, see
    # [DeleteTaskDefinitions](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeleteTaskDefinitions.html).
    json_operation deregister_task_definition, "DeregisterTaskDefinition", ::AWS::ECS::DeregisterTaskDefinitionRequest, ::AWS::ECS::DeregisterTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # Describes a task definition. You can specify a `family` and `revision`
    # to find information about a specific task definition, or you can
    # simply specify the family to find the latest `ACTIVE` revision in that
    # family.
    #
    # **Note:**
    #
    # You can only describe `INACTIVE` task definitions while an active task
    # or service references them.
    json_operation describe_task_definition, "DescribeTaskDefinition", ::AWS::ECS::DescribeTaskDefinitionRequest, ::AWS::ECS::DescribeTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # **Note:**
    #
    # This action is only used by the Amazon ECS agent, and it is not
    # intended for use outside of the agent.
    #
    # Returns an endpoint for the Amazon ECS agent to poll for updates.
    json_operation discover_poll_endpoint, "DiscoverPollEndpoint", ::AWS::ECS::DiscoverPollEndpointRequest, ::AWS::ECS::DiscoverPollEndpointResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Lists the account settings for a specified principal.
    json_operation list_account_settings, "ListAccountSettings", ::AWS::ECS::ListAccountSettingsRequest, ::AWS::ECS::ListAccountSettingsResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # This operation lists all of the services that are associated with a
    # Cloud Map namespace. This list might include services in different
    # clusters. In contrast, `ListServices` can only list services in one
    # cluster at a time. If you need to filter the list of services in a
    # single cluster by various parameters, use `ListServices`. For more
    # information, see [Service
    # Connect](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-connect.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation list_services_by_namespace, "ListServicesByNamespace", ::AWS::ECS::ListServicesByNamespaceRequest, ::AWS::ECS::ListServicesByNamespaceResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, NamespaceNotFoundException, ServerException]

    # List the tags for an Amazon ECS resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ECS::ListTagsForResourceRequest, ::AWS::ECS::ListTagsForResourceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Returns a list of task definition families that are registered to your
    # account. This list includes task definition families that no longer
    # have any `ACTIVE` task definition revisions.
    #
    # You can filter out task definition families that don't contain any
    # `ACTIVE` task definition revisions by setting the `status` parameter
    # to `ACTIVE`. You can also filter the results with the `familyPrefix`
    # parameter.
    json_operation list_task_definition_families, "ListTaskDefinitionFamilies", ::AWS::ECS::ListTaskDefinitionFamiliesRequest, ::AWS::ECS::ListTaskDefinitionFamiliesResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Modifies an account setting. Account settings are set on a per-Region
    # basis.
    #
    # If you change the root user account setting, the default settings are
    # reset for users and roles that do not have specified individual
    # account settings. For more information, see [Account
    # Settings](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-account-settings.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation put_account_setting, "PutAccountSetting", ::AWS::ECS::PutAccountSettingRequest, ::AWS::ECS::PutAccountSettingResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Modifies an account setting for all users on an account for whom no
    # individual account setting has been specified. Account settings are
    # set on a per-Region basis.
    json_operation put_account_setting_default, "PutAccountSettingDefault", ::AWS::ECS::PutAccountSettingDefaultRequest, ::AWS::ECS::PutAccountSettingDefaultResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource aren't specified in the
    # request parameters, they aren't changed. When a resource is deleted,
    # the tags that are associated with that resource are deleted as well.
    json_operation tag_resource, "TagResource", ::AWS::ECS::TagResourceRequest, ::AWS::ECS::TagResourceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ServerException]

    # Deletes specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::ECS::UntagResourceRequest, ::AWS::ECS::UntagResourceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ResourceNotFoundException, ServerException]

    # Modifies the parameters for a capacity provider.
    #
    # These changes only apply to new Amazon ECS Managed Instances, or EC2
    # instances, not existing ones.
    json_operation update_capacity_provider, "UpdateCapacityProvider", ::AWS::ECS::UpdateCapacityProviderRequest, ::AWS::ECS::UpdateCapacityProviderResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Deletes the specified capacity provider.
    #
    # **Note:**
    #
    # The `FARGATE` and `FARGATE_SPOT` capacity providers are reserved and
    # can't be deleted. You can disassociate them from a cluster using
    # either
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # or by deleting the cluster.
    #
    # Prior to a capacity provider being deleted, the capacity provider must
    # be removed from the capacity provider strategy from all services. The
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html)
    # API can be used to remove a capacity provider from a service's
    # capacity provider strategy. When updating a service, the
    # `forceNewDeployment` option can be used to ensure that any tasks using
    # the Amazon EC2 instance capacity provided by the capacity provider are
    # transitioned to use the capacity from the remaining capacity
    # providers. Only capacity providers that aren't associated with a
    # cluster can be deleted. To remove a capacity provider from a cluster,
    # you can either use
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # or delete the cluster.
    json_operation delete_capacity_provider, "DeleteCapacityProvider", ::AWS::ECS::DeleteCapacityProviderRequest, ::AWS::ECS::DeleteCapacityProviderResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException, UpdateInProgressException]

    # Creates a capacity provider. Capacity providers are associated with a
    # cluster and are used in capacity provider strategies to facilitate
    # cluster auto scaling. You can create capacity providers for Amazon ECS
    # Managed Instances and EC2 instances. Fargate has the predefined
    # `FARGATE` and `FARGATE_SPOT` capacity providers.
    json_operation create_capacity_provider, "CreateCapacityProvider", ::AWS::ECS::CreateCapacityProviderRequest, ::AWS::ECS::CreateCapacityProviderResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, LimitExceededException, ServerException, UnsupportedFeatureException, UpdateInProgressException]

    # Describes one or more of your capacity providers.
    json_operation describe_capacity_providers, "DescribeCapacityProviders", ::AWS::ECS::DescribeCapacityProvidersRequest, ::AWS::ECS::DescribeCapacityProvidersResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Updates the cluster.
    json_operation update_cluster, "UpdateCluster", ::AWS::ECS::UpdateClusterRequest, ::AWS::ECS::UpdateClusterResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, NamespaceNotFoundException, ServerException]

    # Deletes the specified cluster. The cluster transitions to the
    # `INACTIVE` state. Clusters with an `INACTIVE` status might remain
    # discoverable in your account for a period of time. However, this
    # behavior is subject to change in the future. We don't recommend that
    # you rely on `INACTIVE` clusters persisting.
    #
    # You must deregister all container instances from this cluster before
    # you may delete it. You can list the container instances in a cluster
    # with
    # [ListContainerInstances](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListContainerInstances.html)
    # and deregister them with
    # [DeregisterContainerInstance](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeregisterContainerInstance.html).
    json_operation delete_cluster, "DeleteCluster", ::AWS::ECS::DeleteClusterRequest, ::AWS::ECS::DeleteClusterResponse,
      errors: [AccessDeniedException, ClientException, ClusterContainsCapacityProviderException, ClusterContainsContainerInstancesException, ClusterContainsServicesException, ClusterContainsTasksException, ClusterNotFoundException, InvalidParameterException, ServerException, UpdateInProgressException]

    # Modifies the available capacity providers and the default capacity
    # provider strategy for a cluster.
    #
    # You must specify both the available capacity providers and a default
    # capacity provider strategy for the cluster. If the specified cluster
    # has existing capacity providers associated with it, you must specify
    # all existing capacity providers in addition to any new ones you want
    # to add. Any existing capacity providers that are associated with a
    # cluster that are omitted from a
    # [PutClusterCapacityProviders](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_PutClusterCapacityProviders.html)
    # API call will be disassociated with the cluster. You can only
    # disassociate an existing capacity provider from a cluster if it's not
    # being used by any existing tasks.
    #
    # When creating a service or running a task on a cluster, if no capacity
    # provider or launch type is specified, then the cluster's default
    # capacity provider strategy is used. We recommend that you define a
    # default capacity provider strategy for your cluster. However, you must
    # specify an empty array (`[]`) to bypass defining a default strategy.
    #
    # Amazon ECS Managed Instances doesn't support this, because when you
    # create a capacity provider with Amazon ECS Managed Instances, it
    # becomes available only within the specified cluster.
    json_operation put_cluster_capacity_providers, "PutClusterCapacityProviders", ::AWS::ECS::PutClusterCapacityProvidersRequest, ::AWS::ECS::PutClusterCapacityProvidersResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ResourceInUseException, ServerException, UpdateInProgressException]

    # Modifies the settings to use for a cluster.
    json_operation update_cluster_settings, "UpdateClusterSettings", ::AWS::ECS::UpdateClusterSettingsRequest, ::AWS::ECS::UpdateClusterSettingsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UpdateInProgressException]

    # Creates a new Amazon ECS cluster. By default, your account receives a
    # `default` cluster when you launch your first container instance.
    # However, you can create your own cluster with a unique name.
    #
    # **Note:**
    #
    # When you call the
    # [CreateCluster](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateCluster.html)
    # API operation, Amazon ECS attempts to create the Amazon ECS
    # service-linked role for your account. This is so that it can manage
    # required resources in other Amazon Web Services services on your
    # behalf. However, if the user that makes the call doesn't have
    # permissions to create the service-linked role, it isn't created. For
    # more information, see [Using service-linked roles for Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/using-service-linked-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation create_cluster, "CreateCluster", ::AWS::ECS::CreateClusterRequest, ::AWS::ECS::CreateClusterResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, NamespaceNotFoundException, ServerException]

    # Deregisters an Amazon ECS container instance from the specified
    # cluster. This instance is no longer available to run tasks.
    #
    # If you intend to use the container instance for some other purpose
    # after deregistration, we recommend that you stop all of the tasks
    # running on the container instance before deregistration. That prevents
    # any orphaned tasks from consuming resources.
    #
    # Deregistering a container instance removes the instance from a
    # cluster, but it doesn't terminate the EC2 instance. If you are
    # finished using the instance, be sure to terminate it in the Amazon EC2
    # console to stop billing.
    #
    # **Note:**
    #
    # If you terminate a running container instance, Amazon ECS
    # automatically deregisters the instance from your cluster (stopped
    # container instances or instances with disconnected agents aren't
    # automatically deregistered when terminated).
    json_operation deregister_container_instance, "DeregisterContainerInstance", ::AWS::ECS::DeregisterContainerInstanceRequest, ::AWS::ECS::DeregisterContainerInstanceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Describes one or more of your clusters.
    #
    # For CLI examples, see
    # [describe-clusters.rst](https://github.com/aws/aws-cli/blob/develop/awscli/examples/ecs/describe-clusters.rst)
    # on GitHub.
    json_operation describe_clusters, "DescribeClusters", ::AWS::ECS::DescribeClustersRequest, ::AWS::ECS::DescribeClustersResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Runs a command remotely on a container within a task.
    #
    # If you use a condition key in your IAM policy to refine the conditions
    # for the policy statement, for example limit the actions to a specific
    # cluster, you receive an `AccessDeniedException` when there is a
    # mismatch between the condition key value and the corresponding
    # parameter value.
    #
    # For information about required permissions and considerations, see
    # [Using Amazon ECS Exec for
    # debugging](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-exec.html)
    # in the *Amazon ECS Developer Guide*.
    json_operation execute_command, "ExecuteCommand", ::AWS::ECS::ExecuteCommandRequest, ::AWS::ECS::ExecuteCommandResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, TargetNotConnectedException],
      traits: {response_contains_sensitive: true}

    # Lists the attributes for Amazon ECS resources within a specified
    # target type and cluster. When you specify a target type and cluster,
    # `ListAttributes` returns a list of attribute objects, one for each
    # attribute on each resource. You can filter the list of results to a
    # single attribute name to only return results that have that name. You
    # can also filter the results by attribute name and value. You can do
    # this, for example, to see which container instances in a cluster are
    # running a Linux AMI (`ecs.os-type=linux`).
    json_operation list_attributes, "ListAttributes", ::AWS::ECS::ListAttributesRequest, ::AWS::ECS::ListAttributesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Returns a list of existing clusters.
    json_operation list_clusters, "ListClusters", ::AWS::ECS::ListClustersRequest, ::AWS::ECS::ListClustersResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Returns a list of container instances in a specified cluster. You can
    # filter the results of a `ListContainerInstances` operation with
    # cluster query language statements inside the `filter` parameter. For
    # more information, see [Cluster Query
    # Language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation list_container_instances, "ListContainerInstances", ::AWS::ECS::ListContainerInstancesRequest, ::AWS::ECS::ListContainerInstancesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # **Note:**
    #
    # This action is only used by the Amazon ECS agent, and it is not
    # intended for use outside of the agent.
    #
    # Sent to acknowledge that an attachment changed states.
    json_operation submit_attachment_state_changes, "SubmitAttachmentStateChanges", ::AWS::ECS::SubmitAttachmentStateChangesRequest, ::AWS::ECS::SubmitAttachmentStateChangesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # **Note:**
    #
    # This action is only used by the Amazon ECS agent, and it is not
    # intended for use outside of the agent.
    #
    # Sent to acknowledge that a container changed states.
    json_operation submit_container_state_change, "SubmitContainerStateChange", ::AWS::ECS::SubmitContainerStateChangeRequest, ::AWS::ECS::SubmitContainerStateChangeResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # **Note:**
    #
    # This action is only used by the Amazon ECS agent, and it is not
    # intended for use outside of the agent.
    #
    # Sent to acknowledge that a task changed states.
    json_operation submit_task_state_change, "SubmitTaskStateChange", ::AWS::ECS::SubmitTaskStateChangeRequest, ::AWS::ECS::SubmitTaskStateChangeResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Deletes one or more custom attributes from an Amazon ECS resource.
    json_operation delete_attributes, "DeleteAttributes", ::AWS::ECS::DeleteAttributesRequest, ::AWS::ECS::DeleteAttributesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, TargetNotFoundException]

    # Describes one or more container instances. Returns metadata about each
    # container instance requested.
    json_operation describe_container_instances, "DescribeContainerInstances", ::AWS::ECS::DescribeContainerInstancesRequest, ::AWS::ECS::DescribeContainerInstancesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Returns a list of tasks. You can filter the results by cluster, task
    # definition family, container instance, launch type, what IAM principal
    # started the task, or by the desired status of the task.
    #
    # Recently stopped tasks might appear in the returned results.
    json_operation list_tasks, "ListTasks", ::AWS::ECS::ListTasksRequest, ::AWS::ECS::ListTasksResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotFoundException]

    # Create or update an attribute on an Amazon ECS resource. If the
    # attribute doesn't exist, it's created. If the attribute exists, its
    # value is replaced with the specified value. To delete an attribute,
    # use
    # [DeleteAttributes](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeleteAttributes.html).
    # For more information, see
    # [Attributes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html#attributes)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation put_attributes, "PutAttributes", ::AWS::ECS::PutAttributesRequest, ::AWS::ECS::PutAttributesResponse,
      errors: [AccessDeniedException, AttributeLimitExceededException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, TargetNotFoundException]

    # **Note:**
    #
    # This action is only used by the Amazon ECS agent, and it is not
    # intended for use outside of the agent.
    #
    # Registers an EC2 instance into the specified cluster. This instance
    # becomes available to place containers on.
    json_operation register_container_instance, "RegisterContainerInstance", ::AWS::ECS::RegisterContainerInstanceRequest, ::AWS::ECS::RegisterContainerInstanceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Updates the Amazon ECS container agent on a specified container
    # instance. Updating the Amazon ECS container agent doesn't interrupt
    # running tasks or services on the container instance. The process for
    # updating the agent differs depending on whether your container
    # instance was launched with the Amazon ECS-optimized AMI or another
    # operating system.
    #
    # **Note:**
    #
    # The `UpdateContainerAgent` API isn't supported for container instances
    # using the Amazon ECS-optimized Amazon Linux 2 (arm64) AMI. To update
    # the container agent, you can update the `ecs-init` package. This
    # updates the agent. For more information, see [Updating the Amazon ECS
    # container
    # agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/agent-update-ecs-ami.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # Agent updates with the `UpdateContainerAgent` API operation do not
    # apply to Windows container instances. We recommend that you launch new
    # container instances to update the agent version in your Windows
    # clusters.
    #
    # The `UpdateContainerAgent` API requires an Amazon ECS-optimized AMI or
    # Amazon Linux AMI with the `ecs-init` service installed and running.
    # For help updating the Amazon ECS container agent on other operating
    # systems, see [Manually updating the Amazon ECS container
    # agent](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-update.html#manually_update_agent)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation update_container_agent, "UpdateContainerAgent", ::AWS::ECS::UpdateContainerAgentRequest, ::AWS::ECS::UpdateContainerAgentResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, MissingVersionException, NoUpdateAvailableException, ServerException, UpdateInProgressException]

    # Modifies the status of an Amazon ECS container instance.
    #
    # Once a container instance has reached an `ACTIVE` state, you can
    # change the status of a container instance to `DRAINING` to manually
    # remove an instance from a cluster, for example to perform system
    # updates, update the Docker daemon, or scale down the cluster size.
    #
    # **Important:**
    #
    # A container instance can't be changed to `DRAINING` until it has
    # reached an `ACTIVE` status. If the instance is in any other status, an
    # error will be received.
    #
    # When you set a container instance to `DRAINING`, Amazon ECS prevents
    # new tasks from being scheduled for placement on the container instance
    # and replacement service tasks are started on other container instances
    # in the cluster if the resources are available. Service tasks on the
    # container instance that are in the `PENDING` state are stopped
    # immediately.
    #
    # Service tasks on the container instance that are in the `RUNNING`
    # state are stopped and replaced according to the service's deployment
    # configuration parameters, `minimumHealthyPercent` and
    # `maximumPercent`. You can change the deployment configuration of your
    # service using
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html).
    #
    # - If `minimumHealthyPercent` is below 100%, the scheduler can ignore
    #   `desiredCount` temporarily during task replacement. For example,
    #   `desiredCount` is four tasks, a minimum of 50% allows the scheduler
    #   to stop two existing tasks before starting two new tasks. If the
    #   minimum is 100%, the service scheduler can't remove existing tasks
    #   until the replacement tasks are considered healthy. Tasks for
    #   services that do not use a load balancer are considered healthy if
    #   they're in the `RUNNING` state. Tasks for services that use a load
    #   balancer are considered healthy if they're in the `RUNNING` state
    #   and are reported as healthy by the load balancer.
    # - The `maximumPercent` parameter represents an upper limit on the
    #   number of running tasks during task replacement. You can use this to
    #   define the replacement batch size. For example, if `desiredCount` is
    #   four tasks, a maximum of 200% starts four new tasks before stopping
    #   the four tasks to be drained, provided that the cluster resources
    #   required to do this are available. If the maximum is 100%, then
    #   replacement tasks can't start until the draining tasks have stopped.
    #
    # Any `PENDING` or `RUNNING` tasks that do not belong to a service
    # aren't affected. You must wait for them to finish or stop them
    # manually.
    #
    # A container instance has completed draining when it has no more
    # `RUNNING` tasks. You can verify this using
    # [ListTasks](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListTasks.html).
    #
    # When a container instance has been drained, you can set a container
    # instance to `ACTIVE` status and once it has reached that status the
    # Amazon ECS scheduler can begin scheduling tasks on the instance again.
    json_operation update_container_instances_state, "UpdateContainerInstancesState", ::AWS::ECS::UpdateContainerInstancesStateRequest, ::AWS::ECS::UpdateContainerInstancesStateResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Describes one or more of your daemon deployments.
    #
    # A daemon deployment orchestrates the progressive rollout of daemon
    # task updates across container instances managed by the daemon's
    # capacity providers. Each deployment includes circuit breaker and
    # alarm-based rollback capabilities.
    json_operation describe_daemon_deployments, "DescribeDaemonDeployments", ::AWS::ECS::DescribeDaemonDeploymentsRequest, ::AWS::ECS::DescribeDaemonDeploymentsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Creates a new daemon in the specified cluster and capacity providers.
    # A daemon deploys cross-cutting software agents such as security
    # monitoring, telemetry, and logging independently across your Amazon
    # ECS infrastructure.
    #
    # Amazon ECS deploys exactly one daemon task on each container instance
    # of the specified capacity providers. When a container instance
    # registers with the cluster, Amazon ECS automatically starts daemon
    # tasks. Amazon ECS starts a daemon task before scheduling other tasks.
    #
    # Daemons are essential for instance health - if a daemon task stops,
    # Amazon ECS automatically drains and replaces that container instance.
    #
    # **Note:**
    #
    # ECS Managed Daemons is only supported for Amazon ECS Managed Instances
    # Capacity Providers.
    json_operation create_daemon, "CreateDaemon", ::AWS::ECS::CreateDaemonRequest, ::AWS::ECS::CreateDaemonResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, PlatformUnknownException, ServerException, UnsupportedFeatureException]

    # Deletes the specified daemon. The daemon must be in an `ACTIVE` state
    # to be deleted. Deleting a daemon stops all running daemon tasks on the
    # associated container instances. Amazon ECS drains existing container
    # instances and provisions new instances without the deleted daemon.
    # Amazon ECS automatically launches replacement tasks for your Amazon
    # ECS services.
    #
    # **Note:**
    #
    # ECS Managed Daemons is only supported for Amazon ECS Managed Instances
    # Capacity Providers.
    json_operation delete_daemon, "DeleteDaemon", ::AWS::ECS::DeleteDaemonRequest, ::AWS::ECS::DeleteDaemonResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, DaemonNotActiveException, DaemonNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Describes the specified daemon.
    json_operation describe_daemon, "DescribeDaemon", ::AWS::ECS::DescribeDaemonRequest, ::AWS::ECS::DescribeDaemonResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, DaemonNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Returns a list of daemon deployments for a specified daemon. You can
    # filter the results by status or creation time.
    json_operation list_daemon_deployments, "ListDaemonDeployments", ::AWS::ECS::ListDaemonDeploymentsRequest, ::AWS::ECS::ListDaemonDeploymentsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Returns a list of daemons. You can filter the results by cluster or
    # capacity provider.
    json_operation list_daemons, "ListDaemons", ::AWS::ECS::ListDaemonsRequest, ::AWS::ECS::ListDaemonsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Updates the specified daemon. When you update a daemon, a new
    # deployment is triggered that progressively rolls out the changes to
    # the container instances associated with the daemon's capacity
    # providers. For more information, see [Daemon
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/daemon-deployments.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Amazon ECS drains existing container instances and provisions new
    # instances with the updated daemon. Amazon ECS automatically launches
    # replacement tasks for your services.
    #
    # **Important:**
    #
    # Updating a daemon triggers a rolling deployment that drains and
    # replaces container instances. Plan updates during maintenance windows
    # to minimize impact on running services.
    #
    # **Note:**
    #
    # ECS Managed Daemons is only supported for Amazon ECS Managed Instances
    # Capacity Providers.
    json_operation update_daemon, "UpdateDaemon", ::AWS::ECS::UpdateDaemonRequest, ::AWS::ECS::UpdateDaemonResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, DaemonNotActiveException, DaemonNotFoundException, InvalidParameterException, PlatformUnknownException, ServerException, UnsupportedFeatureException]

    # Describes one or more of your daemon revisions.
    #
    # A daemon revision is a snapshot of a daemon's configuration at the
    # time a deployment was initiated. It captures the daemon task
    # definition, container images, tag propagation, and execute command
    # settings. Daemon revisions are immutable.
    json_operation describe_daemon_revisions, "DescribeDaemonRevisions", ::AWS::ECS::DescribeDaemonRevisionsRequest, ::AWS::ECS::DescribeDaemonRevisionsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Deletes the specified daemon task definition. After a daemon task
    # definition is deleted, no new daemons can be created using this
    # definition. Existing daemons that reference the deleted daemon task
    # definition continue to run.
    #
    # A daemon task definition must be in an `ACTIVE` state to be deleted.
    json_operation delete_daemon_task_definition, "DeleteDaemonTaskDefinition", ::AWS::ECS::DeleteDaemonTaskDefinitionRequest, ::AWS::ECS::DeleteDaemonTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Describes a daemon task definition. You can specify a `family` and
    # `revision` to find information about a specific daemon task
    # definition, or you can simply specify the family to find the latest
    # `ACTIVE` revision in that family.
    json_operation describe_daemon_task_definition, "DescribeDaemonTaskDefinition", ::AWS::ECS::DescribeDaemonTaskDefinitionRequest, ::AWS::ECS::DescribeDaemonTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # Returns a list of daemon task definitions that are registered to your
    # account. You can filter the results by family name, status, or both to
    # find daemon task definitions that match your criteria.
    json_operation list_daemon_task_definitions, "ListDaemonTaskDefinitions", ::AWS::ECS::ListDaemonTaskDefinitionsRequest, ::AWS::ECS::ListDaemonTaskDefinitionsResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Registers a new daemon task definition from the supplied `family` and
    # `containerDefinitions`. Optionally, you can add data volumes to your
    # containers with the `volumes` parameter. For more information, see
    # [Daemon task
    # definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/daemon-task-definitions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # A daemon task definition is a template that describes the containers
    # that form a daemon. Daemons deploy cross-cutting software agents such
    # as security monitoring, telemetry, and logging across your Amazon ECS
    # infrastructure.
    #
    # Each time you call `RegisterDaemonTaskDefinition`, a new revision of
    # the daemon task definition is created. You can't modify a revision
    # after you register it.
    json_operation register_daemon_task_definition, "RegisterDaemonTaskDefinition", ::AWS::ECS::RegisterDaemonTaskDefinitionRequest, ::AWS::ECS::RegisterDaemonTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, LimitExceededException, ServerException]

    # Associates a gateway with an Amazon ECS cluster. After a cluster is
    # associated with a gateway, services in that cluster can use the
    # gateway for ingress. No changes take effect until you update a service
    # in the cluster to use the gateway. A single cluster can be associated
    # with up to 5 gateways.
    json_operation associate_gateway_with_cluster, "AssociateGatewayWithCluster", ::AWS::ECS::AssociateGatewayWithClusterRequest, ::AWS::ECS::AssociateGatewayWithClusterResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Creates a gateway. A gateway defines and dynamically manages ingress
    # paths for your Amazon ECS services, handling traffic routing and
    # infrastructure across multiple services while optimizing
    # infrastructure usage. `CreateGateway` is a synchronous operation and
    # the gateway is returned with a status of `ACTIVE`. The load balancers
    # and other infrastructure that a gateway manages aren't created until a
    # service in an associated cluster begins using the gateway.
    #
    # To use this operation, you must have the `iam:PassRole` permission for
    # the infrastructure role that you specify in `infrastructureRoleArn`.
    json_operation create_gateway, "CreateGateway", ::AWS::ECS::CreateGatewayRequest, ::AWS::ECS::CreateGatewayResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException, UnsupportedFeatureException],
      idempotency_token: true

    # Deletes a gateway. Before you can delete a gateway, deletion
    # protection must be disabled and the gateway must not have any cluster
    # associations that are in the `ACTIVE` or `DISASSOCIATING` state. If
    # associations exist, the operation fails; disassociate all clusters
    # first. `DeleteGateway` is a synchronous operation. After you delete a
    # gateway, subsequent requests for it return a
    # `GatewayNotFoundException`.
    json_operation delete_gateway, "DeleteGateway", ::AWS::ECS::DeleteGatewayRequest, ::AWS::ECS::DeleteGatewayResponse,
      errors: [AccessDeniedException, ClientException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Describes a gateway, including its configuration, status, and the
    # type-specific infrastructure settings that it uses.
    json_operation describe_gateway, "DescribeGateway", ::AWS::ECS::DescribeGatewayRequest, ::AWS::ECS::DescribeGatewayResponse,
      errors: [AccessDeniedException, ClientException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Returns the infrastructure that a gateway has created and manages, so
    # that you can follow the traffic path from top-level shared resources,
    # such as load balancers, to the service-specific resources represented
    # as gateway routes. Responses include only the Amazon Resource Names
    # (ARNs) of gateway-managed infrastructure. For the current state of a
    # resource, describe it with the corresponding Amazon Web Services
    # service (Elastic Load Balancing, Amazon EC2, or Amazon Web Services
    # Certificate Manager). The results are paginated.
    json_operation describe_gateway_resources, "DescribeGatewayResources", ::AWS::ECS::DescribeGatewayResourcesRequest, ::AWS::ECS::DescribeGatewayResourcesResponse,
      errors: [AccessDeniedException, ClientException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Removes the association between a gateway and an Amazon ECS cluster.
    # The association remains in the `DISASSOCIATING` state until you remove
    # all of the gateway routes for the cluster by updating the associated
    # services. You can use `ListGatewayRoutes` with a cluster filter to
    # determine which routes are preventing disassociation. No
    # infrastructure changes are made until the affected services are
    # updated.
    json_operation disassociate_gateway_from_cluster, "DisassociateGatewayFromCluster", ::AWS::ECS::DisassociateGatewayFromClusterRequest, ::AWS::ECS::DisassociateGatewayFromClusterResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, GatewayNotFoundException, InvalidParameterException, ResourceNotFoundException, ServerException, UnsupportedFeatureException]

    # Returns a list of the associations between gateways and clusters. You
    # can filter the results by gateway, cluster, and status. The results
    # are paginated. We recommend that you use pagination to ensure that the
    # operation returns quickly and successfully.
    json_operation list_gateway_cluster_associations, "ListGatewayClusterAssociations", ::AWS::ECS::ListGatewayClusterAssociationsRequest, ::AWS::ECS::ListGatewayClusterAssociationsResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Returns a list of gateways in your account. You can filter the results
    # by gateway name and status. The results are paginated. We recommend
    # that you use pagination to ensure that the operation returns quickly
    # and successfully.
    json_operation list_gateways, "ListGateways", ::AWS::ECS::ListGatewaysRequest, ::AWS::ECS::ListGatewaysResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Modifies the configuration of a gateway. You can change only the
    # properties that can be applied without interrupting traffic, and the
    # configuration variant that you provide must match the gateway's type.
    # `UpdateGateway` is an asynchronous operation: the changes are applied
    # to each load balancer the gateway manages, and the gateway reports a
    # status of `UPDATE_IN_PROGRESS` until the update completes. If Amazon
    # ECS can't update one or more resources, it makes a best effort to
    # update the rest and the gateway status changes to `UPDATE_FAILED`. Use
    # `DescribeGateway` to inspect the gateway's `statusReason` and failures
    # list, which gives the ARN of each load balancer that was not updated
    # and the operation, error code, and message for each failure.
    #
    # If you specify `infrastructureRoleArn`, you must have the
    # `iam:PassRole` permission for that role.
    json_operation update_gateway, "UpdateGateway", ::AWS::ECS::UpdateGatewayRequest, ::AWS::ECS::UpdateGatewayResponse,
      errors: [AccessDeniedException, ClientException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Describes a gateway route, including its status, the service it routes
    # traffic to, and the service-specific infrastructure, such as target
    # groups and listener rules, that the gateway manages for it.
    json_operation describe_gateway_route, "DescribeGatewayRoute", ::AWS::ECS::DescribeGatewayRouteRequest, ::AWS::ECS::DescribeGatewayRouteResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ResourceNotFoundException, ServerException, UnsupportedFeatureException]

    # Returns a list of gateway routes. A gateway route represents the
    # association between a service and a gateway and the service-specific
    # infrastructure the gateway manages for it. You can filter the results
    # by gateway, cluster, service, container port name, and status. The
    # results are paginated. We recommend that you use pagination to ensure
    # that the operation returns quickly and successfully.
    json_operation list_gateway_routes, "ListGatewayRoutes", ::AWS::ECS::ListGatewayRoutesRequest, ::AWS::ECS::ListGatewayRoutesResponse,
      errors: [AccessDeniedException, ClientException, GatewayNotFoundException, InvalidParameterException, ServerException, UnsupportedFeatureException]

    # Describes one or more of your service deployments.
    #
    # A service deployment happens when you release a software update for
    # the service. For more information, see [View service history using
    # Amazon ECS service
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-deployment.html).
    json_operation describe_service_deployments, "DescribeServiceDeployments", ::AWS::ECS::DescribeServiceDeploymentsRequest, ::AWS::ECS::DescribeServiceDeploymentsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotFoundException, UnsupportedFeatureException]

    # Modifies which task set in a service is the primary task set. Any
    # parameters that are updated on the primary task set in a service will
    # transition to the service. This is used when a service uses the
    # `EXTERNAL` deployment controller type. For more information, see
    # [Amazon ECS Deployment
    # Types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation update_service_primary_task_set, "UpdateServicePrimaryTaskSet", ::AWS::ECS::UpdateServicePrimaryTaskSetRequest, ::AWS::ECS::UpdateServicePrimaryTaskSetResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotActiveException, ServiceNotFoundException, TaskSetNotFoundException, UnsupportedFeatureException]

    # Creates an Express service that simplifies deploying containerized web
    # applications on Amazon ECS with managed Amazon Web Services
    # infrastructure. This operation provisions and configures Application
    # Load Balancers, target groups, security groups, and auto-scaling
    # policies automatically.
    #
    # Specify a primary container configuration with your application image
    # and basic settings. Amazon ECS creates the necessary Amazon Web
    # Services resources for traffic distribution, health monitoring,
    # network access control, and capacity management.
    #
    # Provide an execution role for task operations and an infrastructure
    # role for managing Amazon Web Services resources on your behalf.
    json_operation create_express_gateway_service, "CreateExpressGatewayService", ::AWS::ECS::CreateExpressGatewayServiceRequest, ::AWS::ECS::CreateExpressGatewayServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, PlatformTaskDefinitionIncompatibilityException, PlatformUnknownException, ServerException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true}

    # Runs and maintains your desired number of tasks from a specified task
    # definition. If the number of tasks running in a service drops below
    # the `desiredCount`, Amazon ECS runs another copy of the task in the
    # specified cluster. To update an existing service, use
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html).
    #
    # **Note:**
    #
    # On March 21, 2024, a change was made to resolve the task definition
    # revision before authorization. When a task definition revision is not
    # specified, authorization will occur using the latest revision of a
    # task definition.
    #
    # **Note:**
    #
    # Amazon Elastic Inference (EI) is no longer available to customers.
    #
    # In addition to maintaining the desired count of tasks in your service,
    # you can optionally run your service behind one or more load balancers.
    # The load balancers distribute traffic across the tasks that are
    # associated with the service. For more information, see [Service load
    # balancing](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-load-balancing.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # You can attach Amazon EBS volumes to Amazon ECS tasks by configuring
    # the volume when creating or updating a service. `volumeConfigurations`
    # is only supported for REPLICA service and not DAEMON service. For more
    # information, see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Tasks for services that don't use a load balancer are considered
    # healthy if they're in the `RUNNING` state. Tasks for services that use
    # a load balancer are considered healthy if they're in the `RUNNING`
    # state and are reported as healthy by the load balancer.
    #
    # There are two service scheduler strategies available:
    #
    # - `REPLICA` - The replica scheduling strategy places and maintains
    #   your desired number of tasks across your cluster. By default, the
    #   service scheduler spreads tasks across Availability Zones. You can
    #   use task placement strategies and constraints to customize task
    #   placement decisions. For more information, see [Service scheduler
    #   concepts](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    # - `DAEMON` - The daemon scheduling strategy deploys exactly one task
    #   on each active container instance that meets all of the task
    #   placement constraints that you specify in your cluster. The service
    #   scheduler also evaluates the task placement constraints for running
    #   tasks. It also stops tasks that don't meet the placement
    #   constraints. When using this strategy, you don't need to specify a
    #   desired number of tasks, a task placement strategy, or use Service
    #   Auto Scaling policies. For more information, see [Amazon ECS
    #   services](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs_services.html)
    #   in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The deployment controller is the mechanism that determines how tasks
    # are deployed for your service. The valid options are:
    #
    # - ECS When you create a service which uses the `ECS` deployment
    #   controller, you can choose between the following deployment
    #   strategies (which you can set in the “`strategy`” field in
    #   “`deploymentConfiguration`”): : `ROLLING`: When you create a
    #   service which uses the *rolling update* (`ROLLING`) deployment
    #   strategy, the Amazon ECS service scheduler replaces the currently
    #   running tasks with new tasks. The number of tasks that Amazon ECS
    #   adds or removes from the service during a rolling update is
    #   controlled by the service deployment configuration. For more
    #   information, see [Deploy Amazon ECS services by replacing
    #   tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-ecs.html)
    #   in the *Amazon Elastic Container Service Developer Guide*. Rolling
    #   update deployments are best suited for the following scenarios:
    #   Gradual service updates: You need to update your service
    #   incrementally without taking the entire service offline at once.
    # - Limited resource requirements: You want to avoid the additional
    #   resource costs of running two complete environments simultaneously
    #   (as required by blue/green deployments).
    # - Acceptable deployment time: Your application can tolerate a longer
    #   deployment process, as rolling updates replace tasks one by one.
    # - No need for instant roll back: Your service can tolerate a rollback
    #   process that takes minutes rather than seconds.
    # - Simple deployment process: You prefer a straightforward deployment
    #   approach without the complexity of managing multiple environments,
    #   target groups, and listeners.
    # - No load balancer requirement: Your service doesn't use or require a
    #   load balancer, Application Load Balancer, Network Load Balancer, or
    #   Service Connect (which are required for blue/green deployments).
    # - Stateful applications: Your application maintains state that makes
    #   it difficult to run two parallel environments.
    # - Cost sensitivity: You want to minimize deployment costs by not
    #   running duplicate environments during deployment.
    #
    # Rolling updates are the default deployment strategy for services and
    # provide a balance between deployment safety and resource efficiency
    # for many common application scenarios.
    #
    # `BLUE_GREEN`: A *blue/green* deployment strategy (`BLUE_GREEN`) is a
    # release methodology that reduces downtime and risk by running two
    # identical production environments called blue and green. With Amazon
    # ECS blue/green deployments, you can validate new service revisions
    # before directing production traffic to them. This approach provides a
    # safer way to deploy changes with the ability to quickly roll back if
    # needed. For more information, see [Amazon ECS blue/green
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-blue-green.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Amazon ECS blue/green deployments are best suited for the following
    # scenarios:
    #
    # - Service validation: When you need to validate new service revisions
    #   before directing production traffic to them
    # - Zero downtime: When your service requires zero-downtime deployments
    # - Instant roll back: When you need the ability to quickly roll back if
    #   issues are detected
    # - Load balancer requirement: When your service uses Application Load
    #   Balancer, Network Load Balancer, or Service Connect
    #
    # `LINEAR`: A *linear* deployment strategy (`LINEAR`) gradually shifts
    # traffic from the current production environment to a new environment
    # in equal percentage increments. With Amazon ECS linear deployments,
    # you can control the pace of traffic shifting and validate new service
    # revisions with increasing amounts of production traffic.
    #
    # Linear deployments are best suited for the following scenarios:
    #
    # - Gradual validation: When you want to gradually validate your new
    #   service version with increasing traffic
    # - Performance monitoring: When you need time to monitor metrics and
    #   performance during the deployment
    # - Risk minimization: When you want to minimize risk by exposing the
    #   new version to production traffic incrementally
    # - Load balancer requirement: When your service uses Application Load
    #   Balancer or Service Connect
    #
    # `CANARY`: A *canary* deployment strategy (`CANARY`) shifts a small
    # percentage of traffic to the new service revision first, then shifts
    # the remaining traffic all at once after a specified time period. This
    # allows you to test the new version with a subset of users before full
    # deployment.
    #
    # Canary deployments are best suited for the following scenarios:
    #
    # - Feature testing: When you want to test new features with a small
    #   subset of users before full rollout
    # - Production validation: When you need to validate performance and
    #   functionality with real production traffic
    # - Blast radius control: When you want to minimize blast radius if
    #   issues are discovered in the new version
    # - Load balancer requirement: When your service uses Application Load
    #   Balancer or Service Connect
    #
    # External
    #
    # Use a third-party deployment controller.
    #
    # Blue/green deployment (powered by CodeDeploy)
    #
    # CodeDeploy installs an updated version of the application as a new
    # replacement task set and reroutes production traffic from the original
    # application task set to the replacement task set. The original task
    # set is terminated after a successful deployment. Use this deployment
    # controller to verify a new deployment of a service before sending
    # production traffic to it.
    #
    # When creating a service that uses the `EXTERNAL` deployment
    # controller, you can specify only parameters that aren't controlled at
    # the task set level. The only required parameter is the service name.
    # You control your services using the
    # [CreateTaskSet](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateTaskSet.html).
    # For more information, see [Amazon ECS deployment
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # When the service scheduler launches new tasks, it determines task
    # placement. For information about task placement and task placement
    # strategies, see [Amazon ECS task
    # placement](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement.html)
    # in the *Amazon Elastic Container Service Developer Guide*
    json_operation create_service, "CreateService", ::AWS::ECS::CreateServiceRequest, ::AWS::ECS::CreateServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, NamespaceNotFoundException, PlatformTaskDefinitionIncompatibilityException, PlatformUnknownException, ServerException, UnsupportedFeatureException]

    # Deletes an Express service and removes all associated Amazon Web
    # Services resources. This operation stops service tasks, removes the
    # Application Load Balancer, target groups, security groups,
    # auto-scaling policies, and other managed infrastructure components.
    #
    # The service enters a `DRAINING` state where existing tasks complete
    # current requests without starting new tasks. After all tasks stop, the
    # service and infrastructure are permanently removed.
    #
    # This operation cannot be reversed. Back up important data and verify
    # the service is no longer needed before deletion.
    json_operation delete_express_gateway_service, "DeleteExpressGatewayService", ::AWS::ECS::DeleteExpressGatewayServiceRequest, ::AWS::ECS::DeleteExpressGatewayServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotActiveException, ServiceNotFoundException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true}

    # Deletes a specified service within a cluster. You can delete a service
    # if you have no running tasks in it and the desired task count is zero.
    # If the service is actively maintaining tasks, you can't delete it, and
    # you must update the service to a desired task count of zero. For more
    # information, see
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html).
    #
    # **Note:**
    #
    # When you delete a service, if there are still running tasks that
    # require cleanup, the service status moves from `ACTIVE` to `DRAINING`,
    # and the service is no longer visible in the console or in the
    # [ListServices](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ListServices.html)
    # API operation. After all tasks have transitioned to either `STOPPING`
    # or `STOPPED` status, the service status moves from `DRAINING` to
    # `INACTIVE`. Services in the `DRAINING` or `INACTIVE` status can still
    # be viewed with the
    # [DescribeServices](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServices.html)
    # API operation. However, in the future, `INACTIVE` services may be
    # cleaned up and purged from Amazon ECS record keeping, and
    # [DescribeServices](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServices.html)
    # calls on those services return a `ServiceNotFoundException` error.
    #
    # **Important:**
    #
    # If you attempt to create a new service with the same name as an
    # existing service in either `ACTIVE` or `DRAINING` status, you receive
    # an error.
    json_operation delete_service, "DeleteService", ::AWS::ECS::DeleteServiceRequest, ::AWS::ECS::DeleteServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotFoundException]

    # Retrieves detailed information about an Express service, including
    # current status, configuration, managed infrastructure, and service
    # revisions.
    #
    # Returns comprehensive service details, active service revisions,
    # ingress paths with endpoints, and managed Amazon Web Services resource
    # status including load balancers and auto-scaling policies.
    #
    # Use the `include` parameter to retrieve additional information such as
    # resource tags.
    json_operation describe_express_gateway_service, "DescribeExpressGatewayService", ::AWS::ECS::DescribeExpressGatewayServiceRequest, ::AWS::ECS::DescribeExpressGatewayServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ResourceNotFoundException, ServerException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true}

    # Describes the specified services running in your cluster.
    json_operation describe_services, "DescribeServices", ::AWS::ECS::DescribeServicesRequest, ::AWS::ECS::DescribeServicesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # This operation lists all the service deployments that meet the
    # specified filter criteria.
    #
    # A service deployment happens when you release a software update for
    # the service. You route traffic from the running service revisions to
    # the new service revison and control the number of running tasks.
    #
    # This API returns the values that you use for the request parameters in
    # [DescribeServiceRevisions](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DescribeServiceRevisions.html).
    json_operation list_service_deployments, "ListServiceDeployments", ::AWS::ECS::ListServiceDeploymentsRequest, ::AWS::ECS::ListServiceDeploymentsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotFoundException, UnsupportedFeatureException]

    # Returns a list of services. You can filter the results by cluster,
    # launch type, and scheduling strategy.
    json_operation list_services, "ListServices", ::AWS::ECS::ListServicesRequest, ::AWS::ECS::ListServicesResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException]

    # Stops an ongoing service deployment.
    #
    # The following stop types are avaiable:
    #
    # - ROLLBACK - This option rolls back the service deployment to the
    #   previous service revision. You can use this option even if you
    #   didn't configure the service deployment for the rollback option.
    #
    # For more information, see [Stopping Amazon ECS service
    # deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/stop-service-deployment.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation stop_service_deployment, "StopServiceDeployment", ::AWS::ECS::StopServiceDeploymentRequest, ::AWS::ECS::StopServiceDeploymentResponse,
      errors: [AccessDeniedException, ClientException, ConflictException, InvalidParameterException, ServerException, ServiceDeploymentNotFoundException, UnsupportedFeatureException]

    # Updates an existing Express service configuration. Modifies container
    # settings, resource allocation, auto-scaling configuration, and other
    # service parameters without recreating the service.
    #
    # Amazon ECS creates a new service revision with updated configuration
    # and performs a rolling deployment to replace existing tasks. The
    # service remains available during updates, ensuring zero-downtime
    # deployments.
    #
    # Some parameters like the infrastructure role cannot be modified after
    # service creation and require creating a new service.
    json_operation update_express_gateway_service, "UpdateExpressGatewayService", ::AWS::ECS::UpdateExpressGatewayServiceRequest, ::AWS::ECS::UpdateExpressGatewayServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotActiveException, ServiceNotFoundException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true}

    # Modifies the parameters of a service.
    #
    # **Note:**
    #
    # On March 21, 2024, a change was made to resolve the task definition
    # revision before authorization. When a task definition revision is not
    # specified, authorization will occur using the latest revision of a
    # task definition.
    #
    # For services using the rolling update (`ECS`) you can update the
    # desired count, deployment configuration, network configuration, load
    # balancers, service registries, enable ECS managed tags option,
    # propagate tags option, task placement constraints and strategies, and
    # task definition. When you update any of these parameters, Amazon ECS
    # starts new tasks with the new configuration.
    #
    # You can attach Amazon EBS volumes to Amazon ECS tasks by configuring
    # the volume when starting or running a task, or when creating or
    # updating a service. For more information, see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*. You can
    # update your volume configurations and trigger a new deployment.
    # `volumeConfigurations` is only supported for REPLICA service and not
    # DAEMON service. If you leave `volumeConfigurations` `null`, it doesn't
    # trigger a new deployment. For more information on volumes, see [Amazon
    # EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # For services using the blue/green (`CODE_DEPLOY`) deployment
    # controller, only the desired count, deployment configuration, health
    # check grace period, task placement constraints and strategies, enable
    # ECS managed tags option, and propagate tags can be updated using this
    # API. If the network configuration, platform version, task definition,
    # or load balancer need to be updated, create a new CodeDeploy
    # deployment. For more information, see
    # [CreateDeployment](https://docs.aws.amazon.com/codedeploy/latest/APIReference/API_CreateDeployment.html)
    # in the *CodeDeploy API Reference*.
    #
    # For services using an external deployment controller, you can update
    # only the desired count, task placement constraints and strategies,
    # health check grace period, enable ECS managed tags option, and
    # propagate tags option, using this API. If the launch type, load
    # balancer, network configuration, platform version, or task definition
    # need to be updated, create a new task set For more information, see
    # [CreateTaskSet](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CreateTaskSet.html).
    #
    # You can add to or subtract from the number of instantiations of a task
    # definition in a service by specifying the cluster that the service is
    # running in and a new `desiredCount` parameter.
    #
    # You can attach Amazon EBS volumes to Amazon ECS tasks by configuring
    # the volume when starting or running a task, or when creating or
    # updating a service. For more information, see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # If you have updated the container image of your application, you can
    # create a new task definition with that image and deploy it to your
    # service. The service scheduler uses the minimum healthy percent and
    # maximum percent parameters (in the service's deployment configuration)
    # to determine the deployment strategy.
    #
    # **Note:**
    #
    # If your updated Docker image uses the same tag as what is in the
    # existing task definition for your service (for example,
    # `my_image:latest`), you don't need to create a new revision of your
    # task definition. You can update the service using the
    # `forceNewDeployment` option. The new tasks launched by the deployment
    # pull the current image/tag combination from your repository when they
    # start.
    #
    # You can also update the deployment configuration of a service. When a
    # deployment is triggered by updating the task definition of a service,
    # the service scheduler uses the deployment configuration parameters,
    # `minimumHealthyPercent` and `maximumPercent`, to determine the
    # deployment strategy.
    #
    # - If `minimumHealthyPercent` is below 100%, the scheduler can ignore
    #   `desiredCount` temporarily during a deployment. For example, if
    #   `desiredCount` is four tasks, a minimum of 50% allows the scheduler
    #   to stop two existing tasks before starting two new tasks. Tasks for
    #   services that don't use a load balancer are considered healthy if
    #   they're in the `RUNNING` state. Tasks for services that use a load
    #   balancer are considered healthy if they're in the `RUNNING` state
    #   and are reported as healthy by the load balancer.
    # - The `maximumPercent` parameter represents an upper limit on the
    #   number of running tasks during a deployment. You can use it to
    #   define the deployment batch size. For example, if `desiredCount` is
    #   four tasks, a maximum of 200% starts four new tasks before stopping
    #   the four older tasks (provided that the cluster resources required
    #   to do this are available).
    #
    # When
    # [UpdateService](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_UpdateService.html)
    # stops a task during a deployment, the equivalent of `docker stop` is
    # issued to the containers running in the task. This results in a
    # `SIGTERM` and a 30-second timeout. After this, `SIGKILL` is sent and
    # the containers are forcibly stopped. If the container handles the
    # `SIGTERM` gracefully and exits within 30 seconds from receiving it, no
    # `SIGKILL` is sent.
    #
    # When the service scheduler launches new tasks, it determines task
    # placement in your cluster with the following logic.
    #
    # - Determine which of the container instances in your cluster can
    #   support your service's task definition. For example, they have the
    #   required CPU, memory, ports, and container instance attributes.
    # - By default, the service scheduler attempts to balance tasks across
    #   Availability Zones in this manner even though you can choose a
    #   different placement strategy. Sort the valid container instances by
    #   the fewest number of running tasks for this service in the same
    #   Availability Zone as the instance. For example, if zone A has one
    #   running service task and zones B and C each have zero, valid
    #   container instances in either zone B or C are considered optimal for
    #   placement.
    # - Place the new service task on a valid container instance in an
    #   optimal Availability Zone (based on the previous steps), favoring
    #   container instances with the fewest number of running tasks for this
    #   service.
    #
    # When the service scheduler stops running tasks, it attempts to
    # maintain balance across the Availability Zones in your cluster using
    # the following logic:
    #
    # - Sort the container instances by the largest number of running tasks
    #   for this service in the same Availability Zone as the instance. For
    #   example, if zone A has one running service task and zones B and C
    #   each have two, container instances in either zone B or C are
    #   considered optimal for termination.
    # - Stop the task on a container instance in an optimal Availability
    #   Zone (based on the previous steps), favoring container instances
    #   with the largest number of running tasks for this service.
    json_operation update_service, "UpdateService", ::AWS::ECS::UpdateServiceRequest, ::AWS::ECS::UpdateServiceResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, NamespaceNotFoundException, PlatformTaskDefinitionIncompatibilityException, PlatformUnknownException, ServerException, ServiceNotActiveException, ServiceNotFoundException, UnsupportedFeatureException]

    # Describes one or more service revisions.
    #
    # A service revision is a version of the service that includes the
    # values for the Amazon ECS resources (for example, task definition) and
    # the environment resources (for example, load balancers, subnets, and
    # security groups). For more information, see [Amazon ECS service
    # revisions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-revision.html).
    #
    # You can't describe a service revision that was created before October
    # 25, 2024.
    json_operation describe_service_revisions, "DescribeServiceRevisions", ::AWS::ECS::DescribeServiceRevisionsRequest, ::AWS::ECS::DescribeServiceRevisionsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotFoundException, UnsupportedFeatureException]

    # Deletes one or more task definitions.
    #
    # You must deregister a task definition revision before you delete it.
    # For more information, see
    # [DeregisterTaskDefinition](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_DeregisterTaskDefinition.html).
    #
    # When you delete a task definition revision, it is immediately
    # transitions from the `INACTIVE` to `DELETE_IN_PROGRESS`. Existing
    # tasks and services that reference a `DELETE_IN_PROGRESS` task
    # definition revision continue to run without disruption. Existing
    # services that reference a `DELETE_IN_PROGRESS` task definition
    # revision can still scale up or down by modifying the service's desired
    # count.
    #
    # You can't use a `DELETE_IN_PROGRESS` task definition revision to run
    # new tasks or create new services. You also can't update an existing
    # service to reference a `DELETE_IN_PROGRESS` task definition revision.
    #
    # A task definition revision will stay in `DELETE_IN_PROGRESS` status
    # until all the associated tasks and services have been terminated.
    #
    # When you delete all `INACTIVE` task definition revisions, the task
    # definition name is not displayed in the console and not returned in
    # the API. If a task definition revisions are in the
    # `DELETE_IN_PROGRESS` state, the task definition name is displayed in
    # the console and returned in the API. The task definition name is
    # retained by Amazon ECS and the revision is incremented the next time
    # you create a task definition with that name.
    json_operation delete_task_definitions, "DeleteTaskDefinitions", ::AWS::ECS::DeleteTaskDefinitionsRequest, ::AWS::ECS::DeleteTaskDefinitionsResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # Returns a list of task definitions that are registered to your
    # account. You can filter the results by family name with the
    # `familyPrefix` parameter or by status with the `status` parameter.
    json_operation list_task_definitions, "ListTaskDefinitions", ::AWS::ECS::ListTaskDefinitionsRequest, ::AWS::ECS::ListTaskDefinitionsResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, ServerException]

    # Registers a new task definition from the supplied `family` and
    # `containerDefinitions`. Optionally, you can add data volumes to your
    # containers with the `volumes` parameter. For more information about
    # task definition parameters and defaults, see [Amazon ECS Task
    # Definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_defintions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # You can specify a role for your task with the `taskRoleArn` parameter.
    # When you specify a role for a task, its containers can then use the
    # latest versions of the CLI or SDKs to make API requests to the Amazon
    # Web Services services that are specified in the policy that's
    # associated with the role. For more information, see [IAM Roles for
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-iam-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # You can specify a Docker networking mode for the containers in your
    # task definition with the `networkMode` parameter. If you specify the
    # `awsvpc` network mode, the task is allocated an elastic network
    # interface, and you must specify a
    # [NetworkConfiguration](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_NetworkConfiguration.html)
    # when you create a service or run a task with the task definition. For
    # more information, see [Task
    # Networking](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-networking.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation register_task_definition, "RegisterTaskDefinition", ::AWS::ECS::RegisterTaskDefinitionRequest, ::AWS::ECS::RegisterTaskDefinitionResponse,
      errors: [AccessDeniedException, ClientException, InvalidParameterException, LimitExceededException, ServerException],
      traits: {response_contains_sensitive: true}

    # Describes a specified task or tasks.
    #
    # Currently, stopped tasks appear in the returned results for at least
    # one hour.
    #
    # If you have tasks with tags, and then delete the cluster, the tagged
    # tasks are returned in the response. If you create a new cluster with
    # the same name as the deleted cluster, the tagged tasks are not
    # included in the response.
    json_operation describe_tasks, "DescribeTasks", ::AWS::ECS::DescribeTasksRequest, ::AWS::ECS::DescribeTasksResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # Retrieves the protection status of tasks in an Amazon ECS service.
    json_operation get_task_protection, "GetTaskProtection", ::AWS::ECS::GetTaskProtectionRequest, ::AWS::ECS::GetTaskProtectionResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ResourceNotFoundException, ServerException, UnsupportedFeatureException]

    # Starts a new task using the specified task definition.
    #
    # **Note:**
    #
    # On March 21, 2024, a change was made to resolve the task definition
    # revision before authorization. When a task definition revision is not
    # specified, authorization will occur using the latest revision of a
    # task definition.
    #
    # **Note:**
    #
    # Amazon Elastic Inference (EI) is no longer available to customers.
    #
    # You can allow Amazon ECS to place tasks for you, or you can customize
    # how Amazon ECS places tasks using placement constraints and placement
    # strategies. For more information, see [Scheduling
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/scheduling_tasks.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # Alternatively, you can use `StartTask` to use your own scheduler or
    # place tasks manually on specific container instances.
    #
    # You can attach Amazon EBS volumes to Amazon ECS tasks by configuring
    # the volume when creating or updating a service. For more information,
    # see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # The Amazon ECS API follows an eventual consistency model. This is
    # because of the distributed nature of the system supporting the API.
    # This means that the result of an API command you run that affects your
    # Amazon ECS resources might not be immediately visible to all
    # subsequent commands you run. Keep this in mind when you carry out an
    # API command that immediately follows a previous API command.
    #
    # To manage eventual consistency, you can do the following:
    #
    # - Confirm the state of the resource before you run a command to modify
    #   it. Run the DescribeTasks command using an exponential backoff
    #   algorithm to ensure that you allow enough time for the previous
    #   command to propagate through the system. To do this, run the
    #   DescribeTasks command repeatedly, starting with a couple of seconds
    #   of wait time and increasing gradually up to five minutes of wait
    #   time.
    # - Add wait time between subsequent commands, even if the DescribeTasks
    #   command returns an accurate response. Apply an exponential backoff
    #   algorithm starting with a couple of seconds of wait time, and
    #   increase gradually up to about five minutes of wait time.
    #
    # If you get a `ConflictException` error, the `RunTask` request could
    # not be processed due to conflicts. The provided `clientToken` is
    # already in use with a different `RunTask` request. The `resourceIds`
    # are the existing task ARNs which are already associated with the
    # `clientToken`.
    #
    # To fix this issue:
    #
    # - Run `RunTask` with a unique `clientToken`.
    # - Run `RunTask` with the `clientToken` and the original set of
    #   parameters
    #
    # If you get a `ClientException`error, the `RunTask` could not be
    # processed because you use managed scaling and there is a capacity
    # error because the quota of tasks in the `PROVISIONING` per cluster has
    # been reached. For information about the service quotas, see [Amazon
    # ECS service
    # quotas](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-quotas.html).
    json_operation run_task, "RunTask", ::AWS::ECS::RunTaskRequest, ::AWS::ECS::RunTaskResponse,
      errors: [AccessDeniedException, BlockedException, ClientException, ClusterNotFoundException, ConflictException, InvalidParameterException, PlatformTaskDefinitionIncompatibilityException, PlatformUnknownException, ServerException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Starts a new task from the specified task definition on the specified
    # container instance or instances.
    #
    # **Note:**
    #
    # On March 21, 2024, a change was made to resolve the task definition
    # revision before authorization. When a task definition revision is not
    # specified, authorization will occur using the latest revision of a
    # task definition.
    #
    # **Note:**
    #
    # Amazon Elastic Inference (EI) is no longer available to customers.
    #
    # Alternatively, you can use`RunTask` to place tasks for you. For more
    # information, see [Scheduling
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/scheduling_tasks.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # You can attach Amazon EBS volumes to Amazon ECS tasks by configuring
    # the volume when creating or updating a service. For more information,
    # see [Amazon EBS
    # volumes](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ebs-volumes.html#ebs-volume-types)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation start_task, "StartTask", ::AWS::ECS::StartTaskRequest, ::AWS::ECS::StartTaskResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, NamespaceNotFoundException, ServerException, UnsupportedFeatureException],
      traits: {response_contains_sensitive: true}

    # Stops a running task. Any tags associated with the task will be
    # deleted.
    #
    # When you call `StopTask` on a task, the equivalent of `docker stop` is
    # issued to the containers running in the task. This results in a stop
    # signal value and a default 30-second timeout, after which the
    # `SIGKILL` value is sent and the containers are forcibly stopped. This
    # signal can be defined in your container image with the `STOPSIGNAL`
    # instruction and will default to `SIGTERM`. If the container handles
    # the `SIGTERM` value gracefully and exits within 30 seconds from
    # receiving it, no `SIGKILL` value is sent.
    #
    # For Windows containers, POSIX signals do not work and runtime stops
    # the container by sending a `CTRL_SHUTDOWN_EVENT`. For more
    # information, see [Unable to react to graceful shutdown of (Windows)
    # container #25982](https://github.com/moby/moby/issues/25982) on
    # GitHub.
    #
    # **Note:**
    #
    # The default 30-second timeout can be configured on the Amazon ECS
    # container agent with the `ECS_CONTAINER_STOP_TIMEOUT` variable. For
    # more information, see [Amazon ECS Container Agent
    # Configuration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-agent-config.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation stop_task, "StopTask", ::AWS::ECS::StopTaskRequest, ::AWS::ECS::StopTaskResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException],
      traits: {response_contains_sensitive: true}

    # Updates the protection status of a task. You can set
    # `protectionEnabled` to `true` to protect your task from termination
    # during scale-in events from [Service
    # Autoscaling](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-auto-scaling.html)
    # or
    # [deployments](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html).
    #
    # Task-protection, by default, expires after 2 hours at which point
    # Amazon ECS clears the `protectionEnabled` property making the task
    # eligible for termination by a subsequent scale-in event.
    #
    # You can specify a custom expiration period for task protection from 1
    # minute to up to 2,880 minutes (48 hours). To specify the custom
    # expiration period, set the `expiresInMinutes` property. The
    # `expiresInMinutes` property is always reset when you invoke this
    # operation for a task that already has `protectionEnabled` set to
    # `true`. You can keep extending the protection expiration period of a
    # task by invoking this operation repeatedly.
    #
    # To learn more about Amazon ECS task protection, see [Task scale-in
    # protection](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-scale-in-protection.html)
    # in the *Amazon Elastic Container Service Developer Guide* .
    #
    # **Note:**
    #
    # This operation is only supported for tasks belonging to an Amazon ECS
    # service. Invoking this operation for a standalone task will result in
    # an `TASK_NOT_VALID` failure. For more information, see [API failure
    # reasons](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/api_failures_messages.html).
    #
    # **Important:**
    #
    # If you prefer to set task protection from within the container, we
    # recommend using the [Task scale-in protection
    # endpoint](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-scale-in-protection-endpoint.html).
    json_operation update_task_protection, "UpdateTaskProtection", ::AWS::ECS::UpdateTaskProtectionRequest, ::AWS::ECS::UpdateTaskProtectionResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ResourceNotFoundException, ServerException, UnsupportedFeatureException]

    # Modifies a task set. This is used when a service uses the `EXTERNAL`
    # deployment controller type. For more information, see [Amazon ECS
    # Deployment
    # Types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation update_task_set, "UpdateTaskSet", ::AWS::ECS::UpdateTaskSetRequest, ::AWS::ECS::UpdateTaskSetResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, LimitExceededException, ServerException, ServiceNotActiveException, ServiceNotFoundException, TaskSetNotFoundException, UnsupportedFeatureException]

    # Deletes a specified task set within a service. This is used when a
    # service uses the `EXTERNAL` deployment controller type. For more
    # information, see [Amazon ECS deployment
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation delete_task_set, "DeleteTaskSet", ::AWS::ECS::DeleteTaskSetRequest, ::AWS::ECS::DeleteTaskSetResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, LimitExceededException, ServerException, ServiceNotActiveException, ServiceNotFoundException, TaskSetNotFoundException, UnsupportedFeatureException]

    # Create a task set in the specified cluster and service. This is used
    # when a service uses the `EXTERNAL` deployment controller type. For
    # more information, see [Amazon ECS deployment
    # types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    #
    # **Note:**
    #
    # On March 21, 2024, a change was made to resolve the task definition
    # revision before authorization. When a task definition revision is not
    # specified, authorization will occur using the latest revision of a
    # task definition.
    #
    # For information about the maximum number of task sets and other
    # quotas, see [Amazon ECS service
    # quotas](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/service-quotas.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation create_task_set, "CreateTaskSet", ::AWS::ECS::CreateTaskSetRequest, ::AWS::ECS::CreateTaskSetResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, LimitExceededException, NamespaceNotFoundException, PlatformTaskDefinitionIncompatibilityException, PlatformUnknownException, ServerException, ServiceNotActiveException, ServiceNotFoundException, UnsupportedFeatureException]

    # Describes the task sets in the specified cluster and service. This is
    # used when a service uses the `EXTERNAL` deployment controller type.
    # For more information, see [Amazon ECS Deployment
    # Types](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-types.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    json_operation describe_task_sets, "DescribeTaskSets", ::AWS::ECS::DescribeTaskSetsRequest, ::AWS::ECS::DescribeTaskSetsResponse,
      errors: [AccessDeniedException, ClientException, ClusterNotFoundException, InvalidParameterException, ServerException, ServiceNotActiveException, ServiceNotFoundException, UnsupportedFeatureException]

    def list_account_settings_pages(input : ListAccountSettingsRequest) : ::Iterator(ListAccountSettingsResponse)
      Paginators::ListAccountSettings.new(self, input)
    end

    define_kwargs_overload(:list_account_settings_pages, ListAccountSettingsRequest, ::Iterator(ListAccountSettingsResponse))

    def list_account_settings_each_item(input : ListAccountSettingsRequest) : ::Iterator(Setting)
      list_account_settings_pages(input).flat_map do |page|
        page.settings || ::Array(Setting?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_settings_each_item, ListAccountSettingsRequest, ::Iterator(Setting))

    def list_services_by_namespace_pages(input : ListServicesByNamespaceRequest) : ::Iterator(ListServicesByNamespaceResponse)
      Paginators::ListServicesByNamespace.new(self, input)
    end

    define_kwargs_overload(:list_services_by_namespace_pages, ListServicesByNamespaceRequest, ::Iterator(ListServicesByNamespaceResponse))

    def list_services_by_namespace_each_item(input : ListServicesByNamespaceRequest) : ::Iterator(::String)
      list_services_by_namespace_pages(input).flat_map do |page|
        page.service_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_by_namespace_each_item, ListServicesByNamespaceRequest, ::Iterator(::String))

    def list_task_definition_families_pages(input : ListTaskDefinitionFamiliesRequest) : ::Iterator(ListTaskDefinitionFamiliesResponse)
      Paginators::ListTaskDefinitionFamilies.new(self, input)
    end

    define_kwargs_overload(:list_task_definition_families_pages, ListTaskDefinitionFamiliesRequest, ::Iterator(ListTaskDefinitionFamiliesResponse))

    def list_task_definition_families_each_item(input : ListTaskDefinitionFamiliesRequest) : ::Iterator(::String)
      list_task_definition_families_pages(input).flat_map do |page|
        page.families || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_definition_families_each_item, ListTaskDefinitionFamiliesRequest, ::Iterator(::String))

    def list_attributes_pages(input : ListAttributesRequest) : ::Iterator(ListAttributesResponse)
      Paginators::ListAttributes.new(self, input)
    end

    define_kwargs_overload(:list_attributes_pages, ListAttributesRequest, ::Iterator(ListAttributesResponse))

    def list_attributes_each_item(input : ListAttributesRequest) : ::Iterator(Attribute)
      list_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(Attribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attributes_each_item, ListAttributesRequest, ::Iterator(Attribute))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(::String)
      list_clusters_pages(input).flat_map do |page|
        page.cluster_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(::String))

    def list_container_instances_pages(input : ListContainerInstancesRequest) : ::Iterator(ListContainerInstancesResponse)
      Paginators::ListContainerInstances.new(self, input)
    end

    define_kwargs_overload(:list_container_instances_pages, ListContainerInstancesRequest, ::Iterator(ListContainerInstancesResponse))

    def list_container_instances_each_item(input : ListContainerInstancesRequest) : ::Iterator(::String)
      list_container_instances_pages(input).flat_map do |page|
        page.container_instance_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_container_instances_each_item, ListContainerInstancesRequest, ::Iterator(::String))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(::String)
      list_tasks_pages(input).flat_map do |page|
        page.task_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(::String))

    def list_gateway_cluster_associations_pages(input : ListGatewayClusterAssociationsRequest) : ::Iterator(ListGatewayClusterAssociationsResponse)
      Paginators::ListGatewayClusterAssociations.new(self, input)
    end

    define_kwargs_overload(:list_gateway_cluster_associations_pages, ListGatewayClusterAssociationsRequest, ::Iterator(ListGatewayClusterAssociationsResponse))

    def list_gateway_cluster_associations_each_item(input : ListGatewayClusterAssociationsRequest) : ::Iterator(GatewayClusterAssociationSummary)
      list_gateway_cluster_associations_pages(input).flat_map do |page|
        page.gateway_cluster_associations || ::Array(GatewayClusterAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_cluster_associations_each_item, ListGatewayClusterAssociationsRequest, ::Iterator(GatewayClusterAssociationSummary))

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(GatewaySummary)
      list_gateways_pages(input).flat_map do |page|
        page.gateways || ::Array(GatewaySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(GatewaySummary))

    def list_gateway_routes_pages(input : ListGatewayRoutesRequest) : ::Iterator(ListGatewayRoutesResponse)
      Paginators::ListGatewayRoutes.new(self, input)
    end

    define_kwargs_overload(:list_gateway_routes_pages, ListGatewayRoutesRequest, ::Iterator(ListGatewayRoutesResponse))

    def list_gateway_routes_each_item(input : ListGatewayRoutesRequest) : ::Iterator(GatewayRouteSummary)
      list_gateway_routes_pages(input).flat_map do |page|
        page.gateway_routes || ::Array(GatewayRouteSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateway_routes_each_item, ListGatewayRoutesRequest, ::Iterator(GatewayRouteSummary))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(::String)
      list_services_pages(input).flat_map do |page|
        page.service_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(::String))

    def list_task_definitions_pages(input : ListTaskDefinitionsRequest) : ::Iterator(ListTaskDefinitionsResponse)
      Paginators::ListTaskDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_task_definitions_pages, ListTaskDefinitionsRequest, ::Iterator(ListTaskDefinitionsResponse))

    def list_task_definitions_each_item(input : ListTaskDefinitionsRequest) : ::Iterator(::String)
      list_task_definitions_pages(input).flat_map do |page|
        page.task_definition_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_definitions_each_item, ListTaskDefinitionsRequest, ::Iterator(::String))

    def wait_until_daemon_deployment_successful(input : DescribeDaemonDeploymentsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDaemonDeploymentsResponse
      AWS::Waiters.poll(
        waiter_name: "DaemonDeploymentSuccessful",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDaemonDeploymentsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_daemon_deployments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.daemon_deployments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESSFUL" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.daemon_deployments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.daemon_deployments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.daemon_deployments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ROLLBACK_SUCCESSFUL" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.failures).try(&.map { |__el| __el.try(&.reason) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "MISSING" }))))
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
      end.as(DescribeDaemonDeploymentsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_daemon_deployment_successful, DescribeDaemonDeploymentsRequest, DescribeDaemonDeploymentsResponse)

    def wait_until_daemon_deployment_stopped(input : DescribeDaemonDeploymentsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDaemonDeploymentsResponse
      AWS::Waiters.poll(
        waiter_name: "DaemonDeploymentStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDaemonDeploymentsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_daemon_deployments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.daemon_deployments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.failures).try(&.map { |__el| __el.try(&.reason) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "MISSING" }))))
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
      end.as(DescribeDaemonDeploymentsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_daemon_deployment_stopped, DescribeDaemonDeploymentsRequest, DescribeDaemonDeploymentsResponse)

    def wait_until_daemon_active(input : DescribeDaemonRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDaemonResponse
      AWS::Waiters.poll(
        waiter_name: "DaemonActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDaemonResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_daemon(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon).try(&.status).try { |__v| __v.to_s == "DELETE_IN_PROGRESS" }))))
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
      end.as(DescribeDaemonResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_daemon_active, DescribeDaemonRequest, DescribeDaemonResponse)

    def wait_until_daemon_task_definition_active(input : DescribeDaemonTaskDefinitionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDaemonTaskDefinitionResponse
      AWS::Waiters.poll(
        waiter_name: "DaemonTaskDefinitionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDaemonTaskDefinitionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_daemon_task_definition(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon_task_definition).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon_task_definition).try(&.status).try { |__v| __v.to_s == "DELETE_IN_PROGRESS" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon_task_definition).try(&.status).try { |__v| __v.to_s == "DELETED" }))))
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
      end.as(DescribeDaemonTaskDefinitionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_daemon_task_definition_active, DescribeDaemonTaskDefinitionRequest, DescribeDaemonTaskDefinitionResponse)

    def wait_until_daemon_task_definition_deleted(input : DescribeDaemonTaskDefinitionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDaemonTaskDefinitionResponse
      AWS::Waiters.poll(
        waiter_name: "DaemonTaskDefinitionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDaemonTaskDefinitionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_daemon_task_definition(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.daemon_task_definition).try(&.status).try { |__v| __v.to_s == "DELETED" }))))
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
      end.as(DescribeDaemonTaskDefinitionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_daemon_task_definition_deleted, DescribeDaemonTaskDefinitionRequest, DescribeDaemonTaskDefinitionResponse)

    def wait_until_services_inactive(input : DescribeServicesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeServicesResponse
      AWS::Waiters.poll(
        waiter_name: "ServicesInactive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 600.seconds,
      ) do
        __output : DescribeServicesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_services(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.failures).try(&.map { |__el| __el.try(&.reason) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "MISSING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.services).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "INACTIVE" }))))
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
      end.as(DescribeServicesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_services_inactive, DescribeServicesRequest, DescribeServicesResponse)

    def wait_until_services_stable(input : DescribeServicesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeServicesResponse
      AWS::Waiters.poll(
        waiter_name: "ServicesStable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 600.seconds,
      ) do
        __output : DescribeServicesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_services(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.failures).try(&.map { |__el| __el.try(&.reason) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "MISSING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.services).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DRAINING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.services).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "INACTIVE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.services).try(&.select { |__el| ((((((__el.try(&.deployments)).try(&.size)).try { |__cmp_l| (1).try { |__cmp_r| __cmp_l == __cmp_r } }) && ((__el.try(&.running_count)).try { |__cmp_l| (__el.try(&.desired_count)).try { |__cmp_r| __cmp_l == __cmp_r } }))).try { |__not_b| !__not_b }) })).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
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
      end.as(DescribeServicesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_services_stable, DescribeServicesRequest, DescribeServicesResponse)

    def wait_until_tasks_running(input : DescribeTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTasksResponse
      AWS::Waiters.poll(
        waiter_name: "TasksRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 6.seconds,
        max_delay: 600.seconds,
      ) do
        __output : DescribeTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tasks).try(&.map { |__el| __el.try(&.last_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.failures).try(&.map { |__el| __el.try(&.reason) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "MISSING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tasks).try(&.map { |__el| __el.try(&.last_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "RUNNING" }))))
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
      end.as(DescribeTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_tasks_running, DescribeTasksRequest, DescribeTasksResponse)

    def wait_until_tasks_stopped(input : DescribeTasksRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTasksResponse
      AWS::Waiters.poll(
        waiter_name: "TasksStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 6.seconds,
        max_delay: 600.seconds,
      ) do
        __output : DescribeTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tasks).try(&.map { |__el| __el.try(&.last_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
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
      end.as(DescribeTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_tasks_stopped, DescribeTasksRequest, DescribeTasksResponse)
    OPERATIONS = {
      {name: :continue_service_deployment, input: ContinueServiceDeploymentRequest, output: ContinueServiceDeploymentResponse, kind: :request},
      {name: :delete_account_setting, input: DeleteAccountSettingRequest, output: DeleteAccountSettingResponse, kind: :request},
      {name: :deregister_task_definition, input: DeregisterTaskDefinitionRequest, output: DeregisterTaskDefinitionResponse, kind: :request},
      {name: :describe_task_definition, input: DescribeTaskDefinitionRequest, output: DescribeTaskDefinitionResponse, kind: :request},
      {name: :discover_poll_endpoint, input: DiscoverPollEndpointRequest, output: DiscoverPollEndpointResponse, kind: :request},
      {name: :list_account_settings, input: ListAccountSettingsRequest, output: ListAccountSettingsResponse, kind: :request},
      {name: :list_services_by_namespace, input: ListServicesByNamespaceRequest, output: ListServicesByNamespaceResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_task_definition_families, input: ListTaskDefinitionFamiliesRequest, output: ListTaskDefinitionFamiliesResponse, kind: :request},
      {name: :put_account_setting, input: PutAccountSettingRequest, output: PutAccountSettingResponse, kind: :request},
      {name: :put_account_setting_default, input: PutAccountSettingDefaultRequest, output: PutAccountSettingDefaultResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_capacity_provider, input: UpdateCapacityProviderRequest, output: UpdateCapacityProviderResponse, kind: :request},
      {name: :delete_capacity_provider, input: DeleteCapacityProviderRequest, output: DeleteCapacityProviderResponse, kind: :request},
      {name: :create_capacity_provider, input: CreateCapacityProviderRequest, output: CreateCapacityProviderResponse, kind: :request},
      {name: :describe_capacity_providers, input: DescribeCapacityProvidersRequest, output: DescribeCapacityProvidersResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :put_cluster_capacity_providers, input: PutClusterCapacityProvidersRequest, output: PutClusterCapacityProvidersResponse, kind: :request},
      {name: :update_cluster_settings, input: UpdateClusterSettingsRequest, output: UpdateClusterSettingsResponse, kind: :request},
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :deregister_container_instance, input: DeregisterContainerInstanceRequest, output: DeregisterContainerInstanceResponse, kind: :request},
      {name: :describe_clusters, input: DescribeClustersRequest, output: DescribeClustersResponse, kind: :request},
      {name: :execute_command, input: ExecuteCommandRequest, output: ExecuteCommandResponse, kind: :request},
      {name: :list_attributes, input: ListAttributesRequest, output: ListAttributesResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_container_instances, input: ListContainerInstancesRequest, output: ListContainerInstancesResponse, kind: :request},
      {name: :submit_attachment_state_changes, input: SubmitAttachmentStateChangesRequest, output: SubmitAttachmentStateChangesResponse, kind: :request},
      {name: :submit_container_state_change, input: SubmitContainerStateChangeRequest, output: SubmitContainerStateChangeResponse, kind: :request},
      {name: :submit_task_state_change, input: SubmitTaskStateChangeRequest, output: SubmitTaskStateChangeResponse, kind: :request},
      {name: :delete_attributes, input: DeleteAttributesRequest, output: DeleteAttributesResponse, kind: :request},
      {name: :describe_container_instances, input: DescribeContainerInstancesRequest, output: DescribeContainerInstancesResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :put_attributes, input: PutAttributesRequest, output: PutAttributesResponse, kind: :request},
      {name: :register_container_instance, input: RegisterContainerInstanceRequest, output: RegisterContainerInstanceResponse, kind: :request},
      {name: :update_container_agent, input: UpdateContainerAgentRequest, output: UpdateContainerAgentResponse, kind: :request},
      {name: :update_container_instances_state, input: UpdateContainerInstancesStateRequest, output: UpdateContainerInstancesStateResponse, kind: :request},
      {name: :describe_daemon_deployments, input: DescribeDaemonDeploymentsRequest, output: DescribeDaemonDeploymentsResponse, kind: :request},
      {name: :create_daemon, input: CreateDaemonRequest, output: CreateDaemonResponse, kind: :request},
      {name: :delete_daemon, input: DeleteDaemonRequest, output: DeleteDaemonResponse, kind: :request},
      {name: :describe_daemon, input: DescribeDaemonRequest, output: DescribeDaemonResponse, kind: :request},
      {name: :list_daemon_deployments, input: ListDaemonDeploymentsRequest, output: ListDaemonDeploymentsResponse, kind: :request},
      {name: :list_daemons, input: ListDaemonsRequest, output: ListDaemonsResponse, kind: :request},
      {name: :update_daemon, input: UpdateDaemonRequest, output: UpdateDaemonResponse, kind: :request},
      {name: :describe_daemon_revisions, input: DescribeDaemonRevisionsRequest, output: DescribeDaemonRevisionsResponse, kind: :request},
      {name: :delete_daemon_task_definition, input: DeleteDaemonTaskDefinitionRequest, output: DeleteDaemonTaskDefinitionResponse, kind: :request},
      {name: :describe_daemon_task_definition, input: DescribeDaemonTaskDefinitionRequest, output: DescribeDaemonTaskDefinitionResponse, kind: :request},
      {name: :list_daemon_task_definitions, input: ListDaemonTaskDefinitionsRequest, output: ListDaemonTaskDefinitionsResponse, kind: :request},
      {name: :register_daemon_task_definition, input: RegisterDaemonTaskDefinitionRequest, output: RegisterDaemonTaskDefinitionResponse, kind: :request},
      {name: :associate_gateway_with_cluster, input: AssociateGatewayWithClusterRequest, output: AssociateGatewayWithClusterResponse, kind: :request},
      {name: :create_gateway, input: CreateGatewayRequest, output: CreateGatewayResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: DeleteGatewayResponse, kind: :request},
      {name: :describe_gateway, input: DescribeGatewayRequest, output: DescribeGatewayResponse, kind: :request},
      {name: :describe_gateway_resources, input: DescribeGatewayResourcesRequest, output: DescribeGatewayResourcesResponse, kind: :request},
      {name: :disassociate_gateway_from_cluster, input: DisassociateGatewayFromClusterRequest, output: DisassociateGatewayFromClusterResponse, kind: :request},
      {name: :list_gateway_cluster_associations, input: ListGatewayClusterAssociationsRequest, output: ListGatewayClusterAssociationsResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :update_gateway, input: UpdateGatewayRequest, output: UpdateGatewayResponse, kind: :request},
      {name: :describe_gateway_route, input: DescribeGatewayRouteRequest, output: DescribeGatewayRouteResponse, kind: :request},
      {name: :list_gateway_routes, input: ListGatewayRoutesRequest, output: ListGatewayRoutesResponse, kind: :request},
      {name: :describe_service_deployments, input: DescribeServiceDeploymentsRequest, output: DescribeServiceDeploymentsResponse, kind: :request},
      {name: :update_service_primary_task_set, input: UpdateServicePrimaryTaskSetRequest, output: UpdateServicePrimaryTaskSetResponse, kind: :request},
      {name: :create_express_gateway_service, input: CreateExpressGatewayServiceRequest, output: CreateExpressGatewayServiceResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :delete_express_gateway_service, input: DeleteExpressGatewayServiceRequest, output: DeleteExpressGatewayServiceResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :describe_express_gateway_service, input: DescribeExpressGatewayServiceRequest, output: DescribeExpressGatewayServiceResponse, kind: :request},
      {name: :describe_services, input: DescribeServicesRequest, output: DescribeServicesResponse, kind: :request},
      {name: :list_service_deployments, input: ListServiceDeploymentsRequest, output: ListServiceDeploymentsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :stop_service_deployment, input: StopServiceDeploymentRequest, output: StopServiceDeploymentResponse, kind: :request},
      {name: :update_express_gateway_service, input: UpdateExpressGatewayServiceRequest, output: UpdateExpressGatewayServiceResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :describe_service_revisions, input: DescribeServiceRevisionsRequest, output: DescribeServiceRevisionsResponse, kind: :request},
      {name: :delete_task_definitions, input: DeleteTaskDefinitionsRequest, output: DeleteTaskDefinitionsResponse, kind: :request},
      {name: :list_task_definitions, input: ListTaskDefinitionsRequest, output: ListTaskDefinitionsResponse, kind: :request},
      {name: :register_task_definition, input: RegisterTaskDefinitionRequest, output: RegisterTaskDefinitionResponse, kind: :request},
      {name: :describe_tasks, input: DescribeTasksRequest, output: DescribeTasksResponse, kind: :request},
      {name: :get_task_protection, input: GetTaskProtectionRequest, output: GetTaskProtectionResponse, kind: :request},
      {name: :run_task, input: RunTaskRequest, output: RunTaskResponse, kind: :request},
      {name: :start_task, input: StartTaskRequest, output: StartTaskResponse, kind: :request},
      {name: :stop_task, input: StopTaskRequest, output: StopTaskResponse, kind: :request},
      {name: :update_task_protection, input: UpdateTaskProtectionRequest, output: UpdateTaskProtectionResponse, kind: :request},
      {name: :update_task_set, input: UpdateTaskSetRequest, output: UpdateTaskSetResponse, kind: :request},
      {name: :delete_task_set, input: DeleteTaskSetRequest, output: DeleteTaskSetResponse, kind: :request},
      {name: :create_task_set, input: CreateTaskSetRequest, output: CreateTaskSetResponse, kind: :request},
      {name: :describe_task_sets, input: DescribeTaskSetsRequest, output: DescribeTaskSetsResponse, kind: :request},
    }
  end
end
