require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CodeDeploy
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("CodeDeploy_20141006", "codedeploy", config, sdk_id: "CodeDeploy")
    end

    # Adds tags to on-premises instances.
    cbor_operation add_tags_to_on_premises_instances, "AddTagsToOnPremisesInstances", ::AWS::CodeDeploy::AddTagsToOnPremisesInstancesRequest, nil, return_type: Nil,
      errors: [InstanceLimitExceededException, InstanceNameRequiredException, InstanceNotRegisteredException, InvalidInstanceNameException, InvalidTagException, TagLimitExceededException, TagRequiredException]

    # Gets information about one or more application revisions. The maximum
    # number of application revisions that can be returned is 25.
    cbor_operation batch_get_application_revisions, "BatchGetApplicationRevisions", ::AWS::CodeDeploy::BatchGetApplicationRevisionsRequest, ::AWS::CodeDeploy::BatchGetApplicationRevisionsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, BatchLimitExceededException, InvalidApplicationNameException, InvalidRevisionException, RevisionRequiredException]

    # Gets information about one or more applications. The maximum number of
    # applications that can be returned is 100.
    cbor_operation batch_get_applications, "BatchGetApplications", ::AWS::CodeDeploy::BatchGetApplicationsRequest, ::AWS::CodeDeploy::BatchGetApplicationsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, BatchLimitExceededException, InvalidApplicationNameException]

    # Gets information about one or more deployment groups.
    cbor_operation batch_get_deployment_groups, "BatchGetDeploymentGroups", ::AWS::CodeDeploy::BatchGetDeploymentGroupsRequest, ::AWS::CodeDeploy::BatchGetDeploymentGroupsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, BatchLimitExceededException, DeploymentConfigDoesNotExistException, DeploymentGroupNameRequiredException, InvalidApplicationNameException, InvalidDeploymentGroupNameException]

    # **Deprecated.** This operation is deprecated, use
    # BatchGetDeploymentTargets instead.
    #
    # **Note:**
    #
    # This method works, but is deprecated. Use `BatchGetDeploymentTargets`
    # instead.
    #
    # Returns an array of one or more instances associated with a
    # deployment. This method works with EC2/On-premises and Lambda compute
    # platforms. The newer `BatchGetDeploymentTargets` works with all
    # compute platforms. The maximum number of instances that can be
    # returned is 25.
    @[Deprecated("This operation is deprecated, use BatchGetDeploymentTargets instead.")]
    cbor_operation batch_get_deployment_instances, "BatchGetDeploymentInstances", ::AWS::CodeDeploy::BatchGetDeploymentInstancesRequest, ::AWS::CodeDeploy::BatchGetDeploymentInstancesResponse,
      errors: [BatchLimitExceededException, DeploymentDoesNotExistException, DeploymentIdRequiredException, InstanceIdRequiredException, InvalidComputePlatformException, InvalidDeploymentIdException, InvalidInstanceNameException]

    # Gets information about one or more deployments. The maximum number of
    # deployments that can be returned is 25.
    cbor_operation batch_get_deployments, "BatchGetDeployments", ::AWS::CodeDeploy::BatchGetDeploymentsRequest, ::AWS::CodeDeploy::BatchGetDeploymentsResponse,
      errors: [BatchLimitExceededException, DeploymentIdRequiredException, InvalidDeploymentIdException]

    # Returns an array of one or more targets associated with a deployment.
    # This method works with all compute types and should be used instead of
    # the deprecated `BatchGetDeploymentInstances`. The maximum number of
    # targets that can be returned is 25.
    #
    # The type of targets returned depends on the deployment's compute
    # platform or deployment method:
    #
    # - **EC2/On-premises**: Information about Amazon EC2 instance targets.
    # - **Lambda**: Information about Lambda functions targets.
    # - **Amazon ECS**: Information about Amazon ECS service targets.
    # - **CloudFormation**: Information about targets of blue/green
    #   deployments initiated by a CloudFormation stack update.
    cbor_operation batch_get_deployment_targets, "BatchGetDeploymentTargets", ::AWS::CodeDeploy::BatchGetDeploymentTargetsRequest, ::AWS::CodeDeploy::BatchGetDeploymentTargetsResponse,
      errors: [DeploymentDoesNotExistException, DeploymentIdRequiredException, DeploymentNotStartedException, DeploymentTargetDoesNotExistException, DeploymentTargetIdRequiredException, DeploymentTargetListSizeExceededException, InstanceDoesNotExistException, InvalidDeploymentIdException, InvalidDeploymentTargetIdException]

    # Gets information about one or more on-premises instances. The maximum
    # number of on-premises instances that can be returned is 25.
    cbor_operation batch_get_on_premises_instances, "BatchGetOnPremisesInstances", ::AWS::CodeDeploy::BatchGetOnPremisesInstancesRequest, ::AWS::CodeDeploy::BatchGetOnPremisesInstancesResponse,
      errors: [BatchLimitExceededException, InstanceNameRequiredException, InvalidInstanceNameException]

    # For a blue/green deployment, starts the process of rerouting traffic
    # from instances in the original environment to instances in the
    # replacement environment without waiting for a specified wait time to
    # elapse. (Traffic rerouting, which is achieved by registering instances
    # in the replacement environment with the load balancer, can start as
    # soon as all instances have a status of Ready.)
    cbor_operation continue_deployment, "ContinueDeployment", ::AWS::CodeDeploy::ContinueDeploymentRequest, nil, return_type: Nil,
      errors: [DeploymentAlreadyCompletedException, DeploymentDoesNotExistException, DeploymentIdRequiredException, DeploymentIsNotInReadyStateException, InvalidDeploymentIdException, InvalidDeploymentStatusException, InvalidDeploymentWaitTypeException, UnsupportedActionForDeploymentTypeException]

    # Creates an application.
    cbor_operation create_application, "CreateApplication", ::AWS::CodeDeploy::CreateApplicationRequest, ::AWS::CodeDeploy::CreateApplicationResponse,
      errors: [ApplicationAlreadyExistsException, ApplicationLimitExceededException, ApplicationNameRequiredException, InvalidApplicationNameException, InvalidComputePlatformException, InvalidTagsToAddException, ThrottlingException]

    # Deploys an application revision through the specified deployment
    # group.
    cbor_operation create_deployment, "CreateDeployment", ::AWS::CodeDeploy::CreateDeploymentRequest, ::AWS::CodeDeploy::CreateDeploymentResponse,
      errors: [AlarmsLimitExceededException, ApplicationDoesNotExistException, ApplicationNameRequiredException, DeploymentConfigDoesNotExistException, DeploymentGroupDoesNotExistException, DeploymentGroupNameRequiredException, DeploymentLimitExceededException, DescriptionTooLongException, InvalidAlarmConfigException, InvalidApplicationNameException, InvalidAutoRollbackConfigException, InvalidAutoScalingGroupException, InvalidAutoScalingGroupProcessToSuspendException, InvalidComputePlatformException, InvalidDeploymentConfigNameException, InvalidDeploymentGroupNameException, InvalidECSServiceException, InvalidFileExistsBehaviorException, InvalidGitHubAccountTokenException, InvalidIgnoreApplicationStopFailuresValueException, InvalidInputException, InvalidLoadBalancerInfoException, InvalidRevisionException, InvalidRoleException, InvalidTargetInstancesException, InvalidTrafficRoutingConfigurationException, InvalidUpdateOutdatedInstancesOnlyValueException, RevisionDoesNotExistException, RevisionRequiredException, ThrottlingException]

    # Creates a deployment configuration.
    cbor_operation create_deployment_config, "CreateDeploymentConfig", ::AWS::CodeDeploy::CreateDeploymentConfigRequest, ::AWS::CodeDeploy::CreateDeploymentConfigResponse,
      errors: [DeploymentConfigAlreadyExistsException, DeploymentConfigLimitExceededException, DeploymentConfigNameRequiredException, InvalidComputePlatformException, InvalidDeploymentConfigNameException, InvalidMinimumHealthyHostValueException, InvalidTrafficRoutingConfigurationException, InvalidZonalDeploymentConfigurationException]

    # Creates a deployment group to which application revisions are
    # deployed.
    cbor_operation create_deployment_group, "CreateDeploymentGroup", ::AWS::CodeDeploy::CreateDeploymentGroupRequest, ::AWS::CodeDeploy::CreateDeploymentGroupResponse,
      errors: [AlarmsLimitExceededException, ApplicationDoesNotExistException, ApplicationNameRequiredException, DeploymentConfigDoesNotExistException, DeploymentGroupAlreadyExistsException, DeploymentGroupLimitExceededException, DeploymentGroupNameRequiredException, ECSServiceMappingLimitExceededException, InvalidAlarmConfigException, InvalidApplicationNameException, InvalidAutoRollbackConfigException, InvalidAutoScalingGroupException, InvalidAutoScalingGroupProcessToSuspendException, InvalidBlueGreenDeploymentConfigurationException, InvalidDeploymentConfigNameException, InvalidDeploymentGroupNameException, InvalidDeploymentStyleException, InvalidEC2TagCombinationException, InvalidEC2TagException, InvalidECSServiceException, InvalidInputException, InvalidLoadBalancerInfoException, InvalidOnPremisesTagCombinationException, InvalidRoleException, InvalidTagException, InvalidTagsToAddException, InvalidTargetGroupPairException, InvalidTrafficRoutingConfigurationException, InvalidTriggerConfigException, LifecycleHookLimitExceededException, RoleRequiredException, TagSetListLimitExceededException, ThrottlingException, TriggerTargetsLimitExceededException]

    # Deletes an application.
    cbor_operation delete_application, "DeleteApplication", ::AWS::CodeDeploy::DeleteApplicationRequest, nil, return_type: Nil,
      errors: [ApplicationNameRequiredException, InvalidApplicationNameException, InvalidRoleException]

    # Deletes a deployment configuration.
    #
    # **Note:**
    #
    # A deployment configuration cannot be deleted if it is currently in
    # use. Predefined configurations cannot be deleted.
    cbor_operation delete_deployment_config, "DeleteDeploymentConfig", ::AWS::CodeDeploy::DeleteDeploymentConfigRequest, nil, return_type: Nil,
      errors: [DeploymentConfigInUseException, DeploymentConfigNameRequiredException, InvalidDeploymentConfigNameException, InvalidOperationException]

    # Deletes a deployment group.
    cbor_operation delete_deployment_group, "DeleteDeploymentGroup", ::AWS::CodeDeploy::DeleteDeploymentGroupRequest, ::AWS::CodeDeploy::DeleteDeploymentGroupResponse,
      errors: [ApplicationNameRequiredException, DeploymentGroupNameRequiredException, InvalidApplicationNameException, InvalidDeploymentGroupNameException, InvalidRoleException]

    # Deletes a GitHub account connection.
    cbor_operation delete_git_hub_account_token, "DeleteGitHubAccountToken", ::AWS::CodeDeploy::DeleteGitHubAccountTokenRequest, ::AWS::CodeDeploy::DeleteGitHubAccountTokenResponse,
      errors: [GitHubAccountTokenDoesNotExistException, GitHubAccountTokenNameRequiredException, InvalidGitHubAccountTokenNameException, OperationNotSupportedException, ResourceValidationException]

    # Deletes resources linked to an external ID. This action only applies
    # if you have configured blue/green deployments through CloudFormation.
    #
    # **Note:**
    #
    # It is not necessary to call this action directly. CloudFormation calls
    # it on your behalf when it needs to delete stack resources. This action
    # is offered publicly in case you need to delete resources to comply
    # with General Data Protection Regulation (GDPR) requirements.
    cbor_operation delete_resources_by_external_id, "DeleteResourcesByExternalId", ::AWS::CodeDeploy::DeleteResourcesByExternalIdRequest, ::AWS::CodeDeploy::DeleteResourcesByExternalIdResponse

    # Deregisters an on-premises instance.
    cbor_operation deregister_on_premises_instance, "DeregisterOnPremisesInstance", ::AWS::CodeDeploy::DeregisterOnPremisesInstanceRequest, nil, return_type: Nil,
      errors: [InstanceNameRequiredException, InvalidInstanceNameException]

    # Gets information about an application.
    cbor_operation get_application, "GetApplication", ::AWS::CodeDeploy::GetApplicationRequest, ::AWS::CodeDeploy::GetApplicationResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, InvalidApplicationNameException]

    # Gets information about an application revision.
    cbor_operation get_application_revision, "GetApplicationRevision", ::AWS::CodeDeploy::GetApplicationRevisionRequest, ::AWS::CodeDeploy::GetApplicationRevisionResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, InvalidApplicationNameException, InvalidRevisionException, RevisionDoesNotExistException, RevisionRequiredException]

    # Gets information about a deployment.
    #
    # **Note:**
    #
    # The `content` property of the `appSpecContent` object in the returned
    # revision is always null. Use `GetApplicationRevision` and the `sha256`
    # property of the returned `appSpecContent` object to get the content of
    # the deployment’s AppSpec file.
    cbor_operation get_deployment, "GetDeployment", ::AWS::CodeDeploy::GetDeploymentRequest, ::AWS::CodeDeploy::GetDeploymentResponse,
      errors: [DeploymentDoesNotExistException, DeploymentIdRequiredException, InvalidDeploymentIdException]

    # Gets information about a deployment configuration.
    cbor_operation get_deployment_config, "GetDeploymentConfig", ::AWS::CodeDeploy::GetDeploymentConfigRequest, ::AWS::CodeDeploy::GetDeploymentConfigResponse,
      errors: [DeploymentConfigDoesNotExistException, DeploymentConfigNameRequiredException, InvalidComputePlatformException, InvalidDeploymentConfigNameException]

    # Gets information about a deployment group.
    cbor_operation get_deployment_group, "GetDeploymentGroup", ::AWS::CodeDeploy::GetDeploymentGroupRequest, ::AWS::CodeDeploy::GetDeploymentGroupResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, DeploymentConfigDoesNotExistException, DeploymentGroupDoesNotExistException, DeploymentGroupNameRequiredException, InvalidApplicationNameException, InvalidDeploymentGroupNameException]

    # **Deprecated.** This operation is deprecated, use GetDeploymentTarget
    # instead.
    #
    # Gets information about an instance as part of a deployment.
    @[Deprecated("This operation is deprecated, use GetDeploymentTarget instead.")]
    cbor_operation get_deployment_instance, "GetDeploymentInstance", ::AWS::CodeDeploy::GetDeploymentInstanceRequest, ::AWS::CodeDeploy::GetDeploymentInstanceResponse,
      errors: [DeploymentDoesNotExistException, DeploymentIdRequiredException, InstanceDoesNotExistException, InstanceIdRequiredException, InvalidComputePlatformException, InvalidDeploymentIdException, InvalidInstanceNameException]

    # Returns information about a deployment target.
    cbor_operation get_deployment_target, "GetDeploymentTarget", ::AWS::CodeDeploy::GetDeploymentTargetRequest, ::AWS::CodeDeploy::GetDeploymentTargetResponse,
      errors: [DeploymentDoesNotExistException, DeploymentIdRequiredException, DeploymentNotStartedException, DeploymentTargetDoesNotExistException, DeploymentTargetIdRequiredException, InvalidDeploymentIdException, InvalidDeploymentTargetIdException, InvalidInstanceNameException]

    # Gets information about an on-premises instance.
    cbor_operation get_on_premises_instance, "GetOnPremisesInstance", ::AWS::CodeDeploy::GetOnPremisesInstanceRequest, ::AWS::CodeDeploy::GetOnPremisesInstanceResponse,
      errors: [InstanceNameRequiredException, InstanceNotRegisteredException, InvalidInstanceNameException]

    # Lists information about revisions for an application.
    cbor_operation list_application_revisions, "ListApplicationRevisions", ::AWS::CodeDeploy::ListApplicationRevisionsRequest, ::AWS::CodeDeploy::ListApplicationRevisionsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, BucketNameFilterRequiredException, InvalidApplicationNameException, InvalidBucketNameFilterException, InvalidDeployedStateFilterException, InvalidKeyPrefixFilterException, InvalidNextTokenException, InvalidSortByException, InvalidSortOrderException]

    # Lists the applications registered with the user or Amazon Web Services
    # account.
    cbor_operation list_applications, "ListApplications", ::AWS::CodeDeploy::ListApplicationsRequest, ::AWS::CodeDeploy::ListApplicationsResponse,
      errors: [InvalidNextTokenException]

    # Lists the deployment configurations with the user or Amazon Web
    # Services account.
    cbor_operation list_deployment_configs, "ListDeploymentConfigs", ::AWS::CodeDeploy::ListDeploymentConfigsRequest, ::AWS::CodeDeploy::ListDeploymentConfigsResponse,
      errors: [InvalidNextTokenException]

    # Lists the deployment groups for an application registered with the
    # Amazon Web Services user or Amazon Web Services account.
    cbor_operation list_deployment_groups, "ListDeploymentGroups", ::AWS::CodeDeploy::ListDeploymentGroupsRequest, ::AWS::CodeDeploy::ListDeploymentGroupsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, InvalidApplicationNameException, InvalidNextTokenException]

    # **Deprecated.** This operation is deprecated, use
    # ListDeploymentTargets instead.
    #
    # **Note:**
    #
    # The newer `BatchGetDeploymentTargets` should be used instead because
    # it works with all compute types. `ListDeploymentInstances` throws an
    # exception if it is used with a compute platform other than
    # EC2/On-premises or Lambda.
    #
    # Lists the instance for a deployment associated with the user or Amazon
    # Web Services account.
    @[Deprecated("This operation is deprecated, use ListDeploymentTargets instead.")]
    cbor_operation list_deployment_instances, "ListDeploymentInstances", ::AWS::CodeDeploy::ListDeploymentInstancesRequest, ::AWS::CodeDeploy::ListDeploymentInstancesResponse,
      errors: [ApplicationDoesNotExistException, DeploymentDoesNotExistException, DeploymentGroupDoesNotExistException, DeploymentIdRequiredException, DeploymentNotStartedException, InvalidComputePlatformException, InvalidDeploymentIdException, InvalidDeploymentInstanceTypeException, InvalidInstanceStatusException, InvalidInstanceTypeException, InvalidNextTokenException, InvalidTargetFilterNameException]

    # Lists the deployments in a deployment group for an application
    # registered with the user or Amazon Web Services account.
    cbor_operation list_deployments, "ListDeployments", ::AWS::CodeDeploy::ListDeploymentsRequest, ::AWS::CodeDeploy::ListDeploymentsResponse,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, DeploymentGroupDoesNotExistException, DeploymentGroupNameRequiredException, InvalidApplicationNameException, InvalidDeploymentGroupNameException, InvalidDeploymentStatusException, InvalidExternalIdException, InvalidInputException, InvalidNextTokenException, InvalidTimeRangeException]

    # Returns an array of target IDs that are associated a deployment.
    cbor_operation list_deployment_targets, "ListDeploymentTargets", ::AWS::CodeDeploy::ListDeploymentTargetsRequest, ::AWS::CodeDeploy::ListDeploymentTargetsResponse,
      errors: [ApplicationDoesNotExistException, DeploymentDoesNotExistException, DeploymentGroupDoesNotExistException, DeploymentIdRequiredException, DeploymentNotStartedException, InvalidDeploymentIdException, InvalidDeploymentInstanceTypeException, InvalidInstanceStatusException, InvalidInstanceTypeException, InvalidNextTokenException, InvalidTargetFilterNameException]

    # Lists the names of stored connections to GitHub accounts.
    cbor_operation list_git_hub_account_token_names, "ListGitHubAccountTokenNames", ::AWS::CodeDeploy::ListGitHubAccountTokenNamesRequest, ::AWS::CodeDeploy::ListGitHubAccountTokenNamesResponse,
      errors: [InvalidNextTokenException, OperationNotSupportedException, ResourceValidationException]

    # Gets a list of names for one or more on-premises instances.
    #
    # Unless otherwise specified, both registered and deregistered
    # on-premises instance names are listed. To list only registered or
    # deregistered on-premises instance names, use the registration status
    # parameter.
    cbor_operation list_on_premises_instances, "ListOnPremisesInstances", ::AWS::CodeDeploy::ListOnPremisesInstancesRequest, ::AWS::CodeDeploy::ListOnPremisesInstancesResponse,
      errors: [InvalidNextTokenException, InvalidRegistrationStatusException, InvalidTagFilterException]

    # Returns a list of tags for the resource identified by a specified
    # Amazon Resource Name (ARN). Tags are used to organize and categorize
    # your CodeDeploy resources.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeDeploy::ListTagsForResourceRequest, ::AWS::CodeDeploy::ListTagsForResourceResponse,
      errors: [ArnNotSupportedException, InvalidArnException, ResourceArnRequiredException]

    # Sets the result of a Lambda validation function. The function
    # validates lifecycle hooks during a deployment that uses the Lambda or
    # Amazon ECS compute platform. For Lambda deployments, the available
    # lifecycle hooks are `BeforeAllowTraffic` and `AfterAllowTraffic`. For
    # Amazon ECS deployments, the available lifecycle hooks are
    # `BeforeInstall`, `AfterInstall`, `AfterAllowTestTraffic`,
    # `BeforeAllowTraffic`, and `AfterAllowTraffic`. Lambda validation
    # functions return `Succeeded` or `Failed`. For more information, see
    # [AppSpec 'hooks' Section for an Lambda
    # Deployment](https://docs.aws.amazon.com/codedeploy/latest/userguide/reference-appspec-file-structure-hooks.html#appspec-hooks-lambda)
    # and [AppSpec 'hooks' Section for an Amazon ECS
    # Deployment](https://docs.aws.amazon.com/codedeploy/latest/userguide/reference-appspec-file-structure-hooks.html#appspec-hooks-ecs).
    cbor_operation put_lifecycle_event_hook_execution_status, "PutLifecycleEventHookExecutionStatus", ::AWS::CodeDeploy::PutLifecycleEventHookExecutionStatusRequest, ::AWS::CodeDeploy::PutLifecycleEventHookExecutionStatusResponse,
      errors: [DeploymentDoesNotExistException, DeploymentIdRequiredException, InvalidDeploymentIdException, InvalidLifecycleEventHookExecutionIdException, InvalidLifecycleEventHookExecutionStatusException, LifecycleEventAlreadyCompletedException, UnsupportedActionForDeploymentTypeException]

    # Registers with CodeDeploy a revision for the specified application.
    cbor_operation register_application_revision, "RegisterApplicationRevision", ::AWS::CodeDeploy::RegisterApplicationRevisionRequest, nil, return_type: Nil,
      errors: [ApplicationDoesNotExistException, ApplicationNameRequiredException, DescriptionTooLongException, InvalidApplicationNameException, InvalidRevisionException, RevisionRequiredException]

    # Registers an on-premises instance.
    #
    # **Note:**
    #
    # Only one IAM ARN (an IAM session ARN or IAM user ARN) is supported in
    # the request. You cannot use both.
    cbor_operation register_on_premises_instance, "RegisterOnPremisesInstance", ::AWS::CodeDeploy::RegisterOnPremisesInstanceRequest, nil, return_type: Nil,
      errors: [IamArnRequiredException, IamSessionArnAlreadyRegisteredException, IamUserArnAlreadyRegisteredException, IamUserArnRequiredException, InstanceNameAlreadyRegisteredException, InstanceNameRequiredException, InvalidIamSessionArnException, InvalidIamUserArnException, InvalidInstanceNameException, MultipleIamArnsProvidedException]

    # Removes one or more tags from one or more on-premises instances.
    cbor_operation remove_tags_from_on_premises_instances, "RemoveTagsFromOnPremisesInstances", ::AWS::CodeDeploy::RemoveTagsFromOnPremisesInstancesRequest, nil, return_type: Nil,
      errors: [InstanceLimitExceededException, InstanceNameRequiredException, InstanceNotRegisteredException, InvalidInstanceNameException, InvalidTagException, TagLimitExceededException, TagRequiredException]

    # **Deprecated.** This operation is deprecated, use ContinueDeployment
    # with DeploymentWaitType instead.
    #
    # In a blue/green deployment, overrides any specified wait time and
    # starts terminating instances immediately after the traffic routing is
    # complete.
    @[Deprecated("This operation is deprecated, use ContinueDeployment with DeploymentWaitType instead.")]
    cbor_operation skip_wait_time_for_instance_termination, "SkipWaitTimeForInstanceTermination", ::AWS::CodeDeploy::SkipWaitTimeForInstanceTerminationRequest, nil, return_type: Nil,
      errors: [DeploymentAlreadyCompletedException, DeploymentDoesNotExistException, DeploymentIdRequiredException, DeploymentNotStartedException, InvalidDeploymentIdException, UnsupportedActionForDeploymentTypeException]

    # Attempts to stop an ongoing deployment, or a deployment that is
    # waiting to start.
    cbor_operation stop_deployment, "StopDeployment", ::AWS::CodeDeploy::StopDeploymentRequest, ::AWS::CodeDeploy::StopDeploymentResponse,
      errors: [DeploymentAlreadyCompletedException, DeploymentDoesNotExistException, DeploymentGroupDoesNotExistException, DeploymentIdRequiredException, InvalidDeploymentIdException, UnsupportedActionForDeploymentTypeException]

    # Associates the list of tags in the input `Tags` parameter with the
    # resource identified by the `ResourceArn` input parameter.
    cbor_operation tag_resource, "TagResource", ::AWS::CodeDeploy::TagResourceRequest, ::AWS::CodeDeploy::TagResourceResponse,
      errors: [ApplicationDoesNotExistException, ArnNotSupportedException, DeploymentConfigDoesNotExistException, DeploymentGroupDoesNotExistException, InvalidArnException, InvalidTagsToAddException, ResourceArnRequiredException, TagRequiredException]

    # Disassociates a resource from a list of tags. The resource is
    # identified by the `ResourceArn` input parameter. The tags are
    # identified by the list of keys in the `TagKeys` input parameter.
    cbor_operation untag_resource, "UntagResource", ::AWS::CodeDeploy::UntagResourceRequest, ::AWS::CodeDeploy::UntagResourceResponse,
      errors: [ApplicationDoesNotExistException, ArnNotSupportedException, DeploymentConfigDoesNotExistException, DeploymentGroupDoesNotExistException, InvalidArnException, InvalidTagsToAddException, ResourceArnRequiredException, TagRequiredException]

    # Changes the name of an application.
    cbor_operation update_application, "UpdateApplication", ::AWS::CodeDeploy::UpdateApplicationRequest, nil, return_type: Nil,
      errors: [ApplicationAlreadyExistsException, ApplicationDoesNotExistException, ApplicationNameRequiredException, InvalidApplicationNameException]

    # Changes information about a deployment group.
    cbor_operation update_deployment_group, "UpdateDeploymentGroup", ::AWS::CodeDeploy::UpdateDeploymentGroupRequest, ::AWS::CodeDeploy::UpdateDeploymentGroupResponse,
      errors: [AlarmsLimitExceededException, ApplicationDoesNotExistException, ApplicationNameRequiredException, DeploymentConfigDoesNotExistException, DeploymentGroupAlreadyExistsException, DeploymentGroupDoesNotExistException, DeploymentGroupNameRequiredException, ECSServiceMappingLimitExceededException, InvalidAlarmConfigException, InvalidApplicationNameException, InvalidAutoRollbackConfigException, InvalidAutoScalingGroupException, InvalidAutoScalingGroupProcessToSuspendException, InvalidBlueGreenDeploymentConfigurationException, InvalidDeploymentConfigNameException, InvalidDeploymentGroupNameException, InvalidDeploymentStyleException, InvalidEC2TagCombinationException, InvalidEC2TagException, InvalidECSServiceException, InvalidInputException, InvalidLoadBalancerInfoException, InvalidOnPremisesTagCombinationException, InvalidRoleException, InvalidTagException, InvalidTargetGroupPairException, InvalidTrafficRoutingConfigurationException, InvalidTriggerConfigException, LifecycleHookLimitExceededException, TagSetListLimitExceededException, ThrottlingException, TriggerTargetsLimitExceededException]

    def list_application_revisions_pages(input : ListApplicationRevisionsRequest) : ::Iterator(ListApplicationRevisionsResponse)
      Paginators::ListApplicationRevisions.new(self, input)
    end

    define_kwargs_overload(:list_application_revisions_pages, ListApplicationRevisionsRequest, ::Iterator(ListApplicationRevisionsResponse))

    def list_application_revisions_each_item(input : ListApplicationRevisionsRequest) : ::Iterator(RevisionLocation)
      list_application_revisions_pages(input).flat_map do |page|
        page.revisions || ::Array(RevisionLocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_revisions_each_item, ListApplicationRevisionsRequest, ::Iterator(RevisionLocation))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(::String)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(::String))

    def list_deployment_configs_pages(input : ListDeploymentConfigsRequest) : ::Iterator(ListDeploymentConfigsResponse)
      Paginators::ListDeploymentConfigs.new(self, input)
    end

    define_kwargs_overload(:list_deployment_configs_pages, ListDeploymentConfigsRequest, ::Iterator(ListDeploymentConfigsResponse))

    def list_deployment_configs_each_item(input : ListDeploymentConfigsRequest) : ::Iterator(::String)
      list_deployment_configs_pages(input).flat_map do |page|
        page.deployment_configs_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_configs_each_item, ListDeploymentConfigsRequest, ::Iterator(::String))

    def list_deployment_groups_pages(input : ListDeploymentGroupsRequest) : ::Iterator(ListDeploymentGroupsResponse)
      Paginators::ListDeploymentGroups.new(self, input)
    end

    define_kwargs_overload(:list_deployment_groups_pages, ListDeploymentGroupsRequest, ::Iterator(ListDeploymentGroupsResponse))

    def list_deployment_groups_each_item(input : ListDeploymentGroupsRequest) : ::Iterator(::String)
      list_deployment_groups_pages(input).flat_map do |page|
        page.deployment_groups || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_groups_each_item, ListDeploymentGroupsRequest, ::Iterator(::String))

    def list_deployment_instances_pages(input : ListDeploymentInstancesRequest) : ::Iterator(ListDeploymentInstancesResponse)
      Paginators::ListDeploymentInstances.new(self, input)
    end

    define_kwargs_overload(:list_deployment_instances_pages, ListDeploymentInstancesRequest, ::Iterator(ListDeploymentInstancesResponse))

    def list_deployment_instances_each_item(input : ListDeploymentInstancesRequest) : ::Iterator(::String)
      list_deployment_instances_pages(input).flat_map do |page|
        page.instances_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_instances_each_item, ListDeploymentInstancesRequest, ::Iterator(::String))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(::String)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(::String))

    def wait_until_deployment_successful(input : GetDeploymentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetDeploymentResponse
      AWS::Waiters.poll(
        waiter_name: "DeploymentSuccessful",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetDeploymentResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_deployment(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.deployment_info).try(&.status).try { |__v| __v.to_s == "Succeeded" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.deployment_info).try(&.status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.deployment_info).try(&.status).try { |__v| __v.to_s == "Stopped" }))))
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
      end.as(GetDeploymentResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_deployment_successful, GetDeploymentRequest, GetDeploymentResponse)
    OPERATIONS = {
      {name: :add_tags_to_on_premises_instances, input: AddTagsToOnPremisesInstancesRequest, output: Nil, kind: :request},
      {name: :batch_get_application_revisions, input: BatchGetApplicationRevisionsRequest, output: BatchGetApplicationRevisionsResponse, kind: :request},
      {name: :batch_get_applications, input: BatchGetApplicationsRequest, output: BatchGetApplicationsResponse, kind: :request},
      {name: :batch_get_deployment_groups, input: BatchGetDeploymentGroupsRequest, output: BatchGetDeploymentGroupsResponse, kind: :request},
      {name: :batch_get_deployment_instances, input: BatchGetDeploymentInstancesRequest, output: BatchGetDeploymentInstancesResponse, kind: :request},
      {name: :batch_get_deployments, input: BatchGetDeploymentsRequest, output: BatchGetDeploymentsResponse, kind: :request},
      {name: :batch_get_deployment_targets, input: BatchGetDeploymentTargetsRequest, output: BatchGetDeploymentTargetsResponse, kind: :request},
      {name: :batch_get_on_premises_instances, input: BatchGetOnPremisesInstancesRequest, output: BatchGetOnPremisesInstancesResponse, kind: :request},
      {name: :continue_deployment, input: ContinueDeploymentRequest, output: Nil, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :create_deployment_config, input: CreateDeploymentConfigRequest, output: CreateDeploymentConfigResponse, kind: :request},
      {name: :create_deployment_group, input: CreateDeploymentGroupRequest, output: CreateDeploymentGroupResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: Nil, kind: :request},
      {name: :delete_deployment_config, input: DeleteDeploymentConfigRequest, output: Nil, kind: :request},
      {name: :delete_deployment_group, input: DeleteDeploymentGroupRequest, output: DeleteDeploymentGroupResponse, kind: :request},
      {name: :delete_git_hub_account_token, input: DeleteGitHubAccountTokenRequest, output: DeleteGitHubAccountTokenResponse, kind: :request},
      {name: :delete_resources_by_external_id, input: DeleteResourcesByExternalIdRequest, output: DeleteResourcesByExternalIdResponse, kind: :request},
      {name: :deregister_on_premises_instance, input: DeregisterOnPremisesInstanceRequest, output: Nil, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_application_revision, input: GetApplicationRevisionRequest, output: GetApplicationRevisionResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :get_deployment_config, input: GetDeploymentConfigRequest, output: GetDeploymentConfigResponse, kind: :request},
      {name: :get_deployment_group, input: GetDeploymentGroupRequest, output: GetDeploymentGroupResponse, kind: :request},
      {name: :get_deployment_instance, input: GetDeploymentInstanceRequest, output: GetDeploymentInstanceResponse, kind: :request},
      {name: :get_deployment_target, input: GetDeploymentTargetRequest, output: GetDeploymentTargetResponse, kind: :request},
      {name: :get_on_premises_instance, input: GetOnPremisesInstanceRequest, output: GetOnPremisesInstanceResponse, kind: :request},
      {name: :list_application_revisions, input: ListApplicationRevisionsRequest, output: ListApplicationRevisionsResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_deployment_configs, input: ListDeploymentConfigsRequest, output: ListDeploymentConfigsResponse, kind: :request},
      {name: :list_deployment_groups, input: ListDeploymentGroupsRequest, output: ListDeploymentGroupsResponse, kind: :request},
      {name: :list_deployment_instances, input: ListDeploymentInstancesRequest, output: ListDeploymentInstancesResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :list_deployment_targets, input: ListDeploymentTargetsRequest, output: ListDeploymentTargetsResponse, kind: :request},
      {name: :list_git_hub_account_token_names, input: ListGitHubAccountTokenNamesRequest, output: ListGitHubAccountTokenNamesResponse, kind: :request},
      {name: :list_on_premises_instances, input: ListOnPremisesInstancesRequest, output: ListOnPremisesInstancesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_lifecycle_event_hook_execution_status, input: PutLifecycleEventHookExecutionStatusRequest, output: PutLifecycleEventHookExecutionStatusResponse, kind: :request},
      {name: :register_application_revision, input: RegisterApplicationRevisionRequest, output: Nil, kind: :request},
      {name: :register_on_premises_instance, input: RegisterOnPremisesInstanceRequest, output: Nil, kind: :request},
      {name: :remove_tags_from_on_premises_instances, input: RemoveTagsFromOnPremisesInstancesRequest, output: Nil, kind: :request},
      {name: :skip_wait_time_for_instance_termination, input: SkipWaitTimeForInstanceTerminationRequest, output: Nil, kind: :request},
      {name: :stop_deployment, input: StopDeploymentRequest, output: StopDeploymentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: Nil, kind: :request},
      {name: :update_deployment_group, input: UpdateDeploymentGroupRequest, output: UpdateDeploymentGroupResponse, kind: :request},
    }
  end
end
