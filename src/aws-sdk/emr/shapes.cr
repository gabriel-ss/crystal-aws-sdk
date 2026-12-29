require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EMR
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ActionOnFailure, ActionOnFailure,
    {TerminateJobFlow, "TERMINATE_JOB_FLOW", ""},
    {TerminateCluster, "TERMINATE_CLUSTER", ""},
    {CancelAndWait, "CANCEL_AND_WAIT", ""},
    {Continue, "CONTINUE", ""},
  )

  class AddInstanceFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # Specifies the configuration of the instance fleet.
    member instance_fleet : AWS::EMR::InstanceFleetConfig, "InstanceFleet", required: true

    define_shape_methods
  end

  class AddInstanceFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId"

    # The unique identifier of the instance fleet.
    member instance_fleet_id : ::String, "InstanceFleetId"

    # The Amazon Resource Name of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    define_shape_methods
  end

  # Input to an AddInstanceGroups call.
  class AddInstanceGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Instance groups to add.
    member instance_groups : ::Array(AWS::EMR::InstanceGroupConfig), "InstanceGroups", required: true

    # **Required.**
    # Job flow in which to add the instance groups.
    member job_flow_id : ::String, "JobFlowId", required: true

    define_shape_methods
  end

  # Output from an AddInstanceGroups call.
  class AddInstanceGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job flow ID in which the instance groups are added.
    member job_flow_id : ::String, "JobFlowId"

    # Instance group IDs of the newly created instance groups.
    member instance_group_ids : ::Array(::String), "InstanceGroupIds"

    # The Amazon Resource Name of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    define_shape_methods
  end

  # The input argument to the AddJobFlowSteps operation.
  class AddJobFlowStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that uniquely identifies the job flow. This identifier is
    # returned by RunJobFlow and can also be obtained from ListClusters.
    member job_flow_id : ::String, "JobFlowId", required: true

    # **Required.**
    # A list of StepConfig to be executed by the job flow.
    member steps : ::Array(AWS::EMR::StepConfig), "Steps", required: true

    # The Amazon Resource Name (ARN) of the runtime role for a step on the
    # cluster. The runtime role can be a cross-account IAM role. The runtime
    # role ARN is a combination of account ID, role name, and role type
    # using the following format:
    # `arn:partition:service:region:account:resource`.
    #
    # For example, `arn:aws:IAM::1234567890:role/ReadOnly` is a correctly
    # formatted runtime role ARN.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    define_shape_methods
  end

  # The output for the AddJobFlowSteps operation.
  class AddJobFlowStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of the list of steps added to the job flow.
    member step_ids : ::Array(::String), "StepIds"

    define_shape_methods
  end

  # This input identifies an Amazon EMR resource and a list of tags to
  # attach.
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EMR resource identifier to which tags will be added. For
    # example, a cluster identifier or an Amazon EMR Studio ID.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A list of tags to associate with a resource. Tags are user-defined
    # key-value pairs that consist of a required key string with a maximum
    # of 128 characters, and an optional value string with a maximum of 256
    # characters.
    member tags : ::Array(AWS::EMR::Tag), "Tags", required: true

    # The ID of the cluster that scopes the tag operation. Required when the
    # resource being tagged is a session-scoped resource.
    member cluster_id : ::String, "ClusterId"

    define_shape_methods
  end

  # This output indicates the result of adding tags to a resource.
  class AddTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::AdjustmentType, AdjustmentType,
    {ChangeInCapacity, "CHANGE_IN_CAPACITY", ""},
    {PercentChangeInCapacity, "PERCENT_CHANGE_IN_CAPACITY", ""},
    {ExactCapacity, "EXACT_CAPACITY", ""},
  )

  # With Amazon EMR release version 4.0 and later, the only accepted
  # parameter is the application name. To pass arguments to applications,
  # you use configuration classifications specified using configuration JSON
  # objects. For more information, see [Configuring
  # Applications](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-configure-apps.html).
  #
  # With earlier Amazon EMR releases, the application is any Amazon or
  # third-party software that you can add to the cluster. This structure
  # contains a list of strings that indicates the software to use with the
  # cluster and accepts a user argument list. Amazon EMR accepts and
  # forwards the argument list to the corresponding installation script as
  # bootstrap action argument.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member name : ::String, "Name"

    # The version of the application.
    member version : ::String, "Version"

    # Arguments for Amazon EMR to pass to the application.
    member args : ::Array(::String), "Args"

    # This option is for advanced users only. This is meta information about
    # third-party applications that third-party vendors use for testing
    # purposes.
    member additional_info : ::Hash(::String, ::String), "AdditionalInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::AuthMode, AuthMode,
    {Sso, "SSO", ""},
    {Iam, "IAM", ""},
  )

  # An automatic scaling policy for a core instance group or task instance
  # group in an Amazon EMR cluster. An automatic scaling policy defines how
  # an instance group dynamically adds and terminates Amazon EC2 instances
  # in response to the value of a CloudWatch metric. See
  # PutAutoScalingPolicy.
  class AutoScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The upper and lower Amazon EC2 instance limits for an automatic
    # scaling policy. Automatic scaling activity will not cause an instance
    # group to grow above or below these limits.
    member constraints : AWS::EMR::ScalingConstraints, "Constraints", required: true

    # **Required.**
    # The scale-in and scale-out rules that comprise the automatic scaling
    # policy.
    member rules : ::Array(AWS::EMR::ScalingRule), "Rules", required: true

    define_shape_methods
  end

  # An automatic scaling policy for a core instance group or task instance
  # group in an Amazon EMR cluster. The automatic scaling policy defines how
  # an instance group dynamically adds and terminates Amazon EC2 instances
  # in response to the value of a CloudWatch metric. See
  # PutAutoScalingPolicy.
  class AutoScalingPolicyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of an automatic scaling policy.
    member status : AWS::EMR::AutoScalingPolicyStatus, "Status"

    # The upper and lower Amazon EC2 instance limits for an automatic
    # scaling policy. Automatic scaling activity will not cause an instance
    # group to grow above or below these limits.
    member constraints : AWS::EMR::ScalingConstraints, "Constraints"

    # The scale-in and scale-out rules that comprise the automatic scaling
    # policy.
    member rules : ::Array(AWS::EMR::ScalingRule), "Rules"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::AutoScalingPolicyState, AutoScalingPolicyState,
    {Pending, "PENDING", ""},
    {Attaching, "ATTACHING", ""},
    {Attached, "ATTACHED", ""},
    {Detaching, "DETACHING", ""},
    {Detached, "DETACHED", ""},
    {Failed, "FAILED", ""},
  )

  # The reason for an AutoScalingPolicyStatus change.
  class AutoScalingPolicyStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code indicating the reason for the change in status.`USER_REQUEST`
    # indicates that the scaling policy status was changed by a user.
    # `PROVISION_FAILURE` indicates that the status change was because the
    # policy failed to provision. `CLEANUP_FAILURE` indicates an error.
    member code : (AWS::EMR::AutoScalingPolicyStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::AutoScalingPolicyStateChangeReasonCode

    # A friendly, more verbose message that accompanies an automatic scaling
    # policy state change.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::AutoScalingPolicyStateChangeReasonCode, AutoScalingPolicyStateChangeReasonCode,
    {UserRequest, "USER_REQUEST", ""},
    {ProvisionFailure, "PROVISION_FAILURE", ""},
    {CleanupFailure, "CLEANUP_FAILURE", ""},
  )

  # The status of an automatic scaling policy.
  class AutoScalingPolicyStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the status of the automatic scaling policy.
    member state : (AWS::EMR::AutoScalingPolicyState | ::String), "State", converter: AWS::EMR::Converters::AutoScalingPolicyState

    # The reason for a change in status.
    member state_change_reason : AWS::EMR::AutoScalingPolicyStateChangeReason, "StateChangeReason"

    define_shape_methods
  end

  # An auto-termination policy for an Amazon EMR cluster. An
  # auto-termination policy defines the amount of idle time in seconds after
  # which a cluster automatically terminates. For alternative cluster
  # termination options, see [Control cluster
  # termination](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-termination.html).
  class AutoTerminationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the amount of idle time in seconds after which the cluster
    # automatically terminates. You can specify a minimum of 60 seconds and
    # a maximum of 604800 seconds (seven days).
    member idle_timeout : ::Int64, "IdleTimeout"

    define_shape_methods
  end

  # A configuration for Amazon EMR block public access. When
  # `BlockPublicSecurityGroupRules` is set to `true`, Amazon EMR prevents
  # cluster creation if one of the cluster's security groups has a rule that
  # allows inbound traffic from 0.0.0.0/0 or ::/0 on a port, unless the port
  # is specified as an exception using
  # `PermittedPublicSecurityGroupRuleRanges`.
  class BlockPublicAccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether Amazon EMR block public access is enabled (`true`)
    # or disabled (`false`). By default, the value is `false` for accounts
    # that have created Amazon EMR clusters before July 2019. For accounts
    # created after this, the default is `true`.
    member block_public_security_group_rules : ::Bool, "BlockPublicSecurityGroupRules", required: true

    # Specifies ports and port ranges that are permitted to have security
    # group rules that allow inbound traffic from all public sources. For
    # example, if Port 23 (Telnet) is specified for
    # `PermittedPublicSecurityGroupRuleRanges`, Amazon EMR allows cluster
    # creation if a security group associated with the cluster has a rule
    # that allows inbound traffic on Port 23 from IPv4 0.0.0.0/0 or IPv6
    # port ::/0 as the source.
    #
    # By default, Port 22, which is used for SSH access to the cluster
    # Amazon EC2 instances, is in the list of
    # `PermittedPublicSecurityGroupRuleRanges`.
    member permitted_public_security_group_rule_ranges : ::Array(AWS::EMR::PortRange), "PermittedPublicSecurityGroupRuleRanges"

    # The classification within a configuration.
    member classification : ::String, "Classification"

    # A list of additional configurations to apply within a configuration
    # object.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # A set of properties specified within a configuration classification.
    member properties : ::Hash(::String, ::String), "Properties"

    define_shape_methods
  end

  # Properties that describe the Amazon Web Services principal that created
  # the `BlockPublicAccessConfiguration` using the
  # `PutBlockPublicAccessConfiguration` action as well as the date and time
  # that the configuration was created. Each time a configuration for block
  # public access is updated, Amazon EMR updates this metadata.
  class BlockPublicAccessConfigurationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that the configuration was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name that created or last modified the
    # configuration.
    member created_by_arn : ::String, "CreatedByArn", required: true

    define_shape_methods
  end

  # Configuration of a bootstrap action.
  class BootstrapActionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bootstrap action.
    member name : ::String, "Name", required: true

    # **Required.**
    # The script run by the bootstrap action.
    member script_bootstrap_action : AWS::EMR::ScriptBootstrapActionConfig, "ScriptBootstrapAction", required: true

    define_shape_methods
  end

  # Reports the configuration of a bootstrap action in a cluster (job flow).
  class BootstrapActionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the bootstrap action.
    member bootstrap_action_config : AWS::EMR::BootstrapActionConfig, "BootstrapActionConfig"

    define_shape_methods
  end

  # Specification of the status of a CancelSteps request. Available only in
  # Amazon EMR version 4.8.0 and later, excluding version 5.0.0.
  class CancelStepsInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The encrypted StepId of a step.
    member step_id : ::String, "StepId"

    # The status of a CancelSteps Request. The value may be SUBMITTED or
    # FAILED.
    member status : (AWS::EMR::CancelStepsRequestStatus | ::String), "Status", converter: AWS::EMR::Converters::CancelStepsRequestStatus

    # The reason for the failure if the CancelSteps request fails.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  # The input argument to the CancelSteps operation.
  class CancelStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `ClusterID` for the specified steps that will be canceled. Use
    # RunJobFlow and ListClusters to get ClusterIDs.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The list of `StepIDs` to cancel. Use ListSteps to get steps and their
    # states for the specified cluster.
    member step_ids : ::Array(::String), "StepIds", required: true

    # The option to choose to cancel `RUNNING` steps. By default, the value
    # is `SEND_INTERRUPT`.
    member step_cancellation_option : (AWS::EMR::StepCancellationOption | ::String), "StepCancellationOption", converter: AWS::EMR::Converters::StepCancellationOption

    define_shape_methods
  end

  # The output for the CancelSteps operation.
  class CancelStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of CancelStepsInfo, which shows the status of specified cancel
    # requests for each `StepID` specified.
    member cancel_steps_info_list : ::Array(AWS::EMR::CancelStepsInfo), "CancelStepsInfoList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::CancelStepsRequestStatus, CancelStepsRequestStatus,
    {Submitted, "SUBMITTED", ""},
    {Failed, "FAILED", ""},
  )

  # The definition of a CloudWatch metric alarm, which determines when an
  # automatic scaling activity is triggered. When the defined alarm
  # conditions are satisfied, scaling activity begins.
  class CloudWatchAlarmDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines how the metric specified by `MetricName` is compared to the
    # value specified by `Threshold`.
    member comparison_operator : (AWS::EMR::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::EMR::Converters::ComparisonOperator, required: true

    # The number of periods, in five-minute increments, during which the
    # alarm condition must exist before the alarm triggers automatic scaling
    # activity. The default value is `1`.
    member evaluation_periods : ::Int32, "EvaluationPeriods"

    # **Required.**
    # The name of the CloudWatch metric that is watched to determine an
    # alarm condition.
    member metric_name : ::String, "MetricName", required: true

    # The namespace for the CloudWatch metric. The default is
    # `AWS/ElasticMapReduce`.
    member namespace : ::String, "Namespace"

    # **Required.**
    # The period, in seconds, over which the statistic is applied.
    # CloudWatch metrics for Amazon EMR are emitted every five minutes (300
    # seconds), so if you specify a CloudWatch metric, specify `300`.
    member period : ::Int32, "Period", required: true

    # The statistic to apply to the metric associated with the alarm. The
    # default is `AVERAGE`.
    member statistic : (AWS::EMR::Statistic | ::String), "Statistic", converter: AWS::EMR::Converters::Statistic

    # **Required.**
    # The value against which the specified statistic is compared.
    member threshold : ::Float64, "Threshold", converter: AWS::JSON::Float64Converter, required: true

    # The unit of measure associated with the CloudWatch metric being
    # watched. The value specified for `Unit` must correspond to the units
    # specified in the CloudWatch metric.
    member unit : (AWS::EMR::Unit | ::String), "Unit", converter: AWS::EMR::Converters::Unit

    # A CloudWatch metric dimension.
    member dimensions : ::Array(AWS::EMR::MetricDimension), "Dimensions"

    define_shape_methods
  end

  # Holds CloudWatch log configuration settings and metadata that specify
  # settings like log files to monitor and where to send them.
  class CloudWatchLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies if CloudWatch logging is enabled.
    member enabled : ::Bool, "Enabled", required: true

    # The name of the CloudWatch log group where logs are published.
    member log_group_name : ::String, "LogGroupName"

    # The prefix of the log stream name.
    member log_stream_name_prefix : ::String, "LogStreamNamePrefix"

    # The ARN of the encryption key used to encrypt the logs.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A map of log types to file names for publishing logs to the standard
    # output or standard error streams for CloudWatch. Valid log types
    # include STEP_LOGS, SPARK_DRIVER, and SPARK_EXECUTOR. Valid file names
    # for each type include STDOUT and STDERR.
    member log_types : ::Hash(::String, ::Array(::String)), "LogTypes"

    define_shape_methods
  end

  # The detailed description of the cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the cluster.
    member id : ::String, "Id"

    # The name of the cluster. This parameter can't contain the characters ,
    # $, |, or ` (backtick).
    member name : ::String, "Name"

    # The current status details about the cluster.
    member status : AWS::EMR::ClusterStatus, "Status"

    # Provides information about the Amazon EC2 instances in a cluster
    # grouped by category. For example, key name, subnet ID, IAM instance
    # profile, and so on.
    member ec2_instance_attributes : AWS::EMR::Ec2InstanceAttributes, "Ec2InstanceAttributes"

    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    #
    # The instance group configuration of the cluster. A value of
    # `INSTANCE_GROUP` indicates a uniform instance group configuration. A
    # value of `INSTANCE_FLEET` indicates an instance fleets configuration.
    member instance_collection_type : (AWS::EMR::InstanceCollectionType | ::String), "InstanceCollectionType", converter: AWS::EMR::Converters::InstanceCollectionType

    # The path to the Amazon S3 location where logs for this cluster are
    # stored.
    member log_uri : ::String, "LogUri"

    # The KMS key used for encrypting log files. This attribute is only
    # available with Amazon EMR 5.30.0 and later, excluding Amazon EMR
    # 6.0.0.
    member log_encryption_kms_key_id : ::String, "LogEncryptionKmsKeyId"

    # The AMI version requested for this cluster.
    member requested_ami_version : ::String, "RequestedAmiVersion"

    # The AMI version running on this cluster.
    member running_ami_version : ::String, "RunningAmiVersion"

    # The Amazon EMR release label, which determines the version of
    # open-source application packages installed on the cluster. Release
    # labels are in the form `emr-x.x.x`, where x.x.x is an Amazon EMR
    # release version such as `emr-5.14.0`. For more information about
    # Amazon EMR release versions and included application versions and
    # features, see
    # [https://docs.aws.amazon.com/emr/latest/ReleaseGuide/](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/).
    # The release label applies only to Amazon EMR releases version 4.0 and
    # later. Earlier versions use `AmiVersion`.
    member release_label : ::String, "ReleaseLabel"

    # Specifies whether the cluster should terminate after completing all
    # steps.
    member auto_terminate : ::Bool, "AutoTerminate"

    # Indicates whether Amazon EMR will lock the cluster to prevent the
    # Amazon EC2 instances from being terminated by an API call or user
    # intervention, or in the event of a cluster error.
    member termination_protected : ::Bool, "TerminationProtected"

    # Indicates whether Amazon EMR should gracefully replace Amazon EC2 core
    # instances that have degraded within the cluster.
    member unhealthy_node_replacement : ::Bool, "UnhealthyNodeReplacement"

    # Indicates whether the cluster is visible to IAM principals in the
    # Amazon Web Services account associated with the cluster. When `true`,
    # IAM principals in the Amazon Web Services account can perform Amazon
    # EMR cluster actions on the cluster that their IAM policies allow. When
    # `false`, only the IAM principal that created the cluster and the
    # Amazon Web Services account root user can perform Amazon EMR actions,
    # regardless of IAM permissions policies attached to other IAM
    # principals.
    #
    # The default value is `true` if a value is not provided when creating a
    # cluster using the Amazon EMR API RunJobFlow command, the CLI
    # [create-cluster](https://docs.aws.amazon.com/cli/latest/reference/emr/create-cluster.html)
    # command, or the Amazon Web Services Management Console.
    member visible_to_all_users : ::Bool, "VisibleToAllUsers"

    # The applications installed on this cluster.
    member applications : ::Array(AWS::EMR::Application), "Applications"

    # A list of tags associated with a cluster.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The IAM role that Amazon EMR assumes in order to access Amazon Web
    # Services resources on your behalf.
    member service_role : ::String, "ServiceRole"

    # An approximation of the cost of the cluster, represented in
    # m1.small/hours. This value is incremented one time for every hour an
    # m1.small instance runs. Larger instances are weighted more, so an
    # Amazon EC2 instance that is roughly four times more expensive would
    # result in the normalized instance hours being incremented by four.
    # This result is only an approximation and does not reflect the actual
    # billing rate.
    member normalized_instance_hours : ::Int32, "NormalizedInstanceHours"

    # The DNS name of the master node. If the cluster is on a private
    # subnet, this is the private DNS name. On a public subnet, this is the
    # public DNS name.
    member master_public_dns_name : ::String, "MasterPublicDnsName"

    # Applies only to Amazon EMR releases 4.x and later. The list of
    # configurations that are supplied to the Amazon EMR cluster.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # The name of the security configuration applied to the cluster.
    member security_configuration : ::String, "SecurityConfiguration"

    # An IAM role for automatic scaling policies. The default role is
    # `EMR_AutoScaling_DefaultRole`. The IAM role provides permissions that
    # the automatic scaling feature requires to launch and terminate Amazon
    # EC2 instances in an instance group.
    member auto_scaling_role : ::String, "AutoScalingRole"

    # The way that individual Amazon EC2 instances terminate when an
    # automatic scale-in activity occurs or an instance group is resized.
    # `TERMINATE_AT_INSTANCE_HOUR` indicates that Amazon EMR terminates
    # nodes at the instance-hour boundary, regardless of when the request to
    # terminate the instance was submitted. This option is only available
    # with Amazon EMR 5.1.0 and later and is the default for clusters
    # created using that version. `TERMINATE_AT_TASK_COMPLETION` indicates
    # that Amazon EMR adds nodes to a deny list and drains tasks from nodes
    # before terminating the Amazon EC2 instances, regardless of the
    # instance-hour boundary. With either behavior, Amazon EMR removes the
    # least active nodes first and blocks instance termination if it could
    # lead to HDFS corruption. `TERMINATE_AT_TASK_COMPLETION` is available
    # only in Amazon EMR releases 4.1.0 and later, and is the default for
    # versions of Amazon EMR earlier than 5.1.0.
    member scale_down_behavior : (AWS::EMR::ScaleDownBehavior | ::String), "ScaleDownBehavior", converter: AWS::EMR::Converters::ScaleDownBehavior

    # Available only in Amazon EMR releases 5.7.0 and later. The ID of a
    # custom Amazon EBS-backed Linux AMI if the cluster uses a custom AMI.
    member custom_ami_id : ::String, "CustomAmiId"

    # The size, in GiB, of the Amazon EBS root device volume of the Linux
    # AMI that is used for each Amazon EC2 instance. Available in Amazon EMR
    # releases 4.x and later.
    member ebs_root_volume_size : ::Int32, "EbsRootVolumeSize"

    # Applies only when `CustomAmiID` is used. Specifies the type of updates
    # that the Amazon Linux AMI package repositories apply when an instance
    # boots using the AMI.
    member repo_upgrade_on_boot : (AWS::EMR::RepoUpgradeOnBoot | ::String), "RepoUpgradeOnBoot", converter: AWS::EMR::Converters::RepoUpgradeOnBoot

    # Attributes for Kerberos configuration when Kerberos authentication is
    # enabled using a security configuration. For more information see [Use
    # Kerberos
    # Authentication](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-kerberos.html)
    # in the *Amazon EMR Management Guide*.
    member kerberos_attributes : AWS::EMR::KerberosAttributes, "KerberosAttributes"

    # The Amazon Resource Name of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    # The Amazon Resource Name (ARN) of the Outpost where the cluster is
    # launched.
    member outpost_arn : ::String, "OutpostArn"

    # Specifies the number of steps that can be executed concurrently.
    member step_concurrency_level : ::Int32, "StepConcurrencyLevel"

    # Placement group configured for an Amazon EMR cluster.
    member placement_groups : ::Array(AWS::EMR::PlacementGroupConfig), "PlacementGroups"

    # The Amazon Linux release specified in a cluster launch RunJobFlow
    # request. If no Amazon Linux release was specified, the default Amazon
    # Linux release is shown in the response.
    member os_release_label : ::String, "OSReleaseLabel"

    # The IOPS, of the Amazon EBS root device volume of the Linux AMI that
    # is used for each Amazon EC2 instance. Available in Amazon EMR releases
    # 6.15.0 and later.
    member ebs_root_volume_iops : ::Int32, "EbsRootVolumeIops"

    # The throughput, in MiB/s, of the Amazon EBS root device volume of the
    # Linux AMI that is used for each Amazon EC2 instance. Available in
    # Amazon EMR releases 6.15.0 and later.
    member ebs_root_volume_throughput : ::Int32, "EbsRootVolumeThroughput"

    # Reserved.
    member extended_support : ::Bool, "ExtendedSupport"

    # Contains Cloudwatch log configuration metadata and settings.
    member monitoring_configuration : AWS::EMR::MonitoringConfiguration, "MonitoringConfiguration"

    # Indicates whether Spark Connect sessions are enabled on the cluster.
    member session_enabled : ::Bool, "SessionEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ClusterState, ClusterState,
    {Starting, "STARTING", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {Running, "RUNNING", ""},
    {Waiting, "WAITING", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {TerminatedWithErrors, "TERMINATED_WITH_ERRORS", ""},
  )

  # The reason that the cluster changed to its current state.
  class ClusterStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The programmatic code for the state change reason.
    member code : (AWS::EMR::ClusterStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::ClusterStateChangeReasonCode

    # The descriptive message for the state change reason.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ClusterStateChangeReasonCode, ClusterStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {InstanceFailure, "INSTANCE_FAILURE", ""},
    {InstanceFleetTimeout, "INSTANCE_FLEET_TIMEOUT", ""},
    {BootstrapFailure, "BOOTSTRAP_FAILURE", ""},
    {UserRequest, "USER_REQUEST", ""},
    {StepFailure, "STEP_FAILURE", ""},
    {AllStepsCompleted, "ALL_STEPS_COMPLETED", ""},
  )

  # The detailed status of the cluster.
  class ClusterStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the cluster.
    member state : (AWS::EMR::ClusterState | ::String), "State", converter: AWS::EMR::Converters::ClusterState

    # The reason for the cluster status change.
    member state_change_reason : AWS::EMR::ClusterStateChangeReason, "StateChangeReason"

    # A timeline that represents the status of a cluster over the lifetime
    # of the cluster.
    member timeline : AWS::EMR::ClusterTimeline, "Timeline"

    # A list of tuples that provides information about the errors that
    # caused a cluster to terminate. This structure can contain up to 10
    # different `ErrorDetail` tuples.
    member error_details : ::Array(AWS::EMR::ErrorDetail), "ErrorDetails"

    define_shape_methods
  end

  # The summary description of the cluster.
  class ClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the cluster.
    member id : ::String, "Id"

    # The name of the cluster.
    member name : ::String, "Name"

    # The details about the current status of the cluster.
    member status : AWS::EMR::ClusterStatus, "Status"

    # An approximation of the cost of the cluster, represented in
    # m1.small/hours. This value is incremented one time for every hour an
    # m1.small instance runs. Larger instances are weighted more, so an
    # Amazon EC2 instance that is roughly four times more expensive would
    # result in the normalized instance hours being incremented by four.
    # This result is only an approximation and does not reflect the actual
    # billing rate.
    member normalized_instance_hours : ::Int32, "NormalizedInstanceHours"

    # The Amazon Resource Name of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    # The Amazon Resource Name (ARN) of the Outpost where the cluster is
    # launched.
    member outpost_arn : ::String, "OutpostArn"

    define_shape_methods
  end

  # Represents the timeline of the cluster's lifecycle.
  class ClusterTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date and time of the cluster.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cluster was ready to run steps.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cluster was terminated.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An entity describing an executable that runs on a cluster.
  class Command
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the command.
    member name : ::String, "Name"

    # The Amazon S3 location of the command script.
    member script_path : ::String, "ScriptPath"

    # Arguments for Amazon EMR to pass to the command for execution.
    member args : ::Array(::String), "Args"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ComparisonOperator, ComparisonOperator,
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
  )

  # The Amazon EC2 unit limits for a managed scaling policy. The managed
  # scaling activity of a cluster can not be above or below these limits.
  # The limit only applies to the core and task nodes. The master node
  # cannot be scaled after initial configuration.
  class ComputeLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unit type used for specifying a managed scaling policy.
    member unit_type : (AWS::EMR::ComputeLimitsUnitType | ::String), "UnitType", converter: AWS::EMR::Converters::ComputeLimitsUnitType, required: true

    # **Required.**
    # The lower boundary of Amazon EC2 units. It is measured through vCPU
    # cores or instances for instance groups and measured through units for
    # instance fleets. Managed scaling activities are not allowed beyond
    # this boundary. The limit only applies to the core and task nodes. The
    # master node cannot be scaled after initial configuration.
    member minimum_capacity_units : ::Int32, "MinimumCapacityUnits", required: true

    # **Required.**
    # The upper boundary of Amazon EC2 units. It is measured through vCPU
    # cores or instances for instance groups and measured through units for
    # instance fleets. Managed scaling activities are not allowed beyond
    # this boundary. The limit only applies to the core and task nodes. The
    # master node cannot be scaled after initial configuration.
    member maximum_capacity_units : ::Int32, "MaximumCapacityUnits", required: true

    # The upper boundary of On-Demand Amazon EC2 units. It is measured
    # through vCPU cores or instances for instance groups and measured
    # through units for instance fleets. The On-Demand units are not allowed
    # to scale beyond this boundary. The parameter is used to split capacity
    # allocation between On-Demand and Spot Instances.
    member maximum_on_demand_capacity_units : ::Int32, "MaximumOnDemandCapacityUnits"

    # The upper boundary of Amazon EC2 units for core node type in a
    # cluster. It is measured through vCPU cores or instances for instance
    # groups and measured through units for instance fleets. The core units
    # are not allowed to scale beyond this boundary. The parameter is used
    # to split capacity allocation between core and task nodes.
    member maximum_core_capacity_units : ::Int32, "MaximumCoreCapacityUnits"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ComputeLimitsUnitType, ComputeLimitsUnitType,
    {InstanceFleetUnits, "InstanceFleetUnits", ""},
    {Instances, "Instances", ""},
    {Vcpu, "VCPU", ""},
  )

  # **Note:**
  #
  # Amazon EMR releases 4.x or later.
  #
  # An optional configuration specification to be used when provisioning
  # cluster instances, which can include configurations for applications and
  # software bundled with Amazon EMR. A configuration consists of a
  # classification, properties, and optional nested configurations. A
  # classification refers to an application-specific configuration file.
  # Properties are the settings you want to change in that file. For more
  # information, see [Configuring
  # Applications](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-configure-apps.html).
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The classification within a configuration.
    member classification : ::String, "Classification"

    # A list of additional configurations to apply within a configuration
    # object.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # A set of properties specified within a configuration classification.
    member properties : ::Hash(::String, ::String), "Properties"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreatePersistentAppUIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the target resource.
    member target_resource_arn : ::String, "TargetResourceArn", required: true

    # The EMR containers configuration.
    member emr_containers_config : AWS::EMR::EMRContainersConfig, "EMRContainersConfig"

    # Tags for the persistent application user interface.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The cross reference for the persistent application user interface.
    member x_referer : ::String, "XReferer"

    # The profiler type for the persistent application user interface.
    member profiler_type : (AWS::EMR::ProfilerType | ::String), "ProfilerType", converter: AWS::EMR::Converters::ProfilerType

    define_shape_methods
  end

  class CreatePersistentAppUIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The persistent application user interface identifier.
    member persistent_app_ui_id : ::String, "PersistentAppUIId"

    # Represents if the EMR on EC2 cluster that the persisent application
    # user interface is created for is a runtime role enabled cluster or
    # not.
    member runtime_role_enabled_cluster : ::Bool, "RuntimeRoleEnabledCluster"

    define_shape_methods
  end

  class CreateSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The security configuration details in JSON format. For JSON parameters
    # and examples, see [Use Security Configurations to Set Up Cluster
    # Security](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-security-configurations.html)
    # in the *Amazon EMR Management Guide*.
    member security_configuration : ::String, "SecurityConfiguration", required: true

    define_shape_methods
  end

  class CreateSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time the security configuration was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateStudioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A descriptive name for the Amazon EMR Studio.
    member name : ::String, "Name", required: true

    # A detailed description of the Amazon EMR Studio.
    member description : ::String, "Description"

    # **Required.**
    # Specifies whether the Studio authenticates users using IAM or IAM
    # Identity Center.
    member auth_mode : (AWS::EMR::AuthMode | ::String), "AuthMode", converter: AWS::EMR::Converters::AuthMode, required: true

    # **Required.**
    # The ID of the Amazon Virtual Private Cloud (Amazon VPC) to associate
    # with the Studio.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # A list of subnet IDs to associate with the Amazon EMR Studio. A Studio
    # can have a maximum of 5 subnets. The subnets must belong to the VPC
    # specified by `VpcId`. Studio users can create a Workspace in any of
    # the specified subnets.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The IAM role that the Amazon EMR Studio assumes. The service role
    # provides a way for Amazon EMR Studio to interoperate with other Amazon
    # Web Services services.
    member service_role : ::String, "ServiceRole", required: true

    # The IAM user role that users and groups assume when logged in to an
    # Amazon EMR Studio. Only specify a `UserRole` when you use IAM Identity
    # Center authentication. The permissions attached to the `UserRole` can
    # be scoped down for each user or group using session policies.
    member user_role : ::String, "UserRole"

    # **Required.**
    # The ID of the Amazon EMR Studio Workspace security group. The
    # Workspace security group allows outbound network traffic to resources
    # in the Engine security group, and it must be in the same VPC specified
    # by `VpcId`.
    member workspace_security_group_id : ::String, "WorkspaceSecurityGroupId", required: true

    # **Required.**
    # The ID of the Amazon EMR Studio Engine security group. The Engine
    # security group allows inbound network traffic from the Workspace
    # security group, and it must be in the same VPC specified by `VpcId`.
    member engine_security_group_id : ::String, "EngineSecurityGroupId", required: true

    # **Required.**
    # The Amazon S3 location to back up Amazon EMR Studio Workspaces and
    # notebook files.
    member default_s3_location : ::String, "DefaultS3Location", required: true

    # The authentication endpoint of your identity provider (IdP). Specify
    # this value when you use IAM authentication and want to let federated
    # users log in to a Studio with the Studio URL and credentials from your
    # IdP. Amazon EMR Studio redirects users to this endpoint to enter
    # credentials.
    member idp_auth_url : ::String, "IdpAuthUrl"

    # The name that your identity provider (IdP) uses for its `RelayState`
    # parameter. For example, `RelayState` or `TargetSource`. Specify this
    # value when you use IAM authentication and want to let federated users
    # log in to a Studio using the Studio URL. The `RelayState` parameter
    # differs by IdP.
    member idp_relay_state_parameter_name : ::String, "IdpRelayStateParameterName"

    # A list of tags to associate with the Amazon EMR Studio. Tags are
    # user-defined key-value pairs that consist of a required key string
    # with a maximum of 128 characters, and an optional value string with a
    # maximum of 256 characters.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # A Boolean indicating whether to enable Trusted identity propagation
    # for the Studio. The default value is `false`.
    member trusted_identity_propagation_enabled : ::Bool, "TrustedIdentityPropagationEnabled"

    # Specifies whether IAM Identity Center user assignment is `REQUIRED` or
    # `OPTIONAL`. If the value is set to `REQUIRED`, users must be
    # explicitly assigned to the Studio application to access the Studio.
    member idc_user_assignment : (AWS::EMR::IdcUserAssignment | ::String), "IdcUserAssignment", converter: AWS::EMR::Converters::IdcUserAssignment

    # The ARN of the IAM Identity Center instance to create the Studio
    # application.
    member idc_instance_arn : ::String, "IdcInstanceArn"

    # The KMS key identifier (ARN) used to encrypt Amazon EMR Studio
    # workspace and notebook files when backed up to Amazon S3.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  class CreateStudioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # The unique Studio access URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  class CreateStudioSessionMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio to which the user or group will be
    # mapped.
    member studio_id : ::String, "StudioId", required: true

    # The globally unique identifier (GUID) of the user or group from the
    # IAM Identity Center Identity Store. For more information, see
    # [UserId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserId)
    # and
    # [GroupId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-GroupId)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified, but not both.
    member identity_id : ::String, "IdentityId"

    # The name of the user or group. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified, but not both.
    member identity_name : ::String, "IdentityName"

    # **Required.**
    # Specifies whether the identity to map to the Amazon EMR Studio is a
    # user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the session policy that will be
    # applied to the user or group. You should specify the ARN for the
    # session policy that you want to apply, not the ARN of your user role.
    # For more information, see [Create an Amazon EMR Studio User Role with
    # Session
    # Policies](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-studio-user-role.html).
    member session_policy_arn : ::String, "SessionPolicyArn", required: true

    define_shape_methods
  end

  # The credentials that you can use to connect to cluster endpoints.
  # Credentials consist of a username and a password.
  module Credentials
    module Readers
      define_variant_readers(
        {as_username_password, Variants::UsernamePassword, AWS::EMR::UsernamePassword},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The username and password that you use to connect to cluster
      # endpoints.
      class UsernamePassword
        getter value : AWS::EMR::UsernamePassword

        def initialize(@value : AWS::EMR::UsernamePassword)
        end

        include Readers
        override_variant_reader(as_username_password, AWS::EMR::UsernamePassword)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::EMR::UsernamePassword.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UsernamePassword | Unknown

    define_variant_factories(
      {username_password, UsernamePassword, AWS::EMR::UsernamePassword},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "UsernamePassword" then Variants::UsernamePassword.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Credentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Credentials",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::UsernamePassword then "UsernamePassword"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("EMR::Credentials::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::EMR::Credentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::EMR::Credentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::EMR::Credentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::EMR::Credentials.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStudioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId", required: true

    define_shape_methods
  end

  class DeleteStudioSessionMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId", required: true

    # The globally unique identifier (GUID) of the user or group to remove
    # from the Amazon EMR Studio. For more information, see
    # [UserId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserId)
    # and
    # [GroupId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-GroupId)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_id : ::String, "IdentityId"

    # The name of the user name or group to remove from the Amazon EMR
    # Studio. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_name : ::String, "IdentityName"

    # **Required.**
    # Specifies whether the identity to delete from the Amazon EMR Studio is
    # a user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType, required: true

    define_shape_methods
  end

  # This input determines which cluster to describe.
  class DescribeClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the cluster to describe.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  # This output contains the description of the cluster.
  class DescribeClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This output contains the details for the requested cluster.
    member cluster : AWS::EMR::Cluster, "Cluster"

    define_shape_methods
  end

  # The input for the DescribeJobFlows operation.
  class DescribeJobFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Return only job flows created after this date and time.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Return only job flows created before this date and time.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Return only job flows whose job flow ID is contained in this list.
    member job_flow_ids : ::Array(::String), "JobFlowIds"

    # Return only job flows whose state is contained in this list.
    member job_flow_states : ::Array((AWS::EMR::JobFlowExecutionState | ::String)), "JobFlowStates", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::JobFlowExecutionState)

    define_shape_methods
  end

  # The output for the DescribeJobFlows operation.
  class DescribeJobFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of job flows matching the parameters supplied.
    member job_flows : ::Array(AWS::EMR::JobFlowDetail), "JobFlows"

    define_shape_methods
  end

  class DescribeNotebookExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the notebook execution.
    member notebook_execution_id : ::String, "NotebookExecutionId", required: true

    define_shape_methods
  end

  class DescribeNotebookExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Properties of the notebook execution.
    member notebook_execution : AWS::EMR::NotebookExecution, "NotebookExecution"

    define_shape_methods
  end

  class DescribePersistentAppUIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the persistent application user interface.
    member persistent_app_ui_id : ::String, "PersistentAppUIId", required: true

    define_shape_methods
  end

  class DescribePersistentAppUIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The persistent application user interface.
    member persistent_app_ui : AWS::EMR::PersistentAppUI, "PersistentAppUI"

    define_shape_methods
  end

  class DescribeReleaseLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target release label to be described.
    member release_label : ::String, "ReleaseLabel"

    # The pagination token. Reserved for future use. Currently set to null.
    member next_token : ::String, "NextToken"

    # Reserved for future use. Currently set to null.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeReleaseLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target release label described in the response.
    member release_label : ::String, "ReleaseLabel"

    # The list of applications available for the target release label.
    # `Name` is the name of the application. `Version` is the concise
    # version of the application.
    member applications : ::Array(AWS::EMR::SimplifiedApplication), "Applications"

    # The pagination token. Reserved for future use. Currently set to null.
    member next_token : ::String, "NextToken"

    # The list of available Amazon Linux release versions for an Amazon EMR
    # release. Contains a Label field that is formatted as shown in [Amazon
    # Linux 2 Release
    # Notes](https://docs.aws.amazon.com/AL2/latest/relnotes/relnotes-al2.html).
    # For example,
    # [2.0.20220218.1](https://docs.aws.amazon.com/AL2/latest/relnotes/relnotes-20220218.html).
    member available_os_releases : ::Array(AWS::EMR::OSRelease), "AvailableOSReleases"

    define_shape_methods
  end

  class DescribeSecurityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeSecurityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security configuration.
    member name : ::String, "Name"

    # The security configuration details in JSON format.
    member security_configuration : ::String, "SecurityConfiguration"

    # The date and time the security configuration was created
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This input determines which step to describe.
  class DescribeStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the cluster with steps to describe.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The identifier of the step to describe.
    member step_id : ::String, "StepId", required: true

    define_shape_methods
  end

  # This output contains the description of the cluster step.
  class DescribeStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step details for the requested step identifier.
    member step : AWS::EMR::Step, "Step"

    define_shape_methods
  end

  class DescribeStudioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EMR Studio ID.
    member studio_id : ::String, "StudioId", required: true

    define_shape_methods
  end

  class DescribeStudioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EMR Studio details.
    member studio : AWS::EMR::Studio, "Studio"

    define_shape_methods
  end

  # The EMR container configuration.
  class EMRContainersConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Job run ID for the container configuration.
    member job_run_id : ::String, "JobRunId"

    define_shape_methods
  end

  # Configuration of requested EBS block device associated with the instance
  # group.
  class EbsBlockDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # EBS volume specifications such as volume type, IOPS, size (GiB) and
    # throughput (MiB/s) that are requested for the EBS volume attached to
    # an Amazon EC2 instance in the cluster.
    member volume_specification : AWS::EMR::VolumeSpecification, "VolumeSpecification"

    # The device name that is exposed to the instance, such as /dev/sdh.
    member device : ::String, "Device"

    define_shape_methods
  end

  # Configuration of requested EBS block device associated with the instance
  # group with count of volumes that are associated to every instance.
  class EbsBlockDeviceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # EBS volume specifications such as volume type, IOPS, size (GiB) and
    # throughput (MiB/s) that are requested for the EBS volume attached to
    # an Amazon EC2 instance in the cluster.
    member volume_specification : AWS::EMR::VolumeSpecification, "VolumeSpecification", required: true

    # Number of EBS volumes with a specific volume configuration that are
    # associated with every instance in the instance group
    member volumes_per_instance : ::Int32, "VolumesPerInstance"

    define_shape_methods
  end

  # The Amazon EBS configuration of a cluster instance.
  class EbsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Amazon EBS volume specifications attached to a cluster
    # instance.
    member ebs_block_device_configs : ::Array(AWS::EMR::EbsBlockDeviceConfig), "EbsBlockDeviceConfigs"

    # Indicates whether an Amazon EBS volume is EBS-optimized. The default
    # is false. You should explicitly set this value to true to enable the
    # Amazon EBS-optimized setting for an EC2 instance.
    member ebs_optimized : ::Bool, "EbsOptimized"

    define_shape_methods
  end

  # EBS block device that's attached to an Amazon EC2 instance.
  class EbsVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The device name that is exposed to the instance, such as /dev/sdh.
    member device : ::String, "Device"

    # The volume identifier of the EBS volume.
    member volume_id : ::String, "VolumeId"

    define_shape_methods
  end

  # Provides information about the Amazon EC2 instances in a cluster grouped
  # by category. For example, key name, subnet ID, IAM instance profile, and
  # so on.
  class Ec2InstanceAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon EC2 key pair to use when connecting with SSH
    # into the master node as a user named "hadoop".
    member ec2_key_name : ::String, "Ec2KeyName"

    # Set this parameter to the identifier of the Amazon VPC subnet where
    # you want the cluster to launch. If you do not specify this value, and
    # your account supports EC2-Classic, the cluster launches in
    # EC2-Classic.
    member ec2_subnet_id : ::String, "Ec2SubnetId"

    # Applies to clusters configured with the instance fleets option.
    # Specifies the unique identifier of one or more Amazon EC2 subnets in
    # which to launch Amazon EC2 cluster instances. Subnets must exist
    # within the same VPC. Amazon EMR chooses the Amazon EC2 subnet with the
    # best fit from among the list of `RequestedEc2SubnetIds`, and then
    # launches all cluster instances within that Subnet. If this value is
    # not specified, and the account and Region support EC2-Classic
    # networks, the cluster launches instances in the EC2-Classic network
    # and uses `RequestedEc2AvailabilityZones` instead of this setting. If
    # EC2-Classic is not supported, and no Subnet is specified, Amazon EMR
    # chooses the subnet for you. `RequestedEc2SubnetIDs` and
    # `RequestedEc2AvailabilityZones` cannot be specified together.
    member requested_ec2_subnet_ids : ::Array(::String), "RequestedEc2SubnetIds"

    # The Availability Zone in which the cluster will run.
    member ec2_availability_zone : ::String, "Ec2AvailabilityZone"

    # Applies to clusters configured with the instance fleets option.
    # Specifies one or more Availability Zones in which to launch Amazon EC2
    # cluster instances when the EC2-Classic network configuration is
    # supported. Amazon EMR chooses the Availability Zone with the best fit
    # from among the list of `RequestedEc2AvailabilityZones`, and then
    # launches all cluster instances within that Availability Zone. If you
    # do not specify this value, Amazon EMR chooses the Availability Zone
    # for you. `RequestedEc2SubnetIDs` and `RequestedEc2AvailabilityZones`
    # cannot be specified together.
    member requested_ec2_availability_zones : ::Array(::String), "RequestedEc2AvailabilityZones"

    # The IAM role that was specified when the cluster was launched. The
    # Amazon EC2 instances of the cluster assume this role.
    member iam_instance_profile : ::String, "IamInstanceProfile"

    # The identifier of the Amazon EC2 security group for the master node.
    member emr_managed_master_security_group : ::String, "EmrManagedMasterSecurityGroup"

    # The identifier of the Amazon EC2 security group for the core and task
    # nodes.
    member emr_managed_slave_security_group : ::String, "EmrManagedSlaveSecurityGroup"

    # The identifier of the Amazon EC2 security group for the Amazon EMR
    # service to access clusters in VPC private subnets.
    member service_access_security_group : ::String, "ServiceAccessSecurityGroup"

    # A list of additional Amazon EC2 security group IDs for the master
    # node.
    member additional_master_security_groups : ::Array(::String), "AdditionalMasterSecurityGroups"

    # A list of additional Amazon EC2 security group IDs for the core and
    # task nodes.
    member additional_slave_security_groups : ::Array(::String), "AdditionalSlaveSecurityGroups"

    define_shape_methods
  end

  # A tuple that provides information about an error that caused a cluster
  # to terminate.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or code associated with the error.
    member error_code : ::String, "ErrorCode"

    # A list of key value pairs that provides contextual information about
    # why an error occured.
    member error_data : ::Array(::Hash(::String, ::String)), "ErrorData"

    # A message that describes the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Specifies the execution engine (cluster) to run the notebook and perform
  # the notebook execution, for example, an Amazon EMR cluster.
  class ExecutionEngineConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the execution engine. For an Amazon EMR
    # cluster, this is the cluster ID.
    member id : ::String, "Id", required: true

    # The type of execution engine. A value of `EMR` specifies an Amazon EMR
    # cluster.
    member type_ : (AWS::EMR::ExecutionEngineType | ::String), "Type", converter: AWS::EMR::Converters::ExecutionEngineType

    # An optional unique ID of an Amazon EC2 security group to associate
    # with the master instance of the Amazon EMR cluster for this notebook
    # execution. For more information see [Specifying Amazon EC2 Security
    # Groups for Amazon EMR
    # Notebooks](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-managed-notebooks-security-groups.html)
    # in the *EMR Management Guide*.
    member master_instance_security_group_id : ::String, "MasterInstanceSecurityGroupId"

    # The execution role ARN required for the notebook execution.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ExecutionEngineType, ExecutionEngineType,
    {Emr, "EMR", ""},
  )

  # The details of the step failure. The service attempts to detect the root
  # cause for many common failures.
  class FailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason for the step failure. In the case where the service cannot
    # successfully determine the root cause of the failure, it returns
    # "Unknown Error" as a reason.
    member reason : ::String, "Reason"

    # The descriptive message including the error the Amazon EMR service has
    # identified as the cause of step failure. This is text from an error
    # log that describes the root cause of the failure.
    member message : ::String, "Message"

    # The path to the log file where the step failure root cause was
    # originally recorded.
    member log_file : ::String, "LogFile"

    define_shape_methods
  end

  class GetAutoTerminationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the Amazon EMR cluster for which the
    # auto-termination policy will be fetched.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class GetAutoTerminationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the auto-termination policy that is attached to an Amazon
    # EMR cluster.
    member auto_termination_policy : AWS::EMR::AutoTerminationPolicy, "AutoTerminationPolicy"

    define_shape_methods
  end

  class GetBlockPublicAccessConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetBlockPublicAccessConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A configuration for Amazon EMR block public access. The configuration
    # applies to all clusters created in your account for the current
    # Region. The configuration specifies whether block public access is
    # enabled. If block public access is enabled, security groups associated
    # with the cluster cannot have rules that allow inbound traffic from
    # 0.0.0.0/0 or ::/0 on a port, unless the port is specified as an
    # exception using `PermittedPublicSecurityGroupRuleRanges` in the
    # `BlockPublicAccessConfiguration`. By default, Port 22 (SSH) is an
    # exception, and public access is allowed on this port. You can change
    # this by updating the block public access configuration to remove the
    # exception.
    #
    # **Note:**
    #
    # For accounts that created clusters in a Region before November 25,
    # 2019, block public access is disabled by default in that Region. To
    # use this feature, you must manually enable and configure it. For
    # accounts that did not create an Amazon EMR cluster in a Region before
    # this date, block public access is enabled by default in that Region.
    member block_public_access_configuration : AWS::EMR::BlockPublicAccessConfiguration, "BlockPublicAccessConfiguration", required: true

    # **Required.**
    # Properties that describe the Amazon Web Services principal that
    # created the `BlockPublicAccessConfiguration` using the
    # `PutBlockPublicAccessConfiguration` action as well as the date and
    # time that the configuration was created. Each time a configuration for
    # block public access is updated, Amazon EMR updates this metadata.
    member block_public_access_configuration_metadata : AWS::EMR::BlockPublicAccessConfigurationMetadata, "BlockPublicAccessConfigurationMetadata", required: true

    define_shape_methods
  end

  class GetClusterSessionCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # The Amazon Resource Name (ARN) of the runtime role for interactive
    # workload submission on the cluster. The runtime role can be a
    # cross-account IAM role. The runtime role ARN is a combination of
    # account ID, role name, and role type using the following format:
    # `arn:partition:service:region:account:resource`.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    define_shape_methods
  end

  class GetClusterSessionCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The credentials that you can use to connect to cluster endpoints that
    # support username and password authentication.
    member credentials : AWS::EMR::Credentials::Type, "Credentials", converter: AWS::EMR::Credentials

    # The time when the credentials that are returned by the
    # `GetClusterSessionCredentials` API expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class GetManagedScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the cluster for which the managed scaling policy
    # will be fetched.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class GetManagedScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the managed scaling policy that is attached to an Amazon EMR
    # cluster.
    member managed_scaling_policy : AWS::EMR::ManagedScalingPolicy, "ManagedScalingPolicy"

    define_shape_methods
  end

  class GetOnClusterAppUIPresignedURLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster ID associated with the cluster's application user
    # interface presigned URL.
    member cluster_id : ::String, "ClusterId", required: true

    # The application UI type associated with the cluster's application user
    # interface presigned URL.
    member on_cluster_app_ui_type : (AWS::EMR::OnClusterAppUIType | ::String), "OnClusterAppUIType", converter: AWS::EMR::Converters::OnClusterAppUIType

    # The application ID associated with the cluster's application user
    # interface presigned URL.
    member application_id : ::String, "ApplicationId"

    # Determines if the user interface presigned URL is for a dry run.
    member dry_run : ::Bool, "DryRun"

    # The execution role ARN associated with the cluster's application user
    # interface presigned URL.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    define_shape_methods
  end

  class GetOnClusterAppUIPresignedURLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Used to determine if the presigned URL is ready.
    member presigned_url_ready : ::Bool, "PresignedURLReady"

    # The cluster's generated presigned URL.
    member presigned_url : ::String, "PresignedURL"

    define_shape_methods
  end

  class GetPersistentAppUIPresignedURLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The persistent application user interface ID associated with the
    # presigned URL.
    member persistent_app_ui_id : ::String, "PersistentAppUIId", required: true

    # The persistent application user interface type associated with the
    # presigned URL.
    member persistent_app_ui_type : (AWS::EMR::PersistentAppUIType | ::String), "PersistentAppUIType", converter: AWS::EMR::Converters::PersistentAppUIType

    # The application ID associated with the presigned URL.
    member application_id : ::String, "ApplicationId"

    # A boolean that represents if the caller is an authentication proxy
    # call.
    member auth_proxy_call : ::Bool, "AuthProxyCall"

    # The execution role ARN associated with the presigned URL.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    define_shape_methods
  end

  class GetPersistentAppUIPresignedURLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Used to determine if the presigned URL is ready.
    member presigned_url_ready : ::Bool, "PresignedURLReady"

    # The returned presigned URL.
    member presigned_url : ::String, "PresignedURL"

    define_shape_methods
  end

  # Input to the `GetSessionEndpoint` operation.
  class GetSessionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster that the session belongs to.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  # Output of the `GetSessionEndpoint` operation.
  class GetSessionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Spark Connect endpoint URL to use in the PySpark client.
    member endpoint : ::String, "Endpoint", required: true

    # A time-limited authentication token used to connect to the Spark
    # Connect endpoint.
    member auth_token : ::String, "AuthToken"

    # The time at which the authentication token expires. After this time,
    # call `GetSessionEndpoint` again to obtain a new token.
    member auth_token_expiration_time : ::Time, "AuthTokenExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # Username and password used to authenticate with the Spark Connect
    # server when connecting directly over VPC peering.
    member credentials : AWS::EMR::Credentials::Type, "Credentials", converter: AWS::EMR::Credentials

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      @endpoint.inspect(io)
      io << ", auth_token="
      io << "[REDACTED]"
      io << ", auth_token_expiration_time="
      @auth_token_expiration_time.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input to the `GetSession` operation.
  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster that the session belongs to.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  # Output of the `GetSession` operation.
  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output displays information about the session.
    member session : AWS::EMR::Session, "Session", required: true

    define_shape_methods
  end

  class GetStudioSessionMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId", required: true

    # The globally unique identifier (GUID) of the user or group. For more
    # information, see
    # [UserId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserId)
    # and
    # [GroupId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-GroupId)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_id : ::String, "IdentityId"

    # The name of the user or group to fetch. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_name : ::String, "IdentityName"

    # **Required.**
    # Specifies whether the identity to fetch is a user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType, required: true

    define_shape_methods
  end

  class GetStudioSessionMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session mapping details for the specified Amazon EMR Studio and
    # identity, including session policy ARN and creation time.
    member session_mapping : AWS::EMR::SessionMappingDetail, "SessionMapping"

    define_shape_methods
  end

  # Input to the `GetSystemTablesConfiguration` operation.
  class GetSystemTablesConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The platform to return. If you omit it, the response includes every
    # platform.
    member platform : (AWS::EMR::SystemTablesPlatform | ::String), "Platform", converter: AWS::EMR::Converters::SystemTablesPlatform

    define_shape_methods
  end

  # Output of the `GetSystemTablesConfiguration` operation.
  class GetSystemTablesConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system tables configuration of every platform, or of the platform
    # that you requested. A platform that has never been configured has a
    # `Mode` of `NONE`, and each of its tables is `DISABLED`.
    member configurations : ::Array(AWS::EMR::SystemTablesConfigurationSummary), "Configurations", required: true

    define_shape_methods
  end

  # A job flow step consisting of a JAR file whose main function will be
  # executed. The main function submits a job for Hadoop to execute and
  # waits for the job to finish or fail.
  class HadoopJarStepConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Java properties that are set when the step runs. You can use
    # these properties to pass key-value pairs to your main function.
    member properties : ::Array(AWS::EMR::KeyValue), "Properties"

    # **Required.**
    # A path to a JAR file run during the step.
    member jar : ::String, "Jar", required: true

    # The name of the main class in the specified Java file. If not
    # specified, the JAR file should specify a Main-Class in its manifest
    # file.
    member main_class : ::String, "MainClass"

    # A list of command line arguments passed to the JAR file's main
    # function when executed.
    member args : ::Array(::String), "Args"

    define_shape_methods
  end

  # A cluster step consisting of a JAR file whose main function will be
  # executed. The main function submits a job for Hadoop to execute and
  # waits for the job to finish or fail.
  class HadoopStepConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path to the JAR file that runs during the step.
    member jar : ::String, "Jar"

    # The list of Java properties that are set when the step runs. You can
    # use these properties to pass key-value pairs to your main function.
    member properties : ::Hash(::String, ::String), "Properties"

    # The name of the main class in the specified Java file. If not
    # specified, the JAR file should specify a main class in its manifest
    # file.
    member main_class : ::String, "MainClass"

    # The list of command line arguments to pass to the JAR file's main
    # function for execution.
    member args : ::Array(::String), "Args"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::IdcUserAssignment, IdcUserAssignment,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMR::IdentityType, IdentityType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  # Represents an Amazon EC2 instance provisioned as part of cluster.
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the instance in Amazon EMR.
    member id : ::String, "Id"

    # The unique identifier of the instance in Amazon EC2.
    member ec2_instance_id : ::String, "Ec2InstanceId"

    # The public DNS name of the instance.
    member public_dns_name : ::String, "PublicDnsName"

    # The public IP address of the instance.
    member public_ip_address : ::String, "PublicIpAddress"

    # The private DNS name of the instance.
    member private_dns_name : ::String, "PrivateDnsName"

    # The private IP address of the instance.
    member private_ip_address : ::String, "PrivateIpAddress"

    # The current status of the instance.
    member status : AWS::EMR::InstanceStatus, "Status"

    # The identifier of the instance group to which this instance belongs.
    member instance_group_id : ::String, "InstanceGroupId"

    # The unique identifier of the instance fleet to which an Amazon EC2
    # instance belongs.
    member instance_fleet_id : ::String, "InstanceFleetId"

    # The instance purchasing option. Valid values are `ON_DEMAND` or
    # `SPOT`.
    member market : (AWS::EMR::MarketType | ::String), "Market", converter: AWS::EMR::Converters::MarketType

    # The Amazon EC2 instance type, for example `m3.xlarge`.
    member instance_type : ::String, "InstanceType"

    # The list of Amazon EBS volumes that are attached to this instance.
    member ebs_volumes : ::Array(AWS::EMR::EbsVolume), "EbsVolumes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceCollectionType, InstanceCollectionType,
    {InstanceFleet, "INSTANCE_FLEET", ""},
    {InstanceGroup, "INSTANCE_GROUP", ""},
  )

  # Describes an instance fleet, which is a group of Amazon EC2 instances
  # that host a particular node type (master, core, or task) in an Amazon
  # EMR cluster. Instance fleets can consist of a mix of instance types and
  # On-Demand and Spot Instances, which are provisioned to meet a defined
  # target capacity.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the instance fleet.
    member id : ::String, "Id"

    # A friendly name for the instance fleet.
    member name : ::String, "Name"

    # The current status of the instance fleet.
    member status : AWS::EMR::InstanceFleetStatus, "Status"

    # The node type that the instance fleet hosts. Valid values are MASTER,
    # CORE, or TASK.
    member instance_fleet_type : (AWS::EMR::InstanceFleetType | ::String), "InstanceFleetType", converter: AWS::EMR::Converters::InstanceFleetType

    # The target capacity of On-Demand units for the instance fleet, which
    # determines how many On-Demand Instances to provision. When the
    # instance fleet launches, Amazon EMR tries to provision On-Demand
    # Instances as specified by InstanceTypeConfig. Each instance
    # configuration has a specified `WeightedCapacity`. When an On-Demand
    # Instance is provisioned, the `WeightedCapacity` units count toward the
    # target capacity. Amazon EMR provisions instances until the target
    # capacity is totally fulfilled, even if this results in an overage. For
    # example, if there are 2 units remaining to fulfill capacity, and
    # Amazon EMR can only provision an instance with a `WeightedCapacity` of
    # 5 units, the instance is provisioned, and the target capacity is
    # exceeded by 3 units. You can use
    # InstanceFleet$ProvisionedOnDemandCapacity to determine the Spot
    # capacity units that have been provisioned for the instance fleet.
    #
    # **Note:**
    #
    # If not specified or set to 0, only Spot Instances are provisioned for
    # the instance fleet using `TargetSpotCapacity`. At least one of
    # `TargetSpotCapacity` and `TargetOnDemandCapacity` should be greater
    # than 0. For a master instance fleet, only one of `TargetSpotCapacity`
    # and `TargetOnDemandCapacity` can be specified, and its value must be
    # 1.
    member target_on_demand_capacity : ::Int32, "TargetOnDemandCapacity"

    # The target capacity of Spot units for the instance fleet, which
    # determines how many Spot Instances to provision. When the instance
    # fleet launches, Amazon EMR tries to provision Spot Instances as
    # specified by InstanceTypeConfig. Each instance configuration has a
    # specified `WeightedCapacity`. When a Spot instance is provisioned, the
    # `WeightedCapacity` units count toward the target capacity. Amazon EMR
    # provisions instances until the target capacity is totally fulfilled,
    # even if this results in an overage. For example, if there are 2 units
    # remaining to fulfill capacity, and Amazon EMR can only provision an
    # instance with a `WeightedCapacity` of 5 units, the instance is
    # provisioned, and the target capacity is exceeded by 3 units. You can
    # use InstanceFleet$ProvisionedSpotCapacity to determine the Spot
    # capacity units that have been provisioned for the instance fleet.
    #
    # **Note:**
    #
    # If not specified or set to 0, only On-Demand Instances are provisioned
    # for the instance fleet. At least one of `TargetSpotCapacity` and
    # `TargetOnDemandCapacity` should be greater than 0. For a master
    # instance fleet, only one of `TargetSpotCapacity` and
    # `TargetOnDemandCapacity` can be specified, and its value must be 1.
    member target_spot_capacity : ::Int32, "TargetSpotCapacity"

    # The number of On-Demand units that have been provisioned for the
    # instance fleet to fulfill `TargetOnDemandCapacity`. This provisioned
    # capacity might be less than or greater than `TargetOnDemandCapacity`.
    member provisioned_on_demand_capacity : ::Int32, "ProvisionedOnDemandCapacity"

    # The number of Spot units that have been provisioned for this instance
    # fleet to fulfill `TargetSpotCapacity`. This provisioned capacity might
    # be less than or greater than `TargetSpotCapacity`.
    member provisioned_spot_capacity : ::Int32, "ProvisionedSpotCapacity"

    # An array of specifications for the instance types that comprise an
    # instance fleet.
    member instance_type_specifications : ::Array(AWS::EMR::InstanceTypeSpecification), "InstanceTypeSpecifications"

    # Describes the launch specification for an instance fleet.
    member launch_specifications : AWS::EMR::InstanceFleetProvisioningSpecifications, "LaunchSpecifications"

    # The resize specification for the instance fleet.
    member resize_specifications : AWS::EMR::InstanceFleetResizingSpecifications, "ResizeSpecifications"

    # Reserved.
    member context : ::String, "Context"

    define_shape_methods
  end

  # The configuration that defines an instance fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the instance fleet.
    member name : ::String, "Name"

    # **Required.**
    # The node type that the instance fleet hosts. Valid values are MASTER,
    # CORE, and TASK.
    member instance_fleet_type : (AWS::EMR::InstanceFleetType | ::String), "InstanceFleetType", converter: AWS::EMR::Converters::InstanceFleetType, required: true

    # The target capacity of On-Demand units for the instance fleet, which
    # determines how many On-Demand Instances to provision. When the
    # instance fleet launches, Amazon EMR tries to provision On-Demand
    # Instances as specified by InstanceTypeConfig. Each instance
    # configuration has a specified `WeightedCapacity`. When an On-Demand
    # Instance is provisioned, the `WeightedCapacity` units count toward the
    # target capacity. Amazon EMR provisions instances until the target
    # capacity is totally fulfilled, even if this results in an overage. For
    # example, if there are 2 units remaining to fulfill capacity, and
    # Amazon EMR can only provision an instance with a `WeightedCapacity` of
    # 5 units, the instance is provisioned, and the target capacity is
    # exceeded by 3 units.
    #
    # **Note:**
    #
    # If not specified or set to 0, only Spot Instances are provisioned for
    # the instance fleet using `TargetSpotCapacity`. At least one of
    # `TargetSpotCapacity` and `TargetOnDemandCapacity` should be greater
    # than 0. For a master instance fleet, only one of `TargetSpotCapacity`
    # and `TargetOnDemandCapacity` can be specified, and its value must be
    # 1.
    member target_on_demand_capacity : ::Int32, "TargetOnDemandCapacity"

    # The target capacity of Spot units for the instance fleet, which
    # determines how many Spot Instances to provision. When the instance
    # fleet launches, Amazon EMR tries to provision Spot Instances as
    # specified by InstanceTypeConfig. Each instance configuration has a
    # specified `WeightedCapacity`. When a Spot Instance is provisioned, the
    # `WeightedCapacity` units count toward the target capacity. Amazon EMR
    # provisions instances until the target capacity is totally fulfilled,
    # even if this results in an overage. For example, if there are 2 units
    # remaining to fulfill capacity, and Amazon EMR can only provision an
    # instance with a `WeightedCapacity` of 5 units, the instance is
    # provisioned, and the target capacity is exceeded by 3 units.
    #
    # **Note:**
    #
    # If not specified or set to 0, only On-Demand Instances are provisioned
    # for the instance fleet. At least one of `TargetSpotCapacity` and
    # `TargetOnDemandCapacity` should be greater than 0. For a master
    # instance fleet, only one of `TargetSpotCapacity` and
    # `TargetOnDemandCapacity` can be specified, and its value must be 1.
    member target_spot_capacity : ::Int32, "TargetSpotCapacity"

    # The instance type configurations that define the Amazon EC2 instances
    # in the instance fleet.
    member instance_type_configs : ::Array(AWS::EMR::InstanceTypeConfig), "InstanceTypeConfigs"

    # The launch specification for the instance fleet.
    member launch_specifications : AWS::EMR::InstanceFleetProvisioningSpecifications, "LaunchSpecifications"

    # The resize specification for the instance fleet.
    member resize_specifications : AWS::EMR::InstanceFleetResizingSpecifications, "ResizeSpecifications"

    # Reserved.
    member context : ::String, "Context"

    define_shape_methods
  end

  # Configuration parameters for an instance fleet modification request.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleetModifyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the instance fleet.
    member instance_fleet_id : ::String, "InstanceFleetId", required: true

    # The target capacity of On-Demand units for the instance fleet. For
    # more information see InstanceFleetConfig$TargetOnDemandCapacity.
    member target_on_demand_capacity : ::Int32, "TargetOnDemandCapacity"

    # The target capacity of Spot units for the instance fleet. For more
    # information, see InstanceFleetConfig$TargetSpotCapacity.
    member target_spot_capacity : ::Int32, "TargetSpotCapacity"

    # The resize specification for the instance fleet.
    member resize_specifications : AWS::EMR::InstanceFleetResizingSpecifications, "ResizeSpecifications"

    # An array of InstanceTypeConfig objects that specify how Amazon EMR
    # provisions Amazon EC2 instances when it fulfills On-Demand and Spot
    # capacities. For more information, see
    # [InstanceTypeConfig](https://docs.aws.amazon.com/emr/latest/APIReference/API_InstanceTypeConfig.html).
    member instance_type_configs : ::Array(AWS::EMR::InstanceTypeConfig), "InstanceTypeConfigs"

    # Reserved.
    member context : ::String, "Context"

    define_shape_methods
  end

  # The launch specification for On-Demand and Spot Instances in the fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions. On-Demand and Spot
  # instance allocation strategies are available in Amazon EMR releases
  # 5.12.1 and later.
  class InstanceFleetProvisioningSpecifications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The launch specification for Spot instances in the fleet, which
    # determines the allocation strategy, defined duration, and provisioning
    # timeout behavior.
    member spot_specification : AWS::EMR::SpotProvisioningSpecification, "SpotSpecification"

    # The launch specification for On-Demand Instances in the instance
    # fleet, which determines the allocation strategy and capacity
    # reservation options.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions. On-Demand
    # Instances allocation strategy is available in Amazon EMR releases
    # 5.12.1 and later.
    member on_demand_specification : AWS::EMR::OnDemandProvisioningSpecification, "OnDemandSpecification"

    define_shape_methods
  end

  # The resize specification for On-Demand and Spot Instances in the fleet.
  class InstanceFleetResizingSpecifications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resize specification for Spot Instances in the instance fleet,
    # which contains the allocation strategy and the resize timeout period.
    member spot_resize_specification : AWS::EMR::SpotResizingSpecification, "SpotResizeSpecification"

    # The resize specification for On-Demand Instances in the instance
    # fleet, which contains the allocation strategy, capacity reservation
    # options, and the resize timeout period.
    member on_demand_resize_specification : AWS::EMR::OnDemandResizingSpecification, "OnDemandResizeSpecification"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceFleetState, InstanceFleetState,
    {Provisioning, "PROVISIONING", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {Running, "RUNNING", ""},
    {Resizing, "RESIZING", ""},
    {Reconfiguring, "RECONFIGURING", ""},
    {Suspended, "SUSPENDED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
  )

  # Provides status change reason details for the instance fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleetStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code corresponding to the reason the state change occurred.
    member code : (AWS::EMR::InstanceFleetStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::InstanceFleetStateChangeReasonCode

    # An explanatory message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceFleetStateChangeReasonCode, InstanceFleetStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {InstanceFailure, "INSTANCE_FAILURE", ""},
    {ClusterTerminated, "CLUSTER_TERMINATED", ""},
  )

  # The status of the instance fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleetStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A code representing the instance fleet status.
    #
    # - `PROVISIONING`—The instance fleet is provisioning Amazon EC2
    #   resources and is not yet ready to run jobs.
    # - `BOOTSTRAPPING`—Amazon EC2 instances and other resources have been
    #   provisioned and the bootstrap actions specified for the instances
    #   are underway.
    # - `RUNNING`—Amazon EC2 instances and other resources are running.
    #   They are either executing jobs or waiting to execute jobs.
    # - `RESIZING`—A resize operation is underway. Amazon EC2 instances
    #   are either being added or removed.
    # - `SUSPENDED`—A resize operation could not complete. Existing Amazon
    #   EC2 instances are running, but instances can't be added or removed.
    # - `TERMINATING`—The instance fleet is terminating Amazon EC2
    #   instances.
    # - `TERMINATED`—The instance fleet is no longer active, and all
    #   Amazon EC2 instances have been terminated.
    member state : (AWS::EMR::InstanceFleetState | ::String), "State", converter: AWS::EMR::Converters::InstanceFleetState

    # Provides status change reason details for the instance fleet.
    member state_change_reason : AWS::EMR::InstanceFleetStateChangeReason, "StateChangeReason"

    # Provides historical timestamps for the instance fleet, including the
    # time of creation, the time it became ready to run jobs, and the time
    # of termination.
    member timeline : AWS::EMR::InstanceFleetTimeline, "Timeline"

    define_shape_methods
  end

  # Provides historical timestamps for the instance fleet, including the
  # time of creation, the time it became ready to run jobs, and the time of
  # termination.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceFleetTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time and date the instance fleet was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time and date the instance fleet was ready to run jobs.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time and date the instance fleet terminated.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceFleetType, InstanceFleetType,
    {Master, "MASTER", ""},
    {Core, "CORE", ""},
    {Task, "TASK", ""},
  )

  # This entity represents an instance group, which is a group of instances
  # that have common purpose. For example, CORE instance group is used for
  # HDFS.
  class InstanceGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the instance group.
    member id : ::String, "Id"

    # The name of the instance group.
    member name : ::String, "Name"

    # The marketplace to provision instances for this group. Valid values
    # are ON_DEMAND or SPOT.
    member market : (AWS::EMR::MarketType | ::String), "Market", converter: AWS::EMR::Converters::MarketType

    # The type of the instance group. Valid values are MASTER, CORE or TASK.
    member instance_group_type : (AWS::EMR::InstanceGroupType | ::String), "InstanceGroupType", converter: AWS::EMR::Converters::InstanceGroupType

    # The bid price for each Amazon EC2 Spot Instance type as defined by
    # `InstanceType`. Expressed in USD. If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price : ::String, "BidPrice"

    # The Amazon EC2 instance type for all instances in the instance group.
    member instance_type : ::String, "InstanceType"

    # The target number of instances for the instance group.
    member requested_instance_count : ::Int32, "RequestedInstanceCount"

    # The number of instances currently running in this instance group.
    member running_instance_count : ::Int32, "RunningInstanceCount"

    # The current status of the instance group.
    member status : AWS::EMR::InstanceGroupStatus, "Status"

    # **Note:**
    #
    # Amazon EMR releases 4.x or later.
    #
    # The list of configurations supplied for an Amazon EMR cluster instance
    # group. You can specify a separate configuration for each instance
    # group (master, core, and task).
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # The version number of the requested configuration specification for
    # this instance group.
    member configurations_version : ::Int64, "ConfigurationsVersion"

    # A list of configurations that were successfully applied for an
    # instance group last time.
    member last_successfully_applied_configurations : ::Array(AWS::EMR::Configuration), "LastSuccessfullyAppliedConfigurations"

    # The version number of a configuration specification that was
    # successfully applied for an instance group last time.
    member last_successfully_applied_configurations_version : ::Int64, "LastSuccessfullyAppliedConfigurationsVersion"

    # The EBS block devices that are mapped to this instance group.
    member ebs_block_devices : ::Array(AWS::EMR::EbsBlockDevice), "EbsBlockDevices"

    # If the instance group is EBS-optimized. An Amazon EBS-optimized
    # instance uses an optimized configuration stack and provides
    # additional, dedicated capacity for Amazon EBS I/O.
    member ebs_optimized : ::Bool, "EbsOptimized"

    # Policy for customizing shrink operations.
    member shrink_policy : AWS::EMR::ShrinkPolicy, "ShrinkPolicy"

    # An automatic scaling policy for a core instance group or task instance
    # group in an Amazon EMR cluster. The automatic scaling policy defines
    # how an instance group dynamically adds and terminates Amazon EC2
    # instances in response to the value of a CloudWatch metric. See
    # PutAutoScalingPolicy.
    member auto_scaling_policy : AWS::EMR::AutoScalingPolicyDescription, "AutoScalingPolicy"

    # The custom AMI ID to use for the provisioned instance group.
    member custom_ami_id : ::String, "CustomAmiId"

    define_shape_methods
  end

  # Configuration defining a new instance group.
  class InstanceGroupConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Friendly name given to the instance group.
    member name : ::String, "Name"

    # Market type of the Amazon EC2 instances used to create a cluster node.
    member market : (AWS::EMR::MarketType | ::String), "Market", converter: AWS::EMR::Converters::MarketType

    # **Required.**
    # The role of the instance group in the cluster.
    member instance_role : (AWS::EMR::InstanceRoleType | ::String), "InstanceRole", converter: AWS::EMR::Converters::InstanceRoleType, required: true

    # The bid price for each Amazon EC2 Spot Instance type as defined by
    # `InstanceType`. Expressed in USD. If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price : ::String, "BidPrice"

    # **Required.**
    # The Amazon EC2 instance type for all instances in the instance group.
    member instance_type : ::String, "InstanceType", required: true

    # **Required.**
    # Target number of instances for the instance group.
    member instance_count : ::Int32, "InstanceCount", required: true

    # **Note:**
    #
    # Amazon EMR releases 4.x or later.
    #
    # The list of configurations supplied for an Amazon EMR cluster instance
    # group. You can specify a separate configuration for each instance
    # group (master, core, and task).
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # EBS configurations that will be attached to each Amazon EC2 instance
    # in the instance group.
    member ebs_configuration : AWS::EMR::EbsConfiguration, "EbsConfiguration"

    # An automatic scaling policy for a core instance group or task instance
    # group in an Amazon EMR cluster. The automatic scaling policy defines
    # how an instance group dynamically adds and terminates Amazon EC2
    # instances in response to the value of a CloudWatch metric. See
    # PutAutoScalingPolicy.
    member auto_scaling_policy : AWS::EMR::AutoScalingPolicy, "AutoScalingPolicy"

    # The custom AMI ID to use for the provisioned instance group.
    member custom_ami_id : ::String, "CustomAmiId"

    define_shape_methods
  end

  # Detailed information about an instance group.
  class InstanceGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the instance group.
    member instance_group_id : ::String, "InstanceGroupId"

    # Friendly name for the instance group.
    member name : ::String, "Name"

    # **Required.**
    # Market type of the Amazon EC2 instances used to create a cluster node.
    member market : (AWS::EMR::MarketType | ::String), "Market", converter: AWS::EMR::Converters::MarketType, required: true

    # **Required.**
    # Instance group role in the cluster
    member instance_role : (AWS::EMR::InstanceRoleType | ::String), "InstanceRole", converter: AWS::EMR::Converters::InstanceRoleType, required: true

    # The bid price for each Amazon EC2 Spot Instance type as defined by
    # `InstanceType`. Expressed in USD. If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price : ::String, "BidPrice"

    # **Required.**
    # Amazon EC2 instance type.
    member instance_type : ::String, "InstanceType", required: true

    # **Required.**
    # Target number of instances to run in the instance group.
    member instance_request_count : ::Int32, "InstanceRequestCount", required: true

    # **Required.**
    # Actual count of running instances.
    member instance_running_count : ::Int32, "InstanceRunningCount", required: true

    # **Required.**
    # State of instance group. The following values are no longer supported:
    # STARTING, TERMINATED, and FAILED.
    member state : (AWS::EMR::InstanceGroupState | ::String), "State", converter: AWS::EMR::Converters::InstanceGroupState, required: true

    # Details regarding the state of the instance group.
    member last_state_change_reason : ::String, "LastStateChangeReason"

    # **Required.**
    # The date/time the instance group was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date/time the instance group was started.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date/time the instance group was available to the cluster.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date/time the instance group was terminated.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The custom AMI ID to use for the provisioned instance group.
    member custom_ami_id : ::String, "CustomAmiId"

    define_shape_methods
  end

  # Modify the size or configurations of an instance group.
  class InstanceGroupModifyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique ID of the instance group to modify.
    member instance_group_id : ::String, "InstanceGroupId", required: true

    # Target size for the instance group.
    member instance_count : ::Int32, "InstanceCount"

    # The Amazon EC2 InstanceIds to terminate. After you terminate the
    # instances, the instance group will not return to its original
    # requested size.
    member ec2_instance_ids_to_terminate : ::Array(::String), "EC2InstanceIdsToTerminate"

    # Policy for customizing shrink operations.
    member shrink_policy : AWS::EMR::ShrinkPolicy, "ShrinkPolicy"

    # Type of reconfiguration requested. Valid values are MERGE and
    # OVERWRITE.
    member reconfiguration_type : (AWS::EMR::ReconfigurationType | ::String), "ReconfigurationType", converter: AWS::EMR::Converters::ReconfigurationType

    # A list of new or modified configurations to apply for an instance
    # group.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceGroupState, InstanceGroupState,
    {Provisioning, "PROVISIONING", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {Running, "RUNNING", ""},
    {Reconfiguring, "RECONFIGURING", ""},
    {Resizing, "RESIZING", ""},
    {Suspended, "SUSPENDED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Arrested, "ARRESTED", ""},
    {ShuttingDown, "SHUTTING_DOWN", ""},
    {Ended, "ENDED", ""},
  )

  # The status change reason details for the instance group.
  class InstanceGroupStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The programmable code for the state change reason.
    member code : (AWS::EMR::InstanceGroupStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::InstanceGroupStateChangeReasonCode

    # The status change reason description.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceGroupStateChangeReasonCode, InstanceGroupStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {InstanceFailure, "INSTANCE_FAILURE", ""},
    {ClusterTerminated, "CLUSTER_TERMINATED", ""},
  )

  # The details of the instance group status.
  class InstanceGroupStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the instance group.
    member state : (AWS::EMR::InstanceGroupState | ::String), "State", converter: AWS::EMR::Converters::InstanceGroupState

    # The status change reason details for the instance group.
    member state_change_reason : AWS::EMR::InstanceGroupStateChangeReason, "StateChangeReason"

    # The timeline of the instance group status over time.
    member timeline : AWS::EMR::InstanceGroupTimeline, "Timeline"

    define_shape_methods
  end

  # The timeline of the instance group lifecycle.
  class InstanceGroupTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date and time of the instance group.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the instance group became ready to perform
    # tasks.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the instance group terminated.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceGroupType, InstanceGroupType,
    {Master, "MASTER", ""},
    {Core, "CORE", ""},
    {Task, "TASK", ""},
  )

  # Custom policy for requesting termination protection or termination of
  # specific instances when shrinking an instance group.
  class InstanceResizePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specific list of instances to be terminated when shrinking an instance
    # group.
    member instances_to_terminate : ::Array(::String), "InstancesToTerminate"

    # Specific list of instances to be protected when shrinking an instance
    # group.
    member instances_to_protect : ::Array(::String), "InstancesToProtect"

    # Decommissioning timeout override for the specific list of instances to
    # be terminated.
    member instance_termination_timeout : ::Int32, "InstanceTerminationTimeout"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceRoleType, InstanceRoleType,
    {Master, "MASTER", ""},
    {Core, "CORE", ""},
    {Task, "TASK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceState, InstanceState,
    {AwaitingFulfillment, "AWAITING_FULFILLMENT", ""},
    {Provisioning, "PROVISIONING", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {Running, "RUNNING", ""},
    {Terminated, "TERMINATED", ""},
  )

  # The details of the status change reason for the instance.
  class InstanceStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The programmable code for the state change reason.
    member code : (AWS::EMR::InstanceStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::InstanceStateChangeReasonCode

    # The status change reason description.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::InstanceStateChangeReasonCode, InstanceStateChangeReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {InstanceFailure, "INSTANCE_FAILURE", ""},
    {BootstrapFailure, "BOOTSTRAP_FAILURE", ""},
    {ClusterTerminated, "CLUSTER_TERMINATED", ""},
  )

  # The instance status details.
  class InstanceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the instance.
    member state : (AWS::EMR::InstanceState | ::String), "State", converter: AWS::EMR::Converters::InstanceState

    # The details of the status change reason for the instance.
    member state_change_reason : AWS::EMR::InstanceStateChangeReason, "StateChangeReason"

    # The timeline of the instance status over time.
    member timeline : AWS::EMR::InstanceTimeline, "Timeline"

    define_shape_methods
  end

  # The timeline of the instance lifecycle.
  class InstanceTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date and time of the instance.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the instance was ready to perform tasks.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the instance was terminated.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An instance type configuration for each instance type in an instance
  # fleet, which determines the Amazon EC2 instances Amazon EMR attempts to
  # provision to fulfill On-Demand and Spot target capacities. When you use
  # an allocation strategy, you can include a maximum of 30 instance type
  # configurations for a fleet. For more information about how to use an
  # allocation strategy, see [Configure Instance
  # Fleets](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-instance-fleet.html).
  # Without an allocation strategy, you may specify a maximum of five
  # instance type configurations for a fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceTypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon EC2 instance type, such as `m3.xlarge`.
    member instance_type : ::String, "InstanceType", required: true

    # The number of units that a provisioned instance of this type provides
    # toward fulfilling the target capacities defined in
    # InstanceFleetConfig. This value is 1 for a master instance fleet, and
    # must be 1 or greater for core and task instance fleets. Defaults to 1
    # if not specified.
    member weighted_capacity : ::Int32, "WeightedCapacity"

    # The bid price for each Amazon EC2 Spot Instance type as defined by
    # `InstanceType`. Expressed in USD. If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price : ::String, "BidPrice"

    # The bid price, as a percentage of On-Demand price, for each Amazon EC2
    # Spot Instance as defined by `InstanceType`. Expressed as a number (for
    # example, 20 specifies 20%). If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price_as_percentage_of_on_demand_price : ::Float64, "BidPriceAsPercentageOfOnDemandPrice", converter: AWS::JSON::Float64Converter

    # The configuration of Amazon Elastic Block Store (Amazon EBS) attached
    # to each instance as defined by `InstanceType`.
    member ebs_configuration : AWS::EMR::EbsConfiguration, "EbsConfiguration"

    # A configuration classification that applies when provisioning cluster
    # instances, which can include configurations for applications and
    # software that run on the cluster.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # The custom AMI ID to use for the instance type.
    member custom_ami_id : ::String, "CustomAmiId"

    # The priority at which Amazon EMR launches the Amazon EC2 instances
    # with this instance type. Priority starts at 0, which is the highest
    # priority. Amazon EMR considers the highest priority first.
    member priority : ::Float64, "Priority", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration specification for each instance type in an instance
  # fleet.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions.
  class InstanceTypeSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 instance type, for example `m3.xlarge`.
    member instance_type : ::String, "InstanceType"

    # The number of units that a provisioned instance of this type provides
    # toward fulfilling the target capacities defined in
    # InstanceFleetConfig. Capacity values represent performance
    # characteristics such as vCPUs, memory, or I/O. If not specified, the
    # default value is 1.
    member weighted_capacity : ::Int32, "WeightedCapacity"

    # The bid price for each Amazon EC2 Spot Instance type as defined by
    # `InstanceType`. Expressed in USD. If neither `BidPrice` nor
    # `BidPriceAsPercentageOfOnDemandPrice` is provided,
    # `BidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
    member bid_price : ::String, "BidPrice"

    # The bid price, as a percentage of On-Demand price, for each Amazon EC2
    # Spot Instance as defined by `InstanceType`. Expressed as a number (for
    # example, 20 specifies 20%).
    member bid_price_as_percentage_of_on_demand_price : ::Float64, "BidPriceAsPercentageOfOnDemandPrice", converter: AWS::JSON::Float64Converter

    # A configuration classification that applies when provisioning cluster
    # instances, which can include configurations for applications and
    # software bundled with Amazon EMR.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # The configuration of Amazon Elastic Block Store (Amazon EBS) attached
    # to each instance as defined by `InstanceType`.
    member ebs_block_devices : ::Array(AWS::EMR::EbsBlockDevice), "EbsBlockDevices"

    # Evaluates to `TRUE` when the specified `InstanceType` is
    # EBS-optimized.
    member ebs_optimized : ::Bool, "EbsOptimized"

    # The custom AMI ID to use for the instance type.
    member custom_ami_id : ::String, "CustomAmiId"

    # The priority at which Amazon EMR launches the Amazon EC2 instances
    # with this instance type. Priority starts at 0, which is the highest
    # priority. Amazon EMR considers the highest priority first.
    member priority : ::Float64, "Priority", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Indicates that an error occurred while processing the request and that
  # the request was not completed.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception occurs when there is an internal failure in the Amazon
  # EMR service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code associated with the exception.
    member error_code : ::String, "ErrorCode"

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception occurs when there is something wrong with user input.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # A description of a cluster (job flow).
  class JobFlowDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job flow identifier.
    member job_flow_id : ::String, "JobFlowId", required: true

    # **Required.**
    # The name of the job flow.
    member name : ::String, "Name", required: true

    # The location in Amazon S3 where log files for the job are stored.
    member log_uri : ::String, "LogUri"

    # The KMS key used for encrypting log files. This attribute is only
    # available with Amazon EMR 5.30.0 and later, excluding 6.0.0.
    member log_encryption_kms_key_id : ::String, "LogEncryptionKmsKeyId"

    # Applies only to Amazon EMR AMI versions 3.x and 2.x. For Amazon EMR
    # releases 4.0 and later, `ReleaseLabel` is used. To specify a custom
    # AMI, use `CustomAmiID`.
    member ami_version : ::String, "AmiVersion"

    # **Required.**
    # Describes the execution status of the job flow.
    member execution_status_detail : AWS::EMR::JobFlowExecutionStatusDetail, "ExecutionStatusDetail", required: true

    # **Required.**
    # Describes the Amazon EC2 instances of the job flow.
    member instances : AWS::EMR::JobFlowInstancesDetail, "Instances", required: true

    # A list of steps run by the job flow.
    member steps : ::Array(AWS::EMR::StepDetail), "Steps"

    # A list of the bootstrap actions run by the job flow.
    member bootstrap_actions : ::Array(AWS::EMR::BootstrapActionDetail), "BootstrapActions"

    # A list of strings set by third-party software when the job flow is
    # launched. If you are not using third-party software to manage the job
    # flow, this value is empty.
    member supported_products : ::Array(::String), "SupportedProducts"

    # Indicates whether the cluster is visible to IAM principals in the
    # Amazon Web Services account associated with the cluster. When `true`,
    # IAM principals in the Amazon Web Services account can perform Amazon
    # EMR cluster actions that their IAM policies allow. When `false`, only
    # the IAM principal that created the cluster and the Amazon Web Services
    # account root user can perform Amazon EMR actions, regardless of IAM
    # permissions policies attached to other IAM principals.
    #
    # The default value is `true` if a value is not provided when creating a
    # cluster using the Amazon EMR API RunJobFlow command, the CLI
    # [create-cluster](https://docs.aws.amazon.com/cli/latest/reference/emr/create-cluster.html)
    # command, or the Amazon Web Services Management Console.
    member visible_to_all_users : ::Bool, "VisibleToAllUsers"

    # The IAM role that was specified when the job flow was launched. The
    # Amazon EC2 instances of the job flow assume this role.
    member job_flow_role : ::String, "JobFlowRole"

    # The IAM role that is assumed by the Amazon EMR service to access
    # Amazon Web Services resources on your behalf.
    member service_role : ::String, "ServiceRole"

    # An IAM role for automatic scaling policies. The default role is
    # `EMR_AutoScaling_DefaultRole`. The IAM role provides a way for the
    # automatic scaling feature to get the required permissions it needs to
    # launch and terminate Amazon EC2 instances in an instance group.
    member auto_scaling_role : ::String, "AutoScalingRole"

    # The way that individual Amazon EC2 instances terminate when an
    # automatic scale-in activity occurs or an instance group is resized.
    # `TERMINATE_AT_INSTANCE_HOUR` indicates that Amazon EMR terminates
    # nodes at the instance-hour boundary, regardless of when the request to
    # terminate the instance was submitted. This option is only available
    # with Amazon EMR 5.1.0 and later and is the default for clusters
    # created using that version. `TERMINATE_AT_TASK_COMPLETION` indicates
    # that Amazon EMR adds nodes to a deny list and drains tasks from nodes
    # before terminating the Amazon EC2 instances, regardless of the
    # instance-hour boundary. With either behavior, Amazon EMR removes the
    # least active nodes first and blocks instance termination if it could
    # lead to HDFS corruption. `TERMINATE_AT_TASK_COMPLETION` available only
    # in Amazon EMR releases 4.1.0 and later, and is the default for
    # releases of Amazon EMR earlier than 5.1.0.
    member scale_down_behavior : (AWS::EMR::ScaleDownBehavior | ::String), "ScaleDownBehavior", converter: AWS::EMR::Converters::ScaleDownBehavior

    define_shape_methods
  end

  # The type of instance.
  ::AWS::Core.define_aws_enum(::AWS::EMR::JobFlowExecutionState, JobFlowExecutionState,
    {Starting, "STARTING", ""},
    {Bootstrapping, "BOOTSTRAPPING", ""},
    {Running, "RUNNING", ""},
    {Waiting, "WAITING", ""},
    {ShuttingDown, "SHUTTING_DOWN", ""},
    {Terminated, "TERMINATED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the status of the cluster (job flow).
  class JobFlowExecutionStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the job flow.
    member state : (AWS::EMR::JobFlowExecutionState | ::String), "State", converter: AWS::EMR::Converters::JobFlowExecutionState, required: true

    # **Required.**
    # The creation date and time of the job flow.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The start date and time of the job flow.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the job flow was ready to start running
    # bootstrap actions.
    member ready_date_time : ::Time, "ReadyDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The completion date and time of the job flow.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Description of the job flow last changed state.
    member last_state_change_reason : ::String, "LastStateChangeReason"

    define_shape_methods
  end

  # A description of the Amazon EC2 instance on which the cluster (job flow)
  # runs. A valid JobFlowInstancesConfig must contain either InstanceGroups
  # or InstanceFleets. They cannot be used together. You may also have
  # MasterInstanceType, SlaveInstanceType, and InstanceCount (all three must
  # be present), but we don't recommend this configuration.
  class JobFlowInstancesConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 instance type of the master node.
    member master_instance_type : ::String, "MasterInstanceType"

    # The Amazon EC2 instance type of the core and task nodes.
    member slave_instance_type : ::String, "SlaveInstanceType"

    # The number of Amazon EC2 instances in the cluster.
    member instance_count : ::Int32, "InstanceCount"

    # Configuration for the instance groups in a cluster.
    member instance_groups : ::Array(AWS::EMR::InstanceGroupConfig), "InstanceGroups"

    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    #
    # Describes the Amazon EC2 instances and instance configurations for
    # clusters that use the instance fleet configuration.
    member instance_fleets : ::Array(AWS::EMR::InstanceFleetConfig), "InstanceFleets"

    # The name of the Amazon EC2 key pair that can be used to connect to the
    # master node using SSH as the user called "hadoop."
    member ec2_key_name : ::String, "Ec2KeyName"

    # The Availability Zone in which the cluster runs.
    member placement : AWS::EMR::PlacementType, "Placement"

    # Specifies whether the cluster should remain available after completing
    # all steps. Defaults to `false`. For more information about configuring
    # cluster termination, see [Control Cluster
    # Termination](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-termination.html)
    # in the *EMR Management Guide*.
    member keep_job_flow_alive_when_no_steps : ::Bool, "KeepJobFlowAliveWhenNoSteps"

    # Specifies whether to lock the cluster to prevent the Amazon EC2
    # instances from being terminated by API call, user intervention, or in
    # the event of a job-flow error.
    member termination_protected : ::Bool, "TerminationProtected"

    # Indicates whether Amazon EMR should gracefully replace core nodes that
    # have degraded within the cluster.
    member unhealthy_node_replacement : ::Bool, "UnhealthyNodeReplacement"

    # Applies only to Amazon EMR release versions earlier than 4.0. The
    # Hadoop version for the cluster. Valid inputs are "0.18" (no longer
    # maintained), "0.20" (no longer maintained), "0.20.205" (no longer
    # maintained), "1.0.3", "2.2.0", or "2.4.0". If you do not set this
    # value, the default of 0.18 is used, unless the `AmiVersion` parameter
    # is set in the RunJobFlow call, in which case the default version of
    # Hadoop for that AMI version is used.
    member hadoop_version : ::String, "HadoopVersion"

    # Applies to clusters that use the uniform instance group configuration.
    # To launch the cluster in Amazon Virtual Private Cloud (Amazon VPC),
    # set this parameter to the identifier of the Amazon VPC subnet where
    # you want the cluster to launch. If you do not specify this value and
    # your account supports EC2-Classic, the cluster launches in
    # EC2-Classic.
    member ec2_subnet_id : ::String, "Ec2SubnetId"

    # Applies to clusters that use the instance fleet configuration. When
    # multiple Amazon EC2 subnet IDs are specified, Amazon EMR evaluates
    # them and launches instances in the optimal subnet.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    member ec2_subnet_ids : ::Array(::String), "Ec2SubnetIds"

    # The identifier of the Amazon EC2 security group for the master node.
    # If you specify `EmrManagedMasterSecurityGroup`, you must also specify
    # `EmrManagedSlaveSecurityGroup`.
    member emr_managed_master_security_group : ::String, "EmrManagedMasterSecurityGroup"

    # The identifier of the Amazon EC2 security group for the core and task
    # nodes. If you specify `EmrManagedSlaveSecurityGroup`, you must also
    # specify `EmrManagedMasterSecurityGroup`.
    member emr_managed_slave_security_group : ::String, "EmrManagedSlaveSecurityGroup"

    # The identifier of the Amazon EC2 security group for the Amazon EMR
    # service to access clusters in VPC private subnets.
    member service_access_security_group : ::String, "ServiceAccessSecurityGroup"

    # A list of additional Amazon EC2 security group IDs for the master
    # node.
    member additional_master_security_groups : ::Array(::String), "AdditionalMasterSecurityGroups"

    # A list of additional Amazon EC2 security group IDs for the core and
    # task nodes.
    member additional_slave_security_groups : ::Array(::String), "AdditionalSlaveSecurityGroups"

    define_shape_methods
  end

  # Specify the type of Amazon EC2 instances that the cluster (job flow)
  # runs on.
  class JobFlowInstancesDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EC2 master node instance type.
    member master_instance_type : ::String, "MasterInstanceType", required: true

    # The DNS name of the master node. If the cluster is on a private
    # subnet, this is the private DNS name. On a public subnet, this is the
    # public DNS name.
    member master_public_dns_name : ::String, "MasterPublicDnsName"

    # The Amazon EC2 instance identifier of the master node.
    member master_instance_id : ::String, "MasterInstanceId"

    # **Required.**
    # The Amazon EC2 core and task node instance type.
    member slave_instance_type : ::String, "SlaveInstanceType", required: true

    # **Required.**
    # The number of Amazon EC2 instances in the cluster. If the value is 1,
    # the same instance serves as both the master and core and task node. If
    # the value is greater than 1, one instance is the master node and all
    # others are core and task nodes.
    member instance_count : ::Int32, "InstanceCount", required: true

    # Details about the instance groups in a cluster.
    member instance_groups : ::Array(AWS::EMR::InstanceGroupDetail), "InstanceGroups"

    # An approximation of the cost of the cluster, represented in
    # m1.small/hours. This value is increased one time for every hour that
    # an m1.small instance runs. Larger instances are weighted more heavily,
    # so an Amazon EC2 instance that is roughly four times more expensive
    # would result in the normalized instance hours being increased
    # incrementally four times. This result is only an approximation and
    # does not reflect the actual billing rate.
    member normalized_instance_hours : ::Int32, "NormalizedInstanceHours"

    # The name of an Amazon EC2 key pair that can be used to connect to the
    # master node using SSH.
    member ec2_key_name : ::String, "Ec2KeyName"

    # For clusters launched within Amazon Virtual Private Cloud, this is the
    # identifier of the subnet where the cluster was launched.
    member ec2_subnet_id : ::String, "Ec2SubnetId"

    # The Amazon EC2 Availability Zone for the cluster.
    member placement : AWS::EMR::PlacementType, "Placement"

    # Specifies whether the cluster should remain available after completing
    # all steps.
    member keep_job_flow_alive_when_no_steps : ::Bool, "KeepJobFlowAliveWhenNoSteps"

    # Specifies whether the Amazon EC2 instances in the cluster are
    # protected from termination by API calls, user intervention, or in the
    # event of a job-flow error.
    member termination_protected : ::Bool, "TerminationProtected"

    # Indicates whether Amazon EMR should gracefully replace core nodes that
    # have degraded within the cluster.
    member unhealthy_node_replacement : ::Bool, "UnhealthyNodeReplacement"

    # The Hadoop version for the cluster.
    member hadoop_version : ::String, "HadoopVersion"

    define_shape_methods
  end

  # Attributes for Kerberos configuration when Kerberos authentication is
  # enabled using a security configuration. For more information see [Use
  # Kerberos
  # Authentication](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-kerberos.html)
  # in the *Amazon EMR Management Guide*.
  class KerberosAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Kerberos realm to which all nodes in a cluster belong.
    # For example, `EC2.INTERNAL`.
    member realm : ::String, "Realm", required: true

    # **Required.**
    # The password used within the cluster for the kadmin service on the
    # cluster-dedicated KDC, which maintains Kerberos principals, password
    # policies, and keytabs for the cluster.
    member kdc_admin_password : ::String, "KdcAdminPassword", required: true

    # Required only when establishing a cross-realm trust with a KDC in a
    # different realm. The cross-realm principal password, which must be
    # identical across realms.
    member cross_realm_trust_principal_password : ::String, "CrossRealmTrustPrincipalPassword"

    # Required only when establishing a cross-realm trust with an Active
    # Directory domain. A user with sufficient privileges to join resources
    # to the domain.
    member ad_domain_join_user : ::String, "ADDomainJoinUser"

    # The Active Directory password for `ADDomainJoinUser`.
    member ad_domain_join_password : ::String, "ADDomainJoinPassword"

    define_shape_methods
  end

  # A key-value pair.
  class KeyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a key-value pair.
    member key : ::String, "Key"

    # The value part of the identified key.
    member value : ::String, "Value"

    define_shape_methods
  end

  # This input determines which bootstrap actions to retrieve.
  class ListBootstrapActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster identifier for the bootstrap actions to list.
    member cluster_id : ::String, "ClusterId", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This output contains the bootstrap actions detail.
  class ListBootstrapActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bootstrap actions associated with the cluster.
    member bootstrap_actions : ::Array(AWS::EMR::Command), "BootstrapActions"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This input determines how the ListClusters action filters the list of
  # clusters that it returns.
  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date and time beginning value filter for listing
    # clusters.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # The creation date and time end value filter for listing clusters.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    # The cluster state filters to apply when listing clusters. Clusters
    # that change state while this action runs may be not be returned as
    # expected in the list of clusters.
    member cluster_states : ::Array((AWS::EMR::ClusterState | ::String)), "ClusterStates", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::ClusterState)

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This contains a ClusterSummaryList with the cluster details; for
  # example, the cluster IDs, names, and status.
  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of clusters for the account based on the given filters.
    member clusters : ::Array(AWS::EMR::ClusterSummary), "Clusters"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListInstanceFleetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListInstanceFleetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of instance fleets for the cluster and given filters.
    member instance_fleets : ::Array(AWS::EMR::InstanceFleet), "InstanceFleets"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This input determines which instance groups to retrieve.
  class ListInstanceGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the cluster for which to list the instance groups.
    member cluster_id : ::String, "ClusterId", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This input determines which instance groups to retrieve.
  class ListInstanceGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of instance groups for the cluster and given filters.
    member instance_groups : ::Array(AWS::EMR::InstanceGroup), "InstanceGroups"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This input determines which instances to list.
  class ListInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the cluster for which to list the instances.
    member cluster_id : ::String, "ClusterId", required: true

    # The identifier of the instance group for which to list the instances.
    member instance_group_id : ::String, "InstanceGroupId"

    # The type of instance group for which to list the instances.
    member instance_group_types : ::Array((AWS::EMR::InstanceGroupType | ::String)), "InstanceGroupTypes", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::InstanceGroupType)

    # The unique identifier of the instance fleet.
    member instance_fleet_id : ::String, "InstanceFleetId"

    # The node type of the instance fleet. For example MASTER, CORE, or
    # TASK.
    member instance_fleet_type : (AWS::EMR::InstanceFleetType | ::String), "InstanceFleetType", converter: AWS::EMR::Converters::InstanceFleetType

    # A list of instance states that will filter the instances returned with
    # this request.
    member instance_states : ::Array((AWS::EMR::InstanceState | ::String)), "InstanceStates", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::InstanceState)

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This output contains the list of instances.
  class ListInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of instances for the cluster and given filters.
    member instances : ::Array(AWS::EMR::Instance), "Instances"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListNotebookExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the editor associated with the notebook execution.
    member editor_id : ::String, "EditorId"

    # The status filter for listing notebook executions.
    #
    # - `START_PENDING` indicates that the cluster has received the
    #   execution request but execution has not begun.
    # - `STARTING` indicates that the execution is starting on the cluster.
    # - `RUNNING` indicates that the execution is being processed by the
    #   cluster.
    # - `FINISHING` indicates that execution processing is in the final
    #   stages.
    # - `FINISHED` indicates that the execution has completed without error.
    # - `FAILING` indicates that the execution is failing and will not
    #   finish successfully.
    # - `FAILED` indicates that the execution failed.
    # - `STOP_PENDING` indicates that the cluster has received a
    #   `StopNotebookExecution` request and the stop is pending.
    # - `STOPPING` indicates that the cluster is in the process of stopping
    #   the execution as a result of a `StopNotebookExecution` request.
    # - `STOPPED` indicates that the execution stopped because of a
    #   `StopNotebookExecution` request.
    member status : (AWS::EMR::NotebookExecutionStatus | ::String), "Status", converter: AWS::EMR::Converters::NotebookExecutionStatus

    # The beginning of time range filter for listing notebook executions.
    # The default is the timestamp of 30 days ago.
    member from : ::Time, "From", converter: AWS::JSON::EpochSecondsConverter

    # The end of time range filter for listing notebook executions. The
    # default is the current timestamp.
    member to : ::Time, "To", converter: AWS::JSON::EpochSecondsConverter

    # The pagination token, returned by a previous `ListNotebookExecutions`
    # call, that indicates the start of the list for this
    # `ListNotebookExecutions` call.
    member marker : ::String, "Marker"

    # The unique ID of the execution engine.
    member execution_engine_id : ::String, "ExecutionEngineId"

    define_shape_methods
  end

  class ListNotebookExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of notebook executions.
    member notebook_executions : ::Array(AWS::EMR::NotebookExecutionSummary), "NotebookExecutions"

    # A pagination token that a subsequent `ListNotebookExecutions` can use
    # to determine the next set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListReleaseLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results of the request. `Prefix` specifies the prefix of
    # release labels to return. `Application` specifies the application
    # (with/without version) of release labels to return.
    member filters : AWS::EMR::ReleaseLabelFilter, "Filters"

    # Specifies the next page of results. If `NextToken` is not specified,
    # which is usually the case for the first request of ListReleaseLabels,
    # the first page of results are determined by other filtering parameters
    # or by the latest version. The `ListReleaseLabels` request fails if the
    # identity (Amazon Web Services account ID) and all filtering parameters
    # are different from the original request, or if the `NextToken` is
    # expired or tampered with.
    member next_token : ::String, "NextToken"

    # Defines the maximum number of release labels to return in a single
    # response. The default is `100`.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReleaseLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned release labels.
    member release_labels : ::Array(::String), "ReleaseLabels"

    # Used to paginate the next page of results if specified in the next
    # `ListReleaseLabels` request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSecurityConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that indicates the set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListSecurityConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date and time, and name, of each security configuration.
    member security_configurations : ::Array(AWS::EMR::SecurityConfigurationSummary), "SecurityConfigurations"

    # A pagination token that indicates the next set of results to retrieve.
    # Include the marker in the next ListSecurityConfiguration call to
    # retrieve the next page of results, if required.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # Input to the `ListSessions` operation.
  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster to list sessions for.
    member cluster_id : ::String, "ClusterId", required: true

    # An optional filter that limits the results to sessions in the
    # specified states.
    member session_states : ::Array((AWS::EMR::SessionState | ::String)), "SessionStates", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::SessionState)

    # The pagination token returned by a previous `ListSessions` call. Use
    # it to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of sessions to return in each page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Output of the `ListSessions` operation.
  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sessions that match the request.
    member sessions : ::Array(AWS::EMR::Session), "Sessions"

    # The pagination token to use in a subsequent `ListSessions` call to
    # retrieve the next page of results. This field is absent when there are
    # no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # This input determines which steps to list.
  class ListStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the cluster for which to list the steps.
    member cluster_id : ::String, "ClusterId", required: true

    # The filter to limit the step list based on certain states.
    member step_states : ::Array((AWS::EMR::StepState | ::String)), "StepStates", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::StepState)

    # The filter to limit the step list based on the identifier of the
    # steps. You can specify a maximum of ten Step IDs. The character
    # constraint applies to the overall length of the array.
    member step_ids : ::Array(::String), "StepIds"

    # The maximum number of steps that a single `ListSteps` action returns
    # is 50. To return a longer list of steps, use multiple `ListSteps`
    # actions along with the `Marker` parameter, which is a pagination token
    # that indicates the next set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # This output contains the list of steps returned in reverse order. This
  # means that the last step is the first element in the list.
  class ListStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filtered list of steps for the cluster.
    member steps : ::Array(AWS::EMR::StepSummary), "Steps"

    # The maximum number of steps that a single `ListSteps` action returns
    # is 50. To return a longer list of steps, use multiple `ListSteps`
    # actions along with the `Marker` parameter, which is a pagination token
    # that indicates the next set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListStudioSessionMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # Specifies whether to return session mappings for users or groups. If
    # not specified, the results include session mapping details for both
    # users and groups.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType

    # The pagination token that indicates the set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListStudioSessionMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of session mapping summary objects. Each object includes
    # session mapping details such as creation time, identity type (user or
    # group), and Amazon EMR Studio ID.
    member session_mappings : ::Array(AWS::EMR::SessionMappingSummary), "SessionMappings"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListStudiosRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that indicates the set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListStudiosResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Studio summary objects.
    member studios : ::Array(AWS::EMR::StudioSummary), "Studios"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListSupportedInstanceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EMR release label determines the [versions of open-source
    # application
    # packages](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-release-app-versions-6.x.html)
    # that Amazon EMR has installed on the cluster. Release labels are in
    # the format `emr-x.x.x`, where x.x.x is an Amazon EMR release number
    # such as `emr-6.10.0`. For more information about Amazon EMR releases
    # and their included application versions and features, see the *[Amazon
    # EMR Release
    # Guide](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-release-components.html)*.
    member release_label : ::String, "ReleaseLabel", required: true

    # The pagination token that marks the next set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListSupportedInstanceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of instance types that the release specified in
    # `ListSupportedInstanceTypesInput$ReleaseLabel` supports, filtered by
    # Amazon Web Services Region.
    member supported_instance_types : ::Array(AWS::EMR::SupportedInstanceType), "SupportedInstanceTypes"

    # The pagination token that marks the next set of results to retrieve.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::LogType, LogType,
    {SystemLogs, "system-logs", ""},
    {ApplicationLogs, "application-logs", ""},
    {PersistentUiLogs, "persistent-ui-logs", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMR::LogUploadPolicyValue, LogUploadPolicyValue,
    {EmrManaged, "emr-managed", ""},
    {OnCustomerS3Only, "on-customer-s3only", ""},
    {Disabled, "disabled", ""},
  )

  # Managed scaling policy for an Amazon EMR cluster. The policy specifies
  # the limits for resources that can be added or terminated from a cluster.
  # The policy only applies to the core and task nodes. The master node
  # cannot be scaled after initial configuration.
  class ManagedScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 unit limits for a managed scaling policy. The managed
    # scaling activity of a cluster is not allowed to go above or below
    # these limits. The limit only applies to the core and task nodes. The
    # master node cannot be scaled after initial configuration.
    member compute_limits : AWS::EMR::ComputeLimits, "ComputeLimits"

    # An integer value that represents an advanced scaling strategy. Setting
    # a higher value optimizes for performance. Setting a lower value
    # optimizes for resource conservation. Setting the value to 50 balances
    # performance and resource conservation. Possible values are 1, 25, 50,
    # 75, and 100.
    member utilization_performance_index : ::Int32, "UtilizationPerformanceIndex"

    # Determines whether a custom scaling utilization performance index can
    # be set. Possible values include *ADVANCED* or *DEFAULT*.
    member scaling_strategy : (AWS::EMR::ScalingStrategy | ::String), "ScalingStrategy", converter: AWS::EMR::Converters::ScalingStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::MarketType, MarketType,
    {OnDemand, "ON_DEMAND", ""},
    {Spot, "SPOT", ""},
  )

  # A CloudWatch dimension, which is specified using a `Key` (known as a
  # `Name` in CloudWatch), `Value` pair. By default, Amazon EMR uses one
  # dimension whose `Key` is `JobFlowID` and `Value` is a variable
  # representing the cluster ID, which is `${emr.clusterId}`. This enables
  # the rule to bootstrap when the cluster ID becomes available.
  class MetricDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dimension name.
    member key : ::String, "Key"

    # The dimension value.
    member value : ::String, "Value"

    define_shape_methods
  end

  class ModifyClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # The number of steps that can be executed concurrently. You can specify
    # a minimum of 1 step and a maximum of 256 steps. We recommend that you
    # do not change this parameter while steps are running or the
    # `ActionOnFailure` setting may not behave as expected. For more
    # information see Step$ActionOnFailure.
    member step_concurrency_level : ::Int32, "StepConcurrencyLevel"

    # Reserved.
    member extended_support : ::Bool, "ExtendedSupport"

    define_shape_methods
  end

  class ModifyClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of steps that can be executed concurrently.
    member step_concurrency_level : ::Int32, "StepConcurrencyLevel"

    # Reserved.
    member extended_support : ::Bool, "ExtendedSupport"

    define_shape_methods
  end

  class ModifyInstanceFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The configuration parameters of the instance fleet.
    member instance_fleet : AWS::EMR::InstanceFleetModifyConfig, "InstanceFleet", required: true

    define_shape_methods
  end

  # Change the size of some instance groups.
  class ModifyInstanceGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cluster to which the instance group belongs.
    member cluster_id : ::String, "ClusterId"

    # Instance groups to change.
    member instance_groups : ::Array(AWS::EMR::InstanceGroupModifyConfig), "InstanceGroups"

    define_shape_methods
  end

  # Contains CloudWatch log configuration and S3 logging configuration
  # metadata and settings.
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # CloudWatch log configuration settings and metadata that specify
    # settings like log files to monitor and where to send them.
    member cloud_watch_log_configuration : AWS::EMR::CloudWatchLogConfiguration, "CloudWatchLogConfiguration"

    # S3 logging configuration that controls how different types of logs
    # (system logs, application logs, and persistent UI logs) are uploaded
    # to S3. Each log type can be configured with a specific upload policy.
    member s3_logging_configuration : AWS::EMR::S3LoggingConfiguration, "S3LoggingConfiguration"

    define_shape_methods
  end

  # A notebook execution. An execution is a specific instance that an Amazon
  # EMR Notebook is run using the `StartNotebookExecution` action.
  class NotebookExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a notebook execution.
    member notebook_execution_id : ::String, "NotebookExecutionId"

    # The unique identifier of the Amazon EMR Notebook that is used for the
    # notebook execution.
    member editor_id : ::String, "EditorId"

    # The execution engine, such as an Amazon EMR cluster, used to run the
    # Amazon EMR notebook and perform the notebook execution.
    member execution_engine : AWS::EMR::ExecutionEngineConfig, "ExecutionEngine"

    # A name for the notebook execution.
    member notebook_execution_name : ::String, "NotebookExecutionName"

    # Input parameters in JSON format passed to the Amazon EMR Notebook at
    # runtime for execution.
    member notebook_params : ::String, "NotebookParams"

    # The status of the notebook execution.
    #
    # - `START_PENDING` indicates that the cluster has received the
    #   execution request but execution has not begun.
    # - `STARTING` indicates that the execution is starting on the cluster.
    # - `RUNNING` indicates that the execution is being processed by the
    #   cluster.
    # - `FINISHING` indicates that execution processing is in the final
    #   stages.
    # - `FINISHED` indicates that the execution has completed without error.
    # - `FAILING` indicates that the execution is failing and will not
    #   finish successfully.
    # - `FAILED` indicates that the execution failed.
    # - `STOP_PENDING` indicates that the cluster has received a
    #   `StopNotebookExecution` request and the stop is pending.
    # - `STOPPING` indicates that the cluster is in the process of stopping
    #   the execution as a result of a `StopNotebookExecution` request.
    # - `STOPPED` indicates that the execution stopped because of a
    #   `StopNotebookExecution` request.
    member status : (AWS::EMR::NotebookExecutionStatus | ::String), "Status", converter: AWS::EMR::Converters::NotebookExecutionStatus

    # The timestamp when notebook execution started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when notebook execution ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the notebook execution.
    member arn : ::String, "Arn"

    # The location of the notebook execution's output file in Amazon S3.
    member output_notebook_uri : ::String, "OutputNotebookURI"

    # The reason for the latest status change of the notebook execution.
    member last_state_change_reason : ::String, "LastStateChangeReason"

    # The unique identifier of the Amazon EC2 security group associated with
    # the Amazon EMR Notebook instance. For more information see [Specifying
    # Amazon EC2 Security Groups for Amazon EMR
    # Notebooks](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-managed-notebooks-security-groups.html)
    # in the *Amazon EMR Management Guide*.
    member notebook_instance_security_group_id : ::String, "NotebookInstanceSecurityGroupId"

    # A list of tags associated with a notebook execution. Tags are
    # user-defined key-value pairs that consist of a required key string
    # with a maximum of 128 characters and an optional value string with a
    # maximum of 256 characters.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The Amazon S3 location that stores the notebook execution input.
    member notebook_s3_location : AWS::EMR::NotebookS3LocationForOutput, "NotebookS3Location"

    # The Amazon S3 location for the notebook execution output.
    member output_notebook_s3_location : AWS::EMR::OutputNotebookS3LocationForOutput, "OutputNotebookS3Location"

    # The output format for the notebook execution.
    member output_notebook_format : (AWS::EMR::OutputNotebookFormat | ::String), "OutputNotebookFormat", converter: AWS::EMR::Converters::OutputNotebookFormat

    # The environment variables associated with the notebook execution.
    member environment_variables : ::Hash(::String, ::String), "EnvironmentVariables"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::NotebookExecutionStatus, NotebookExecutionStatus,
    {StartPending, "START_PENDING", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Finishing, "FINISHING", ""},
    {Finished, "FINISHED", ""},
    {Failing, "FAILING", ""},
    {Failed, "FAILED", ""},
    {StopPending, "STOP_PENDING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Details for a notebook execution. The details include information such
  # as the unique ID and status of the notebook execution.
  class NotebookExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the notebook execution.
    member notebook_execution_id : ::String, "NotebookExecutionId"

    # The unique identifier of the editor associated with the notebook
    # execution.
    member editor_id : ::String, "EditorId"

    # The name of the notebook execution.
    member notebook_execution_name : ::String, "NotebookExecutionName"

    # The status of the notebook execution.
    #
    # - `START_PENDING` indicates that the cluster has received the
    #   execution request but execution has not begun.
    # - `STARTING` indicates that the execution is starting on the cluster.
    # - `RUNNING` indicates that the execution is being processed by the
    #   cluster.
    # - `FINISHING` indicates that execution processing is in the final
    #   stages.
    # - `FINISHED` indicates that the execution has completed without error.
    # - `FAILING` indicates that the execution is failing and will not
    #   finish successfully.
    # - `FAILED` indicates that the execution failed.
    # - `STOP_PENDING` indicates that the cluster has received a
    #   `StopNotebookExecution` request and the stop is pending.
    # - `STOPPING` indicates that the cluster is in the process of stopping
    #   the execution as a result of a `StopNotebookExecution` request.
    # - `STOPPED` indicates that the execution stopped because of a
    #   `StopNotebookExecution` request.
    member status : (AWS::EMR::NotebookExecutionStatus | ::String), "Status", converter: AWS::EMR::Converters::NotebookExecutionStatus

    # The timestamp when notebook execution started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when notebook execution started.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon S3 location that stores the notebook execution input.
    member notebook_s3_location : AWS::EMR::NotebookS3LocationForOutput, "NotebookS3Location"

    # The unique ID of the execution engine for the notebook execution.
    member execution_engine_id : ::String, "ExecutionEngineId"

    define_shape_methods
  end

  # The Amazon S3 location that stores the notebook execution input.
  class NotebookS3LocationForOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket that stores the notebook execution input.
    member bucket : ::String, "Bucket"

    # The key to the Amazon S3 location that stores the notebook execution
    # input.
    member key : ::String, "Key"

    define_shape_methods
  end

  # The Amazon S3 location that stores the notebook execution input.
  class NotebookS3LocationFromInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket that stores the notebook execution input.
    member bucket : ::String, "Bucket"

    # The key to the Amazon S3 location that stores the notebook execution
    # input.
    member key : ::String, "Key"

    define_shape_methods
  end

  # The Amazon Linux release specified for a cluster in the RunJobFlow
  # request.
  class OSRelease
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Linux release specified for a cluster in the RunJobFlow
    # request. The format is as shown in [Amazon Linux 2 Release
    # Notes](https://docs.aws.amazon.com/AL2/latest/relnotes/relnotes-20220218.html).
    # For example, 2.0.20220218.1.
    member label : ::String, "Label"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::OnClusterAppUIType, OnClusterAppUIType,
    {SparkHistoryServer, "SparkHistoryServer", ""},
    {YarnTimelineService, "YarnTimelineService", ""},
    {Tezui, "TezUI", ""},
    {ApplicationMaster, "ApplicationMaster", ""},
    {JobHistoryServer, "JobHistoryServer", ""},
    {ResourceManager, "ResourceManager", ""},
  )

  # Describes the strategy for using unused Capacity Reservations for
  # fulfilling On-Demand capacity.
  class OnDemandCapacityReservationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether to use unused Capacity Reservations for fulfilling
    # On-Demand capacity.
    #
    # If you specify `use-capacity-reservations-first`, the fleet uses
    # unused Capacity Reservations to fulfill On-Demand capacity up to the
    # target On-Demand capacity. If multiple instance pools have unused
    # Capacity Reservations, the On-Demand allocation strategy
    # (`lowest-price`) is applied. If the number of unused Capacity
    # Reservations is less than the On-Demand target capacity, the remaining
    # On-Demand target capacity is launched according to the On-Demand
    # allocation strategy (`lowest-price`).
    #
    # If you do not specify a value, the fleet fulfills the On-Demand
    # capacity according to the chosen On-Demand allocation strategy.
    member usage_strategy : (AWS::EMR::OnDemandCapacityReservationUsageStrategy | ::String), "UsageStrategy", converter: AWS::EMR::Converters::OnDemandCapacityReservationUsageStrategy

    # Indicates the instance's Capacity Reservation preferences. Possible
    # preferences include:
    #
    # - `open` - The instance can run in any open Capacity Reservation that
    #   has matching attributes (instance type, platform, Availability
    #   Zone).
    # - `none` - The instance avoids running in a Capacity Reservation even
    #   if one is available. The instance runs as an On-Demand Instance.
    member capacity_reservation_preference : (AWS::EMR::OnDemandCapacityReservationPreference | ::String), "CapacityReservationPreference", converter: AWS::EMR::Converters::OnDemandCapacityReservationPreference

    # The ARN of the Capacity Reservation resource group in which to run the
    # instance.
    member capacity_reservation_resource_group_arn : ::String, "CapacityReservationResourceGroupArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::OnDemandCapacityReservationPreference, OnDemandCapacityReservationPreference,
    {Open, "open", ""},
    {None, "none", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMR::OnDemandCapacityReservationUsageStrategy, OnDemandCapacityReservationUsageStrategy,
    {UseCapacityReservationsFirst, "use-capacity-reservations-first", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EMR::OnDemandProvisioningAllocationStrategy, OnDemandProvisioningAllocationStrategy,
    {LowestPrice, "lowest-price", ""},
    {Prioritized, "prioritized", ""},
  )

  # The launch specification for On-Demand Instances in the instance fleet,
  # which determines the allocation strategy.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions. On-Demand Instances
  # allocation strategy is available in Amazon EMR releases 5.12.1 and
  # later.
  class OnDemandProvisioningSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the strategy to use in launching On-Demand instance fleets.
    # Available options are `lowest-price` and `prioritized`. `lowest-price`
    # specifies to launch the instances with the lowest price first, and
    # `prioritized` specifies that Amazon EMR should launch the instances
    # with the highest priority first. The default is `lowest-price`.
    member allocation_strategy : (AWS::EMR::OnDemandProvisioningAllocationStrategy | ::String), "AllocationStrategy", converter: AWS::EMR::Converters::OnDemandProvisioningAllocationStrategy, required: true

    # The launch specification for On-Demand instances in the instance
    # fleet, which determines the allocation strategy.
    member capacity_reservation_options : AWS::EMR::OnDemandCapacityReservationOptions, "CapacityReservationOptions"

    define_shape_methods
  end

  # The resize specification for On-Demand Instances in the instance fleet,
  # which contains the resize timeout period.
  class OnDemandResizingSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # On-Demand resize timeout in minutes. If On-Demand Instances are not
    # provisioned within this time, the resize workflow stops. The minimum
    # value is 5 minutes, and the maximum value is 10,080 minutes (7 days).
    # The timeout applies to all resize workflows on the Instance Fleet. The
    # resize could be triggered by Amazon EMR Managed Scaling or by the
    # customer (via Amazon EMR Console, Amazon EMR CLI modify-instance-fleet
    # or Amazon EMR SDK ModifyInstanceFleet API) or by Amazon EMR due to
    # Amazon EC2 Spot Reclamation.
    member timeout_duration_minutes : ::Int32, "TimeoutDurationMinutes"

    # Specifies the allocation strategy to use to launch On-Demand instances
    # during a resize. The default is `lowest-price`.
    member allocation_strategy : (AWS::EMR::OnDemandProvisioningAllocationStrategy | ::String), "AllocationStrategy", converter: AWS::EMR::Converters::OnDemandProvisioningAllocationStrategy

    member capacity_reservation_options : AWS::EMR::OnDemandCapacityReservationOptions, "CapacityReservationOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::OutputNotebookFormat, OutputNotebookFormat,
    {Html, "HTML", ""},
  )

  # The Amazon S3 location that stores the notebook execution output.
  class OutputNotebookS3LocationForOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket that stores the notebook execution output.
    member bucket : ::String, "Bucket"

    # The key to the Amazon S3 location that stores the notebook execution
    # output.
    member key : ::String, "Key"

    define_shape_methods
  end

  # The Amazon S3 location that stores the notebook execution output.
  class OutputNotebookS3LocationFromInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket that stores the notebook execution output.
    member bucket : ::String, "Bucket"

    # The key to the Amazon S3 location that stores the notebook execution
    # output.
    member key : ::String, "Key"

    define_shape_methods
  end

  # Holds persistent application user interface information. Applications
  # installed on the Amazon EMR cluster publish user interfaces as web sites
  # to monitor cluster activity.
  class PersistentAppUI
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the persistent application user interface object.
    member persistent_app_ui_id : ::String, "PersistentAppUIId"

    # The type list for the persistent application user interface object.
    # Valid values include SHS, YTS, or TEZ.
    member persistent_app_ui_type_list : ::Array((AWS::EMR::PersistentAppUIType | ::String)), "PersistentAppUITypeList", converter: ::JSON::ArrayConverter(AWS::EMR::Converters::PersistentAppUIType)

    # The status for the persistent application user interface object.
    member persistent_app_ui_status : ::String, "PersistentAppUIStatus"

    # The author ID for the persistent application user interface object.
    member author_id : ::String, "AuthorId"

    # The creation date and time for the persistent application user
    # interface object.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the persistent application user interface object was
    # last changed.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The reason the persistent application user interface object was last
    # changed.
    member last_state_change_reason : ::String, "LastStateChangeReason"

    # A collection of tags for the persistent application user interface
    # object.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::PersistentAppUIType, PersistentAppUIType,
    {Shs, "SHS", ""},
    {Tez, "TEZ", ""},
    {Yts, "YTS", ""},
  )

  # Placement group configuration for an Amazon EMR cluster. The
  # configuration specifies the placement strategy that can be applied to
  # instance roles during cluster creation.
  #
  # To use this configuration, consider attaching managed policy
  # AmazonElasticMapReducePlacementGroupPolicy to the Amazon EMR role.
  class PlacementGroupConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Role of the instance in the cluster.
    #
    # Starting with Amazon EMR release 5.23.0, the only supported instance
    # role is `MASTER`.
    member instance_role : (AWS::EMR::InstanceRoleType | ::String), "InstanceRole", converter: AWS::EMR::Converters::InstanceRoleType, required: true

    # Amazon EC2 Placement Group strategy associated with instance role.
    #
    # Starting with Amazon EMR release 5.23.0, the only supported placement
    # strategy is `SPREAD` for the `MASTER` instance role.
    member placement_strategy : (AWS::EMR::PlacementGroupStrategy | ::String), "PlacementStrategy", converter: AWS::EMR::Converters::PlacementGroupStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::PlacementGroupStrategy, PlacementGroupStrategy,
    {Spread, "SPREAD", ""},
    {Partition, "PARTITION", ""},
    {Cluster, "CLUSTER", ""},
    {None, "NONE", ""},
  )

  # The Amazon EC2 Availability Zone configuration of the cluster (job
  # flow).
  class PlacementType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 Availability Zone for the cluster. `AvailabilityZone`
    # is used for uniform instance groups, while `AvailabilityZones`
    # (plural) is used for instance fleets.
    member availability_zone : ::String, "AvailabilityZone"

    # When multiple Availability Zones are specified, Amazon EMR evaluates
    # them and launches instances in the optimal Availability Zone.
    # `AvailabilityZones` is used for instance fleets, while
    # `AvailabilityZone` (singular) is used for uniform instance groups.
    #
    # **Note:**
    #
    # The instance fleet configuration is available only in Amazon EMR
    # releases 4.8.0 and later, excluding 5.0.x versions.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    define_shape_methods
  end

  # A list of port ranges that are permitted to allow inbound traffic from
  # all public IP addresses. To specify a single port, use the same value
  # for `MinRange` and `MaxRange`.
  class PortRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The smallest port number in a specified range of port numbers.
    member min_range : ::Int32, "MinRange", required: true

    # The smallest port number in a specified range of port numbers.
    member max_range : ::Int32, "MaxRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ProfilerType, ProfilerType,
    {Shs, "SHS", ""},
    {Tezui, "TEZUI", ""},
    {Yts, "YTS", ""},
  )

  class PutAutoScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of a cluster. The instance group to which the
    # automatic scaling policy is applied is within this cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # Specifies the ID of the instance group to which the automatic scaling
    # policy is applied.
    member instance_group_id : ::String, "InstanceGroupId", required: true

    # **Required.**
    # Specifies the definition of the automatic scaling policy.
    member auto_scaling_policy : AWS::EMR::AutoScalingPolicy, "AutoScalingPolicy", required: true

    define_shape_methods
  end

  class PutAutoScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ID of a cluster. The instance group to which the
    # automatic scaling policy is applied is within this cluster.
    member cluster_id : ::String, "ClusterId"

    # Specifies the ID of the instance group to which the scaling policy is
    # applied.
    member instance_group_id : ::String, "InstanceGroupId"

    # The automatic scaling policy definition.
    member auto_scaling_policy : AWS::EMR::AutoScalingPolicyDescription, "AutoScalingPolicy"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    define_shape_methods
  end

  class PutAutoTerminationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the Amazon EMR cluster to which the
    # auto-termination policy will be attached.
    member cluster_id : ::String, "ClusterId", required: true

    # Specifies the auto-termination policy to attach to the cluster.
    member auto_termination_policy : AWS::EMR::AutoTerminationPolicy, "AutoTerminationPolicy"

    define_shape_methods
  end

  class PutAutoTerminationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutBlockPublicAccessConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A configuration for Amazon EMR block public access. The configuration
    # applies to all clusters created in your account for the current
    # Region. The configuration specifies whether block public access is
    # enabled. If block public access is enabled, security groups associated
    # with the cluster cannot have rules that allow inbound traffic from
    # 0.0.0.0/0 or ::/0 on a port, unless the port is specified as an
    # exception using `PermittedPublicSecurityGroupRuleRanges` in the
    # `BlockPublicAccessConfiguration`. By default, Port 22 (SSH) is an
    # exception, and public access is allowed on this port. You can change
    # this by updating `BlockPublicSecurityGroupRules` to remove the
    # exception.
    #
    # **Note:**
    #
    # For accounts that created clusters in a Region before November 25,
    # 2019, block public access is disabled by default in that Region. To
    # use this feature, you must manually enable and configure it. For
    # accounts that did not create an Amazon EMR cluster in a Region before
    # this date, block public access is enabled by default in that Region.
    member block_public_access_configuration : AWS::EMR::BlockPublicAccessConfiguration, "BlockPublicAccessConfiguration", required: true

    define_shape_methods
  end

  class PutBlockPublicAccessConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutManagedScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of an Amazon EMR cluster where the managed scaling
    # policy is attached.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # Specifies the constraints for the managed scaling policy.
    member managed_scaling_policy : AWS::EMR::ManagedScalingPolicy, "ManagedScalingPolicy", required: true

    define_shape_methods
  end

  class PutManagedScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input to the `PutSystemTablesConfiguration` operation.
  class PutSystemTablesConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system tables configuration to apply to each platform. Specify
    # each platform at most once.
    member platforms : ::Array(AWS::EMR::SystemTablesConfiguration), "Platforms", required: true

    define_shape_methods
  end

  # Output of the `PutSystemTablesConfiguration` operation.
  class PutSystemTablesConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resulting system tables configuration of every platform, including
    # platforms that the request didn't change.
    member configurations : ::Array(AWS::EMR::SystemTablesConfigurationSummary), "Configurations", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ReconfigurationType, ReconfigurationType,
    {Overwrite, "OVERWRITE", ""},
    {Merge, "MERGE", ""},
  )

  # The release label filters by application or version prefix.
  class ReleaseLabelFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional release label version prefix filter. For example, `emr-5`.
    member prefix : ::String, "Prefix"

    # Optional release label application filter. For example, `spark@2.1.0`.
    member application : ::String, "Application"

    define_shape_methods
  end

  class RemoveAutoScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of a cluster. The instance group to which the
    # automatic scaling policy is applied is within this cluster.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # Specifies the ID of the instance group to which the scaling policy is
    # applied.
    member instance_group_id : ::String, "InstanceGroupId", required: true

    define_shape_methods
  end

  class RemoveAutoScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveAutoTerminationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the Amazon EMR cluster from which the
    # auto-termination policy will be removed.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class RemoveAutoTerminationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveManagedScalingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the cluster from which the managed scaling policy
    # will be removed.
    member cluster_id : ::String, "ClusterId", required: true

    define_shape_methods
  end

  class RemoveManagedScalingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # This input identifies an Amazon EMR resource and a list of tags to
  # remove.
  class RemoveTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EMR resource identifier from which tags will be removed.
    # For example, a cluster identifier or an Amazon EMR Studio ID.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    # The ID of the cluster that scopes the tag operation. Required when the
    # resource being untagged is a session-scoped resource.
    member cluster_id : ::String, "ClusterId"

    define_shape_methods
  end

  # This output indicates the result of removing tags from the resource.
  class RemoveTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::RepoUpgradeOnBoot, RepoUpgradeOnBoot,
    {Security, "SECURITY", ""},
    {None, "NONE", ""},
  )

  # Input to the RunJobFlow operation.
  class RunJobFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job flow.
    member name : ::String, "Name", required: true

    # The location in Amazon S3 to write the log files of the job flow. If a
    # value is not provided, logs are not created.
    member log_uri : ::String, "LogUri"

    # The KMS key used for encrypting log files. If a value is not provided,
    # the logs remain encrypted by AES-256. This attribute is only available
    # with Amazon EMR releases 5.30.0 and later, excluding Amazon EMR 6.0.0.
    member log_encryption_kms_key_id : ::String, "LogEncryptionKmsKeyId"

    # A JSON string for selecting additional features.
    member additional_info : ::String, "AdditionalInfo"

    # Applies only to Amazon EMR AMI versions 3.x and 2.x. For Amazon EMR
    # releases 4.0 and later, `ReleaseLabel` is used. To specify a custom
    # AMI, use `CustomAmiID`.
    member ami_version : ::String, "AmiVersion"

    # The Amazon EMR release label, which determines the version of
    # open-source application packages installed on the cluster. Release
    # labels are in the form `emr-x.x.x`, where x.x.x is an Amazon EMR
    # release version such as `emr-5.14.0`. For more information about
    # Amazon EMR release versions and included application versions and
    # features, see
    # [https://docs.aws.amazon.com/emr/latest/ReleaseGuide/](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/).
    # The release label applies only to Amazon EMR releases version 4.0 and
    # later. Earlier versions use `AmiVersion`.
    member release_label : ::String, "ReleaseLabel"

    # **Required.**
    # A specification of the number and type of Amazon EC2 instances.
    member instances : AWS::EMR::JobFlowInstancesConfig, "Instances", required: true

    # A list of steps to run.
    member steps : ::Array(AWS::EMR::StepConfig), "Steps"

    # The Amazon Resource Name (ARN) of the runtime role for steps specified
    # in the RunJobFlow request. The runtime role can be a cross-account IAM
    # role. The runtime role ARN is a combination of account ID, role name,
    # and role type using the following format:
    # `arn:partition:iam::account-id:role/role-name`.
    #
    # For example, `arn:aws:iam::1234567890:role/ReadOnly` is a correctly
    # formatted runtime role ARN.
    #
    # This parameter applies only to steps included in the `Steps` parameter
    # of this RunJobFlow request. It does not apply to steps added later to
    # the cluster.
    member step_execution_role_arn : ::String, "StepExecutionRoleArn"

    # A list of bootstrap actions to run before Hadoop starts on the cluster
    # nodes.
    member bootstrap_actions : ::Array(AWS::EMR::BootstrapActionConfig), "BootstrapActions"

    # **Note:**
    #
    # For Amazon EMR releases 3.x and 2.x. For Amazon EMR releases 4.x and
    # later, use Applications.
    #
    # A list of strings that indicates third-party software to use. For more
    # information, see the [Amazon EMR Developer
    # Guide](https://docs.aws.amazon.com/emr/latest/DeveloperGuide/emr-dg.pdf).
    # Currently supported values are:
    #
    # - "mapr-m3" - launch the job flow using MapR M3 Edition.
    # - "mapr-m5" - launch the job flow using MapR M5 Edition.
    member supported_products : ::Array(::String), "SupportedProducts"

    # **Note:**
    #
    # For Amazon EMR releases 3.x and 2.x. For Amazon EMR releases 4.x and
    # later, use Applications.
    #
    # A list of strings that indicates third-party software to use with the
    # job flow that accepts a user argument list. Amazon EMR accepts and
    # forwards the argument list to the corresponding installation script as
    # bootstrap action arguments. For more information, see "Launch a Job
    # Flow on the MapR Distribution for Hadoop" in the [Amazon EMR Developer
    # Guide](https://docs.aws.amazon.com/emr/latest/DeveloperGuide/emr-dg.pdf).
    # Supported values are:
    #
    # - "mapr-m3" - launch the cluster using MapR M3 Edition.
    # - "mapr-m5" - launch the cluster using MapR M5 Edition.
    # - "mapr" with the user arguments specifying "--edition,m3" or
    #   "--edition,m5" - launch the job flow using MapR M3 or M5 Edition
    #   respectively.
    # - "mapr-m7" - launch the cluster using MapR M7 Edition.
    # - "hunk" - launch the cluster with the Hunk Big Data Analytics
    #   Platform.
    # - "hue"- launch the cluster with Hue installed.
    # - "spark" - launch the cluster with Apache Spark installed.
    # - "ganglia" - launch the cluster with the Ganglia Monitoring System
    #   installed.
    member new_supported_products : ::Array(AWS::EMR::SupportedProductConfig), "NewSupportedProducts"

    # Applies to Amazon EMR releases 4.0 and later. A case-insensitive list
    # of applications for Amazon EMR to install and configure when launching
    # the cluster. For a list of applications available for each Amazon EMR
    # release version, see the [Amazon EMRRelease
    # Guide](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/).
    member applications : ::Array(AWS::EMR::Application), "Applications"

    # For Amazon EMR releases 4.0 and later. The list of configurations
    # supplied for the Amazon EMR cluster that you are creating.
    member configurations : ::Array(AWS::EMR::Configuration), "Configurations"

    # **Important:**
    #
    # The VisibleToAllUsers parameter is no longer supported. By default,
    # the value is set to `true`. Setting it to `false` now has no effect.
    #
    # Set this value to `true` so that IAM principals in the Amazon Web
    # Services account associated with the cluster can perform Amazon EMR
    # actions on the cluster that their IAM policies allow. This value
    # defaults to `true` for clusters created using the Amazon EMR API or
    # the CLI
    # [create-cluster](https://docs.aws.amazon.com/cli/latest/reference/emr/create-cluster.html)
    # command.
    #
    # When set to `false`, only the IAM principal that created the cluster
    # and the Amazon Web Services account root user can perform Amazon EMR
    # actions for the cluster, regardless of the IAM permissions policies
    # attached to other IAM principals. For more information, see
    # [Understanding the Amazon EMR cluster VisibleToAllUsers
    # setting](https://docs.aws.amazon.com/emr/latest/ManagementGuide/security_IAM_emr-with-IAM.html#security_set_visible_to_all_users)
    # in the *Amazon EMR Management Guide*.
    member visible_to_all_users : ::Bool, "VisibleToAllUsers"

    # Also called instance profile and Amazon EC2 role. An IAM role for an
    # Amazon EMR cluster. The Amazon EC2 instances of the cluster assume
    # this role. The default role is `EMR_EC2_DefaultRole`. In order to use
    # the default role, you must have already created it using the CLI or
    # console.
    member job_flow_role : ::String, "JobFlowRole"

    # The IAM role that Amazon EMR assumes in order to access Amazon Web
    # Services resources on your behalf. If you've created a custom service
    # role path, you must specify it for the service role when you launch
    # your cluster.
    member service_role : ::String, "ServiceRole"

    # A list of tags to associate with a cluster and propagate to Amazon EC2
    # instances.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The name of a security configuration to apply to the cluster.
    member security_configuration : ::String, "SecurityConfiguration"

    # An IAM role for automatic scaling policies. The default role is
    # `EMR_AutoScaling_DefaultRole`. The IAM role provides permissions that
    # the automatic scaling feature requires to launch and terminate Amazon
    # EC2 instances in an instance group.
    member auto_scaling_role : ::String, "AutoScalingRole"

    # Specifies the way that individual Amazon EC2 instances terminate when
    # an automatic scale-in activity occurs or an instance group is resized.
    # `TERMINATE_AT_INSTANCE_HOUR` indicates that Amazon EMR terminates
    # nodes at the instance-hour boundary, regardless of when the request to
    # terminate the instance was submitted. This option is only available
    # with Amazon EMR 5.1.0 and later and is the default for clusters
    # created using that version. `TERMINATE_AT_TASK_COMPLETION` indicates
    # that Amazon EMR adds nodes to a deny list and drains tasks from nodes
    # before terminating the Amazon EC2 instances, regardless of the
    # instance-hour boundary. With either behavior, Amazon EMR removes the
    # least active nodes first and blocks instance termination if it could
    # lead to HDFS corruption. `TERMINATE_AT_TASK_COMPLETION` available only
    # in Amazon EMR releases 4.1.0 and later, and is the default for
    # releases of Amazon EMR earlier than 5.1.0.
    member scale_down_behavior : (AWS::EMR::ScaleDownBehavior | ::String), "ScaleDownBehavior", converter: AWS::EMR::Converters::ScaleDownBehavior

    # Available only in Amazon EMR releases 5.7.0 and later. The ID of a
    # custom Amazon EBS-backed Linux AMI. If specified, Amazon EMR uses this
    # AMI when it launches cluster Amazon EC2 instances. For more
    # information about custom AMIs in Amazon EMR, see [Using a Custom
    # AMI](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-custom-ami.html)
    # in the *Amazon EMR Management Guide*. If omitted, the cluster uses the
    # base Linux AMI for the `ReleaseLabel` specified. For Amazon EMR
    # releases 2.x and 3.x, use `AmiVersion` instead.
    #
    # For information about creating a custom AMI, see [Creating an Amazon
    # EBS-Backed Linux
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html)
    # in the *Amazon Elastic Compute Cloud User Guide for Linux Instances*.
    # For information about finding an AMI ID, see [Finding a Linux
    # AMI](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/finding-an-ami.html).
    member custom_ami_id : ::String, "CustomAmiId"

    # The size, in GiB, of the Amazon EBS root device volume of the Linux
    # AMI that is used for each Amazon EC2 instance. Available in Amazon EMR
    # releases 4.x and later.
    member ebs_root_volume_size : ::Int32, "EbsRootVolumeSize"

    # Applies only when `CustomAmiID` is used. Specifies which updates from
    # the Amazon Linux AMI package repositories to apply automatically when
    # the instance boots using the AMI. If omitted, the default is
    # `SECURITY`, which indicates that only security updates are applied. If
    # `NONE` is specified, no updates are applied, and all updates must be
    # applied manually.
    member repo_upgrade_on_boot : (AWS::EMR::RepoUpgradeOnBoot | ::String), "RepoUpgradeOnBoot", converter: AWS::EMR::Converters::RepoUpgradeOnBoot

    # Attributes for Kerberos configuration when Kerberos authentication is
    # enabled using a security configuration. For more information see [Use
    # Kerberos
    # Authentication](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-kerberos.html)
    # in the *Amazon EMR Management Guide*.
    member kerberos_attributes : AWS::EMR::KerberosAttributes, "KerberosAttributes"

    # Specifies the number of steps that can be executed concurrently. The
    # default value is `1`. The maximum value is `256`.
    member step_concurrency_level : ::Int32, "StepConcurrencyLevel"

    # The specified managed scaling policy for an Amazon EMR cluster.
    member managed_scaling_policy : AWS::EMR::ManagedScalingPolicy, "ManagedScalingPolicy"

    # The specified placement group configuration for an Amazon EMR cluster.
    member placement_group_configs : ::Array(AWS::EMR::PlacementGroupConfig), "PlacementGroupConfigs"

    member auto_termination_policy : AWS::EMR::AutoTerminationPolicy, "AutoTerminationPolicy"

    # Specifies a particular Amazon Linux release for all nodes in a cluster
    # launch RunJobFlow request. If a release is not specified, Amazon EMR
    # uses the latest validated Amazon Linux release for cluster launch.
    member os_release_label : ::String, "OSReleaseLabel"

    # The IOPS, of the Amazon EBS root device volume of the Linux AMI that
    # is used for each Amazon EC2 instance. Available in Amazon EMR releases
    # 6.15.0 and later.
    member ebs_root_volume_iops : ::Int32, "EbsRootVolumeIops"

    # The throughput, in MiB/s, of the Amazon EBS root device volume of the
    # Linux AMI that is used for each Amazon EC2 instance. Available in
    # Amazon EMR releases 6.15.0 and later.
    member ebs_root_volume_throughput : ::Int32, "EbsRootVolumeThroughput"

    # Reserved.
    member extended_support : ::Bool, "ExtendedSupport"

    # Contains CloudWatch log configuration metadata and settings.
    member monitoring_configuration : AWS::EMR::MonitoringConfiguration, "MonitoringConfiguration"

    # Indicates whether Spark Connect sessions are enabled on the cluster.
    # When set to `true`, you can start Spark Connect sessions using the
    # `StartSession` operation.
    member session_enabled : ::Bool, "SessionEnabled"

    define_shape_methods
  end

  # The result of the RunJobFlow operation.
  class RunJobFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the job flow.
    member job_flow_id : ::String, "JobFlowId"

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    define_shape_methods
  end

  # Configuration for S3 logging behavior in EMR clusters. Defines how
  # different types of logs are uploaded to S3 based on the specified upload
  # policies for each log type.
  class S3LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map that specifies the upload policy for each log type. The key is
    # the log type, and the value is the upload policy.
    #
    # Valid log types:
    #
    # - `system-logs`: EMR Daemon logs.
    # - `application-logs`: Framework logs from Hadoop, Spark, Hive and
    #   other applications running on the cluster.
    # - `persistent-ui-logs`: Logs required for persistent application UIs
    #   such as Spark History Server and Tez UI.
    #
    # Valid upload policies:
    #
    # - `emr-managed`: Standard behavior. Logs are uploaded to S3 bucket as
    #   configured in your LogUri, with certain logs retained by the service
    #   for operational support and troubleshooting purposes.
    # - `on-customer-s3only`: Logs are uploaded only to the
    #   customer-specified S3 bucket. This requires you to specify a LogUri
    #   when creating the cluster. Persistent-ui-logs cannot have
    #   on-customer-s3only policy. Allowed policies for persistent-ui-logs
    #   are emr-managed and disabled.
    # - `disabled`: No S3 upload for this log type.
    member log_type_upload_policy : ::Hash((AWS::EMR::LogType | ::String), (AWS::EMR::LogUploadPolicyValue | ::String)), "LogTypeUploadPolicy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::EMR::LogType, AWS::EMR::Converters::LogUploadPolicyValue)

    define_shape_methods
  end

  # The Amazon S3 configuration for monitoring log publishing. You can
  # configure your step to send log information to Amazon S3. When it's
  # specified, it takes precedence over the cluster's logging configuration.
  # If you don't specify this configuration entirely, or omit individual
  # fields, EMR falls back to cluster-level logging behavior.
  class S3MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "LogUri"

    # The KMS key ARN to encrypt the logs published to the given Amazon S3
    # destination.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ScaleDownBehavior, ScaleDownBehavior,
    {TerminateAtInstanceHour, "TERMINATE_AT_INSTANCE_HOUR", ""},
    {TerminateAtTaskCompletion, "TERMINATE_AT_TASK_COMPLETION", ""},
  )

  # The type of adjustment the automatic scaling activity makes when
  # triggered, and the periodicity of the adjustment.
  class ScalingAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Not available for instance groups. Instance groups use the market type
    # specified for the group.
    member market : (AWS::EMR::MarketType | ::String), "Market", converter: AWS::EMR::Converters::MarketType

    # **Required.**
    # The type of adjustment the automatic scaling activity makes when
    # triggered, and the periodicity of the adjustment.
    member simple_scaling_policy_configuration : AWS::EMR::SimpleScalingPolicyConfiguration, "SimpleScalingPolicyConfiguration", required: true

    define_shape_methods
  end

  # The upper and lower Amazon EC2 instance limits for an automatic scaling
  # policy. Automatic scaling activities triggered by automatic scaling
  # rules will not cause an instance group to grow above or below these
  # limits.
  class ScalingConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lower boundary of Amazon EC2 instances in an instance group below
    # which scaling activities are not allowed to shrink. Scale-in
    # activities will not terminate instances below this boundary.
    member min_capacity : ::Int32, "MinCapacity", required: true

    # **Required.**
    # The upper boundary of Amazon EC2 instances in an instance group beyond
    # which scaling activities are not allowed to grow. Scale-out activities
    # will not add instances beyond this boundary.
    member max_capacity : ::Int32, "MaxCapacity", required: true

    define_shape_methods
  end

  # A scale-in or scale-out rule that defines scaling activity, including
  # the CloudWatch metric alarm that triggers activity, how Amazon EC2
  # instances are added or removed, and the periodicity of adjustments. The
  # automatic scaling policy for an instance group can comprise one or more
  # automatic scaling rules.
  class ScalingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name used to identify an automatic scaling rule. Rule names must
    # be unique within a scaling policy.
    member name : ::String, "Name", required: true

    # A friendly, more verbose description of the automatic scaling rule.
    member description : ::String, "Description"

    # **Required.**
    # The conditions that trigger an automatic scaling activity.
    member action : AWS::EMR::ScalingAction, "Action", required: true

    # **Required.**
    # The CloudWatch alarm definition that determines when automatic scaling
    # activity is triggered.
    member trigger : AWS::EMR::ScalingTrigger, "Trigger", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::ScalingStrategy, ScalingStrategy,
    {Default, "DEFAULT", ""},
    {Advanced, "ADVANCED", ""},
  )

  # The conditions that trigger an automatic scaling activity.
  class ScalingTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The definition of a CloudWatch metric alarm. When the defined alarm
    # conditions are met along with other trigger parameters, scaling
    # activity begins.
    member cloud_watch_alarm_definition : AWS::EMR::CloudWatchAlarmDefinition, "CloudWatchAlarmDefinition", required: true

    define_shape_methods
  end

  # Configuration of the script to run during a bootstrap action.
  class ScriptBootstrapActionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Location in Amazon S3 of the script to run during a bootstrap action.
    member path : ::String, "Path", required: true

    # A list of command line arguments to pass to the bootstrap action
    # script.
    member args : ::Array(::String), "Args"

    define_shape_methods
  end

  # The creation date and time, and name, of a security configuration.
  class SecurityConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security configuration.
    member name : ::String, "Name"

    # The date and time the security configuration was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Detailed information about a Spark Connect session.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the session.
    member id : ::String, "Id", required: true

    # **Required.**
    # The ID of the cluster that the session belongs to.
    member cluster_id : ::String, "ClusterId", required: true

    # The name of the session, if one was provided at creation time.
    member name : ::String, "Name"

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The current state of the session. Valid values are `SUBMITTED`,
    # `STARTING`, `STARTED`, `IDLE`, `BUSY`, `TERMINATING`, `TERMINATED`,
    # and `FAILED`.
    member state : (AWS::EMR::SessionState | ::String), "State", converter: AWS::EMR::Converters::SessionState, required: true

    # A human-readable message describing the most recent state change.
    member state_change_reason : ::String, "StateChangeReason"

    # The Amazon EMR release label of the cluster that the session is
    # running on.
    member release_label : ::String, "ReleaseLabel"

    # The execution role ARN for the session. Amazon EMR uses this role to
    # access Amazon Web Services resources on your behalf during session
    # execution.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The Amazon Web Services account ID that owns the session.
    member account_id : ::String, "AccountId"

    # The date and time that the session was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session entered the `STARTED` state.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session was terminated or failed.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session last entered the `IDLE` state.
    member idle_since : ::Time, "IdleSince", converter: AWS::JSON::EpochSecondsConverter

    # The configuration overrides for the session. Only runtime
    # configuration overrides are supported.
    member engine_configurations : ::Array(AWS::EMR::Configuration), "EngineConfigurations"

    # The monitoring configuration for the session.
    member monitoring_configuration : AWS::EMR::SessionMonitoringConfiguration, "MonitoringConfiguration"

    # The idle timeout, in minutes. If the session is idle for this
    # duration, Amazon EMR automatically terminates it.
    member session_idle_timeout_in_minutes : ::Int64, "SessionIdleTimeoutInMinutes"

    # The Spark Connect server URL for the session. Use this URL with the
    # `Credentials` returned by `GetSessionEndpoint` to connect directly to
    # the session over VPC peering.
    member server_url : ::String, "ServerUrl"

    # The tags associated with the session.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    define_shape_methods
  end

  # The CloudWatch Logs configuration for a session.
  class SessionCloudWatchLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether CloudWatch Logs is enabled for the session.
    member enabled : ::Bool, "Enabled"

    # The name of the log group where session logs are published.
    member log_group : ::String, "LogGroup"

    # The prefix applied to the log stream name where session logs are
    # published.
    member log_stream_name_prefix : ::String, "LogStreamNamePrefix"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the logs
    # published to CloudWatch Logs.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A map of log component names (for example, `SPARK_DRIVER`,
    # `SPARK_EXECUTOR`) to the list of log types to publish for that
    # component (for example, `stdout`, `stderr`).
    member log_types : ::Hash(::String, ::Array(::String)), "LogTypes"

    define_shape_methods
  end

  # The Amazon EMR-managed logging configuration for a session.
  class SessionManagedLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether Amazon EMR-managed logging is enabled for the session.
    member enabled : ::Bool, "Enabled"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # managed logs.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  # Details for an Amazon EMR Studio session mapping including creation
  # time, user or group ID, Studio ID, and so on.
  class SessionMappingDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # The globally unique identifier (GUID) of the user or group.
    member identity_id : ::String, "IdentityId"

    # The name of the user or group. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Identity Store API Reference*.
    member identity_name : ::String, "IdentityName"

    # Specifies whether the identity mapped to the Amazon EMR Studio is a
    # user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType

    # The Amazon Resource Name (ARN) of the session policy associated with
    # the user or group.
    member session_policy_arn : ::String, "SessionPolicyArn"

    # The time the session mapping was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the session mapping was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details for an Amazon EMR Studio session mapping. The details do not
  # include the time the session mapping was last modified.
  class SessionMappingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # The globally unique identifier (GUID) of the user or group from the
    # IAM Identity Center Identity Store.
    member identity_id : ::String, "IdentityId"

    # The name of the user or group. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Identity Store API Reference*.
    member identity_name : ::String, "IdentityName"

    # Specifies whether the identity mapped to the Amazon EMR Studio is a
    # user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType

    # The Amazon Resource Name (ARN) of the session policy associated with
    # the user or group.
    member session_policy_arn : ::String, "SessionPolicyArn"

    # The time the session mapping was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The monitoring configuration for a session. Controls where session logs
  # are published.
  class SessionMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CloudWatch Logs configuration for the session.
    member cloud_watch_logging_configuration : AWS::EMR::SessionCloudWatchLoggingConfiguration, "CloudWatchLoggingConfiguration"

    # The Amazon EMR-managed logging configuration for the session.
    member managed_logging_configuration : AWS::EMR::SessionManagedLoggingConfiguration, "ManagedLoggingConfiguration"

    # The Amazon S3 logging configuration for the session.
    member s3_logging_configuration : AWS::EMR::SessionS3LoggingConfiguration, "S3LoggingConfiguration"

    define_shape_methods
  end

  # The Amazon S3 logging configuration for a session.
  class SessionS3LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether Amazon S3 logging is enabled for the session.
    member enabled : ::Bool, "Enabled"

    # The Amazon S3 destination URI where session logs are published.
    member log_uri : ::String, "LogUri"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt logs
    # published to Amazon S3.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A map of log component names (for example, `SPARK_DRIVER`,
    # `SPARK_EXECUTOR`) to the list of log types to publish for that
    # component (for example, `stdout`, `stderr`).
    member log_types : ::Hash(::String, ::Array(::String)), "LogTypes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::SessionState, SessionState,
    {Submitted, "SUBMITTED", ""},
    {Starting, "STARTING", ""},
    {Started, "STARTED", ""},
    {Idle, "IDLE", ""},
    {Busy, "BUSY", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Failed, "FAILED", ""},
  )

  class SetKeepJobFlowAliveWhenNoStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of strings that uniquely identify the clusters to protect. This
    # identifier is returned by
    # [RunJobFlow](https://docs.aws.amazon.com/emr/latest/APIReference/API_RunJobFlow.html)
    # and can also be obtained from
    # [DescribeJobFlows](https://docs.aws.amazon.com/emr/latest/APIReference/API_DescribeJobFlows.html).
    member job_flow_ids : ::Array(::String), "JobFlowIds", required: true

    # **Required.**
    # A Boolean that indicates whether to terminate the cluster after all
    # steps are executed.
    member keep_job_flow_alive_when_no_steps : ::Bool, "KeepJobFlowAliveWhenNoSteps", required: true

    define_shape_methods
  end

  # The input argument to the TerminationProtection operation.
  class SetTerminationProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of strings that uniquely identify the clusters to protect. This
    # identifier is returned by RunJobFlow and can also be obtained from
    # DescribeJobFlows .
    member job_flow_ids : ::Array(::String), "JobFlowIds", required: true

    # **Required.**
    # A Boolean that indicates whether to protect the cluster and prevent
    # the Amazon EC2 instances in the cluster from shutting down due to API
    # calls, user intervention, or job-flow error.
    member termination_protected : ::Bool, "TerminationProtected", required: true

    define_shape_methods
  end

  class SetUnhealthyNodeReplacementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of strings that uniquely identify the clusters for which to
    # turn on unhealthy node replacement. You can get these identifiers by
    # running the RunJobFlow or the DescribeJobFlows operations.
    member job_flow_ids : ::Array(::String), "JobFlowIds", required: true

    # **Required.**
    # Indicates whether to turn on or turn off graceful unhealthy node
    # replacement.
    member unhealthy_node_replacement : ::Bool, "UnhealthyNodeReplacement", required: true

    define_shape_methods
  end

  # The input to the SetVisibleToAllUsers action.
  class SetVisibleToAllUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the job flow (cluster).
    member job_flow_ids : ::Array(::String), "JobFlowIds", required: true

    # **Required.**
    # A value of `true` indicates that an IAM principal in the Amazon Web
    # Services account can perform Amazon EMR actions on the cluster that
    # the IAM policies attached to the principal allow. A value of `false`
    # indicates that only the IAM principal that created the cluster and the
    # Amazon Web Services root user can perform Amazon EMR actions on the
    # cluster.
    member visible_to_all_users : ::Bool, "VisibleToAllUsers", required: true

    define_shape_methods
  end

  # Policy for customizing shrink operations. Allows configuration of
  # decommissioning timeout and targeted instance shrinking.
  class ShrinkPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired timeout for decommissioning an instance. Overrides the
    # default YARN decommissioning timeout.
    member decommission_timeout : ::Int32, "DecommissionTimeout"

    # Custom policy for requesting termination protection or termination of
    # specific instances when shrinking an instance group.
    member instance_resize_policy : AWS::EMR::InstanceResizePolicy, "InstanceResizePolicy"

    define_shape_methods
  end

  # An automatic scaling configuration, which describes how the policy adds
  # or removes instances, the cooldown period, and the number of Amazon EC2
  # instances that will be added each time the CloudWatch metric alarm
  # condition is satisfied.
  class SimpleScalingPolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The way in which Amazon EC2 instances are added (if
    # `ScalingAdjustment` is a positive number) or terminated (if
    # `ScalingAdjustment` is a negative number) each time the scaling
    # activity is triggered. `CHANGE_IN_CAPACITY` is the default.
    # `CHANGE_IN_CAPACITY` indicates that the Amazon EC2 instance count
    # increments or decrements by `ScalingAdjustment`, which should be
    # expressed as an integer. `PERCENT_CHANGE_IN_CAPACITY` indicates the
    # instance count increments or decrements by the percentage specified by
    # `ScalingAdjustment`, which should be expressed as an integer. For
    # example, 20 indicates an increase in 20% increments of cluster
    # capacity. `EXACT_CAPACITY` indicates the scaling activity results in
    # an instance group with the number of Amazon EC2 instances specified by
    # `ScalingAdjustment`, which should be expressed as a positive integer.
    member adjustment_type : (AWS::EMR::AdjustmentType | ::String), "AdjustmentType", converter: AWS::EMR::Converters::AdjustmentType

    # **Required.**
    # The amount by which to scale in or scale out, based on the specified
    # `AdjustmentType`. A positive value adds to the instance group's Amazon
    # EC2 instance count while a negative number removes instances. If
    # `AdjustmentType` is set to `EXACT_CAPACITY`, the number should only be
    # a positive integer. If `AdjustmentType` is set to
    # `PERCENT_CHANGE_IN_CAPACITY`, the value should express the percentage
    # as an integer. For example, -20 indicates a decrease in 20% increments
    # of cluster capacity.
    member scaling_adjustment : ::Int32, "ScalingAdjustment", required: true

    # The amount of time, in seconds, after a scaling activity completes
    # before any further trigger-related scaling activities can start. The
    # default value is 0.
    member cool_down : ::Int32, "CoolDown"

    define_shape_methods
  end

  # The returned release label application names or versions.
  class SimplifiedApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned release label application name. For example, `hadoop`.
    member name : ::String, "Name"

    # The returned release label application version. For example, `3.2.1`.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::SpotProvisioningAllocationStrategy, SpotProvisioningAllocationStrategy,
    {CapacityOptimized, "capacity-optimized", ""},
    {PriceCapacityOptimized, "price-capacity-optimized", ""},
    {LowestPrice, "lowest-price", ""},
    {Diversified, "diversified", ""},
    {CapacityOptimizedPrioritized, "capacity-optimized-prioritized", ""},
  )

  # The launch specification for Spot Instances in the instance fleet, which
  # determines the defined duration, provisioning timeout behavior, and
  # allocation strategy.
  #
  # **Note:**
  #
  # The instance fleet configuration is available only in Amazon EMR
  # releases 4.8.0 and later, excluding 5.0.x versions. Spot Instance
  # allocation strategy is available in Amazon EMR releases 5.12.1 and
  # later.
  #
  # **Note:**
  #
  # Spot Instances with a defined duration (also known as Spot blocks) are
  # no longer available to new customers from July 1, 2021. For customers
  # who have previously used the feature, we will continue to support Spot
  # Instances with a defined duration until December 31, 2022.
  class SpotProvisioningSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Spot provisioning timeout period in minutes. If Spot Instances are
    # not provisioned within this time period, the `TimeOutAction` is taken.
    # Minimum value is 5 and maximum value is 1440. The timeout applies only
    # during initial provisioning, when the cluster is first created.
    member timeout_duration_minutes : ::Int32, "TimeoutDurationMinutes", required: true

    # **Required.**
    # The action to take when `TargetSpotCapacity` has not been fulfilled
    # when the `TimeoutDurationMinutes` has expired; that is, when all Spot
    # Instances could not be provisioned within the Spot provisioning
    # timeout. Valid values are `TERMINATE_CLUSTER` and
    # `SWITCH_TO_ON_DEMAND`. SWITCH_TO_ON_DEMAND specifies that if no Spot
    # Instances are available, On-Demand Instances should be provisioned to
    # fulfill any remaining Spot capacity.
    member timeout_action : (AWS::EMR::SpotProvisioningTimeoutAction | ::String), "TimeoutAction", converter: AWS::EMR::Converters::SpotProvisioningTimeoutAction, required: true

    # The defined duration for Spot Instances (also known as Spot blocks) in
    # minutes. When specified, the Spot Instance does not terminate before
    # the defined duration expires, and defined duration pricing for Spot
    # Instances applies. Valid values are 60, 120, 180, 240, 300, or 360.
    # The duration period starts as soon as a Spot Instance receives its
    # instance ID. At the end of the duration, Amazon EC2 marks the Spot
    # Instance for termination and provides a Spot Instance termination
    # notice, which gives the instance a two-minute warning before it
    # terminates.
    #
    # **Note:**
    #
    # Spot Instances with a defined duration (also known as Spot blocks) are
    # no longer available to new customers from July 1, 2021. For customers
    # who have previously used the feature, we will continue to support Spot
    # Instances with a defined duration until December 31, 2022.
    member block_duration_minutes : ::Int32, "BlockDurationMinutes"

    # Specifies one of the following strategies to launch Spot Instance
    # fleets: `capacity-optimized`, `price-capacity-optimized`,
    # `lowest-price`, or `diversified`, and
    # `capacity-optimized-prioritized`. For more information on the
    # provisioning strategies, see [Allocation strategies for Spot
    # Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-fleet-allocation-strategy.html)
    # in the *Amazon EC2 User Guide for Linux Instances*.
    #
    # **Note:**
    #
    # When you launch a Spot Instance fleet with the old console, it
    # automatically launches with the `capacity-optimized` strategy. You
    # can't change the allocation strategy from the old console.
    member allocation_strategy : (AWS::EMR::SpotProvisioningAllocationStrategy | ::String), "AllocationStrategy", converter: AWS::EMR::Converters::SpotProvisioningAllocationStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::SpotProvisioningTimeoutAction, SpotProvisioningTimeoutAction,
    {SwitchToOnDemand, "SWITCH_TO_ON_DEMAND", ""},
    {TerminateCluster, "TERMINATE_CLUSTER", ""},
  )

  # The resize specification for Spot Instances in the instance fleet, which
  # contains the resize timeout period.
  class SpotResizingSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Spot resize timeout in minutes. If Spot Instances are not provisioned
    # within this time, the resize workflow will stop provisioning of Spot
    # instances. Minimum value is 5 minutes and maximum value is 10,080
    # minutes (7 days). The timeout applies to all resize workflows on the
    # Instance Fleet. The resize could be triggered by Amazon EMR Managed
    # Scaling or by the customer (via Amazon EMR Console, Amazon EMR CLI
    # modify-instance-fleet or Amazon EMR SDK ModifyInstanceFleet API) or by
    # Amazon EMR due to Amazon EC2 Spot Reclamation.
    member timeout_duration_minutes : ::Int32, "TimeoutDurationMinutes"

    # Specifies the allocation strategy to use to launch Spot instances
    # during a resize. If you run Amazon EMR releases 6.9.0 or higher, the
    # default is `price-capacity-optimized`. If you run Amazon EMR releases
    # 6.8.0 or lower, the default is `capacity-optimized`.
    member allocation_strategy : (AWS::EMR::SpotProvisioningAllocationStrategy | ::String), "AllocationStrategy", converter: AWS::EMR::Converters::SpotProvisioningAllocationStrategy

    define_shape_methods
  end

  class StartNotebookExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the Amazon EMR Notebook to use for notebook
    # execution.
    member editor_id : ::String, "EditorId"

    # The path and file name of the notebook file for this execution,
    # relative to the path specified for the Amazon EMR Notebook. For
    # example, if you specify a path of `s3://MyBucket/MyNotebooks` when you
    # create an Amazon EMR Notebook for a notebook with an ID of
    # `e-ABCDEFGHIJK1234567890ABCD` (the `EditorID` of this request), and
    # you specify a `RelativePath` of
    # `my_notebook_executions/notebook_execution.ipynb`, the location of the
    # file for the notebook execution is
    # `s3://MyBucket/MyNotebooks/e-ABCDEFGHIJK1234567890ABCD/my_notebook_executions/notebook_execution.ipynb`.
    member relative_path : ::String, "RelativePath"

    # An optional name for the notebook execution.
    member notebook_execution_name : ::String, "NotebookExecutionName"

    # Input parameters in JSON format passed to the Amazon EMR Notebook at
    # runtime for execution.
    member notebook_params : ::String, "NotebookParams"

    # **Required.**
    # Specifies the execution engine (cluster) that runs the notebook
    # execution.
    member execution_engine : AWS::EMR::ExecutionEngineConfig, "ExecutionEngine", required: true

    # **Required.**
    # The name or ARN of the IAM role that is used as the service role for
    # Amazon EMR (the Amazon EMR role) for the notebook execution.
    member service_role : ::String, "ServiceRole", required: true

    # The unique identifier of the Amazon EC2 security group to associate
    # with the Amazon EMR Notebook for this notebook execution.
    member notebook_instance_security_group_id : ::String, "NotebookInstanceSecurityGroupId"

    # A list of tags associated with a notebook execution. Tags are
    # user-defined key-value pairs that consist of a required key string
    # with a maximum of 128 characters and an optional value string with a
    # maximum of 256 characters.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The Amazon S3 location for the notebook execution input.
    member notebook_s3_location : AWS::EMR::NotebookS3LocationFromInput, "NotebookS3Location"

    # The Amazon S3 location for the notebook execution output.
    member output_notebook_s3_location : AWS::EMR::OutputNotebookS3LocationFromInput, "OutputNotebookS3Location"

    # The output format for the notebook execution.
    member output_notebook_format : (AWS::EMR::OutputNotebookFormat | ::String), "OutputNotebookFormat", converter: AWS::EMR::Converters::OutputNotebookFormat

    # The environment variables associated with the notebook execution.
    member environment_variables : ::Hash(::String, ::String), "EnvironmentVariables"

    define_shape_methods
  end

  class StartNotebookExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the notebook execution.
    member notebook_execution_id : ::String, "NotebookExecutionId"

    define_shape_methods
  end

  # Input to the `StartSession` operation.
  class StartSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional name for the session.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the cluster on which to start the session.
    member cluster_id : ::String, "ClusterId", required: true

    # The execution role ARN for the session. Amazon EMR uses this role to
    # access Amazon Web Services resources on your behalf during session
    # execution.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The configuration overrides for the session. Only runtime
    # configuration overrides are supported.
    member engine_configurations : ::Array(AWS::EMR::Configuration), "EngineConfigurations"

    # The monitoring configuration that controls where session logs are
    # published, such as Amazon S3, CloudWatch, or managed logging.
    member monitoring_configuration : AWS::EMR::SessionMonitoringConfiguration, "MonitoringConfiguration"

    # The idle timeout, in minutes. If the session is idle for this
    # duration, Amazon EMR EC2 automatically terminates it.
    member session_idle_timeout_in_minutes : ::Int64, "SessionIdleTimeoutInMinutes"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client request token, the service returns
    # the original response without performing the operation again.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags to assign to the session.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    define_shape_methods
  end

  # Output of the `StartSession` operation.
  class StartSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output contains the ID of the session.
    member id : ::String, "Id", required: true

    # The ID of the cluster that the session was started on.
    member cluster_id : ::String, "ClusterId"

    # The output contains the ARN of the session.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID that owns the session.
    member account_id : ::String, "AccountId"

    # The state of the session at the time the request returned. When a
    # session is first created, it enters the `SUBMITTED` state.
    member state : (AWS::EMR::SessionState | ::String), "State", converter: AWS::EMR::Converters::SessionState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::Statistic, Statistic,
    {SampleCount, "SAMPLE_COUNT", ""},
    {Average, "AVERAGE", ""},
    {Sum, "SUM", ""},
    {Minimum, "MINIMUM", ""},
    {Maximum, "MAXIMUM", ""},
  )

  # This represents a step in a cluster.
  class Step
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the cluster step.
    member id : ::String, "Id"

    # The name of the cluster step.
    member name : ::String, "Name"

    # The Hadoop job configuration of the cluster step.
    member config : AWS::EMR::HadoopStepConfig, "Config"

    # The action to take when the cluster step fails. Possible values are
    # `TERMINATE_CLUSTER`, `CANCEL_AND_WAIT`, and `CONTINUE`.
    # `TERMINATE_JOB_FLOW` is provided for backward compatibility. We
    # recommend using `TERMINATE_CLUSTER` instead.
    #
    # If a cluster's `StepConcurrencyLevel` is greater than `1`, do not use
    # `AddJobFlowSteps` to submit a step with this parameter set to
    # `CANCEL_AND_WAIT` or `TERMINATE_CLUSTER`. The step is not submitted
    # and the action fails with a message that the `ActionOnFailure` setting
    # is not valid.
    #
    # If you change a cluster's `StepConcurrencyLevel` to be greater than 1
    # while a step is running, the `ActionOnFailure` parameter may not
    # behave as you expect. In this case, for a step that fails with this
    # parameter set to `CANCEL_AND_WAIT`, pending steps and the running step
    # are not canceled; for a step that fails with this parameter set to
    # `TERMINATE_CLUSTER`, the cluster does not terminate.
    member action_on_failure : (AWS::EMR::ActionOnFailure | ::String), "ActionOnFailure", converter: AWS::EMR::Converters::ActionOnFailure

    # The current execution status details of the cluster step.
    member status : AWS::EMR::StepStatus, "Status"

    # The Amazon Resource Name (ARN) of the runtime role for a step on the
    # cluster. The runtime role can be a cross-account IAM role. The runtime
    # role ARN is a combination of account ID, role name, and role type
    # using the following format:
    # `arn:partition:service:region:account:resource`.
    #
    # For example, `arn:aws:IAM::1234567890:role/ReadOnly` is a correctly
    # formatted runtime role ARN.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "LogUri"

    # The KMS key ARN to encrypt the logs published to the given Amazon S3
    # destination.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # Additional information about the step, including the YARN application
    # IDs associated with the step and the resource manager that processed
    # it.
    member additional_info : AWS::EMR::StepAdditionalInfo, "AdditionalInfo"

    define_shape_methods
  end

  # Additional information about a step's execution, available after the
  # step has started running.
  class StepAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The YARN application IDs associated with the step.
    member resource_manager_application_ids : ::Array(::String), "ResourceManagerApplicationIds"

    # The address of the YARN resource manager that processed the step.
    member resource_manager : ::String, "ResourceManager"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::StepCancellationOption, StepCancellationOption,
    {SendInterrupt, "SEND_INTERRUPT", ""},
    {TerminateProcess, "TERMINATE_PROCESS", ""},
  )

  # Specification for a cluster (job flow) step.
  class StepConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the step.
    member name : ::String, "Name", required: true

    # The action to take when the step fails. Use one of the following
    # values:
    #
    # - `TERMINATE_CLUSTER` - Shuts down the cluster.
    # - `CANCEL_AND_WAIT` - Cancels any pending steps and returns the
    #   cluster to the `WAITING` state.
    # - `CONTINUE` - Continues to the next step in the queue.
    # - `TERMINATE_JOB_FLOW` - Shuts down the cluster. `TERMINATE_JOB_FLOW`
    #   is provided for backward compatibility. We recommend using
    #   `TERMINATE_CLUSTER` instead.
    #
    # If a cluster's `StepConcurrencyLevel` is greater than `1`, do not use
    # `AddJobFlowSteps` to submit a step with this parameter set to
    # `CANCEL_AND_WAIT` or `TERMINATE_CLUSTER`. The step is not submitted
    # and the action fails with a message that the `ActionOnFailure` setting
    # is not valid.
    #
    # If you change a cluster's `StepConcurrencyLevel` to be greater than 1
    # while a step is running, the `ActionOnFailure` parameter may not
    # behave as you expect. In this case, for a step that fails with this
    # parameter set to `CANCEL_AND_WAIT`, pending steps and the running step
    # are not canceled; for a step that fails with this parameter set to
    # `TERMINATE_CLUSTER`, the cluster does not terminate.
    member action_on_failure : (AWS::EMR::ActionOnFailure | ::String), "ActionOnFailure", converter: AWS::EMR::Converters::ActionOnFailure

    # **Required.**
    # The JAR file used for the step.
    member hadoop_jar_step : AWS::EMR::HadoopJarStepConfig, "HadoopJarStep", required: true

    # Object that holds configuration properties for logging.
    member step_monitoring_configuration : AWS::EMR::StepMonitoringConfiguration, "StepMonitoringConfiguration"

    define_shape_methods
  end

  # Combines the execution state and configuration of a step.
  class StepDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step configuration.
    member step_config : AWS::EMR::StepConfig, "StepConfig", required: true

    # **Required.**
    # The description of the step status.
    member execution_status_detail : AWS::EMR::StepExecutionStatusDetail, "ExecutionStatusDetail", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::StepExecutionState, StepExecutionState,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Continue, "CONTINUE", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
  )

  # The execution state of a step.
  class StepExecutionStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the step.
    member state : (AWS::EMR::StepExecutionState | ::String), "State", converter: AWS::EMR::Converters::StepExecutionState, required: true

    # **Required.**
    # The creation date and time of the step.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The start date and time of the step.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The completion date and time of the step.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A description of the step's current state.
    member last_state_change_reason : ::String, "LastStateChangeReason"

    define_shape_methods
  end

  # Object that holds configuration properties for logging.
  class StepMonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 configuration for monitoring log publishing. You can
    # configure your step to send log information to Amazon S3. When it's
    # specified, it takes precedence over the cluster's logging
    # configuration. If you don't specify this configuration entirely, or
    # omit individual fields, EMR falls back to cluster-level logging
    # behavior.
    member s3_monitoring_configuration : AWS::EMR::S3MonitoringConfiguration, "S3MonitoringConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::StepState, StepState,
    {Pending, "PENDING", ""},
    {CancelPending, "CANCEL_PENDING", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
  )

  # The details of the step state change reason.
  class StepStateChangeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The programmable code for the state change reason. Note: Currently,
    # the service provides no code for the state change.
    member code : (AWS::EMR::StepStateChangeReasonCode | ::String), "Code", converter: AWS::EMR::Converters::StepStateChangeReasonCode

    # The descriptive message for the state change reason.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::StepStateChangeReasonCode, StepStateChangeReasonCode,
    {None, "NONE", ""},
  )

  # The execution status details of the cluster step.
  class StepStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution state of the cluster step.
    member state : (AWS::EMR::StepState | ::String), "State", converter: AWS::EMR::Converters::StepState

    # The reason for the step execution status change.
    member state_change_reason : AWS::EMR::StepStateChangeReason, "StateChangeReason"

    # The details for the step failure including reason, message, and log
    # file path where the root cause was identified.
    member failure_details : AWS::EMR::FailureDetails, "FailureDetails"

    # The timeline of the cluster step status over time.
    member timeline : AWS::EMR::StepTimeline, "Timeline"

    define_shape_methods
  end

  # The summary of the cluster step.
  class StepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the cluster step.
    member id : ::String, "Id"

    # The name of the cluster step.
    member name : ::String, "Name"

    # The Hadoop job configuration of the cluster step.
    member config : AWS::EMR::HadoopStepConfig, "Config"

    # The action to take when the cluster step fails. Possible values are
    # TERMINATE_CLUSTER, CANCEL_AND_WAIT, and CONTINUE. TERMINATE_JOB_FLOW
    # is available for backward compatibility.
    member action_on_failure : (AWS::EMR::ActionOnFailure | ::String), "ActionOnFailure", converter: AWS::EMR::Converters::ActionOnFailure

    # The current execution status details of the cluster step.
    member status : AWS::EMR::StepStatus, "Status"

    # The Amazon S3 destination URI for log publishing.
    member log_uri : ::String, "LogUri"

    # The KMS key ARN to encrypt the logs published to the given Amazon S3
    # destination.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # Additional information about the step, including the YARN application
    # IDs associated with the step and the resource manager that processed
    # it.
    member additional_info : AWS::EMR::StepAdditionalInfo, "AdditionalInfo"

    define_shape_methods
  end

  # The timeline of the cluster step lifecycle.
  class StepTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the cluster step was created.
    member creation_date_time : ::Time, "CreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cluster step execution started.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cluster step execution completed or failed.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StopNotebookExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the notebook execution.
    member notebook_execution_id : ::String, "NotebookExecutionId", required: true

    define_shape_methods
  end

  # Details for an Amazon EMR Studio including ID, creation time, name, and
  # so on.
  class Studio
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # The Amazon Resource Name (ARN) of the Amazon EMR Studio.
    member studio_arn : ::String, "StudioArn"

    # The name of the Amazon EMR Studio.
    member name : ::String, "Name"

    # The detailed description of the Amazon EMR Studio.
    member description : ::String, "Description"

    # Specifies whether the Amazon EMR Studio authenticates users with IAM
    # or IAM Identity Center.
    member auth_mode : (AWS::EMR::AuthMode | ::String), "AuthMode", converter: AWS::EMR::Converters::AuthMode

    # The ID of the VPC associated with the Amazon EMR Studio.
    member vpc_id : ::String, "VpcId"

    # The list of IDs of the subnets associated with the Amazon EMR Studio.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The name of the IAM role assumed by the Amazon EMR Studio.
    member service_role : ::String, "ServiceRole"

    # The name of the IAM role assumed by users logged in to the Amazon EMR
    # Studio. A Studio only requires a `UserRole` when you use IAM
    # authentication.
    member user_role : ::String, "UserRole"

    # The ID of the Workspace security group associated with the Amazon EMR
    # Studio. The Workspace security group allows outbound network traffic
    # to resources in the Engine security group and to the internet.
    member workspace_security_group_id : ::String, "WorkspaceSecurityGroupId"

    # The ID of the Engine security group associated with the Amazon EMR
    # Studio. The Engine security group allows inbound network traffic from
    # resources in the Workspace security group.
    member engine_security_group_id : ::String, "EngineSecurityGroupId"

    # The unique access URL of the Amazon EMR Studio.
    member url : ::String, "Url"

    # The time the Amazon EMR Studio was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon S3 location to back up Amazon EMR Studio Workspaces and
    # notebook files.
    member default_s3_location : ::String, "DefaultS3Location"

    # Your identity provider's authentication endpoint. Amazon EMR Studio
    # redirects federated users to this endpoint for authentication when
    # logging in to a Studio with the Studio URL.
    member idp_auth_url : ::String, "IdpAuthUrl"

    # The name of your identity provider's `RelayState` parameter.
    member idp_relay_state_parameter_name : ::String, "IdpRelayStateParameterName"

    # A list of tags associated with the Amazon EMR Studio.
    member tags : ::Array(AWS::EMR::Tag), "Tags"

    # The ARN of the IAM Identity Center instance the Studio application
    # belongs to.
    member idc_instance_arn : ::String, "IdcInstanceArn"

    # Indicates whether the Studio has Trusted identity propagation enabled.
    # The default value is `false`.
    member trusted_identity_propagation_enabled : ::Bool, "TrustedIdentityPropagationEnabled"

    # Indicates whether the Studio has `REQUIRED` or `OPTIONAL` IAM Identity
    # Center user assignment. If the value is set to `REQUIRED`, users must
    # be explicitly assigned to the Studio application to access the Studio.
    member idc_user_assignment : (AWS::EMR::IdcUserAssignment | ::String), "IdcUserAssignment", converter: AWS::EMR::Converters::IdcUserAssignment

    # The KMS key identifier (ARN) used to encrypt Amazon EMR Studio
    # workspace and notebook files when backed up to Amazon S3.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  # Details for an Amazon EMR Studio, including ID, Name, VPC, and
  # Description. To fetch additional details such as subnets, IAM roles,
  # security groups, and tags for the Studio, use the DescribeStudio API.
  class StudioSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId"

    # The name of the Amazon EMR Studio.
    member name : ::String, "Name"

    # The ID of the Virtual Private Cloud (Amazon VPC) associated with the
    # Amazon EMR Studio.
    member vpc_id : ::String, "VpcId"

    # The detailed description of the Amazon EMR Studio.
    member description : ::String, "Description"

    # The unique access URL of the Amazon EMR Studio.
    member url : ::String, "Url"

    # Specifies whether the Studio authenticates users using IAM or IAM
    # Identity Center.
    member auth_mode : (AWS::EMR::AuthMode | ::String), "AuthMode", converter: AWS::EMR::Converters::AuthMode

    # The time when the Amazon EMR Studio was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An instance type that the specified Amazon EMR release supports.
  class SupportedInstanceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon EC2 instance
    # type](http://aws.amazon.com/ec2/instance-types/), for example
    # `m5.xlarge`, of the `SupportedInstanceType`.
    member type_ : ::String, "Type"

    # The amount of memory that is available to Amazon EMR from the
    # `SupportedInstanceType`. The kernel and hypervisor software consume
    # some memory, so this value might be lower than the overall memory for
    # the instance type.
    member memory_gb : ::Float32, "MemoryGB", converter: AWS::JSON::Float32Converter

    # `StorageGB` represents the storage capacity of the
    # `SupportedInstanceType`. This value is `0` for Amazon EBS-only
    # instance types.
    member storage_gb : ::Int32, "StorageGB"

    # The number of vCPUs available for the `SupportedInstanceType`.
    member vcpu : ::Int32, "VCPU"

    # Indicates whether the `SupportedInstanceType` only supports 64-bit
    # architecture.
    member is64_bits_only : ::Bool, "Is64BitsOnly"

    # The Amazon EC2 family and generation for the `SupportedInstanceType`.
    member instance_family_id : ::String, "InstanceFamilyId"

    # Indicates whether the `SupportedInstanceType` supports Amazon EBS
    # optimization.
    member ebs_optimized_available : ::Bool, "EbsOptimizedAvailable"

    # Indicates whether the `SupportedInstanceType` uses Amazon EBS
    # optimization by default.
    member ebs_optimized_by_default : ::Bool, "EbsOptimizedByDefault"

    # Number of disks for the `SupportedInstanceType`. This value is `0` for
    # Amazon EBS-only instance types.
    member number_of_disks : ::Int32, "NumberOfDisks"

    # Indicates whether the `SupportedInstanceType` only supports Amazon
    # EBS.
    member ebs_storage_only : ::Bool, "EbsStorageOnly"

    # The CPU architecture, for example `X86_64` or `AARCH64`.
    member architecture : ::String, "Architecture"

    define_shape_methods
  end

  # The list of supported product configurations that allow user-supplied
  # arguments. Amazon EMR accepts these arguments and forwards them to the
  # corresponding installation script as bootstrap action arguments.
  class SupportedProductConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the product configuration.
    member name : ::String, "Name"

    # The list of user-supplied arguments.
    member args : ::Array(::String), "Args"

    define_shape_methods
  end

  # A system table and its status for a platform.
  class SystemTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the system table.
    member table_type : (AWS::EMR::SystemTableType | ::String), "TableType", converter: AWS::EMR::Converters::SystemTableType, required: true

    # **Required.**
    # The status of the system table for the platform.
    member status : (AWS::EMR::SystemTableStatus | ::String), "Status", converter: AWS::EMR::Converters::SystemTableStatus, required: true

    # Why the table is `FAILED`. Present only when `Status` is `FAILED`.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  # The status of a system table for a platform: `DISABLED` (the platform
  # doesn't have the table enabled), `PROVISIONING` (the table is being set
  # up), `ACTIVE` (the table is ready), or `FAILED` (the table couldn't be
  # set up; see `StatusReason`).
  ::AWS::Core.define_aws_enum(::AWS::EMR::SystemTableStatus, SystemTableStatus,
    {Disabled, "DISABLED", ""},
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # The type of a system table: `JOB_RUNS` (job run history),
  # `JOB_LIFECYCLE` (job run state changes), `SESSIONS` (session history),
  # or `SESSION_LIFECYCLE` (session state changes).
  ::AWS::Core.define_aws_enum(::AWS::EMR::SystemTableType, SystemTableType,
    {JobRuns, "JOB_RUNS", ""},
    {JobLifecycle, "JOB_LIFECYCLE", ""},
    {Sessions, "SESSIONS", ""},
    {SessionLifecycle, "SESSION_LIFECYCLE", ""},
  )

  # The system tables configuration to apply to one Amazon EMR platform.
  class SystemTablesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The platform that the configuration applies to.
    member platform : (AWS::EMR::SystemTablesPlatform | ::String), "Platform", converter: AWS::EMR::Converters::SystemTablesPlatform, required: true

    # **Required.**
    # The system tables to enable for the platform.
    member system_tables : AWS::EMR::SystemTablesSelection, "SystemTables", required: true

    # The encryption of the system tables. Valid only when `Mode` is `ALL`.
    # System tables are shared across platforms, so a `KmsKeyArn` that you
    # specify for any platform applies to every platform that the request
    # enables, and all platforms that specify a key must use the same
    # `KmsKeyArn`.
    member encryption_configuration : AWS::EMR::SystemTablesEncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # The current system tables configuration of one Amazon EMR platform, with
  # the status of each system table.
  class SystemTablesConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The platform that the configuration applies to.
    member platform : (AWS::EMR::SystemTablesPlatform | ::String), "Platform", converter: AWS::EMR::Converters::SystemTablesPlatform, required: true

    # **Required.**
    # The system tables that are enabled for the platform. `Mode` is `ALL`
    # when the platform's tables are enabled and `NONE` otherwise.
    member system_tables : AWS::EMR::SystemTablesSelection, "SystemTables", required: true

    # The encryption of the system tables. Present only when the tables are
    # encrypted with a customer managed KMS key.
    member encryption_configuration : AWS::EMR::SystemTablesEncryptionConfiguration, "EncryptionConfiguration"

    # **Required.**
    # The status of each system table type for the platform, including table
    # types that the platform doesn't enable.
    member tables : ::Array(AWS::EMR::SystemTable), "Tables", required: true

    define_shape_methods
  end

  # The encryption configuration of the system tables. If you specify a
  # `KmsKeyArn`, the tables are encrypted with that customer managed KMS
  # key. Otherwise, service-managed encryption is used. You can't change the
  # encryption of tables that already exist.
  class SystemTablesEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the customer managed KMS key that
    # encrypts the system tables. Specify the full key ARN; key aliases and
    # key IDs are not accepted.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Which system tables are enabled for a platform: `ALL` (every table type)
  # or `NONE` (no table types).
  ::AWS::Core.define_aws_enum(::AWS::EMR::SystemTablesMode, SystemTablesMode,
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  # An Amazon EMR platform that system tables can be enabled for: `EMR_EC2`
  # (Amazon EMR on EC2), `EMR_SERVERLESS` (Amazon EMR Serverless), or
  # `EMR_EKS` (Amazon EMR on EKS).
  ::AWS::Core.define_aws_enum(::AWS::EMR::SystemTablesPlatform, SystemTablesPlatform,
    {EmrEc2, "EMR_EC2", ""},
    {EmrServerless, "EMR_SERVERLESS", ""},
    {EmrEks, "EMR_EKS", ""},
  )

  # Specifies which system tables are enabled for a platform.
  class SystemTablesSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `ALL` enables every system table type and `NONE` disables every system
    # table type.
    member mode : (AWS::EMR::SystemTablesMode | ::String), "Mode", converter: AWS::EMR::Converters::SystemTablesMode, required: true

    define_shape_methods
  end

  # A key-value pair containing user-defined metadata that you can associate
  # with an Amazon EMR resource. Tags make it easier to associate clusters
  # in various ways, such as grouping clusters to track your Amazon EMR
  # resource allocation costs. For more information, see [Tag
  # Clusters](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-tags.html).
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-defined key, which is the minimum required information for a
    # valid tag. For more information, see
    # [Tag](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-tags.html).
    member key : ::String, "Key"

    # A user-defined value, which is optional in a tag. For more
    # information, see [Tag
    # Clusters](https://docs.aws.amazon.com/emr/latest/ManagementGuide/emr-plan-tags.html).
    member value : ::String, "Value"

    define_shape_methods
  end

  # Input to the TerminateJobFlows operation.
  class TerminateJobFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of job flows to be shut down.
    member job_flow_ids : ::Array(::String), "JobFlowIds", required: true

    define_shape_methods
  end

  # Input to the `TerminateSession` operation.
  class TerminateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster that the session belongs to.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The ID of the session to terminate.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  # Output of the `TerminateSession` operation.
  class TerminateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster that the session belonged to.
    member cluster_id : ::String, "ClusterId", required: true

    # **Required.**
    # The ID of the terminated session.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The state of the session after the terminate request has been
    # accepted.
    member state : (AWS::EMR::SessionState | ::String), "State", converter: AWS::EMR::Converters::SessionState, required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied because of request throttling. Retry the request
  # after a delay.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EMR::Unit, Unit,
    {None, "NONE", ""},
    {Seconds, "SECONDS", ""},
    {MicroSeconds, "MICRO_SECONDS", ""},
    {MilliSeconds, "MILLI_SECONDS", ""},
    {Bytes, "BYTES", ""},
    {KiloBytes, "KILO_BYTES", ""},
    {MegaBytes, "MEGA_BYTES", ""},
    {GigaBytes, "GIGA_BYTES", ""},
    {TeraBytes, "TERA_BYTES", ""},
    {Bits, "BITS", ""},
    {KiloBits, "KILO_BITS", ""},
    {MegaBits, "MEGA_BITS", ""},
    {GigaBits, "GIGA_BITS", ""},
    {TeraBits, "TERA_BITS", ""},
    {Percent, "PERCENT", ""},
    {Count, "COUNT", ""},
    {BytesPerSecond, "BYTES_PER_SECOND", ""},
    {KiloBytesPerSecond, "KILO_BYTES_PER_SECOND", ""},
    {MegaBytesPerSecond, "MEGA_BYTES_PER_SECOND", ""},
    {GigaBytesPerSecond, "GIGA_BYTES_PER_SECOND", ""},
    {TeraBytesPerSecond, "TERA_BYTES_PER_SECOND", ""},
    {BitsPerSecond, "BITS_PER_SECOND", ""},
    {KiloBitsPerSecond, "KILO_BITS_PER_SECOND", ""},
    {MegaBitsPerSecond, "MEGA_BITS_PER_SECOND", ""},
    {GigaBitsPerSecond, "GIGA_BITS_PER_SECOND", ""},
    {TeraBitsPerSecond, "TERA_BITS_PER_SECOND", ""},
    {CountPerSecond, "COUNT_PER_SECOND", ""},
  )

  class UpdateStudioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio to update.
    member studio_id : ::String, "StudioId", required: true

    # A descriptive name for the Amazon EMR Studio.
    member name : ::String, "Name"

    # A detailed description to assign to the Amazon EMR Studio.
    member description : ::String, "Description"

    # A list of subnet IDs to associate with the Amazon EMR Studio. The list
    # can include new subnet IDs, but must also include all of the subnet
    # IDs previously associated with the Studio. The list order does not
    # matter. A Studio can have a maximum of 5 subnets. The subnets must
    # belong to the same VPC as the Studio.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The Amazon S3 location to back up Workspaces and notebook files for
    # the Amazon EMR Studio.
    member default_s3_location : ::String, "DefaultS3Location"

    # The KMS key identifier (ARN) used to encrypt Amazon EMR Studio
    # workspace and notebook files when backed up to Amazon S3.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  class UpdateStudioSessionMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon EMR Studio.
    member studio_id : ::String, "StudioId", required: true

    # The globally unique identifier (GUID) of the user or group. For more
    # information, see
    # [UserId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserId)
    # and
    # [GroupId](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-GroupId)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_id : ::String, "IdentityId"

    # The name of the user or group to update. For more information, see
    # [UserName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_User.html#singlesignon-Type-User-UserName)
    # and
    # [DisplayName](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/API_Group.html#singlesignon-Type-Group-DisplayName)
    # in the *IAM Identity Center Identity Store API Reference*. Either
    # `IdentityName` or `IdentityId` must be specified.
    member identity_name : ::String, "IdentityName"

    # **Required.**
    # Specifies whether the identity to update is a user or a group.
    member identity_type : (AWS::EMR::IdentityType | ::String), "IdentityType", converter: AWS::EMR::Converters::IdentityType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session policy to associate with
    # the specified user or group.
    member session_policy_arn : ::String, "SessionPolicyArn", required: true

    define_shape_methods
  end

  # The username and password that you use to connect to cluster endpoints.
  class UsernamePassword
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The username associated with the temporary credentials that you use to
    # connect to cluster endpoints.
    member username : ::String, "Username"

    # The password associated with the temporary credentials that you use to
    # connect to cluster endpoints.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message associated with the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because an input parameter is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # EBS volume specifications such as volume type, IOPS, size (GiB) and
  # throughput (MiB/s) that are requested for the EBS volume attached to an
  # Amazon EC2 instance in the cluster.
  class VolumeSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The volume type. Volume types supported are gp3, gp2, io1, st1, sc1,
    # and standard.
    member volume_type : ::String, "VolumeType", required: true

    # The number of I/O operations per second (IOPS) that the volume
    # supports.
    member iops : ::Int32, "Iops"

    # **Required.**
    # The volume size, in gibibytes (GiB). This can be a number from 1 -
    # 1024. If the volume type is EBS-optimized, the minimum value is 10.
    member size_in_gb : ::Int32, "SizeInGB", required: true

    # The throughput, in mebibyte per second (MiB/s). This optional
    # parameter can be a number from 125 - 1000 and is valid only for gp3
    # volumes.
    member throughput : ::Int32, "Throughput"

    define_shape_methods
  end
end
