require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeDeploy
  # Represents the input of, and adds tags to, an on-premises instance
  # operation.
  class AddTagsToOnPremisesInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key-value pairs to add to the on-premises instances.
    #
    # Keys and values are both required. Keys cannot be null or empty
    # strings. Value-only tags are not allowed.
    member tags : ::Array(AWS::CodeDeploy::Tag), "tags", required: true

    # **Required.**
    # The names of the on-premises instances to which to add tags.
    member instance_names : ::Array(::String), "instanceNames", required: true

    define_shape_methods
  end

  # Information about an alarm.
  class Alarm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the alarm. Maximum length is 255 characters. Each alarm
    # name can be used only once in a list of alarms.
    member name : ::String, "name"

    define_shape_methods
  end

  # Information about alarms associated with a deployment or deployment
  # group.
  class AlarmConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the alarm configuration is enabled.
    member enabled : ::Bool, "enabled", default: false

    # Indicates whether a deployment should continue if information about
    # the current state of alarms cannot be retrieved from Amazon
    # CloudWatch. The default value is false.
    #
    # - `true`: The deployment proceeds even if alarm status information
    #   can't be retrieved from Amazon CloudWatch.
    # - `false`: The deployment stops if alarm status information can't be
    #   retrieved from Amazon CloudWatch.
    member ignore_poll_alarm_failure : ::Bool, "ignorePollAlarmFailure", default: false

    # A list of alarms configured for the deployment or deployment group. A
    # maximum of 10 alarms can be added.
    member alarms : ::Array(AWS::CodeDeploy::Alarm), "alarms"

    define_shape_methods
  end

  struct AlarmsLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of alarms for a deployment group (10) was exceeded.
  class AlarmsLimitExceededException < ServiceError
    cbor_error AlarmsLimitExceededExceptionPayload, message: message
  end

  # A revision for an Lambda or Amazon ECS deployment that is a
  # YAML-formatted or JSON-formatted string. For Lambda and Amazon ECS
  # deployments, the revision is the same as the AppSpec file. This method
  # replaces the deprecated `RawString` data type.
  class AppSpecContent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The YAML-formatted or JSON-formatted revision string.
    #
    # For an Lambda deployment, the content includes a Lambda function name,
    # the alias for its original version, and the alias for its replacement
    # version. The deployment shifts traffic from the original version of
    # the Lambda function to the replacement version.
    #
    # For an Amazon ECS deployment, the content includes the task name,
    # information about the load balancer that serves traffic to the
    # container, and more.
    #
    # For both types of deployments, the content can specify Lambda
    # functions that run at specified hooks, such as `BeforeInstall`, during
    # a deployment.
    member content : ::String, "content"

    # The SHA256 hash value of the revision content.
    member sha256 : ::String, "sha256"

    define_shape_methods
  end

  struct ApplicationAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An application with the specified name with the user or Amazon Web
  # Services account already exists.
  class ApplicationAlreadyExistsException < ServiceError
    cbor_error ApplicationAlreadyExistsExceptionPayload, message: message
  end

  struct ApplicationDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The application does not exist with the user or Amazon Web Services
  # account.
  class ApplicationDoesNotExistException < ServiceError
    cbor_error ApplicationDoesNotExistExceptionPayload, message: message
  end

  # Information about an application.
  class ApplicationInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application ID.
    member application_id : ::String, "applicationId"

    # The application name.
    member application_name : ::String, "applicationName"

    # The time at which the application was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # True if the user has authenticated with GitHub for the specified
    # application. Otherwise, false.
    member linked_to_git_hub : ::Bool, "linkedToGitHub", default: false

    # The name for a connection to a GitHub account.
    member git_hub_account_name : ::String, "gitHubAccountName"

    # The destination platform type for deployment of the application
    # (`Lambda` or `Server`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    define_shape_methods
  end

  struct ApplicationLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # More applications were attempted to be created than are allowed.
  class ApplicationLimitExceededException < ServiceError
    cbor_error ApplicationLimitExceededExceptionPayload, message: message
  end

  struct ApplicationNameRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The minimum number of required application names was not specified.
  class ApplicationNameRequiredException < ServiceError
    cbor_error ApplicationNameRequiredExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::ApplicationRevisionSortBy, ApplicationRevisionSortBy,
    {RegisterTime, "registerTime", ""},
    {FirstUsedTime, "firstUsedTime", ""},
    {LastUsedTime, "lastUsedTime", ""},
  )

  struct ArnNotSupportedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified ARN is not supported. For example, it might be an ARN for
  # a resource that is not expected.
  class ArnNotSupportedException < ServiceError
    cbor_error ArnNotSupportedExceptionPayload, message: message
  end

  # Information about a configuration for automatically rolling back to a
  # previous version of an application revision when a deployment is not
  # completed successfully.
  class AutoRollbackConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether a defined automatic rollback configuration is
    # currently enabled.
    member enabled : ::Bool, "enabled", default: false

    # The event type or types that trigger a rollback.
    member events : ::Array((AWS::CodeDeploy::AutoRollbackEvent | ::String)), "events", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::AutoRollbackEvent)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::AutoRollbackEvent, AutoRollbackEvent,
    {DeploymentFailure, "DEPLOYMENT_FAILURE", ""},
    {DeploymentStopOnAlarm, "DEPLOYMENT_STOP_ON_ALARM", ""},
    {DeploymentStopOnRequest, "DEPLOYMENT_STOP_ON_REQUEST", ""},
  )

  # Information about an Auto Scaling group.
  class AutoScalingGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Auto Scaling group name.
    member name : ::String, "name"

    # The name of the launch hook that CodeDeploy installed into the Auto
    # Scaling group.
    #
    # For more information about the launch hook, see [How Amazon EC2 Auto
    # Scaling works with
    # CodeDeploy](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html#integrations-aws-auto-scaling-behaviors)
    # in the *CodeDeploy User Guide*.
    member hook : ::String, "hook"

    # The name of the termination hook that CodeDeploy installed into the
    # Auto Scaling group.
    #
    # For more information about the termination hook, see [Enabling
    # termination deployments during Auto Scaling scale-in
    # events](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html#integrations-aws-auto-scaling-behaviors-hook-enable)
    # in the *CodeDeploy User Guide*.
    member termination_hook : ::String, "terminationHook"

    define_shape_methods
  end

  # An Amazon EC2 Auto Scaling process that CodeDeploy can suspend during an
  # in-place deployment. Valid values are `Terminate`, `AZRebalance`,
  # `InstanceRefresh`, and `ScheduledActions`.
  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::AutoScalingGroupProcess, AutoScalingGroupProcess,
    {Terminate, "Terminate", ""},
    {AzRebalance, "AZRebalance", ""},
    {InstanceRefresh, "InstanceRefresh", ""},
    {ScheduledActions, "ScheduledActions", ""},
  )

  # Represents the input of a `BatchGetApplicationRevisions` operation.
  class BatchGetApplicationRevisionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application about which to get revision
    # information.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # An array of `RevisionLocation` objects that specify information to get
    # about the application revisions, including type and location. The
    # maximum number of `RevisionLocation` objects you can specify is 25.
    member revisions : ::Array(AWS::CodeDeploy::RevisionLocation), "revisions", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetApplicationRevisions` operation.
  class BatchGetApplicationRevisionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the application that corresponds to the revisions.
    member application_name : ::String, "applicationName"

    # Information about errors that might have occurred during the API call.
    member error_message : ::String, "errorMessage"

    # Additional information about the revisions, including the type and
    # location.
    member revisions : ::Array(AWS::CodeDeploy::RevisionInfo), "revisions"

    define_shape_methods
  end

  # Represents the input of a `BatchGetApplications` operation.
  class BatchGetApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of application names separated by spaces. The maximum number of
    # application names you can specify is 100.
    member application_names : ::Array(::String), "applicationNames", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetApplications` operation.
  class BatchGetApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the applications.
    member applications_info : ::Array(AWS::CodeDeploy::ApplicationInfo), "applicationsInfo"

    define_shape_methods
  end

  # Represents the input of a `BatchGetDeploymentGroups` operation.
  class BatchGetDeploymentGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the applicable
    # user or Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The names of the deployment groups.
    member deployment_group_names : ::Array(::String), "deploymentGroupNames", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetDeploymentGroups` operation.
  class BatchGetDeploymentGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deployment groups.
    member deployment_groups_info : ::Array(AWS::CodeDeploy::DeploymentGroupInfo), "deploymentGroupsInfo"

    # Information about errors that might have occurred during the API call.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Represents the input of a `BatchGetDeploymentInstances` operation.
  class BatchGetDeploymentInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique IDs of instances used in the deployment. The maximum number
    # of instance IDs you can specify is 25.
    member instance_ids : ::Array(::String), "instanceIds", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetDeploymentInstances` operation.
  class BatchGetDeploymentInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the instance.
    member instances_summary : ::Array(AWS::CodeDeploy::InstanceSummary), "instancesSummary"

    # Information about errors that might have occurred during the API call.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class BatchGetDeploymentTargetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique IDs of the deployment targets. The compute platform of the
    # deployment determines the type of the targets and their formats. The
    # maximum number of deployment target IDs you can specify is 25.
    #
    # - For deployments that use the EC2/On-premises compute platform, the
    #   target IDs are Amazon EC2 or on-premises instances IDs, and their
    #   target type is `instanceTarget`.
    # - For deployments that use the Lambda compute platform, the target IDs
    #   are the names of Lambda functions, and their target type is
    #   `instanceTarget`.
    # - For deployments that use the Amazon ECS compute platform, the target
    #   IDs are pairs of Amazon ECS clusters and services specified using
    #   the format `:`. Their target type is `ecsTarget`.
    # - For deployments that are deployed with CloudFormation, the target
    #   IDs are CloudFormation stack IDs. Their target type is
    #   `cloudFormationTarget`.
    member target_ids : ::Array(::String), "targetIds", required: true

    define_shape_methods
  end

  class BatchGetDeploymentTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of target objects for a deployment. Each target object contains
    # details about the target, such as its status and lifecycle events. The
    # type of the target objects depends on the deployment' compute
    # platform.
    #
    # - **EC2/On-premises**: Each target object is an Amazon EC2 or
    #   on-premises instance.
    # - **Lambda**: The target object is a specific version of an Lambda
    #   function.
    # - **Amazon ECS**: The target object is an Amazon ECS service.
    # - **CloudFormation**: The target object is an CloudFormation
    #   blue/green deployment.
    member deployment_targets : ::Array(AWS::CodeDeploy::DeploymentTarget), "deploymentTargets"

    define_shape_methods
  end

  # Represents the input of a `BatchGetDeployments` operation.
  class BatchGetDeploymentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of deployment IDs, separated by spaces. The maximum number of
    # deployment IDs you can specify is 25.
    member deployment_ids : ::Array(::String), "deploymentIds", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetDeployments` operation.
  class BatchGetDeploymentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deployments.
    member deployments_info : ::Array(AWS::CodeDeploy::DeploymentInfo), "deploymentsInfo"

    define_shape_methods
  end

  # Represents the input of a `BatchGetOnPremisesInstances` operation.
  class BatchGetOnPremisesInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names of the on-premises instances about which to get information.
    # The maximum number of instance names you can specify is 25.
    member instance_names : ::Array(::String), "instanceNames", required: true

    define_shape_methods
  end

  # Represents the output of a `BatchGetOnPremisesInstances` operation.
  class BatchGetOnPremisesInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the on-premises instances.
    member instance_infos : ::Array(AWS::CodeDeploy::InstanceInfo), "instanceInfos"

    define_shape_methods
  end

  struct BatchLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of names or IDs allowed for this request (100) was
  # exceeded.
  class BatchLimitExceededException < ServiceError
    cbor_error BatchLimitExceededExceptionPayload, message: message
  end

  # Information about blue/green deployment options for a deployment group.
  class BlueGreenDeploymentConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about whether to terminate instances in the original fleet
    # during a blue/green deployment.
    member terminate_blue_instances_on_deployment_success : AWS::CodeDeploy::BlueInstanceTerminationOption, "terminateBlueInstancesOnDeploymentSuccess"

    # Information about the action to take when newly provisioned instances
    # are ready to receive traffic in a blue/green deployment.
    member deployment_ready_option : AWS::CodeDeploy::DeploymentReadyOption, "deploymentReadyOption"

    # Information about how instances are provisioned for a replacement
    # environment in a blue/green deployment.
    member green_fleet_provisioning_option : AWS::CodeDeploy::GreenFleetProvisioningOption, "greenFleetProvisioningOption"

    define_shape_methods
  end

  # Information about whether instances in the original environment are
  # terminated when a blue/green deployment is successful.
  # `BlueInstanceTerminationOption` does not apply to Lambda deployments.
  class BlueInstanceTerminationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action to take on instances in the original environment after a
    # successful blue/green deployment.
    #
    # - `TERMINATE`: Instances are terminated after a specified wait time.
    # - `KEEP_ALIVE`: Instances are left running after they are deregistered
    #   from the load balancer and removed from the deployment group.
    member action : (AWS::CodeDeploy::InstanceAction | ::String), "action", converter: AWS::CodeDeploy::Converters::InstanceAction

    # For an Amazon EC2 deployment, the number of minutes to wait after a
    # successful blue/green deployment before terminating instances from the
    # original environment.
    #
    # For an Amazon ECS deployment, the number of minutes before deleting
    # the original (blue) task set. During an Amazon ECS deployment,
    # CodeDeploy shifts traffic from the original (blue) task set to a
    # replacement (green) task set.
    #
    # The maximum setting is 2880 minutes (2 days).
    member termination_wait_time_in_minutes : ::Int32, "terminationWaitTimeInMinutes", default: 0

    define_shape_methods
  end

  struct BucketNameFilterRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A bucket name is required, but was not provided.
  class BucketNameFilterRequiredException < ServiceError
    cbor_error BucketNameFilterRequiredExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::BundleType, BundleType,
    {Tar, "tar", ""},
    {TarGZip, "tgz", ""},
    {Zip, "zip", ""},
    {Yaml, "YAML", ""},
    {Json, "JSON", ""},
  )

  # Information about the target to be updated by an CloudFormation
  # blue/green deployment. This target type is used for all deployments
  # initiated by a CloudFormation stack update.
  class CloudFormationTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of an CloudFormation blue/green deployment.
    member deployment_id : ::String, "deploymentId"

    # The unique ID of a deployment target that has a type
    # of `CloudFormationTarget`.
    member target_id : ::String, "targetId"

    # The date and time when the target application was updated by an
    # CloudFormation blue/green deployment.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle events of the CloudFormation blue/green deployment to
    # this target application.
    member lifecycle_events : ::Array(AWS::CodeDeploy::LifecycleEvent), "lifecycleEvents"

    # The status of an CloudFormation blue/green deployment's target
    # application.
    member status : (AWS::CodeDeploy::TargetStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::TargetStatus

    # The resource type for the CloudFormation blue/green deployment.
    member resource_type : ::String, "resourceType"

    # The percentage of production traffic that the target version of an
    # CloudFormation blue/green deployment receives.
    member target_version_weight : ::Float64, "targetVersionWeight", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::ComputePlatform, ComputePlatform,
    {Server, "Server", ""},
    {Lambda, "Lambda", ""},
    {Ecs, "ECS", ""},
  )

  class ContinueDeploymentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a blue/green deployment for which you want to start
    # rerouting traffic to the replacement environment.
    member deployment_id : ::String, "deploymentId"

    # The status of the deployment's waiting period. `READY_WAIT` indicates
    # that the deployment is ready to start shifting traffic.
    # `TERMINATION_WAIT` indicates that the traffic is shifted, but the
    # original target is not terminated.
    member deployment_wait_type : (AWS::CodeDeploy::DeploymentWaitType | ::String), "deploymentWaitType", converter: AWS::CodeDeploy::Converters::DeploymentWaitType

    define_shape_methods
  end

  # Represents the input of a `CreateApplication` operation.
  class CreateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application. This name must be unique with the
    # applicable user or Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # The destination platform type for the deployment (`Lambda`, `Server`,
    # or `ECS`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    # The metadata that you apply to CodeDeploy applications to help you
    # organize and categorize them. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Array(AWS::CodeDeploy::Tag), "tags"

    define_shape_methods
  end

  # Represents the output of a `CreateApplication` operation.
  class CreateApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique application ID.
    member application_id : ::String, "applicationId"

    define_shape_methods
  end

  # Represents the input of a `CreateDeploymentConfig` operation.
  class CreateDeploymentConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the deployment configuration to create.
    member deployment_config_name : ::String, "deploymentConfigName", required: true

    # The minimum number of healthy instances that should be available at
    # any time during the deployment. There are two parameters expected in
    # the input: type and value.
    #
    # The type parameter takes either of the following values:
    #
    # - HOST_COUNT: The value parameter represents the minimum number of
    #   healthy instances as an absolute value.
    # - FLEET_PERCENT: The value parameter represents the minimum number of
    #   healthy instances as a percentage of the total number of instances
    #   in the deployment. If you specify FLEET_PERCENT, at the start of the
    #   deployment, CodeDeploy converts the percentage to the equivalent
    #   number of instances and rounds up fractional instances.
    #
    # The value parameter takes an integer.
    #
    # For example, to set a minimum of 95% healthy instance, specify a type
    # of FLEET_PERCENT and a value of 95.
    member minimum_healthy_hosts : AWS::CodeDeploy::MinimumHealthyHosts, "minimumHealthyHosts"

    # The configuration that specifies how the deployment traffic is routed.
    member traffic_routing_config : AWS::CodeDeploy::TrafficRoutingConfig, "trafficRoutingConfig"

    # The destination platform type for the deployment (`Lambda`, `Server`,
    # or `ECS`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    # Configure the `ZonalConfig` object if you want CodeDeploy to deploy
    # your application to one [Availability
    # Zone](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html#concepts-availability-zones)
    # at a time, within an Amazon Web Services Region.
    #
    # For more information about the zonal configuration feature, see [zonal
    # configuration](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations-create.html#zonal-config)
    # in the *CodeDeploy User Guide*.
    member zonal_config : AWS::CodeDeploy::ZonalConfig, "zonalConfig"

    define_shape_methods
  end

  # Represents the output of a `CreateDeploymentConfig` operation.
  class CreateDeploymentConfigResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique deployment configuration ID.
    member deployment_config_id : ::String, "deploymentConfigId"

    define_shape_methods
  end

  # Represents the input of a `CreateDeploymentGroup` operation.
  class CreateDeploymentGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of a new deployment group for the specified application.
    member deployment_group_name : ::String, "deploymentGroupName", required: true

    # If specified, the deployment configuration name can be either one of
    # the predefined configurations provided with CodeDeploy or a custom
    # deployment configuration that you create by calling the create
    # deployment configuration operation.
    #
    # `CodeDeployDefault.OneAtATime` is the default deployment
    # configuration. It is used if a configuration isn't specified for the
    # deployment or deployment group.
    #
    # For more information about the predefined deployment configurations in
    # CodeDeploy, see [Working with Deployment Configurations in
    # CodeDeploy](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations.html)
    # in the *CodeDeploy User Guide*.
    member deployment_config_name : ::String, "deploymentConfigName"

    # The Amazon EC2 tags on which to filter. The deployment group includes
    # Amazon EC2 instances with any of the specified tags. Cannot be used in
    # the same call as ec2TagSet.
    member ec2_tag_filters : ::Array(AWS::CodeDeploy::EC2TagFilter), "ec2TagFilters"

    # The on-premises instance tags on which to filter. The deployment group
    # includes on-premises instances with any of the specified tags. Cannot
    # be used in the same call as `OnPremisesTagSet`.
    member on_premises_instance_tag_filters : ::Array(AWS::CodeDeploy::TagFilter), "onPremisesInstanceTagFilters"

    # A list of associated Amazon EC2 Auto Scaling groups.
    member auto_scaling_groups : ::Array(::String), "autoScalingGroups"

    # **Required.**
    # A service role Amazon Resource Name (ARN) that allows CodeDeploy to
    # act on the user's behalf when interacting with Amazon Web Services
    # services.
    member service_role_arn : ::String, "serviceRoleArn", required: true

    # Information about triggers to create when the deployment group is
    # created. For examples, see [Create a Trigger for an CodeDeploy
    # Event](https://docs.aws.amazon.com/codedeploy/latest/userguide/how-to-notify-sns.html)
    # in the *CodeDeploy User Guide*.
    member trigger_configurations : ::Array(AWS::CodeDeploy::TriggerConfig), "triggerConfigurations"

    # Information to add about Amazon CloudWatch alarms when the deployment
    # group is created.
    member alarm_configuration : AWS::CodeDeploy::AlarmConfiguration, "alarmConfiguration"

    # Configuration information for an automatic rollback that is added when
    # a deployment group is created.
    member auto_rollback_configuration : AWS::CodeDeploy::AutoRollbackConfiguration, "autoRollbackConfiguration"

    # Indicates what happens when new Amazon EC2 instances are launched
    # mid-deployment and do not receive the deployed application revision.
    #
    # If this option is set to `UPDATE` or is unspecified, CodeDeploy
    # initiates one or more 'auto-update outdated instances' deployments to
    # apply the deployed application revision to the new Amazon EC2
    # instances.
    #
    # If this option is set to `IGNORE`, CodeDeploy does not initiate a
    # deployment to update the new Amazon EC2 instances. This may result in
    # instances having different revisions.
    member outdated_instances_strategy : (AWS::CodeDeploy::OutdatedInstancesStrategy | ::String), "outdatedInstancesStrategy", converter: AWS::CodeDeploy::Converters::OutdatedInstancesStrategy

    # Information about the type of deployment, in-place or blue/green, that
    # you want to run and whether to route deployment traffic behind a load
    # balancer.
    member deployment_style : AWS::CodeDeploy::DeploymentStyle, "deploymentStyle"

    # Information about blue/green deployment options for a deployment
    # group.
    member blue_green_deployment_configuration : AWS::CodeDeploy::BlueGreenDeploymentConfiguration, "blueGreenDeploymentConfiguration"

    # Information about the load balancer used in a deployment.
    member load_balancer_info : AWS::CodeDeploy::LoadBalancerInfo, "loadBalancerInfo"

    # Information about groups of tags applied to Amazon EC2 instances. The
    # deployment group includes only Amazon EC2 instances identified by all
    # the tag groups. Cannot be used in the same call as `ec2TagFilters`.
    member ec2_tag_set : AWS::CodeDeploy::EC2TagSet, "ec2TagSet"

    # The target Amazon ECS services in the deployment group. This applies
    # only to deployment groups that use the Amazon ECS compute platform. A
    # target Amazon ECS service is specified as an Amazon ECS cluster and
    # service name pair using the format `:`.
    member ecs_services : ::Array(AWS::CodeDeploy::ECSService), "ecsServices"

    # Information about groups of tags applied to on-premises instances. The
    # deployment group includes only on-premises instances identified by all
    # of the tag groups. Cannot be used in the same call as
    # `onPremisesInstanceTagFilters`.
    member on_premises_tag_set : AWS::CodeDeploy::OnPremisesTagSet, "onPremisesTagSet"

    # The metadata that you apply to CodeDeploy deployment groups to help
    # you organize and categorize them. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Array(AWS::CodeDeploy::Tag), "tags"

    member ec2_deployment_options : AWS::CodeDeploy::EC2DeploymentOptions, "ec2DeploymentOptions"

    # Information about deployment queuing for the deployment group.
    member deployment_queue : AWS::CodeDeploy::DeploymentQueue, "deploymentQueue"

    # This parameter only applies if you are using CodeDeploy with Amazon
    # EC2 Auto Scaling. For more information, see [Integrating CodeDeploy
    # with Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html)
    # in the *CodeDeploy User Guide*.
    #
    # Set `terminationHookEnabled` to `true` to have CodeDeploy install a
    # termination hook into your Auto Scaling group when you create a
    # deployment group. When this hook is installed, CodeDeploy will perform
    # termination deployments.
    #
    # For information about termination deployments, see [Enabling
    # termination deployments during Auto Scaling scale-in
    # events](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html#integrations-aws-auto-scaling-behaviors-hook-enable)
    # in the *CodeDeploy User Guide*.
    #
    # For more information about Auto Scaling scale-in events, see the
    # [Scale
    # in](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-lifecycle.html#as-lifecycle-scale-in)
    # topic in the *Amazon EC2 Auto Scaling User Guide*.
    member termination_hook_enabled : ::Bool, "terminationHookEnabled"

    define_shape_methods
  end

  # Represents the output of a `CreateDeploymentGroup` operation.
  class CreateDeploymentGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique deployment group ID.
    member deployment_group_id : ::String, "deploymentGroupId"

    define_shape_methods
  end

  # Represents the input of a `CreateDeployment` operation.
  class CreateDeploymentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # The name of the deployment group.
    member deployment_group_name : ::String, "deploymentGroupName"

    # The type and location of the revision to deploy.
    member revision : AWS::CodeDeploy::RevisionLocation, "revision"

    # The name of a deployment configuration associated with the user or
    # Amazon Web Services account.
    #
    # If not specified, the value configured in the deployment group is used
    # as the default. If the deployment group does not have a deployment
    # configuration associated with it, `CodeDeployDefault`.`OneAtATime` is
    # used by default.
    member deployment_config_name : ::String, "deploymentConfigName"

    # A comment about the deployment.
    member description : ::String, "description"

    # If true, then if an `ApplicationStop`, `BeforeBlockTraffic`, or
    # `AfterBlockTraffic` deployment lifecycle event to an instance fails,
    # then the deployment continues to the next deployment lifecycle event.
    # For example, if `ApplicationStop` fails, the deployment continues with
    # `DownloadBundle`. If `BeforeBlockTraffic` fails, the deployment
    # continues with `BlockTraffic`. If `AfterBlockTraffic` fails, the
    # deployment continues with `ApplicationStop`.
    #
    # If false or not specified, then if a lifecycle event fails during a
    # deployment to an instance, that deployment fails. If deployment to
    # that instance is part of an overall deployment and the number of
    # healthy hosts is not less than the minimum number of healthy hosts,
    # then a deployment to the next instance is attempted.
    #
    # During a deployment, the CodeDeploy agent runs the scripts specified
    # for `ApplicationStop`, `BeforeBlockTraffic`, and `AfterBlockTraffic`
    # in the AppSpec file from the previous successful deployment. (All
    # other scripts are run from the AppSpec file in the current
    # deployment.) If one of these scripts contains an error and does not
    # run successfully, the deployment can fail.
    #
    # If the cause of the failure is a script from the last successful
    # deployment that will never run successfully, create a new deployment
    # and use `ignoreApplicationStopFailures` to specify that the
    # `ApplicationStop`, `BeforeBlockTraffic`, and `AfterBlockTraffic`
    # failures should be ignored.
    member ignore_application_stop_failures : ::Bool, "ignoreApplicationStopFailures"

    # Information about the instances that belong to the replacement
    # environment in a blue/green deployment.
    member target_instances : AWS::CodeDeploy::TargetInstances, "targetInstances"

    # Configuration information for an automatic rollback that is added when
    # a deployment is created.
    member auto_rollback_configuration : AWS::CodeDeploy::AutoRollbackConfiguration, "autoRollbackConfiguration"

    # Indicates whether to deploy to all instances or only to instances that
    # are not running the latest application revision.
    member update_outdated_instances_only : ::Bool, "updateOutdatedInstancesOnly"

    # Information about how CodeDeploy handles files that already exist in a
    # deployment target location but weren't part of the previous successful
    # deployment.
    #
    # The `fileExistsBehavior` parameter takes any of the following values:
    #
    # - DISALLOW: The deployment fails. This is also the default behavior if
    #   no option is specified.
    # - OVERWRITE: The version of the file from the application revision
    #   currently being deployed replaces the version already on the
    #   instance.
    # - RETAIN: The version of the file already on the instance is kept and
    #   used as part of the new deployment.
    member file_exists_behavior : (AWS::CodeDeploy::FileExistsBehavior | ::String), "fileExistsBehavior", converter: AWS::CodeDeploy::Converters::FileExistsBehavior

    # The type of deployment to create. Valid values are:
    #
    # - `STANDARD`: Deploys the specified revision. This is the default
    #   behavior if `deploymentMode` is not specified.
    # - `RESTART`: Restarts the application on the target instances using
    #   the revision from the deployment group's last successful deployment,
    #   without downloading a new revision. `RESTART` is supported only for
    #   EC2/On-premises in-place deployments. When `deploymentMode` is
    #   `RESTART`, the following apply: The call is rejected for Amazon ECS
    #   and Lambda deployments.
    # - The `revision` parameter (including its `s3Location` and
    #   `gitHubLocation`) must not be specified, and is rejected if
    #   provided. The revision is resolved by the service from the
    #   deployment group's last successful deployment.
    # - The `updateOutdatedInstancesOnly` parameter must not be set to
    #   `true`, and is rejected if provided.
    member deployment_mode : (AWS::CodeDeploy::DeploymentMode | ::String), "deploymentMode", converter: AWS::CodeDeploy::Converters::DeploymentMode

    # Allows you to specify information about alarms associated with a
    # deployment. The alarm configuration that you specify here will
    # override the alarm configuration at the deployment group level.
    # Consider overriding the alarm configuration if you have set up alarms
    # at the deployment group level that are causing deployment failures. In
    # this case, you would call `CreateDeployment` to create a new
    # deployment that uses a previous application revision that is known to
    # work, and set its alarm configuration to turn off alarm polling.
    # Turning off alarm polling ensures that the new deployment proceeds
    # without being blocked by the alarm that was generated by the previous,
    # failed, deployment.
    #
    # **Note:**
    #
    # If you specify an `overrideAlarmConfiguration`, you need the
    # `UpdateDeploymentGroup` IAM permission when calling
    # `CreateDeployment`.
    member override_alarm_configuration : AWS::CodeDeploy::AlarmConfiguration, "overrideAlarmConfiguration"

    member ec2_deployment_options : AWS::CodeDeploy::EC2DeploymentOptions, "ec2DeploymentOptions"

    # The priority of the deployment. Valid values are `NORMAL` and
    # `EXPEDITED`. Values are case-sensitive. If you don't specify a
    # priority, `NORMAL` is used. Any other value is rejected with an
    # `InvalidInputException`.
    #
    # To create an `EXPEDITED` deployment on any deployment group, you need
    # permission for `codedeploy:StopDeployment` on that deployment group,
    # because an expedited deployment can stop a waiting deployment. Without
    # it, the request fails with an `AccessDeniedException`.
    #
    # On a deployment group that uses deployment queuing, an `EXPEDITED`
    # deployment replaces the deployment that is waiting, regardless of who
    # created it. The replaced deployment ends with status `Stopped` and
    # error code `DEPLOYMENT_PREEMPTED`. Rollbacks are never replaced. On
    # other deployment groups, the priority has no effect.
    member priority : (AWS::CodeDeploy::DeploymentPriority | ::String), "priority", converter: AWS::CodeDeploy::Converters::DeploymentPriority

    define_shape_methods
  end

  # Represents the output of a `CreateDeployment` operation.
  class CreateDeploymentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  # Represents the input of a `DeleteApplication` operation.
  class DeleteApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    define_shape_methods
  end

  # Represents the input of a `DeleteDeploymentConfig` operation.
  class DeleteDeploymentConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a deployment configuration associated with the user or
    # Amazon Web Services account.
    member deployment_config_name : ::String, "deploymentConfigName", required: true

    define_shape_methods
  end

  # Represents the input of a `DeleteDeploymentGroup` operation.
  class DeleteDeploymentGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of a deployment group for the specified application.
    member deployment_group_name : ::String, "deploymentGroupName", required: true

    define_shape_methods
  end

  # Represents the output of a `DeleteDeploymentGroup` operation.
  class DeleteDeploymentGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the output contains no data, and the corresponding deployment group
    # contained at least one Auto Scaling group, CodeDeploy successfully
    # removed all corresponding Auto Scaling lifecycle event hooks from the
    # Amazon EC2 instances in the Auto Scaling group. If the output contains
    # data, CodeDeploy could not remove some Auto Scaling lifecycle event
    # hooks from the Amazon EC2 instances in the Auto Scaling group.
    member hooks_not_cleaned_up : ::Array(AWS::CodeDeploy::AutoScalingGroup), "hooksNotCleanedUp"

    define_shape_methods
  end

  # Represents the input of a `DeleteGitHubAccount` operation.
  class DeleteGitHubAccountTokenRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the GitHub account connection to delete.
    member token_name : ::String, "tokenName"

    define_shape_methods
  end

  # Represents the output of a `DeleteGitHubAccountToken` operation.
  class DeleteGitHubAccountTokenResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the GitHub account connection that was deleted.
    member token_name : ::String, "tokenName"

    define_shape_methods
  end

  class DeleteResourcesByExternalIdRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of an external resource (for example, a CloudFormation
    # stack ID) that is linked to one or more CodeDeploy resources.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  class DeleteResourcesByExternalIdResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct DeploymentAlreadyCompletedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment is already complete.
  class DeploymentAlreadyCompletedException < ServiceError
    cbor_error DeploymentAlreadyCompletedExceptionPayload, message: message
  end

  struct DeploymentConfigAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A deployment configuration with the specified name with the user or
  # Amazon Web Services account already exists.
  class DeploymentConfigAlreadyExistsException < ServiceError
    cbor_error DeploymentConfigAlreadyExistsExceptionPayload, message: message
  end

  struct DeploymentConfigDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment configuration does not exist with the user or Amazon Web
  # Services account.
  class DeploymentConfigDoesNotExistException < ServiceError
    cbor_error DeploymentConfigDoesNotExistExceptionPayload, message: message
  end

  struct DeploymentConfigInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment configuration is still in use.
  class DeploymentConfigInUseException < ServiceError
    cbor_error DeploymentConfigInUseExceptionPayload, message: message
  end

  # Information about a deployment configuration.
  class DeploymentConfigInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The deployment configuration ID.
    member deployment_config_id : ::String, "deploymentConfigId"

    # The deployment configuration name.
    member deployment_config_name : ::String, "deploymentConfigName"

    # Information about the number or percentage of minimum healthy
    # instances.
    member minimum_healthy_hosts : AWS::CodeDeploy::MinimumHealthyHosts, "minimumHealthyHosts"

    # The time at which the deployment configuration was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # The destination platform type for the deployment (`Lambda`, `Server`,
    # or `ECS`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    # The configuration that specifies how the deployment traffic is routed.
    # Used for deployments with a Lambda or Amazon ECS compute platform
    # only.
    member traffic_routing_config : AWS::CodeDeploy::TrafficRoutingConfig, "trafficRoutingConfig"

    # Information about a zonal configuration.
    member zonal_config : AWS::CodeDeploy::ZonalConfig, "zonalConfig"

    define_shape_methods
  end

  struct DeploymentConfigLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment configurations limit was exceeded.
  class DeploymentConfigLimitExceededException < ServiceError
    cbor_error DeploymentConfigLimitExceededExceptionPayload, message: message
  end

  struct DeploymentConfigNameRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment configuration name was not specified.
  class DeploymentConfigNameRequiredException < ServiceError
    cbor_error DeploymentConfigNameRequiredExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentCreator, DeploymentCreator,
    {User, "user", ""},
    {Autoscaling, "autoscaling", ""},
    {CodeDeployRollback, "codeDeployRollback", ""},
    {CodeDeploy, "CodeDeploy", ""},
    {CodeDeployAutoUpdate, "CodeDeployAutoUpdate", ""},
    {CloudFormation, "CloudFormation", ""},
    {CloudFormationRollback, "CloudFormationRollback", ""},
    {AutoscalingTermination, "autoscalingTermination", ""},
  )

  struct DeploymentDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment with the user or Amazon Web Services account does not
  # exist.
  class DeploymentDoesNotExistException < ServiceError
    cbor_error DeploymentDoesNotExistExceptionPayload, message: message
  end

  struct DeploymentGroupAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A deployment group with the specified name with the user or Amazon Web
  # Services account already exists.
  class DeploymentGroupAlreadyExistsException < ServiceError
    cbor_error DeploymentGroupAlreadyExistsExceptionPayload, message: message
  end

  struct DeploymentGroupDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The named deployment group with the user or Amazon Web Services account
  # does not exist.
  class DeploymentGroupDoesNotExistException < ServiceError
    cbor_error DeploymentGroupDoesNotExistExceptionPayload, message: message
  end

  # Information about a deployment group.
  class DeploymentGroupInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application name.
    member application_name : ::String, "applicationName"

    # The deployment group ID.
    member deployment_group_id : ::String, "deploymentGroupId"

    # The deployment group name.
    member deployment_group_name : ::String, "deploymentGroupName"

    # The deployment configuration name.
    member deployment_config_name : ::String, "deploymentConfigName"

    # The Amazon EC2 tags on which to filter. The deployment group includes
    # EC2 instances with any of the specified tags.
    member ec2_tag_filters : ::Array(AWS::CodeDeploy::EC2TagFilter), "ec2TagFilters"

    # The on-premises instance tags on which to filter. The deployment group
    # includes on-premises instances with any of the specified tags.
    member on_premises_instance_tag_filters : ::Array(AWS::CodeDeploy::TagFilter), "onPremisesInstanceTagFilters"

    # A list of associated Auto Scaling groups.
    member auto_scaling_groups : ::Array(AWS::CodeDeploy::AutoScalingGroup), "autoScalingGroups"

    # A service role Amazon Resource Name (ARN) that grants CodeDeploy
    # permission to make calls to Amazon Web Services services on your
    # behalf. For more information, see [Create a Service Role for
    # CodeDeploy](https://docs.aws.amazon.com/codedeploy/latest/userguide/getting-started-create-service-role.html)
    # in the *CodeDeploy User Guide*.
    member service_role_arn : ::String, "serviceRoleArn"

    # Information about the deployment group's target revision, including
    # type and location.
    member target_revision : AWS::CodeDeploy::RevisionLocation, "targetRevision"

    # Information about triggers associated with the deployment group.
    member trigger_configurations : ::Array(AWS::CodeDeploy::TriggerConfig), "triggerConfigurations"

    # A list of alarms associated with the deployment group.
    member alarm_configuration : AWS::CodeDeploy::AlarmConfiguration, "alarmConfiguration"

    # Information about the automatic rollback configuration associated with
    # the deployment group.
    member auto_rollback_configuration : AWS::CodeDeploy::AutoRollbackConfiguration, "autoRollbackConfiguration"

    # Information about the type of deployment, either in-place or
    # blue/green, you want to run and whether to route deployment traffic
    # behind a load balancer.
    member deployment_style : AWS::CodeDeploy::DeploymentStyle, "deploymentStyle"

    # Indicates what happens when new Amazon EC2 instances are launched
    # mid-deployment and do not receive the deployed application revision.
    #
    # If this option is set to `UPDATE` or is unspecified, CodeDeploy
    # initiates one or more 'auto-update outdated instances' deployments to
    # apply the deployed application revision to the new Amazon EC2
    # instances.
    #
    # If this option is set to `IGNORE`, CodeDeploy does not initiate a
    # deployment to update the new Amazon EC2 instances. This may result in
    # instances having different revisions.
    member outdated_instances_strategy : (AWS::CodeDeploy::OutdatedInstancesStrategy | ::String), "outdatedInstancesStrategy", converter: AWS::CodeDeploy::Converters::OutdatedInstancesStrategy

    # Information about blue/green deployment options for a deployment
    # group.
    member blue_green_deployment_configuration : AWS::CodeDeploy::BlueGreenDeploymentConfiguration, "blueGreenDeploymentConfiguration"

    # Information about the load balancer to use in a deployment.
    member load_balancer_info : AWS::CodeDeploy::LoadBalancerInfo, "loadBalancerInfo"

    # Information about the most recent successful deployment to the
    # deployment group.
    member last_successful_deployment : AWS::CodeDeploy::LastDeploymentInfo, "lastSuccessfulDeployment"

    # Information about the most recent attempted deployment to the
    # deployment group.
    member last_attempted_deployment : AWS::CodeDeploy::LastDeploymentInfo, "lastAttemptedDeployment"

    # Information about groups of tags applied to an Amazon EC2 instance.
    # The deployment group includes only Amazon EC2 instances identified by
    # all of the tag groups. Cannot be used in the same call as
    # ec2TagFilters.
    member ec2_tag_set : AWS::CodeDeploy::EC2TagSet, "ec2TagSet"

    # Information about groups of tags applied to an on-premises instance.
    # The deployment group includes only on-premises instances identified by
    # all the tag groups. Cannot be used in the same call as
    # onPremisesInstanceTagFilters.
    member on_premises_tag_set : AWS::CodeDeploy::OnPremisesTagSet, "onPremisesTagSet"

    # The destination platform type for the deployment (`Lambda`, `Server`,
    # or `ECS`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    # The target Amazon ECS services in the deployment group. This applies
    # only to deployment groups that use the Amazon ECS compute platform. A
    # target Amazon ECS service is specified as an Amazon ECS cluster and
    # service name pair using the format `:`.
    member ecs_services : ::Array(AWS::CodeDeploy::ECSService), "ecsServices"

    member ec2_deployment_options : AWS::CodeDeploy::EC2DeploymentOptions, "ec2DeploymentOptions"

    # Information about deployment queuing for the deployment group.
    member deployment_queue : AWS::CodeDeploy::DeploymentQueue, "deploymentQueue"

    # Indicates whether the deployment group was configured to have
    # CodeDeploy install a termination hook into an Auto Scaling group.
    #
    # For more information about the termination hook, see [How Amazon EC2
    # Auto Scaling works with
    # CodeDeploy](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html#integrations-aws-auto-scaling-behaviors)
    # in the *CodeDeploy User Guide*.
    member termination_hook_enabled : ::Bool, "terminationHookEnabled", default: false

    define_shape_methods
  end

  struct DeploymentGroupLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment groups limit was exceeded.
  class DeploymentGroupLimitExceededException < ServiceError
    cbor_error DeploymentGroupLimitExceededExceptionPayload, message: message
  end

  struct DeploymentGroupNameRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment group name was not specified.
  class DeploymentGroupNameRequiredException < ServiceError
    cbor_error DeploymentGroupNameRequiredExceptionPayload, message: message
  end

  struct DeploymentIdRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # At least one deployment ID must be specified.
  class DeploymentIdRequiredException < ServiceError
    cbor_error DeploymentIdRequiredExceptionPayload, message: message
  end

  # Information about a deployment.
  class DeploymentInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application name.
    member application_name : ::String, "applicationName"

    # The deployment group name.
    member deployment_group_name : ::String, "deploymentGroupName"

    # The deployment configuration name.
    member deployment_config_name : ::String, "deploymentConfigName"

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # Information about the application revision that was deployed to the
    # deployment group before the most recent successful deployment.
    member previous_revision : AWS::CodeDeploy::RevisionLocation, "previousRevision"

    # Information about the location of stored application artifacts and the
    # service from which to retrieve them.
    member revision : AWS::CodeDeploy::RevisionLocation, "revision"

    # The current state of the deployment as a whole.
    member status : (AWS::CodeDeploy::DeploymentStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::DeploymentStatus

    # Information about any error associated with this deployment.
    member error_information : AWS::CodeDeploy::ErrorInformation, "errorInformation"

    # A timestamp that indicates when the deployment was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the deployment was deployed to the
    # deployment group.
    #
    # In some cases, the reported value of the start time might be later
    # than the complete time. This is due to differences in the clock
    # settings of backend servers that participate in the deployment
    # process.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the deployment was complete.
    member complete_time : ::Time, "completeTime", converter: AWS::JSON::EpochSecondsConverter

    # A summary of the deployment status of the instances in the deployment.
    member deployment_overview : AWS::CodeDeploy::DeploymentOverview, "deploymentOverview"

    # A comment about the deployment.
    member description : ::String, "description"

    # The means by which the deployment was created:
    #
    # - `user`: A user created the deployment.
    # - `autoscaling`: Amazon EC2 Auto Scaling created the deployment.
    # - `codeDeployRollback`: A rollback process created the deployment.
    # - `CodeDeployAutoUpdate`: An auto-update process created the
    #   deployment when it detected outdated Amazon EC2 instances.
    member creator : (AWS::CodeDeploy::DeploymentCreator | ::String), "creator", converter: AWS::CodeDeploy::Converters::DeploymentCreator

    # If true, then if an `ApplicationStop`, `BeforeBlockTraffic`, or
    # `AfterBlockTraffic` deployment lifecycle event to an instance fails,
    # then the deployment continues to the next deployment lifecycle event.
    # For example, if `ApplicationStop` fails, the deployment continues with
    # DownloadBundle. If `BeforeBlockTraffic` fails, the deployment
    # continues with `BlockTraffic`. If `AfterBlockTraffic` fails, the
    # deployment continues with `ApplicationStop`.
    #
    # If false or not specified, then if a lifecycle event fails during a
    # deployment to an instance, that deployment fails. If deployment to
    # that instance is part of an overall deployment and the number of
    # healthy hosts is not less than the minimum number of healthy hosts,
    # then a deployment to the next instance is attempted.
    #
    # During a deployment, the CodeDeploy agent runs the scripts specified
    # for `ApplicationStop`, `BeforeBlockTraffic`, and `AfterBlockTraffic`
    # in the AppSpec file from the previous successful deployment. (All
    # other scripts are run from the AppSpec file in the current
    # deployment.) If one of these scripts contains an error and does not
    # run successfully, the deployment can fail.
    #
    # If the cause of the failure is a script from the last successful
    # deployment that will never run successfully, create a new deployment
    # and use `ignoreApplicationStopFailures` to specify that the
    # `ApplicationStop`, `BeforeBlockTraffic`, and `AfterBlockTraffic`
    # failures should be ignored.
    member ignore_application_stop_failures : ::Bool, "ignoreApplicationStopFailures", default: false

    # Information about the automatic rollback configuration associated with
    # the deployment.
    member auto_rollback_configuration : AWS::CodeDeploy::AutoRollbackConfiguration, "autoRollbackConfiguration"

    # Indicates whether only instances that are not running the latest
    # application revision are to be deployed to.
    member update_outdated_instances_only : ::Bool, "updateOutdatedInstancesOnly", default: false

    # Information about a deployment rollback.
    member rollback_info : AWS::CodeDeploy::RollbackInfo, "rollbackInfo"

    # Information about the type of deployment, either in-place or
    # blue/green, you want to run and whether to route deployment traffic
    # behind a load balancer.
    member deployment_style : AWS::CodeDeploy::DeploymentStyle, "deploymentStyle"

    # Information about the instances that belong to the replacement
    # environment in a blue/green deployment.
    member target_instances : AWS::CodeDeploy::TargetInstances, "targetInstances"

    # Indicates whether the wait period set for the termination of instances
    # in the original environment has started. Status is 'false' if the
    # KEEP_ALIVE option is specified. Otherwise, 'true' as soon as the
    # termination wait period starts.
    member instance_termination_wait_time_started : ::Bool, "instanceTerminationWaitTimeStarted", default: false

    # Information about blue/green deployment options for this deployment.
    member blue_green_deployment_configuration : AWS::CodeDeploy::BlueGreenDeploymentConfiguration, "blueGreenDeploymentConfiguration"

    # Information about the load balancer used in the deployment.
    member load_balancer_info : AWS::CodeDeploy::LoadBalancerInfo, "loadBalancerInfo"

    # Provides information about the results of a deployment, such as
    # whether instances in the original environment in a blue/green
    # deployment were not terminated.
    member additional_deployment_status_info : ::String, "additionalDeploymentStatusInfo"

    # Information about how CodeDeploy handles files that already exist in a
    # deployment target location but weren't part of the previous successful
    # deployment.
    #
    # - `DISALLOW`: The deployment fails. This is also the default behavior
    #   if no option is specified.
    # - `OVERWRITE`: The version of the file from the application revision
    #   currently being deployed replaces the version already on the
    #   instance.
    # - `RETAIN`: The version of the file already on the instance is kept
    #   and used as part of the new deployment.
    member file_exists_behavior : (AWS::CodeDeploy::FileExistsBehavior | ::String), "fileExistsBehavior", converter: AWS::CodeDeploy::Converters::FileExistsBehavior

    # The deployment's type. Valid values are:
    #
    # - `STANDARD`: The deployment installed the specified revision.
    # - `RESTART`: The deployment restarted the application on the target
    #   instances using the revision from the deployment group's last
    #   successful deployment, without downloading a new revision.
    #
    # This field is absent for deployments created before `deploymentMode`
    # existed, and for `STANDARD` deployments. An absent value must not be
    # interpreted as `STANDARD`; it simply means no value was recorded
    # either way.
    member deployment_mode : (AWS::CodeDeploy::DeploymentMode | ::String), "deploymentMode", converter: AWS::CodeDeploy::Converters::DeploymentMode

    # Messages that contain information about the status of a deployment.
    member deployment_status_messages : ::Array(::String), "deploymentStatusMessages"

    # The destination platform type for the deployment (`Lambda`, `Server`,
    # or `ECS`).
    member compute_platform : (AWS::CodeDeploy::ComputePlatform | ::String), "computePlatform", converter: AWS::CodeDeploy::Converters::ComputePlatform

    # The unique ID for an external resource (for example, a CloudFormation
    # stack ID) that is linked to this deployment.
    member external_id : ::String, "externalId"

    member related_deployments : AWS::CodeDeploy::RelatedDeployments, "relatedDeployments"

    member override_alarm_configuration : AWS::CodeDeploy::AlarmConfiguration, "overrideAlarmConfiguration"

    member ec2_deployment_options : AWS::CodeDeploy::EC2DeploymentOptions, "ec2DeploymentOptions"

    # Information about why the deployment has not started yet and which
    # deployment it is waiting behind. Present only while the deployment's
    # status is `Queued` and it is waiting to start. It can also be absent
    # for a waiting deployment, when its wait details could not be read.
    member wait_info : AWS::CodeDeploy::DeploymentWaitInfo, "waitInfo"

    # The priority from the `CreateDeployment` request. Valid values are
    # `NORMAL` and `EXPEDITED`. If the request didn't specify a priority,
    # the value is `NORMAL`. This value isn't set for rollbacks, for
    # 'auto-update outdated instances' deployments, for deployments that
    # Amazon EC2 Auto Scaling creates, or for blue/green deployments that
    # CloudFormation creates. It also isn't set for deployments that were
    # created before CodeDeploy started recording the priority.
    member priority : (AWS::CodeDeploy::DeploymentPriority | ::String), "priority", converter: AWS::CodeDeploy::Converters::DeploymentPriority

    define_shape_methods
  end

  struct DeploymentIsNotInReadyStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment does not have a status of Ready and can't continue yet.
  class DeploymentIsNotInReadyStateException < ServiceError
    cbor_error DeploymentIsNotInReadyStateExceptionPayload, message: message
  end

  struct DeploymentLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of allowed deployments was exceeded.
  #
  # On a deployment group that uses deployment queuing, only one deployment
  # that you create can wait at a time. Rollbacks and updates of outdated
  # instances wait separately and start first. A new deployment is rejected
  # with this exception if another deployment is already waiting, unless its
  # `priority` is `EXPEDITED`. The error message names the waiting
  # deployment.
  class DeploymentLimitExceededException < ServiceError
    cbor_error DeploymentLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentMode, DeploymentMode,
    {Standard, "STANDARD", ""},
    {Restart, "RESTART", ""},
  )

  struct DeploymentNotStartedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified deployment has not started.
  class DeploymentNotStartedException < ServiceError
    cbor_error DeploymentNotStartedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentOption, DeploymentOption,
    {WithTrafficControl, "WITH_TRAFFIC_CONTROL", ""},
    {WithoutTrafficControl, "WITHOUT_TRAFFIC_CONTROL", ""},
  )

  # Information about the deployment status of the instances in the
  # deployment.
  class DeploymentOverview
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of instances in the deployment in a pending state.
    member pending : ::Int64, "Pending", default: 0_i64

    # The number of instances in which the deployment is in progress.
    member in_progress : ::Int64, "InProgress", default: 0_i64

    # The number of instances in the deployment to which revisions have been
    # successfully deployed.
    member succeeded : ::Int64, "Succeeded", default: 0_i64

    # The number of instances in the deployment in a failed state.
    member failed : ::Int64, "Failed", default: 0_i64

    # The number of instances in the deployment in a skipped state.
    member skipped : ::Int64, "Skipped", default: 0_i64

    # The number of instances in a replacement environment ready to receive
    # traffic in a blue/green deployment.
    member ready : ::Int64, "Ready", default: 0_i64

    define_shape_methods
  end

  # The priority of a deployment. Valid values are `NORMAL` (the default)
  # and `EXPEDITED`.
  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentPriority, DeploymentPriority,
    {Normal, "NORMAL", ""},
    {Expedited, "EXPEDITED", ""},
  )

  # Information about deployment queuing for the deployment group.
  class DeploymentQueue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether deployment queuing is turned on for the deployment
    # group. If this option is set to `ENABLED`, a deployment created while
    # another deployment is in progress waits with status `Queued` and
    # starts when the deployment group is free. Only one such deployment can
    # wait at a time. If this option is set to `DISABLED` or is unspecified,
    # a deployment created while another deployment is in progress fails
    # with `DeploymentLimitExceededException`.
    member status : (AWS::CodeDeploy::DeploymentQueueStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::DeploymentQueueStatus

    define_shape_methods
  end

  # Indicates whether deployment queuing is turned on for a deployment
  # group. Valid values are `ENABLED` and `DISABLED`.
  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentQueueStatus, DeploymentQueueStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentReadyAction, DeploymentReadyAction,
    {ContinueDeployment, "CONTINUE_DEPLOYMENT", ""},
    {StopDeployment, "STOP_DEPLOYMENT", ""},
  )

  # Information about how traffic is rerouted to instances in a replacement
  # environment in a blue/green deployment.
  class DeploymentReadyOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about when to reroute traffic from an original environment
    # to a replacement environment in a blue/green deployment.
    #
    # - CONTINUE_DEPLOYMENT: Register new instances with the load balancer
    #   immediately after the new application revision is installed on the
    #   instances in the replacement environment.
    # - STOP_DEPLOYMENT: Do not register new instances with a load balancer
    #   unless traffic rerouting is started using ContinueDeployment. If
    #   traffic rerouting is not started before the end of the specified
    #   wait period, the deployment status is changed to Stopped.
    member action_on_timeout : (AWS::CodeDeploy::DeploymentReadyAction | ::String), "actionOnTimeout", converter: AWS::CodeDeploy::Converters::DeploymentReadyAction

    # The number of minutes to wait before the status of a blue/green
    # deployment is changed to Stopped if rerouting is not started manually.
    # Applies only to the `STOP_DEPLOYMENT` option for `actionOnTimeout`.
    member wait_time_in_minutes : ::Int32, "waitTimeInMinutes", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentStatus, DeploymentStatus,
    {Created, "Created", ""},
    {Queued, "Queued", ""},
    {InProgress, "InProgress", ""},
    {Baking, "Baking", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Stopped, "Stopped", ""},
    {Ready, "Ready", ""},
  )

  # Information about the type of deployment, either in-place or blue/green,
  # you want to run and whether to route deployment traffic behind a load
  # balancer.
  class DeploymentStyle
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether to run an in-place deployment or a blue/green
    # deployment.
    member deployment_type : (AWS::CodeDeploy::DeploymentType | ::String), "deploymentType", converter: AWS::CodeDeploy::Converters::DeploymentType

    # Indicates whether to route deployment traffic behind a load balancer.
    member deployment_option : (AWS::CodeDeploy::DeploymentOption | ::String), "deploymentOption", converter: AWS::CodeDeploy::Converters::DeploymentOption

    define_shape_methods
  end

  # Information about the deployment target.
  class DeploymentTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The deployment type that is specific to the deployment's compute
    # platform or deployments initiated by a CloudFormation stack update.
    member deployment_target_type : (AWS::CodeDeploy::DeploymentTargetType | ::String), "deploymentTargetType", converter: AWS::CodeDeploy::Converters::DeploymentTargetType

    # Information about the target for a deployment that uses the
    # EC2/On-premises compute platform.
    member instance_target : AWS::CodeDeploy::InstanceTarget, "instanceTarget"

    # Information about the target for a deployment that uses the Lambda
    # compute platform.
    member lambda_target : AWS::CodeDeploy::LambdaTarget, "lambdaTarget"

    # Information about the target for a deployment that uses the Amazon ECS
    # compute platform.
    member ecs_target : AWS::CodeDeploy::ECSTarget, "ecsTarget"

    member cloud_formation_target : AWS::CodeDeploy::CloudFormationTarget, "cloudFormationTarget"

    define_shape_methods
  end

  struct DeploymentTargetDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The provided target ID does not belong to the attempted deployment.
  class DeploymentTargetDoesNotExistException < ServiceError
    cbor_error DeploymentTargetDoesNotExistExceptionPayload, message: message
  end

  struct DeploymentTargetIdRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A deployment target ID was not provided.
  class DeploymentTargetIdRequiredException < ServiceError
    cbor_error DeploymentTargetIdRequiredExceptionPayload, message: message
  end

  struct DeploymentTargetListSizeExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of targets that can be associated with an Amazon ECS
  # or Lambda deployment was exceeded. The target list of both types of
  # deployments must have exactly one item. This exception does not apply to
  # EC2/On-premises deployments.
  class DeploymentTargetListSizeExceededException < ServiceError
    cbor_error DeploymentTargetListSizeExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentTargetType, DeploymentTargetType,
    {InstanceTarget, "InstanceTarget", ""},
    {LambdaTarget, "LambdaTarget", ""},
    {EcsTarget, "ECSTarget", ""},
    {CloudformationTarget, "CloudFormationTarget", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentType, DeploymentType,
    {InPlace, "IN_PLACE", ""},
    {BlueGreen, "BLUE_GREEN", ""},
  )

  # Information about a deployment that is waiting to start.
  class DeploymentWaitInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Why the deployment is waiting. The valid value is:
    #
    # - `TARGET_BUSY`: Another deployment is running in the deployment
    #   group, or the group is reserved for a rollback. The deployment
    #   starts when the group is free. Rollbacks start before deployments
    #   that you create.
    #
    # A waiting deployment fails with error code `TIMEOUT` if it waits
    # longer than the maximum wait time, measured from when it was created.
    # The default is 48 hours. Your account can have a different limit, from
    # 1 hour to 7 days. Rollbacks can wait up to 7 days.
    member reason : (AWS::CodeDeploy::DeploymentWaitReason | ::String), "reason", converter: AWS::CodeDeploy::Converters::DeploymentWaitReason, required: true

    # The ID of the deployment that this deployment is waiting behind. It
    # can be a deployment that CodeDeploy created in your account, such as a
    # rollback or an update of outdated instances. Deployments that Amazon
    # EC2 Auto Scaling starts never block a waiting deployment, so they
    # never appear here. Absent when no deployment is running in the
    # deployment group.
    member waiting_behind_deployment_id : ::String, "waitingBehindDeploymentId"

    define_shape_methods
  end

  # Why a waiting deployment has not started yet. The valid value is
  # `TARGET_BUSY`. New values might be added. Treat a value you don't
  # recognize as waiting for an unknown reason.
  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentWaitReason, DeploymentWaitReason,
    {TargetBusy, "TARGET_BUSY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::DeploymentWaitType, DeploymentWaitType,
    {ReadyWait, "READY_WAIT", ""},
    {TerminationWait, "TERMINATION_WAIT", ""},
  )

  # Represents the input of a `DeregisterOnPremisesInstance` operation.
  class DeregisterOnPremisesInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the on-premises instance to deregister.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  struct DescriptionTooLongExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The description is too long.
  class DescriptionTooLongException < ServiceError
    cbor_error DescriptionTooLongExceptionPayload, message: message
  end

  # Diagnostic information about executable scripts that are part of a
  # deployment.
  class Diagnostics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The associated error code:
    #
    # - Success: The specified script ran.
    # - ScriptMissing: The specified script was not found in the specified
    #   location.
    # - ScriptNotExecutable: The specified script is not a recognized
    #   executable file type.
    # - ScriptTimedOut: The specified script did not finish running in the
    #   specified time period.
    # - ScriptFailed: The specified script failed to run as expected.
    # - UnknownError: The specified script did not run for an unknown
    #   reason.
    member error_code : (AWS::CodeDeploy::LifecycleErrorCode | ::String), "errorCode", converter: AWS::CodeDeploy::Converters::LifecycleErrorCode

    # The name of the script.
    member script_name : ::String, "scriptName"

    # The message associated with the error.
    member message : ::String, "message"

    # The last portion of the diagnostic log.
    #
    # If available, CodeDeploy returns up to the last 4 KB of the diagnostic
    # log.
    member log_tail : ::String, "logTail"

    define_shape_methods
  end

  # Options that control how CodeDeploy manages Amazon EC2 Auto Scaling
  # groups during a deployment.
  class EC2DeploymentOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon EC2 Auto Scaling processes to suspend during the
    # deployment. CodeDeploy suspends these processes before it deploys to
    # instances in an Auto Scaling group, and resumes them when the
    # deployment succeeds, fails, or is stopped. Valid values are
    # `Terminate`, `AZRebalance`, `InstanceRefresh`, and `ScheduledActions`.
    #
    # This parameter applies only to in-place deployments on the
    # EC2/On-premises compute platform. If the list is empty, or if the
    # deployment does not target instances in an Auto Scaling group, no
    # processes are suspended.
    #
    # The service role for the deployment group must have permission to call
    # `autoscaling:SuspendProcesses` and `autoscaling:ResumeProcesses` on
    # the target Auto Scaling groups. If the processes cannot be suspended,
    # the deployment fails before any instance is updated.
    #
    # If you suspend `ScheduledActions`, scheduled actions with a start time
    # during the deployment are skipped and do not run after the process
    # resumes.
    #
    # **Note:**
    #
    # If CodeDeploy cannot resume the processes, the deployment fails and
    # the processes stay suspended until you resume them with the Auto
    # Scaling `ResumeProcesses` action. While `Terminate` is suspended, Auto
    # Scaling does not replace unhealthy instances. If you suspend
    # `Terminate`, configure a trigger that notifies you when a deployment
    # fails.
    member auto_scaling_group_processes_to_suspend : ::Array((AWS::CodeDeploy::AutoScalingGroupProcess | ::String)), "autoScalingGroupProcessesToSuspend", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::AutoScalingGroupProcess)

    define_shape_methods
  end

  # Information about an EC2 tag filter.
  class EC2TagFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag filter key.
    member key : ::String, "Key"

    # The tag filter value.
    member value : ::String, "Value"

    # The tag filter type:
    #
    # - `KEY_ONLY`: Key only.
    # - `VALUE_ONLY`: Value only.
    # - `KEY_AND_VALUE`: Key and value.
    member type_ : (AWS::CodeDeploy::EC2TagFilterType | ::String), "Type", converter: AWS::CodeDeploy::Converters::EC2TagFilterType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::EC2TagFilterType, EC2TagFilterType,
    {KeyOnly, "KEY_ONLY", ""},
    {ValueOnly, "VALUE_ONLY", ""},
    {KeyAndValue, "KEY_AND_VALUE", ""},
  )

  # Information about groups of Amazon EC2 instance tags.
  class EC2TagSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list that contains other lists of Amazon EC2 instance tag groups.
    # For an instance to be included in the deployment group, it must be
    # identified by all of the tag groups in the list.
    member ec2_tag_set_list : ::Array(::Array(AWS::CodeDeploy::EC2TagFilter)), "ec2TagSetList"

    define_shape_methods
  end

  # Contains the service and cluster names used to identify an Amazon ECS
  # deployment's target.
  class ECSService
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the target Amazon ECS service.
    member service_name : ::String, "serviceName"

    # The name of the cluster that the Amazon ECS service is associated
    # with.
    member cluster_name : ::String, "clusterName"

    define_shape_methods
  end

  struct ECSServiceMappingLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon ECS service is associated with more than one deployment
  # groups. An Amazon ECS service can be associated with only one deployment
  # group.
  class ECSServiceMappingLimitExceededException < ServiceError
    cbor_error ECSServiceMappingLimitExceededExceptionPayload, message: message
  end

  # Information about the target of an Amazon ECS deployment.
  class ECSTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # The unique ID of a deployment target that has a type of `ecsTarget`.
    member target_id : ::String, "targetId"

    # The Amazon Resource Name (ARN) of the target.
    member target_arn : ::String, "targetArn"

    # The date and time when the target Amazon ECS application was updated
    # by a deployment.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle events of the deployment to this target Amazon ECS
    # application.
    member lifecycle_events : ::Array(AWS::CodeDeploy::LifecycleEvent), "lifecycleEvents"

    # The status an Amazon ECS deployment's target ECS application.
    member status : (AWS::CodeDeploy::TargetStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::TargetStatus

    # The `ECSTaskSet` objects associated with the ECS target.
    member task_sets_info : ::Array(AWS::CodeDeploy::ECSTaskSet), "taskSetsInfo"

    define_shape_methods
  end

  # Information about a set of Amazon ECS tasks in an CodeDeploy deployment.
  # An Amazon ECS task set includes details such as the desired number of
  # tasks, how many tasks are running, and whether the task set serves
  # production traffic. An CodeDeploy application that uses the Amazon ECS
  # compute platform deploys a containerized application in an Amazon ECS
  # service as a task set.
  class ECSTaskSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique ID of an `ECSTaskSet`.
    member identifer : ::String, "identifer"

    # The number of tasks in a task set. During a deployment that uses the
    # Amazon ECS compute type, CodeDeploy instructs Amazon ECS to create a
    # new task set and uses this value to determine how many tasks to
    # create. After the updated task set is created, CodeDeploy shifts
    # traffic to the new task set.
    member desired_count : ::Int64, "desiredCount", default: 0_i64

    # The number of tasks in the task set that are in the `PENDING` status
    # during an Amazon ECS deployment. A task in the `PENDING` state is
    # preparing to enter the `RUNNING` state. A task set enters the
    # `PENDING` status when it launches for the first time, or when it is
    # restarted after being in the `STOPPED` state.
    member pending_count : ::Int64, "pendingCount", default: 0_i64

    # The number of tasks in the task set that are in the `RUNNING` status
    # during an Amazon ECS deployment. A task in the `RUNNING` state is
    # running and ready for use.
    member running_count : ::Int64, "runningCount", default: 0_i64

    # The status of the task set. There are three valid task set statuses:
    #
    # - `PRIMARY`: Indicates the task set is serving production traffic.
    # - `ACTIVE`: Indicates the task set is not serving production traffic.
    # - `DRAINING`: Indicates the tasks in the task set are being stopped
    #   and their corresponding targets are being deregistered from their
    #   target group.
    member status : ::String, "status"

    # The percentage of traffic served by this task set.
    member traffic_weight : ::Float64, "trafficWeight", default: 0.0, converter: AWS::JSON::Float64Converter

    # The target group associated with the task set. The target group is
    # used by CodeDeploy to manage traffic to a task set.
    member target_group : AWS::CodeDeploy::TargetGroupInfo, "targetGroup"

    # A label that identifies whether the ECS task set is an original target
    # (`BLUE`) or a replacement target (`GREEN`).
    member task_set_label : (AWS::CodeDeploy::TargetLabel | ::String), "taskSetLabel", converter: AWS::CodeDeploy::Converters::TargetLabel

    define_shape_methods
  end

  # Information about a Classic Load Balancer in Elastic Load Balancing to
  # use in a deployment. Instances are registered directly with a load
  # balancer, and traffic is routed to the load balancer.
  class ELBInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For blue/green deployments, the name of the Classic Load Balancer that
    # is used to route traffic from original instances to replacement
    # instances in a blue/green deployment. For in-place deployments, the
    # name of the Classic Load Balancer that instances are deregistered from
    # so they are not serving traffic during a deployment, and then
    # re-registered with after the deployment is complete.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::ErrorCode, ErrorCode,
    {AgentIssue, "AGENT_ISSUE", ""},
    {AlarmActive, "ALARM_ACTIVE", ""},
    {ApplicationMissing, "APPLICATION_MISSING", ""},
    {AutoscalingValidationError, "AUTOSCALING_VALIDATION_ERROR", ""},
    {AutoScalingConfiguration, "AUTO_SCALING_CONFIGURATION", ""},
    {AutoScalingIamRolePermissions, "AUTO_SCALING_IAM_ROLE_PERMISSIONS", ""},
    {CodedeployResourceCannotBeFound, "CODEDEPLOY_RESOURCE_CANNOT_BE_FOUND", ""},
    {CustomerApplicationUnhealthy, "CUSTOMER_APPLICATION_UNHEALTHY", ""},
    {DeploymentGroupMissing, "DEPLOYMENT_GROUP_MISSING", ""},
    {EcsUpdateError, "ECS_UPDATE_ERROR", ""},
    {ElasticLoadBalancingInvalid, "ELASTIC_LOAD_BALANCING_INVALID", ""},
    {ElbInvalidInstance, "ELB_INVALID_INSTANCE", ""},
    {HealthConstraints, "HEALTH_CONSTRAINTS", ""},
    {HealthConstraintsInvalid, "HEALTH_CONSTRAINTS_INVALID", ""},
    {HookExecutionFailure, "HOOK_EXECUTION_FAILURE", ""},
    {IamRoleMissing, "IAM_ROLE_MISSING", ""},
    {IamRolePermissions, "IAM_ROLE_PERMISSIONS", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {InvalidEcsService, "INVALID_ECS_SERVICE", ""},
    {InvalidLambdaConfiguration, "INVALID_LAMBDA_CONFIGURATION", ""},
    {InvalidLambdaFunction, "INVALID_LAMBDA_FUNCTION", ""},
    {InvalidRevision, "INVALID_REVISION", ""},
    {ManualStop, "MANUAL_STOP", ""},
    {MissingBlueGreenDeploymentConfiguration, "MISSING_BLUE_GREEN_DEPLOYMENT_CONFIGURATION", ""},
    {MissingElbInformation, "MISSING_ELB_INFORMATION", ""},
    {MissingGithubToken, "MISSING_GITHUB_TOKEN", ""},
    {NoEc2Subscription, "NO_EC2_SUBSCRIPTION", ""},
    {NoInstances, "NO_INSTANCES", ""},
    {OverMaxInstances, "OVER_MAX_INSTANCES", ""},
    {ResourceLimitExceeded, "RESOURCE_LIMIT_EXCEEDED", ""},
    {RevisionMissing, "REVISION_MISSING", ""},
    {Throttled, "THROTTLED", ""},
    {Timeout, "TIMEOUT", ""},
    {CloudformationStackFailure, "CLOUDFORMATION_STACK_FAILURE", ""},
    {DeploymentPreempted, "DEPLOYMENT_PREEMPTED", ""},
  )

  # Information about a deployment error.
  class ErrorInformation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For more information, see [Error Codes for
    # CodeDeploy](https://docs.aws.amazon.com/codedeploy/latest/userguide/error-codes.html)
    # in the [CodeDeploy User
    # Guide](https://docs.aws.amazon.com/codedeploy/latest/userguide).
    #
    # The error code:
    #
    # - APPLICATION_MISSING: The application was missing. This error code is
    #   most likely raised if the application is deleted after the
    #   deployment is created, but before it is started.
    # - DEPLOYMENT_GROUP_MISSING: The deployment group was missing. This
    #   error code is most likely raised if the deployment group is deleted
    #   after the deployment is created, but before it is started.
    # - DEPLOYMENT_PREEMPTED: An expedited deployment replaced this
    #   deployment while it was waiting to start. The deployment ends with
    #   status `Stopped`. It didn't change any targets, so no rollback is
    #   needed.
    # - HEALTH_CONSTRAINTS: The deployment failed on too many instances to
    #   be successfully deployed within the instance health constraints
    #   specified.
    # - HEALTH_CONSTRAINTS_INVALID: The revision cannot be successfully
    #   deployed within the instance health constraints specified.
    # - IAM_ROLE_MISSING: The service role cannot be accessed.
    # - IAM_ROLE_PERMISSIONS: The service role does not have the correct
    #   permissions.
    # - INTERNAL_ERROR: There was an internal error.
    # - NO_EC2_SUBSCRIPTION: The calling account is not subscribed to Amazon
    #   EC2.
    # - NO_INSTANCES: No instances were specified, or no instances can be
    #   found.
    # - OVER_MAX_INSTANCES: The maximum number of instances was exceeded.
    # - THROTTLED: The operation was throttled because the calling account
    #   exceeded the throttling limits of one or more Amazon Web Services
    #   services.
    # - TIMEOUT: The deployment has timed out.
    # - REVISION_MISSING: The revision ID was missing. This error code is
    #   most likely raised if the revision is deleted after the deployment
    #   is created, but before it is started.
    member code : (AWS::CodeDeploy::ErrorCode | ::String), "code", converter: AWS::CodeDeploy::Converters::ErrorCode

    # An accompanying error message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::FileExistsBehavior, FileExistsBehavior,
    {Disallow, "DISALLOW", ""},
    {Overwrite, "OVERWRITE", ""},
    {Retain, "RETAIN", ""},
  )

  # Information about an application revision.
  class GenericRevisionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A comment about the revision.
    member description : ::String, "description"

    # The deployment groups for which this is the current target revision.
    member deployment_groups : ::Array(::String), "deploymentGroups"

    # When the revision was first used by CodeDeploy.
    member first_used_time : ::Time, "firstUsedTime", converter: AWS::JSON::EpochSecondsConverter

    # When the revision was last used by CodeDeploy.
    member last_used_time : ::Time, "lastUsedTime", converter: AWS::JSON::EpochSecondsConverter

    # When the revision was registered with CodeDeploy.
    member register_time : ::Time, "registerTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents the input of a `GetApplication` operation.
  class GetApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    define_shape_methods
  end

  # Represents the output of a `GetApplication` operation.
  class GetApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the application.
    member application : AWS::CodeDeploy::ApplicationInfo, "application"

    define_shape_methods
  end

  # Represents the input of a `GetApplicationRevision` operation.
  class GetApplicationRevisionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the application that corresponds to the revision.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # Information about the application revision to get, including type and
    # location.
    member revision : AWS::CodeDeploy::RevisionLocation, "revision", required: true

    define_shape_methods
  end

  # Represents the output of a `GetApplicationRevision` operation.
  class GetApplicationRevisionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the application that corresponds to the revision.
    member application_name : ::String, "applicationName"

    # Additional information about the revision, including type and
    # location.
    member revision : AWS::CodeDeploy::RevisionLocation, "revision"

    # General information about the revision.
    member revision_info : AWS::CodeDeploy::GenericRevisionInfo, "revisionInfo"

    define_shape_methods
  end

  # Represents the input of a `GetDeploymentConfig` operation.
  class GetDeploymentConfigRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a deployment configuration associated with the user or
    # Amazon Web Services account.
    member deployment_config_name : ::String, "deploymentConfigName", required: true

    define_shape_methods
  end

  # Represents the output of a `GetDeploymentConfig` operation.
  class GetDeploymentConfigResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deployment configuration.
    member deployment_config_info : AWS::CodeDeploy::DeploymentConfigInfo, "deploymentConfigInfo"

    define_shape_methods
  end

  # Represents the input of a `GetDeploymentGroup` operation.
  class GetDeploymentGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The name of a deployment group for the specified application.
    member deployment_group_name : ::String, "deploymentGroupName", required: true

    define_shape_methods
  end

  # Represents the output of a `GetDeploymentGroup` operation.
  class GetDeploymentGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deployment group.
    member deployment_group_info : AWS::CodeDeploy::DeploymentGroupInfo, "deploymentGroupInfo"

    define_shape_methods
  end

  # Represents the input of a `GetDeployment` operation.
  class GetDeploymentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment associated with the user or Amazon Web
    # Services account.
    member deployment_id : ::String, "deploymentId", required: true

    define_shape_methods
  end

  # Represents the input of a `GetDeploymentInstance` operation.
  class GetDeploymentInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique ID of an instance in the deployment group.
    member instance_id : ::String, "instanceId", required: true

    define_shape_methods
  end

  # Represents the output of a `GetDeploymentInstance` operation.
  class GetDeploymentInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the instance.
    member instance_summary : AWS::CodeDeploy::InstanceSummary, "instanceSummary"

    define_shape_methods
  end

  # Represents the output of a `GetDeployment` operation.
  class GetDeploymentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the deployment.
    member deployment_info : AWS::CodeDeploy::DeploymentInfo, "deploymentInfo"

    define_shape_methods
  end

  class GetDeploymentTargetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The unique ID of a deployment target.
    member target_id : ::String, "targetId", required: true

    define_shape_methods
  end

  class GetDeploymentTargetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A deployment target that contains information about a deployment such
    # as its status, lifecycle events, and when it was last updated. It also
    # contains metadata about the deployment target. The deployment target
    # metadata depends on the deployment target's type (`instanceTarget`,
    # `lambdaTarget`, or `ecsTarget`).
    member deployment_target : AWS::CodeDeploy::DeploymentTarget, "deploymentTarget"

    define_shape_methods
  end

  # Represents the input of a `GetOnPremisesInstance` operation.
  class GetOnPremisesInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the on-premises instance about which to get information.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  # Represents the output of a `GetOnPremisesInstance` operation.
  class GetOnPremisesInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the on-premises instance.
    member instance_info : AWS::CodeDeploy::InstanceInfo, "instanceInfo"

    define_shape_methods
  end

  struct GitHubAccountTokenDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # No GitHub account connection exists with the named specified in the
  # call.
  class GitHubAccountTokenDoesNotExistException < ServiceError
    cbor_error GitHubAccountTokenDoesNotExistExceptionPayload, message: message
  end

  struct GitHubAccountTokenNameRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The call is missing a required GitHub account connection name.
  class GitHubAccountTokenNameRequiredException < ServiceError
    cbor_error GitHubAccountTokenNameRequiredExceptionPayload, message: message
  end

  # Information about the location of application artifacts stored in
  # GitHub.
  class GitHubLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The GitHub account and repository pair that stores a reference to the
    # commit that represents the bundled artifacts for the application
    # revision.
    #
    # Specified as account/repository.
    member repository : ::String, "repository"

    # The SHA1 commit ID of the GitHub commit that represents the bundled
    # artifacts for the application revision.
    member commit_id : ::String, "commitId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::GreenFleetProvisioningAction, GreenFleetProvisioningAction,
    {DiscoverExisting, "DISCOVER_EXISTING", ""},
    {CopyAutoScalingGroup, "COPY_AUTO_SCALING_GROUP", ""},
  )

  # Information about the instances that belong to the replacement
  # environment in a blue/green deployment.
  class GreenFleetProvisioningOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The method used to add instances to a replacement environment.
    #
    # - `DISCOVER_EXISTING`: Use instances that already exist or will be
    #   created manually.
    # - `COPY_AUTO_SCALING_GROUP`: Use settings from a specified Auto
    #   Scaling group to define and create instances in a new Auto Scaling
    #   group.
    member action : (AWS::CodeDeploy::GreenFleetProvisioningAction | ::String), "action", converter: AWS::CodeDeploy::Converters::GreenFleetProvisioningAction

    define_shape_methods
  end

  struct IamArnRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # No IAM ARN was included in the request. You must use an IAM session ARN
  # or user ARN in the request.
  class IamArnRequiredException < ServiceError
    cbor_error IamArnRequiredExceptionPayload, message: message
  end

  struct IamSessionArnAlreadyRegisteredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request included an IAM session ARN that has already been used to
  # register a different instance.
  class IamSessionArnAlreadyRegisteredException < ServiceError
    cbor_error IamSessionArnAlreadyRegisteredExceptionPayload, message: message
  end

  struct IamUserArnAlreadyRegisteredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified user ARN is already registered with an on-premises
  # instance.
  class IamUserArnAlreadyRegisteredException < ServiceError
    cbor_error IamUserArnAlreadyRegisteredExceptionPayload, message: message
  end

  struct IamUserArnRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An user ARN was not specified.
  class IamUserArnRequiredException < ServiceError
    cbor_error IamUserArnRequiredExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::InstanceAction, InstanceAction,
    {Terminate, "TERMINATE", ""},
    {KeepAlive, "KEEP_ALIVE", ""},
  )

  struct InstanceDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # **Deprecated.** This exception is deprecated, use
  # DeploymentTargetDoesNotExistException instead.
  #
  # The specified instance does not exist in the deployment group.
  class InstanceDoesNotExistException < ServiceError
    cbor_error InstanceDoesNotExistExceptionPayload, message: message
  end

  struct InstanceIdRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # **Deprecated.** This exception is deprecated, use
  # DeploymentTargetIdRequiredException instead.
  #
  # The instance ID was not specified.
  class InstanceIdRequiredException < ServiceError
    cbor_error InstanceIdRequiredExceptionPayload, message: message
  end

  # Information about an on-premises instance.
  class InstanceInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the on-premises instance.
    member instance_name : ::String, "instanceName"

    # The ARN of the IAM session associated with the on-premises instance.
    member iam_session_arn : ::String, "iamSessionArn"

    # The user ARN associated with the on-premises instance.
    member iam_user_arn : ::String, "iamUserArn"

    # The ARN of the on-premises instance.
    member instance_arn : ::String, "instanceArn"

    # The time at which the on-premises instance was registered.
    member register_time : ::Time, "registerTime", converter: AWS::JSON::EpochSecondsConverter

    # If the on-premises instance was deregistered, the time at which the
    # on-premises instance was deregistered.
    member deregister_time : ::Time, "deregisterTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags currently associated with the on-premises instance.
    member tags : ::Array(AWS::CodeDeploy::Tag), "tags"

    define_shape_methods
  end

  struct InstanceLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of allowed on-premises instances in a single call was
  # exceeded.
  class InstanceLimitExceededException < ServiceError
    cbor_error InstanceLimitExceededExceptionPayload, message: message
  end

  struct InstanceNameAlreadyRegisteredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified on-premises instance name is already registered.
  class InstanceNameAlreadyRegisteredException < ServiceError
    cbor_error InstanceNameAlreadyRegisteredExceptionPayload, message: message
  end

  struct InstanceNameRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An on-premises instance name was not specified.
  class InstanceNameRequiredException < ServiceError
    cbor_error InstanceNameRequiredExceptionPayload, message: message
  end

  struct InstanceNotRegisteredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified on-premises instance is not registered.
  class InstanceNotRegisteredException < ServiceError
    cbor_error InstanceNotRegisteredExceptionPayload, message: message
  end

  # **Deprecated.** InstanceStatus is deprecated, use TargetStatus instead.
  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::InstanceStatus, InstanceStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Skipped, "Skipped", ""},
    {Unknown, "Unknown", ""},
    {Ready, "Ready", ""},
  )

  # **Deprecated.** InstanceSummary is deprecated, use DeploymentTarget
  # instead.
  #
  # Information about an instance in a deployment.
  class InstanceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # The instance ID.
    member instance_id : ::String, "instanceId"

    # The deployment status for this instance:
    #
    # - `Pending`: The deployment is pending for this instance.
    # - `In Progress`: The deployment is in progress for this instance.
    # - `Succeeded`: The deployment has succeeded for this instance.
    # - `Failed`: The deployment has failed for this instance.
    # - `Skipped`: The deployment has been skipped for this instance.
    # - `Unknown`: The deployment status is unknown for this instance.
    member status : (AWS::CodeDeploy::InstanceStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::InstanceStatus

    # A timestamp that indicates when the instance information was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A list of lifecycle events for this instance.
    member lifecycle_events : ::Array(AWS::CodeDeploy::LifecycleEvent), "lifecycleEvents"

    # Information about which environment an instance belongs to in a
    # blue/green deployment.
    #
    # - BLUE: The instance is part of the original environment.
    # - GREEN: The instance is part of the replacement environment.
    member instance_type : (AWS::CodeDeploy::InstanceType | ::String), "instanceType", converter: AWS::CodeDeploy::Converters::InstanceType

    define_shape_methods
  end

  # A target Amazon EC2 or on-premises instance during a deployment that
  # uses the EC2/On-premises compute platform.
  class InstanceTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # The unique ID of a deployment target that has a type of
    # `instanceTarget`.
    member target_id : ::String, "targetId"

    # The Amazon Resource Name (ARN) of the target.
    member target_arn : ::String, "targetArn"

    # The status an EC2/On-premises deployment's target instance.
    member status : (AWS::CodeDeploy::TargetStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::TargetStatus

    # The date and time when the target instance was updated by a
    # deployment.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle events of the deployment to this target instance.
    member lifecycle_events : ::Array(AWS::CodeDeploy::LifecycleEvent), "lifecycleEvents"

    # A label that identifies whether the instance is an original target
    # (`BLUE`) or a replacement target (`GREEN`).
    member instance_label : (AWS::CodeDeploy::TargetLabel | ::String), "instanceLabel", converter: AWS::CodeDeploy::Converters::TargetLabel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::InstanceType, InstanceType,
    {Blue, "Blue", ""},
    {Green, "Green", ""},
  )

  struct InvalidAlarmConfigExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The format of the alarm configuration is invalid. Possible causes
  # include:
  #
  # - The alarm list is null.
  # - The alarm object is null.
  # - The alarm name is empty or null or exceeds the limit of 255
  #   characters.
  # - Two alarms with the same name have been specified.
  # - The alarm configuration is enabled, but the alarm list is empty.
  class InvalidAlarmConfigException < ServiceError
    cbor_error InvalidAlarmConfigExceptionPayload, message: message
  end

  struct InvalidApplicationNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The application name was specified in an invalid format.
  class InvalidApplicationNameException < ServiceError
    cbor_error InvalidApplicationNameExceptionPayload, message: message
  end

  struct InvalidArnExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified ARN is not in a valid format.
  class InvalidArnException < ServiceError
    cbor_error InvalidArnExceptionPayload, message: message
  end

  struct InvalidAutoRollbackConfigExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The automatic rollback configuration was specified in an invalid format.
  # For example, automatic rollback is enabled, but an invalid triggering
  # event type or no event types were listed.
  class InvalidAutoRollbackConfigException < ServiceError
    cbor_error InvalidAutoRollbackConfigExceptionPayload, message: message
  end

  struct InvalidAutoScalingGroupExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Auto Scaling group was specified in an invalid format or does not
  # exist.
  class InvalidAutoScalingGroupException < ServiceError
    cbor_error InvalidAutoScalingGroupExceptionPayload, message: message
  end

  struct InvalidAutoScalingGroupProcessToSuspendExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The `autoScalingGroupProcessesToSuspend` list in `ec2DeploymentOptions`
  # contains a process that is not valid. Valid values are `Terminate`,
  # `AZRebalance`, `InstanceRefresh`, and `ScheduledActions`. Process names
  # are case sensitive.
  class InvalidAutoScalingGroupProcessToSuspendException < ServiceError
    cbor_error InvalidAutoScalingGroupProcessToSuspendExceptionPayload, message: message
  end

  struct InvalidBlueGreenDeploymentConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration for the blue/green deployment group was provided in an
  # invalid format. For information about deployment configuration format,
  # see CreateDeploymentConfig.
  class InvalidBlueGreenDeploymentConfigurationException < ServiceError
    cbor_error InvalidBlueGreenDeploymentConfigurationExceptionPayload, message: message
  end

  struct InvalidBucketNameFilterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The bucket name either doesn't exist or was specified in an invalid
  # format.
  class InvalidBucketNameFilterException < ServiceError
    cbor_error InvalidBucketNameFilterExceptionPayload, message: message
  end

  struct InvalidComputePlatformExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The computePlatform is invalid. The computePlatform should be `Lambda`,
  # `Server`, or `ECS`.
  class InvalidComputePlatformException < ServiceError
    cbor_error InvalidComputePlatformExceptionPayload, message: message
  end

  struct InvalidDeployedStateFilterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployed state filter was specified in an invalid format.
  class InvalidDeployedStateFilterException < ServiceError
    cbor_error InvalidDeployedStateFilterExceptionPayload, message: message
  end

  struct InvalidDeploymentConfigNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment configuration name was specified in an invalid format.
  class InvalidDeploymentConfigNameException < ServiceError
    cbor_error InvalidDeploymentConfigNameExceptionPayload, message: message
  end

  struct InvalidDeploymentGroupNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The deployment group name was specified in an invalid format.
  class InvalidDeploymentGroupNameException < ServiceError
    cbor_error InvalidDeploymentGroupNameExceptionPayload, message: message
  end

  struct InvalidDeploymentIdExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # At least one of the deployment IDs was specified in an invalid format.
  class InvalidDeploymentIdException < ServiceError
    cbor_error InvalidDeploymentIdExceptionPayload, message: message
  end

  struct InvalidDeploymentInstanceTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An instance type was specified for an in-place deployment. Instance
  # types are supported for blue/green deployments only.
  class InvalidDeploymentInstanceTypeException < ServiceError
    cbor_error InvalidDeploymentInstanceTypeExceptionPayload, message: message
  end

  struct InvalidDeploymentStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified deployment status doesn't exist or cannot be determined.
  class InvalidDeploymentStatusException < ServiceError
    cbor_error InvalidDeploymentStatusExceptionPayload, message: message
  end

  struct InvalidDeploymentStyleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid deployment style was specified. Valid deployment types
  # include "IN_PLACE" and "BLUE_GREEN." Valid deployment options include
  # "WITH_TRAFFIC_CONTROL" and "WITHOUT_TRAFFIC_CONTROL."
  class InvalidDeploymentStyleException < ServiceError
    cbor_error InvalidDeploymentStyleExceptionPayload, message: message
  end

  struct InvalidDeploymentTargetIdExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The target ID provided was not valid.
  class InvalidDeploymentTargetIdException < ServiceError
    cbor_error InvalidDeploymentTargetIdExceptionPayload, message: message
  end

  struct InvalidDeploymentWaitTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The wait type is invalid.
  class InvalidDeploymentWaitTypeException < ServiceError
    cbor_error InvalidDeploymentWaitTypeExceptionPayload, message: message
  end

  struct InvalidEC2TagCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A call was submitted that specified both Ec2TagFilters and Ec2TagSet,
  # but only one of these data types can be used in a single call.
  class InvalidEC2TagCombinationException < ServiceError
    cbor_error InvalidEC2TagCombinationExceptionPayload, message: message
  end

  struct InvalidEC2TagExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The tag was specified in an invalid format.
  class InvalidEC2TagException < ServiceError
    cbor_error InvalidEC2TagExceptionPayload, message: message
  end

  struct InvalidECSServiceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon ECS service identifier is not valid.
  class InvalidECSServiceException < ServiceError
    cbor_error InvalidECSServiceExceptionPayload, message: message
  end

  struct InvalidExternalIdExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The external ID was specified in an invalid format.
  class InvalidExternalIdException < ServiceError
    cbor_error InvalidExternalIdExceptionPayload, message: message
  end

  struct InvalidFileExistsBehaviorExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid fileExistsBehavior option was specified to determine how
  # CodeDeploy handles files or directories that already exist in a
  # deployment target location, but weren't part of the previous successful
  # deployment. Valid values include "DISALLOW," "OVERWRITE," and "RETAIN."
  class InvalidFileExistsBehaviorException < ServiceError
    cbor_error InvalidFileExistsBehaviorExceptionPayload, message: message
  end

  struct InvalidGitHubAccountTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The GitHub token is not valid.
  class InvalidGitHubAccountTokenException < ServiceError
    cbor_error InvalidGitHubAccountTokenExceptionPayload, message: message
  end

  struct InvalidGitHubAccountTokenNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The format of the specified GitHub account connection name is invalid.
  class InvalidGitHubAccountTokenNameException < ServiceError
    cbor_error InvalidGitHubAccountTokenNameExceptionPayload, message: message
  end

  struct InvalidIamSessionArnExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The IAM session ARN was specified in an invalid format.
  class InvalidIamSessionArnException < ServiceError
    cbor_error InvalidIamSessionArnExceptionPayload, message: message
  end

  struct InvalidIamUserArnExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The user ARN was specified in an invalid format.
  class InvalidIamUserArnException < ServiceError
    cbor_error InvalidIamUserArnExceptionPayload, message: message
  end

  struct InvalidIgnoreApplicationStopFailuresValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The IgnoreApplicationStopFailures value is invalid. For Lambda
  # deployments, `false` is expected. For EC2/On-premises deployments,
  # `true` or `false` is expected.
  class InvalidIgnoreApplicationStopFailuresValueException < ServiceError
    cbor_error InvalidIgnoreApplicationStopFailuresValueExceptionPayload, message: message
  end

  struct InvalidInputExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The input was specified in an invalid format.
  class InvalidInputException < ServiceError
    cbor_error InvalidInputExceptionPayload, message: message
  end

  struct InvalidInstanceNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The on-premises instance name was specified in an invalid format.
  class InvalidInstanceNameException < ServiceError
    cbor_error InvalidInstanceNameExceptionPayload, message: message
  end

  struct InvalidInstanceStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified instance status does not exist.
  class InvalidInstanceStatusException < ServiceError
    cbor_error InvalidInstanceStatusExceptionPayload, message: message
  end

  struct InvalidInstanceTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid instance type was specified for instances in a blue/green
  # deployment. Valid values include "Blue" for an original environment and
  # "Green" for a replacement environment.
  class InvalidInstanceTypeException < ServiceError
    cbor_error InvalidInstanceTypeExceptionPayload, message: message
  end

  struct InvalidKeyPrefixFilterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified key prefix filter was specified in an invalid format.
  class InvalidKeyPrefixFilterException < ServiceError
    cbor_error InvalidKeyPrefixFilterExceptionPayload, message: message
  end

  struct InvalidLifecycleEventHookExecutionIdExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A lifecycle event hook is invalid. Review the `hooks` section in your
  # AppSpec file to ensure the lifecycle events and `hooks` functions are
  # valid.
  class InvalidLifecycleEventHookExecutionIdException < ServiceError
    cbor_error InvalidLifecycleEventHookExecutionIdExceptionPayload, message: message
  end

  struct InvalidLifecycleEventHookExecutionStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The result of a Lambda validation function that verifies a lifecycle
  # event is invalid. It should return `Succeeded` or `Failed`.
  class InvalidLifecycleEventHookExecutionStatusException < ServiceError
    cbor_error InvalidLifecycleEventHookExecutionStatusExceptionPayload, message: message
  end

  struct InvalidLoadBalancerInfoExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid load balancer name, or no load balancer name, was specified.
  class InvalidLoadBalancerInfoException < ServiceError
    cbor_error InvalidLoadBalancerInfoExceptionPayload, message: message
  end

  struct InvalidMinimumHealthyHostValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The minimum healthy instance value was specified in an invalid format.
  class InvalidMinimumHealthyHostValueException < ServiceError
    cbor_error InvalidMinimumHealthyHostValueExceptionPayload, message: message
  end

  struct InvalidNextTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The next token was specified in an invalid format.
  class InvalidNextTokenException < ServiceError
    cbor_error InvalidNextTokenExceptionPayload, message: message
  end

  struct InvalidOnPremisesTagCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A call was submitted that specified both OnPremisesTagFilters and
  # OnPremisesTagSet, but only one of these data types can be used in a
  # single call.
  class InvalidOnPremisesTagCombinationException < ServiceError
    cbor_error InvalidOnPremisesTagCombinationExceptionPayload, message: message
  end

  struct InvalidOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid operation was detected.
  class InvalidOperationException < ServiceError
    cbor_error InvalidOperationExceptionPayload, message: message
  end

  struct InvalidRegistrationStatusExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The registration status was specified in an invalid format.
  class InvalidRegistrationStatusException < ServiceError
    cbor_error InvalidRegistrationStatusExceptionPayload, message: message
  end

  struct InvalidRevisionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The revision was specified in an invalid format.
  class InvalidRevisionException < ServiceError
    cbor_error InvalidRevisionExceptionPayload, message: message
  end

  struct InvalidRoleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service role ARN was specified in an invalid format. Or, if an Auto
  # Scaling group was specified, the specified service role does not grant
  # the appropriate permissions to Amazon EC2 Auto Scaling.
  class InvalidRoleException < ServiceError
    cbor_error InvalidRoleExceptionPayload, message: message
  end

  struct InvalidSortByExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The column name to sort by is either not present or was specified in an
  # invalid format.
  class InvalidSortByException < ServiceError
    cbor_error InvalidSortByExceptionPayload, message: message
  end

  struct InvalidSortOrderExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The sort order was specified in an invalid format.
  class InvalidSortOrderException < ServiceError
    cbor_error InvalidSortOrderExceptionPayload, message: message
  end

  struct InvalidTagExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The tag was specified in an invalid format.
  class InvalidTagException < ServiceError
    cbor_error InvalidTagExceptionPayload, message: message
  end

  struct InvalidTagFilterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The tag filter was specified in an invalid format.
  class InvalidTagFilterException < ServiceError
    cbor_error InvalidTagFilterExceptionPayload, message: message
  end

  struct InvalidTagsToAddExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified tags are not valid.
  class InvalidTagsToAddException < ServiceError
    cbor_error InvalidTagsToAddExceptionPayload, message: message
  end

  struct InvalidTargetFilterNameExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The target filter name is invalid.
  class InvalidTargetFilterNameException < ServiceError
    cbor_error InvalidTargetFilterNameExceptionPayload, message: message
  end

  struct InvalidTargetGroupPairExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A target group pair associated with this deployment is not valid.
  class InvalidTargetGroupPairException < ServiceError
    cbor_error InvalidTargetGroupPairExceptionPayload, message: message
  end

  struct InvalidTargetInstancesExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The target instance configuration is invalid. Possible causes include:
  #
  # - Configuration data for target instances was entered for an in-place
  #   deployment.
  # - The limit of 10 tags for a tag type was exceeded.
  # - The combined length of the tag names exceeded the limit.
  # - A specified tag is not currently applied to any instances.
  class InvalidTargetInstancesException < ServiceError
    cbor_error InvalidTargetInstancesExceptionPayload, message: message
  end

  struct InvalidTimeRangeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified time range was specified in an invalid format.
  class InvalidTimeRangeException < ServiceError
    cbor_error InvalidTimeRangeExceptionPayload, message: message
  end

  struct InvalidTrafficRoutingConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration that specifies how traffic is routed during a
  # deployment is invalid.
  class InvalidTrafficRoutingConfigurationException < ServiceError
    cbor_error InvalidTrafficRoutingConfigurationExceptionPayload, message: message
  end

  struct InvalidTriggerConfigExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The trigger was specified in an invalid format.
  class InvalidTriggerConfigException < ServiceError
    cbor_error InvalidTriggerConfigExceptionPayload, message: message
  end

  struct InvalidUpdateOutdatedInstancesOnlyValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The UpdateOutdatedInstancesOnly value is invalid. For Lambda
  # deployments, `false` is expected. For EC2/On-premises deployments,
  # `true` or `false` is expected.
  class InvalidUpdateOutdatedInstancesOnlyValueException < ServiceError
    cbor_error InvalidUpdateOutdatedInstancesOnlyValueExceptionPayload, message: message
  end

  struct InvalidZonalDeploymentConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The `ZonalConfig` object is not valid.
  class InvalidZonalDeploymentConfigurationException < ServiceError
    cbor_error InvalidZonalDeploymentConfigurationExceptionPayload, message: message
  end

  # Information about a Lambda function specified in a deployment.
  class LambdaFunctionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a Lambda function.
    member function_name : ::String, "functionName"

    # The alias of a Lambda function. For more information, see [Lambda
    # Function
    # Aliases](https://docs.aws.amazon.com/lambda/latest/dg/aliases-intro.html)
    # in the *Lambda Developer Guide*.
    member function_alias : ::String, "functionAlias"

    # The version of a Lambda function that production traffic points to.
    member current_version : ::String, "currentVersion"

    # The version of a Lambda function that production traffic points to
    # after the Lambda function is deployed.
    member target_version : ::String, "targetVersion"

    # The percentage of production traffic that the target version of a
    # Lambda function receives.
    member target_version_weight : ::Float64, "targetVersionWeight", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Information about the target Lambda function during an Lambda
  # deployment.
  class LambdaTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # The unique ID of a deployment target that has a type of
    # `lambdaTarget`.
    member target_id : ::String, "targetId"

    # The Amazon Resource Name (ARN) of the target.
    member target_arn : ::String, "targetArn"

    # The status an Lambda deployment's target Lambda function.
    member status : (AWS::CodeDeploy::TargetStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::TargetStatus

    # The date and time when the target Lambda function was updated by a
    # deployment.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle events of the deployment to this target Lambda function.
    member lifecycle_events : ::Array(AWS::CodeDeploy::LifecycleEvent), "lifecycleEvents"

    # A `LambdaFunctionInfo` object that describes a target Lambda function.
    member lambda_function_info : AWS::CodeDeploy::LambdaFunctionInfo, "lambdaFunctionInfo"

    define_shape_methods
  end

  # Information about the most recent attempted or successful deployment to
  # a deployment group.
  class LastDeploymentInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId"

    # The status of the most recent deployment.
    member status : (AWS::CodeDeploy::DeploymentStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::DeploymentStatus

    # A timestamp that indicates when the most recent deployment to the
    # deployment group was complete.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the most recent deployment to the
    # deployment group started.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::LifecycleErrorCode, LifecycleErrorCode,
    {Success, "Success", ""},
    {ScriptMissing, "ScriptMissing", ""},
    {ScriptNotExecutable, "ScriptNotExecutable", ""},
    {ScriptTimedOut, "ScriptTimedOut", ""},
    {ScriptFailed, "ScriptFailed", ""},
    {UnknownError, "UnknownError", ""},
  )

  # Information about a deployment lifecycle event.
  class LifecycleEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The deployment lifecycle event name, such as `ApplicationStop`,
    # `BeforeInstall`, `AfterInstall`, `ApplicationStart`, or
    # `ValidateService`.
    member lifecycle_event_name : ::String, "lifecycleEventName"

    # Diagnostic information about the deployment lifecycle event.
    member diagnostics : AWS::CodeDeploy::Diagnostics, "diagnostics"

    # A timestamp that indicates when the deployment lifecycle event
    # started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that indicates when the deployment lifecycle event ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The deployment lifecycle event status:
    #
    # - Pending: The deployment lifecycle event is pending.
    # - InProgress: The deployment lifecycle event is in progress.
    # - Succeeded: The deployment lifecycle event ran successfully.
    # - Failed: The deployment lifecycle event has failed.
    # - Skipped: The deployment lifecycle event has been skipped.
    # - Unknown: The deployment lifecycle event is unknown.
    member status : (AWS::CodeDeploy::LifecycleEventStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::LifecycleEventStatus

    define_shape_methods
  end

  struct LifecycleEventAlreadyCompletedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An attempt to return the status of an already completed lifecycle event
  # occurred.
  class LifecycleEventAlreadyCompletedException < ServiceError
    cbor_error LifecycleEventAlreadyCompletedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::LifecycleEventStatus, LifecycleEventStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Skipped, "Skipped", ""},
    {Unknown, "Unknown", ""},
  )

  struct LifecycleHookLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The limit for lifecycle hooks was exceeded.
  class LifecycleHookLimitExceededException < ServiceError
    cbor_error LifecycleHookLimitExceededExceptionPayload, message: message
  end

  # Represents the input of a `ListApplicationRevisions` operation.
  class ListApplicationRevisionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # The column name to use to sort the list results:
    #
    # - `registerTime`: Sort by the time the revisions were registered with
    #   CodeDeploy.
    # - `firstUsedTime`: Sort by the time the revisions were first used in a
    #   deployment.
    # - `lastUsedTime`: Sort by the time the revisions were last used in a
    #   deployment.
    #
    # If not specified or set to null, the results are returned in an
    # arbitrary order.
    member sort_by : (AWS::CodeDeploy::ApplicationRevisionSortBy | ::String), "sortBy", converter: AWS::CodeDeploy::Converters::ApplicationRevisionSortBy

    # The order in which to sort the list results:
    #
    # - `ascending`: ascending order.
    # - `descending`: descending order.
    #
    # If not specified, the results are sorted in ascending order.
    #
    # If set to null, the results are sorted in an arbitrary order.
    member sort_order : (AWS::CodeDeploy::SortOrder | ::String), "sortOrder", converter: AWS::CodeDeploy::Converters::SortOrder

    # An Amazon S3 bucket name to limit the search for revisions.
    #
    # If set to null, all of the user's buckets are searched.
    member s3_bucket : ::String, "s3Bucket"

    # A key prefix for the set of Amazon S3 objects to limit the search for
    # revisions.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    # Whether to list revisions based on whether the revision is the target
    # revision of a deployment group:
    #
    # - `include`: List revisions that are target revisions of a deployment
    #   group.
    # - `exclude`: Do not list revisions that are target revisions of a
    #   deployment group.
    # - `ignore`: List all revisions.
    member deployed : (AWS::CodeDeploy::ListStateFilterAction | ::String), "deployed", converter: AWS::CodeDeploy::Converters::ListStateFilterAction

    # An identifier returned from the previous `ListApplicationRevisions`
    # call. It can be used to return the next set of applications in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListApplicationRevisions` operation.
  class ListApplicationRevisionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of locations that contain the matching revisions.
    member revisions : ::Array(AWS::CodeDeploy::RevisionLocation), "revisions"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list application revisions
    # call to return the next set of application revisions in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListApplications` operation.
  class ListApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier returned from the previous list applications call. It
    # can be used to return the next set of applications in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a ListApplications operation.
  class ListApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of application names.
    member applications : ::Array(::String), "applications"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list applications call to
    # return the next set of applications in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListDeploymentConfigs` operation.
  class ListDeploymentConfigsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier returned from the previous `ListDeploymentConfigs` call.
    # It can be used to return the next set of deployment configurations in
    # the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListDeploymentConfigs` operation.
  class ListDeploymentConfigsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of deployment configurations, including built-in configurations
    # such as `CodeDeployDefault.OneAtATime`.
    member deployment_configs_list : ::Array(::String), "deploymentConfigsList"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list deployment
    # configurations call to return the next set of deployment
    # configurations in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListDeploymentGroups` operation.
  class ListDeploymentGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # An identifier returned from the previous list deployment groups call.
    # It can be used to return the next set of deployment groups in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListDeploymentGroups` operation.
  class ListDeploymentGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The application name.
    member application_name : ::String, "applicationName"

    # A list of deployment group names.
    member deployment_groups : ::Array(::String), "deploymentGroups"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list deployment groups call
    # to return the next set of deployment groups in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListDeploymentInstances` operation.
  class ListDeploymentInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # An identifier returned from the previous list deployment instances
    # call. It can be used to return the next set of deployment instances in
    # the list.
    member next_token : ::String, "nextToken"

    # A subset of instances to list by status:
    #
    # - `Pending`: Include those instances with pending deployments.
    # - `InProgress`: Include those instances where deployments are still in
    #   progress.
    # - `Succeeded`: Include those instances with successful deployments.
    # - `Failed`: Include those instances with failed deployments.
    # - `Skipped`: Include those instances with skipped deployments.
    # - `Unknown`: Include those instances with deployments in an unknown
    #   state.
    member instance_status_filter : ::Array((AWS::CodeDeploy::InstanceStatus | ::String)), "instanceStatusFilter", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::InstanceStatus)

    # The set of instances in a blue/green deployment, either those in the
    # original environment ("BLUE") or those in the replacement environment
    # ("GREEN"), for which you want to view instance information.
    member instance_type_filter : ::Array((AWS::CodeDeploy::InstanceType | ::String)), "instanceTypeFilter", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::InstanceType)

    define_shape_methods
  end

  # Represents the output of a `ListDeploymentInstances` operation.
  class ListDeploymentInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of instance IDs.
    member instances_list : ::Array(::String), "instancesList"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list deployment instances
    # call to return the next set of deployment instances in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentTargetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # A token identifier returned from the previous `ListDeploymentTargets`
    # call. It can be used to return the next set of deployment targets in
    # the list.
    member next_token : ::String, "nextToken"

    # A key used to filter the returned targets. The two valid values are:
    #
    # - `TargetStatus` - A `TargetStatus` filter string can be `Failed`,
    #   `InProgress`, `Pending`, `Ready`, `Skipped`, `Succeeded`, or
    #   `Unknown`.
    # - `ServerInstanceLabel` - A `ServerInstanceLabel` filter string can be
    #   `Blue` or `Green`.
    member target_filters : ::Hash((AWS::CodeDeploy::TargetFilterName | ::String), ::Array(::String)), "targetFilters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CodeDeploy::TargetFilterName, AWS::JSON::IdentityConverter(::Array(::String)))

    define_shape_methods
  end

  class ListDeploymentTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique IDs of deployment targets.
    member target_ids : ::Array(::String), "targetIds"

    # If a large amount of information is returned, a token identifier is
    # also returned. It can be used in a subsequent `ListDeploymentTargets`
    # call to return the next set of deployment targets in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListDeployments` operation.
  class ListDeploymentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    #
    # **Note:**
    #
    # If `applicationName` is specified, then `deploymentGroupName` must be
    # specified. If it is not specified, then `deploymentGroupName` must not
    # be specified.
    member application_name : ::String, "applicationName"

    # The name of a deployment group for the specified application.
    #
    # **Note:**
    #
    # If `deploymentGroupName` is specified, then `applicationName` must be
    # specified. If it is not specified, then `applicationName` must not be
    # specified.
    member deployment_group_name : ::String, "deploymentGroupName"

    # The unique ID of an external resource for returning deployments linked
    # to the external resource.
    member external_id : ::String, "externalId"

    # A subset of deployments to list by status:
    #
    # - `Created`: Include created deployments in the resulting list.
    # - `Queued`: Include queued deployments in the resulting list.
    # - `In Progress`: Include in-progress deployments in the resulting
    #   list.
    # - `Succeeded`: Include successful deployments in the resulting list.
    # - `Failed`: Include failed deployments in the resulting list.
    # - `Stopped`: Include stopped deployments in the resulting list.
    member include_only_statuses : ::Array((AWS::CodeDeploy::DeploymentStatus | ::String)), "includeOnlyStatuses", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::DeploymentStatus)

    # A time range (start and end) for returning a subset of the list of
    # deployments.
    member create_time_range : AWS::CodeDeploy::TimeRange, "createTimeRange"

    # An identifier returned from the previous list deployments call. It can
    # be used to return the next set of deployments in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListDeployments` operation.
  class ListDeploymentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of deployment IDs.
    member deployments : ::Array(::String), "deployments"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list deployments call to
    # return the next set of deployments in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListGitHubAccountTokenNames` operation.
  class ListGitHubAccountTokenNamesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier returned from the previous `ListGitHubAccountTokenNames`
    # call. It can be used to return the next set of names in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListGitHubAccountTokenNames` operation.
  class ListGitHubAccountTokenNamesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of names of connections to GitHub accounts.
    member token_name_list : ::Array(::String), "tokenNameList"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent `ListGitHubAccountTokenNames`
    # call to return the next set of names in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListOnPremisesInstances` operation.
  class ListOnPremisesInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The registration status of the on-premises instances:
    #
    # - `Deregistered`: Include deregistered on-premises instances in the
    #   resulting list.
    # - `Registered`: Include registered on-premises instances in the
    #   resulting list.
    member registration_status : (AWS::CodeDeploy::RegistrationStatus | ::String), "registrationStatus", converter: AWS::CodeDeploy::Converters::RegistrationStatus

    # The on-premises instance tags that are used to restrict the
    # on-premises instance names returned.
    member tag_filters : ::Array(AWS::CodeDeploy::TagFilter), "tagFilters"

    # An identifier returned from the previous list on-premises instances
    # call. It can be used to return the next set of on-premises instances
    # in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of the list on-premises instances operation.
  class ListOnPremisesInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of matching on-premises instance names.
    member instance_names : ::Array(::String), "instanceNames"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list on-premises instances
    # call to return the next set of on-premises instances in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::ListStateFilterAction, ListStateFilterAction,
    {Include, "include", ""},
    {Exclude, "exclude", ""},
    {Ignore, "ignore", ""},
  )

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of a CodeDeploy resource. `ListTagsForResource` returns all
    # the tags associated with the resource that is identified by the
    # `ResourceArn`.
    member resource_arn : ::String, "ResourceArn", required: true

    # An identifier returned from the previous `ListTagsForResource` call.
    # It can be used to return the next set of applications in the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tags returned by `ListTagsForResource`. The tags are
    # associated with the resource identified by the input `ResourceArn`
    # parameter.
    member tags : ::Array(AWS::CodeDeploy::Tag), "Tags"

    # If a large amount of information is returned, an identifier is also
    # returned. It can be used in a subsequent list application revisions
    # call to return the next set of application revisions in the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about the Elastic Load Balancing load balancer or target
  # group used in a deployment.
  #
  # You can use load balancers and target groups in combination. For
  # example, if you have two Classic Load Balancers, and five target groups
  # tied to an Application Load Balancer, you can specify the two Classic
  # Load Balancers in `elbInfoList`, and the five target groups in
  # `targetGroupInfoList`.
  class LoadBalancerInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array that contains information about the load balancers to use for
    # load balancing in a deployment. If you're using Classic Load
    # Balancers, specify those load balancers in this array.
    #
    # **Note:**
    #
    # You can add up to 10 load balancers to the array.
    #
    # **Note:**
    #
    # If you're using Application Load Balancers or Network Load Balancers,
    # use the `targetGroupInfoList` array instead of this one.
    member elb_info_list : ::Array(AWS::CodeDeploy::ELBInfo), "elbInfoList"

    # An array that contains information about the target groups to use for
    # load balancing in a deployment. If you're using Application Load
    # Balancers and Network Load Balancers, specify their associated target
    # groups in this array.
    #
    # **Note:**
    #
    # You can add up to 10 target groups to the array.
    #
    # **Note:**
    #
    # If you're using Classic Load Balancers, use the `elbInfoList` array
    # instead of this one.
    member target_group_info_list : ::Array(AWS::CodeDeploy::TargetGroupInfo), "targetGroupInfoList"

    # The target group pair information. This is an array of
    # `TargeGroupPairInfo` objects with a maximum size of one.
    member target_group_pair_info_list : ::Array(AWS::CodeDeploy::TargetGroupPairInfo), "targetGroupPairInfoList"

    define_shape_methods
  end

  # Information about the minimum number of healthy instances.
  class MinimumHealthyHosts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The minimum healthy instance type:
    #
    # - `HOST_COUNT`: The minimum number of healthy instances as an absolute
    #   value.
    # - `FLEET_PERCENT`: The minimum number of healthy instances as a
    #   percentage of the total number of instances in the deployment.
    #
    # In an example of nine instances, if a HOST_COUNT of six is specified,
    # deploy to up to three instances at a time. The deployment is
    # successful if six or more instances are deployed to successfully.
    # Otherwise, the deployment fails. If a FLEET_PERCENT of 40 is
    # specified, deploy to up to five instances at a time. The deployment is
    # successful if four or more instances are deployed to successfully.
    # Otherwise, the deployment fails.
    #
    # **Note:**
    #
    # In a call to the `GetDeploymentConfig`, CodeDeployDefault.OneAtATime
    # returns a minimum healthy instance type of MOST_CONCURRENCY and a
    # value of 1. This means a deployment to only one instance at a time.
    # (You cannot set the type to MOST_CONCURRENCY, only to HOST_COUNT or
    # FLEET_PERCENT.) In addition, with CodeDeployDefault.OneAtATime,
    # CodeDeploy attempts to ensure that all instances but one are kept in a
    # healthy state during the deployment. Although this allows one instance
    # at a time to be taken offline for a new deployment, it also means that
    # if the deployment to the last instance fails, the overall deployment
    # is still successful.
    #
    # For more information, see [CodeDeploy Instance
    # Health](https://docs.aws.amazon.com/codedeploy/latest/userguide/instances-health.html)
    # in the *CodeDeploy User Guide*.
    member type_ : (AWS::CodeDeploy::MinimumHealthyHostsType | ::String), "type", converter: AWS::CodeDeploy::Converters::MinimumHealthyHostsType

    # The minimum healthy instance value.
    member value : ::Int32, "value", default: 0

    define_shape_methods
  end

  # Information about the minimum number of healthy instances per
  # Availability Zone.
  class MinimumHealthyHostsPerZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `type` associated with the `MinimumHealthyHostsPerZone` option.
    member type_ : (AWS::CodeDeploy::MinimumHealthyHostsPerZoneType | ::String), "type", converter: AWS::CodeDeploy::Converters::MinimumHealthyHostsPerZoneType

    # The `value` associated with the `MinimumHealthyHostsPerZone` option.
    member value : ::Int32, "value", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::MinimumHealthyHostsPerZoneType, MinimumHealthyHostsPerZoneType,
    {HostCount, "HOST_COUNT", ""},
    {FleetPercent, "FLEET_PERCENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::MinimumHealthyHostsType, MinimumHealthyHostsType,
    {HostCount, "HOST_COUNT", ""},
    {FleetPercent, "FLEET_PERCENT", ""},
  )

  struct MultipleIamArnsProvidedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # Both an user ARN and an IAM session ARN were included in the request.
  # Use only one ARN type.
  class MultipleIamArnsProvidedException < ServiceError
    cbor_error MultipleIamArnsProvidedExceptionPayload, message: message
  end

  # Information about groups of on-premises instance tags.
  class OnPremisesTagSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list that contains other lists of on-premises instance tag groups.
    # For an instance to be included in the deployment group, it must be
    # identified by all of the tag groups in the list.
    member on_premises_tag_set_list : ::Array(::Array(AWS::CodeDeploy::TagFilter)), "onPremisesTagSetList"

    define_shape_methods
  end

  struct OperationNotSupportedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The API used does not support the deployment.
  class OperationNotSupportedException < ServiceError
    cbor_error OperationNotSupportedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::OutdatedInstancesStrategy, OutdatedInstancesStrategy,
    {Update, "UPDATE", ""},
    {Ignore, "IGNORE", ""},
  )

  class PutLifecycleEventHookExecutionStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a deployment. Pass this ID to a Lambda function that
    # validates a deployment lifecycle event.
    member deployment_id : ::String, "deploymentId"

    # The execution ID of a deployment's lifecycle hook. A deployment
    # lifecycle hook is specified in the `hooks` section of the AppSpec
    # file.
    member lifecycle_event_hook_execution_id : ::String, "lifecycleEventHookExecutionId"

    # The result of a Lambda function that validates a deployment lifecycle
    # event. The values listed in **Valid Values** are valid for lifecycle
    # statuses in general; however, only `Succeeded` and `Failed` can be
    # passed successfully in your API call.
    member status : (AWS::CodeDeploy::LifecycleEventStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::LifecycleEventStatus

    define_shape_methods
  end

  class PutLifecycleEventHookExecutionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The execution ID of the lifecycle event hook. A hook is specified in
    # the `hooks` section of the deployment's AppSpec file.
    member lifecycle_event_hook_execution_id : ::String, "lifecycleEventHookExecutionId"

    define_shape_methods
  end

  # **Deprecated.** RawString and String revision type are deprecated, use
  # AppSpecContent type instead.
  #
  # A revision for an Lambda deployment that is a YAML-formatted or
  # JSON-formatted string. For Lambda deployments, the revision is the same
  # as the AppSpec file.
  class RawString
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The YAML-formatted or JSON-formatted revision string. It includes
    # information about which Lambda function to update and optional Lambda
    # functions that validate deployment lifecycle events.
    member content : ::String, "content"

    # The SHA256 hash value of the revision content.
    member sha256 : ::String, "sha256"

    define_shape_methods
  end

  # Represents the input of a RegisterApplicationRevision operation.
  class RegisterApplicationRevisionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an CodeDeploy application associated with the user or
    # Amazon Web Services account.
    member application_name : ::String, "applicationName", required: true

    # A comment about the revision.
    member description : ::String, "description"

    # **Required.**
    # Information about the application revision to register, including type
    # and location.
    member revision : AWS::CodeDeploy::RevisionLocation, "revision", required: true

    define_shape_methods
  end

  # Represents the input of the register on-premises instance operation.
  class RegisterOnPremisesInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the on-premises instance to register.
    member instance_name : ::String, "instanceName", required: true

    # The ARN of the IAM session to associate with the on-premises instance.
    member iam_session_arn : ::String, "iamSessionArn"

    # The ARN of the user to associate with the on-premises instance.
    member iam_user_arn : ::String, "iamUserArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::RegistrationStatus, RegistrationStatus,
    {Registered, "Registered", ""},
    {Deregistered, "Deregistered", ""},
  )

  # Information about deployments related to the specified deployment.
  class RelatedDeployments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The deployment ID of the root deployment that triggered this
    # deployment.
    member auto_update_outdated_instances_root_deployment_id : ::String, "autoUpdateOutdatedInstancesRootDeploymentId"

    # The deployment IDs of 'auto-update outdated instances' deployments
    # triggered by this deployment.
    member auto_update_outdated_instances_deployment_ids : ::Array(::String), "autoUpdateOutdatedInstancesDeploymentIds"

    define_shape_methods
  end

  # Represents the input of a `RemoveTagsFromOnPremisesInstances` operation.
  class RemoveTagsFromOnPremisesInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key-value pairs to remove from the on-premises instances.
    member tags : ::Array(AWS::CodeDeploy::Tag), "tags", required: true

    # **Required.**
    # The names of the on-premises instances from which to remove tags.
    member instance_names : ::Array(::String), "instanceNames", required: true

    define_shape_methods
  end

  struct ResourceArnRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The ARN of a resource is required, but was not found.
  class ResourceArnRequiredException < ServiceError
    cbor_error ResourceArnRequiredExceptionPayload, message: message
  end

  struct ResourceValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource could not be validated.
  class ResourceValidationException < ServiceError
    cbor_error ResourceValidationExceptionPayload, message: message
  end

  struct RevisionDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The named revision does not exist with the user or Amazon Web Services
  # account.
  class RevisionDoesNotExistException < ServiceError
    cbor_error RevisionDoesNotExistExceptionPayload, message: message
  end

  # Information about an application revision.
  class RevisionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the location and type of an application revision.
    member revision_location : AWS::CodeDeploy::RevisionLocation, "revisionLocation"

    # Information about an application revision, including usage details and
    # associated deployment groups.
    member generic_revision_info : AWS::CodeDeploy::GenericRevisionInfo, "genericRevisionInfo"

    define_shape_methods
  end

  # Information about the location of an application revision.
  class RevisionLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of application revision:
    #
    # - S3: An application revision stored in Amazon S3.
    # - GitHub: An application revision stored in GitHub (EC2/On-premises
    #   deployments only).
    # - String: A YAML-formatted or JSON-formatted string (Lambda
    #   deployments only).
    # - AppSpecContent: An `AppSpecContent` object that contains the
    #   contents of an AppSpec file for an Lambda or Amazon ECS deployment.
    #   The content is formatted as JSON or YAML stored as a RawString.
    member revision_type : (AWS::CodeDeploy::RevisionLocationType | ::String), "revisionType", converter: AWS::CodeDeploy::Converters::RevisionLocationType

    # Information about the location of a revision stored in Amazon S3.
    member s3_location : AWS::CodeDeploy::S3Location, "s3Location"

    # Information about the location of application artifacts stored in
    # GitHub.
    member git_hub_location : AWS::CodeDeploy::GitHubLocation, "gitHubLocation"

    # Information about the location of an Lambda deployment revision stored
    # as a RawString.
    member string : AWS::CodeDeploy::RawString, "string"

    # The content of an AppSpec file for an Lambda or Amazon ECS deployment.
    # The content is formatted as JSON or YAML and stored as a RawString.
    member app_spec_content : AWS::CodeDeploy::AppSpecContent, "appSpecContent"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::RevisionLocationType, RevisionLocationType,
    {S3, "S3", ""},
    {GitHub, "GitHub", ""},
    {String, "String", ""},
    {AppSpecContent, "AppSpecContent", ""},
  )

  struct RevisionRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The revision ID was not specified.
  class RevisionRequiredException < ServiceError
    cbor_error RevisionRequiredExceptionPayload, message: message
  end

  struct RoleRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The role ID was not specified.
  class RoleRequiredException < ServiceError
    cbor_error RoleRequiredExceptionPayload, message: message
  end

  # Information about a deployment rollback.
  class RollbackInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the deployment rollback.
    member rollback_deployment_id : ::String, "rollbackDeploymentId"

    # The deployment ID of the deployment that was underway and triggered a
    # rollback deployment because it failed or was stopped.
    member rollback_triggering_deployment_id : ::String, "rollbackTriggeringDeploymentId"

    # Information that describes the status of a deployment rollback (for
    # example, whether the deployment can't be rolled back, is in progress,
    # failed, or succeeded).
    member rollback_message : ::String, "rollbackMessage"

    define_shape_methods
  end

  # Information about the location of application artifacts stored in Amazon
  # S3.
  class S3Location
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Amazon S3 bucket where the application revision is
    # stored.
    member bucket : ::String, "bucket"

    # The name of the Amazon S3 object that represents the bundled artifacts
    # for the application revision.
    member key : ::String, "key"

    # The file type of the application revision. Must be one of the
    # following:
    #
    # - `tar`: A tar archive file.
    # - `tgz`: A compressed tar archive file.
    # - `zip`: A zip archive file.
    # - `YAML`: A YAML-formatted file.
    # - `JSON`: A JSON-formatted file.
    member bundle_type : (AWS::CodeDeploy::BundleType | ::String), "bundleType", converter: AWS::CodeDeploy::Converters::BundleType

    # A specific version of the Amazon S3 object that represents the bundled
    # artifacts for the application revision.
    #
    # If the version is not specified, the system uses the most recent
    # version by default.
    member version : ::String, "version"

    # The ETag of the Amazon S3 object that represents the bundled artifacts
    # for the application revision.
    #
    # If the ETag is not specified as an input parameter, ETag validation of
    # the object is skipped.
    member e_tag : ::String, "eTag"

    define_shape_methods
  end

  class SkipWaitTimeForInstanceTerminationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of a blue/green deployment for which you want to skip
    # the instance termination wait time.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::SortOrder, SortOrder,
    {Ascending, "ascending", ""},
    {Descending, "descending", ""},
  )

  # Represents the input of a `StopDeployment` operation.
  class StopDeploymentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of a deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # Indicates, when a deployment is stopped, whether instances that have
    # been updated should be rolled back to the previous version of the
    # application revision.
    member auto_rollback_enabled : ::Bool, "autoRollbackEnabled"

    define_shape_methods
  end

  # Represents the output of a `StopDeployment` operation.
  class StopDeploymentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the stop deployment operation:
    #
    # - Pending: The stop operation is pending.
    # - Succeeded: The stop operation was successful.
    member status : (AWS::CodeDeploy::StopStatus | ::String), "status", converter: AWS::CodeDeploy::Converters::StopStatus

    # An accompanying status message.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::StopStatus, StopStatus,
    {Pending, "Pending", ""},
    {Succeeded, "Succeeded", ""},
  )

  # Information about a tag.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag's key.
    member key : ::String, "Key"

    # The tag's value.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Information about an on-premises instance tag filter.
  class TagFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The on-premises instance tag filter key.
    member key : ::String, "Key"

    # The on-premises instance tag filter value.
    member value : ::String, "Value"

    # The on-premises instance tag filter type:
    #
    # - KEY_ONLY: Key only.
    # - VALUE_ONLY: Value only.
    # - KEY_AND_VALUE: Key and value.
    member type_ : (AWS::CodeDeploy::TagFilterType | ::String), "Type", converter: AWS::CodeDeploy::Converters::TagFilterType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TagFilterType, TagFilterType,
    {KeyOnly, "KEY_ONLY", ""},
    {ValueOnly, "VALUE_ONLY", ""},
    {KeyAndValue, "KEY_AND_VALUE", ""},
  )

  struct TagLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum allowed number of tags was exceeded.
  class TagLimitExceededException < ServiceError
    cbor_error TagLimitExceededExceptionPayload, message: message
  end

  struct TagRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A tag was not specified.
  class TagRequiredException < ServiceError
    cbor_error TagRequiredExceptionPayload, message: message
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of a resource, such as a CodeDeploy application or deployment
    # group.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tags that `TagResource` associates with a resource. The
    # resource is identified by the `ResourceArn` input parameter.
    member tags : ::Array(AWS::CodeDeploy::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct TagSetListLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of tag groups included in the tag set list exceeded the
  # maximum allowed limit of 3.
  class TagSetListLimitExceededException < ServiceError
    cbor_error TagSetListLimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TargetFilterName, TargetFilterName,
    {TargetStatus, "TargetStatus", ""},
    {ServerInstanceLabel, "ServerInstanceLabel", ""},
  )

  # Information about a target group in Elastic Load Balancing to use in a
  # deployment. Instances are registered as targets in a target group, and
  # traffic is routed to the target group.
  class TargetGroupInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For blue/green deployments, the name of the target group that
    # instances in the original environment are deregistered from, and
    # instances in the replacement environment are registered with. For
    # in-place deployments, the name of the target group that instances are
    # deregistered from, so they are not serving traffic during a
    # deployment, and then re-registered with after the deployment is
    # complete.
    member name : ::String, "name"

    define_shape_methods
  end

  # Information about two target groups and how traffic is routed during an
  # Amazon ECS deployment. An optional test traffic route can be specified.
  class TargetGroupPairInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One pair of target groups. One is associated with the original task
    # set. The second is associated with the task set that serves traffic
    # after the deployment is complete.
    member target_groups : ::Array(AWS::CodeDeploy::TargetGroupInfo), "targetGroups"

    # The path used by a load balancer to route production traffic when an
    # Amazon ECS deployment is complete.
    member prod_traffic_route : AWS::CodeDeploy::TrafficRoute, "prodTrafficRoute"

    # An optional path used by a load balancer to route test traffic after
    # an Amazon ECS deployment. Validation can occur while test traffic is
    # served during a deployment.
    member test_traffic_route : AWS::CodeDeploy::TrafficRoute, "testTrafficRoute"

    define_shape_methods
  end

  # Information about the instances to be used in the replacement
  # environment in a blue/green deployment.
  class TargetInstances
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag filter key, type, and value used to identify Amazon EC2
    # instances in a replacement environment for a blue/green deployment.
    # Cannot be used in the same call as `ec2TagSet`.
    member tag_filters : ::Array(AWS::CodeDeploy::EC2TagFilter), "tagFilters"

    # The names of one or more Auto Scaling groups to identify a replacement
    # environment for a blue/green deployment.
    member auto_scaling_groups : ::Array(::String), "autoScalingGroups"

    # Information about the groups of Amazon EC2 instance tags that an
    # instance must be identified by in order for it to be included in the
    # replacement environment for a blue/green deployment. Cannot be used in
    # the same call as `tagFilters`.
    member ec2_tag_set : AWS::CodeDeploy::EC2TagSet, "ec2TagSet"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TargetLabel, TargetLabel,
    {Blue, "Blue", ""},
    {Green, "Green", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TargetStatus, TargetStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Skipped, "Skipped", ""},
    {Unknown, "Unknown", ""},
    {Ready, "Ready", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # An API function was called too frequently.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # A configuration that shifts traffic from one version of a Lambda
  # function or Amazon ECS task set to another in two increments. The
  # original and target Lambda function versions or ECS task sets are
  # specified in the deployment's AppSpec file.
  class TimeBasedCanary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage of traffic to shift in the first increment of a
    # `TimeBasedCanary` deployment.
    member canary_percentage : ::Int32, "canaryPercentage", default: 0

    # The number of minutes between the first and second traffic shifts of a
    # `TimeBasedCanary` deployment.
    member canary_interval : ::Int32, "canaryInterval", default: 0

    define_shape_methods
  end

  # A configuration that shifts traffic from one version of a Lambda
  # function or ECS task set to another in equal increments, with an equal
  # number of minutes between each increment. The original and target Lambda
  # function versions or ECS task sets are specified in the deployment's
  # AppSpec file.
  class TimeBasedLinear
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage of traffic that is shifted at the start of each
    # increment of a `TimeBasedLinear` deployment.
    member linear_percentage : ::Int32, "linearPercentage", default: 0

    # The number of minutes between each incremental traffic shift of a
    # `TimeBasedLinear` deployment.
    member linear_interval : ::Int32, "linearInterval", default: 0

    define_shape_methods
  end

  # Information about a time range.
  class TimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The start time of the time range.
    #
    # **Note:**
    #
    # Specify null to leave the start time open-ended.
    member start : ::Time, "start", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the time range.
    #
    # **Note:**
    #
    # Specify null to leave the end time open-ended.
    member end_ : ::Time, "end", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about a listener. The listener contains the path used to
  # route traffic that is received from the load balancer to a target group.
  class TrafficRoute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of one listener. The listener
    # identifies the route between a target group and a load balancer. This
    # is an array of strings with a maximum size of one.
    member listener_arns : ::Array(::String), "listenerArns"

    define_shape_methods
  end

  # The configuration that specifies how traffic is shifted from one version
  # of a Lambda function to another version during an Lambda deployment, or
  # from one Amazon ECS task set to another during an Amazon ECS deployment.
  class TrafficRoutingConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of traffic shifting (`TimeBasedCanary` or `TimeBasedLinear`)
    # used by a deployment configuration.
    member type_ : (AWS::CodeDeploy::TrafficRoutingType | ::String), "type", converter: AWS::CodeDeploy::Converters::TrafficRoutingType

    # A configuration that shifts traffic from one version of a Lambda
    # function or ECS task set to another in two increments. The original
    # and target Lambda function versions or ECS task sets are specified in
    # the deployment's AppSpec file.
    member time_based_canary : AWS::CodeDeploy::TimeBasedCanary, "timeBasedCanary"

    # A configuration that shifts traffic from one version of a Lambda
    # function or Amazon ECS task set to another in equal increments, with
    # an equal number of minutes between each increment. The original and
    # target Lambda function versions or Amazon ECS task sets are specified
    # in the deployment's AppSpec file.
    member time_based_linear : AWS::CodeDeploy::TimeBasedLinear, "timeBasedLinear"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TrafficRoutingType, TrafficRoutingType,
    {TimeBasedCanary, "TimeBasedCanary", ""},
    {TimeBasedLinear, "TimeBasedLinear", ""},
    {AllAtOnce, "AllAtOnce", ""},
  )

  # Information about notification triggers for the deployment group.
  class TriggerConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the notification trigger.
    member trigger_name : ::String, "triggerName"

    # The Amazon Resource Name (ARN) of the Amazon Simple Notification
    # Service topic through which notifications about deployment or instance
    # events are sent.
    member trigger_target_arn : ::String, "triggerTargetArn"

    # The event type or types for which notifications are triggered.
    member trigger_events : ::Array((AWS::CodeDeploy::TriggerEventType | ::String)), "triggerEvents", converter: ::JSON::ArrayConverter(AWS::CodeDeploy::Converters::TriggerEventType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeDeploy::TriggerEventType, TriggerEventType,
    {DeploymentStart, "DeploymentStart", ""},
    {DeploymentSuccess, "DeploymentSuccess", ""},
    {DeploymentFailure, "DeploymentFailure", ""},
    {DeploymentStop, "DeploymentStop", ""},
    {DeploymentRollback, "DeploymentRollback", ""},
    {DeploymentReady, "DeploymentReady", ""},
    {InstanceStart, "InstanceStart", ""},
    {InstanceSuccess, "InstanceSuccess", ""},
    {InstanceFailure, "InstanceFailure", ""},
    {InstanceReady, "InstanceReady", ""},
  )

  struct TriggerTargetsLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum allowed number of triggers was exceeded.
  class TriggerTargetsLimitExceededException < ServiceError
    cbor_error TriggerTargetsLimitExceededExceptionPayload, message: message
  end

  struct UnsupportedActionForDeploymentTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message that corresponds to the exception thrown by CodeDeploy.
    member message : ::String, "message"

    define_shape_methods
  end

  # A call was submitted that is not supported for the specified deployment
  # type.
  class UnsupportedActionForDeploymentTypeException < ServiceError
    cbor_error UnsupportedActionForDeploymentTypeExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that specifies from which resource to
    # disassociate the tags with the keys in the `TagKeys` input parameter.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of keys of `Tag` objects. The `Tag` objects identified by the
    # keys are disassociated from the resource specified by the
    # `ResourceArn` input parameter.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Represents the input of an `UpdateApplication` operation.
  class UpdateApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current name of the application you want to change.
    member application_name : ::String, "applicationName"

    # The new name to give the application.
    member new_application_name : ::String, "newApplicationName"

    define_shape_methods
  end

  # Represents the input of an `UpdateDeploymentGroup` operation.
  class UpdateDeploymentGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The application name that corresponds to the deployment group to
    # update.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # The current name of the deployment group.
    member current_deployment_group_name : ::String, "currentDeploymentGroupName", required: true

    # The new name of the deployment group, if you want to change it.
    member new_deployment_group_name : ::String, "newDeploymentGroupName"

    # The replacement deployment configuration name to use, if you want to
    # change it.
    member deployment_config_name : ::String, "deploymentConfigName"

    # The replacement set of Amazon EC2 tags on which to filter, if you want
    # to change them. To keep the existing tags, enter their names. To
    # remove tags, do not enter any tag names.
    member ec2_tag_filters : ::Array(AWS::CodeDeploy::EC2TagFilter), "ec2TagFilters"

    # The replacement set of on-premises instance tags on which to filter,
    # if you want to change them. To keep the existing tags, enter their
    # names. To remove tags, do not enter any tag names.
    member on_premises_instance_tag_filters : ::Array(AWS::CodeDeploy::TagFilter), "onPremisesInstanceTagFilters"

    # The replacement list of Auto Scaling groups to be included in the
    # deployment group, if you want to change them.
    #
    # - To keep the Auto Scaling groups, enter their names or do not specify
    #   this parameter.
    # - To remove Auto Scaling groups, specify a non-null empty list of Auto
    #   Scaling group names to detach all CodeDeploy-managed Auto Scaling
    #   lifecycle hooks. For examples, see [Amazon EC2 instances in an
    #   Amazon EC2 Auto Scaling group fail to launch and receive the error
    #   "Heartbeat
    #   Timeout"](https://docs.aws.amazon.com/codedeploy/latest/userguide/troubleshooting-auto-scaling.html#troubleshooting-auto-scaling-heartbeat)
    #   in the *CodeDeploy User Guide*.
    member auto_scaling_groups : ::Array(::String), "autoScalingGroups"

    # A replacement ARN for the service role, if you want to change it.
    member service_role_arn : ::String, "serviceRoleArn"

    # Information about triggers to change when the deployment group is
    # updated. For examples, see [Edit a Trigger in a CodeDeploy Deployment
    # Group](https://docs.aws.amazon.com/codedeploy/latest/userguide/how-to-notify-edit.html)
    # in the *CodeDeploy User Guide*.
    member trigger_configurations : ::Array(AWS::CodeDeploy::TriggerConfig), "triggerConfigurations"

    # Information to add or change about Amazon CloudWatch alarms when the
    # deployment group is updated.
    member alarm_configuration : AWS::CodeDeploy::AlarmConfiguration, "alarmConfiguration"

    # Information for an automatic rollback configuration that is added or
    # changed when a deployment group is updated.
    member auto_rollback_configuration : AWS::CodeDeploy::AutoRollbackConfiguration, "autoRollbackConfiguration"

    # Indicates what happens when new Amazon EC2 instances are launched
    # mid-deployment and do not receive the deployed application revision.
    #
    # If this option is set to `UPDATE` or is unspecified, CodeDeploy
    # initiates one or more 'auto-update outdated instances' deployments to
    # apply the deployed application revision to the new Amazon EC2
    # instances.
    #
    # If this option is set to `IGNORE`, CodeDeploy does not initiate a
    # deployment to update the new Amazon EC2 instances. This may result in
    # instances having different revisions.
    member outdated_instances_strategy : (AWS::CodeDeploy::OutdatedInstancesStrategy | ::String), "outdatedInstancesStrategy", converter: AWS::CodeDeploy::Converters::OutdatedInstancesStrategy

    # Information about the type of deployment, either in-place or
    # blue/green, you want to run and whether to route deployment traffic
    # behind a load balancer.
    member deployment_style : AWS::CodeDeploy::DeploymentStyle, "deploymentStyle"

    # Information about blue/green deployment options for a deployment
    # group.
    member blue_green_deployment_configuration : AWS::CodeDeploy::BlueGreenDeploymentConfiguration, "blueGreenDeploymentConfiguration"

    # Information about the load balancer used in a deployment.
    member load_balancer_info : AWS::CodeDeploy::LoadBalancerInfo, "loadBalancerInfo"

    # Information about groups of tags applied to on-premises instances. The
    # deployment group includes only Amazon EC2 instances identified by all
    # the tag groups.
    member ec2_tag_set : AWS::CodeDeploy::EC2TagSet, "ec2TagSet"

    # The target Amazon ECS services in the deployment group. This applies
    # only to deployment groups that use the Amazon ECS compute platform. A
    # target Amazon ECS service is specified as an Amazon ECS cluster and
    # service name pair using the format `:`.
    member ecs_services : ::Array(AWS::CodeDeploy::ECSService), "ecsServices"

    # Information about an on-premises instance tag set. The deployment
    # group includes only on-premises instances identified by all the tag
    # groups.
    member on_premises_tag_set : AWS::CodeDeploy::OnPremisesTagSet, "onPremisesTagSet"

    member ec2_deployment_options : AWS::CodeDeploy::EC2DeploymentOptions, "ec2DeploymentOptions"

    # Information about deployment queuing for the deployment group.
    member deployment_queue : AWS::CodeDeploy::DeploymentQueue, "deploymentQueue"

    # This parameter only applies if you are using CodeDeploy with Amazon
    # EC2 Auto Scaling. For more information, see [Integrating CodeDeploy
    # with Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html)
    # in the *CodeDeploy User Guide*.
    #
    # Set `terminationHookEnabled` to `true` to have CodeDeploy install a
    # termination hook into your Auto Scaling group when you update a
    # deployment group. When this hook is installed, CodeDeploy will perform
    # termination deployments.
    #
    # For information about termination deployments, see [Enabling
    # termination deployments during Auto Scaling scale-in
    # events](https://docs.aws.amazon.com/codedeploy/latest/userguide/integrations-aws-auto-scaling.html#integrations-aws-auto-scaling-behaviors-hook-enable)
    # in the *CodeDeploy User Guide*.
    #
    # For more information about Auto Scaling scale-in events, see the
    # [Scale
    # in](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-lifecycle.html#as-lifecycle-scale-in)
    # topic in the *Amazon EC2 Auto Scaling User Guide*.
    member termination_hook_enabled : ::Bool, "terminationHookEnabled"

    define_shape_methods
  end

  # Represents the output of an `UpdateDeploymentGroup` operation.
  class UpdateDeploymentGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the output contains no data, and the corresponding deployment group
    # contained at least one Auto Scaling group, CodeDeploy successfully
    # removed all corresponding Auto Scaling lifecycle event hooks from the
    # Amazon Web Services account. If the output contains data, CodeDeploy
    # could not remove some Auto Scaling lifecycle event hooks from the
    # Amazon Web Services account.
    member hooks_not_cleaned_up : ::Array(AWS::CodeDeploy::AutoScalingGroup), "hooksNotCleanedUp"

    define_shape_methods
  end

  # Configure the `ZonalConfig` object if you want CodeDeploy to deploy your
  # application to one [Availability
  # Zone](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html#concepts-availability-zones)
  # at a time, within an Amazon Web Services Region. By deploying to one
  # Availability Zone at a time, you can expose your deployment to a
  # progressively larger audience as confidence in the deployment's
  # performance and viability grows. If you don't configure the
  # `ZonalConfig` object, CodeDeploy deploys your application to a random
  # selection of hosts across a Region.
  #
  # For more information about the zonal configuration feature, see [zonal
  # configuration](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations-create.html#zonal-config)
  # in the *CodeDeploy User Guide*.
  class ZonalConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The period of time, in seconds, that CodeDeploy must wait after
    # completing a deployment to the *first* Availability Zone. CodeDeploy
    # will wait this amount of time before starting a deployment to the
    # second Availability Zone. You might set this option if you want to
    # allow extra bake time for the first Availability Zone. If you don't
    # specify a value for `firstZoneMonitorDurationInSeconds`, then
    # CodeDeploy uses the `monitorDurationInSeconds` value for the first
    # Availability Zone.
    #
    # For more information about the zonal configuration feature, see [zonal
    # configuration](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations-create.html#zonal-config)
    # in the *CodeDeploy User Guide*.
    member first_zone_monitor_duration_in_seconds : ::Int64, "firstZoneMonitorDurationInSeconds"

    # The period of time, in seconds, that CodeDeploy must wait after
    # completing a deployment to an Availability Zone. CodeDeploy will wait
    # this amount of time before starting a deployment to the next
    # Availability Zone. Consider adding a monitor duration to give the
    # deployment some time to prove itself (or 'bake') in one Availability
    # Zone before it is released in the next zone. If you don't specify a
    # `monitorDurationInSeconds`, CodeDeploy starts deploying to the next
    # Availability Zone immediately.
    #
    # For more information about the zonal configuration feature, see [zonal
    # configuration](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations-create.html#zonal-config)
    # in the *CodeDeploy User Guide*.
    member monitor_duration_in_seconds : ::Int64, "monitorDurationInSeconds"

    # The number or percentage of instances that must remain available per
    # Availability Zone during a deployment. This option works in
    # conjunction with the `MinimumHealthyHosts` option. For more
    # information, see [About the minimum number of healthy hosts per
    # Availability
    # Zone](https://docs.aws.amazon.com/codedeploy/latest/userguide/instances-health.html#minimum-healthy-hosts-az)
    # in the *CodeDeploy User Guide*.
    #
    # If you don't specify the `minimumHealthyHostsPerZone` option, then
    # CodeDeploy uses a default value of `0` percent.
    #
    # For more information about the zonal configuration feature, see [zonal
    # configuration](https://docs.aws.amazon.com/codedeploy/latest/userguide/deployment-configurations-create.html#zonal-config)
    # in the *CodeDeploy User Guide*.
    member minimum_healthy_hosts_per_zone : AWS::CodeDeploy::MinimumHealthyHostsPerZone, "minimumHealthyHostsPerZone"

    define_shape_methods
  end
end
