require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSMQuickSetup
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requester has insufficient permissions to perform the operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The definition of a Quick Setup configuration.
  class ConfigurationDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the Quick Setup configuration.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # A list of key-value pairs containing the required parameters for the
    # configuration type.
    member parameters : ::Hash(::String, ::String), "Parameters", required: true

    # The version of the Quick Setup type used.
    member type_version : ::String, "TypeVersion"

    # The name of the IAM role used to deploy local configurations.
    member local_deployment_execution_role_name : ::String, "LocalDeploymentExecutionRoleName"

    # The ARN of the IAM role used to administrate local configuration
    # deployments.
    member local_deployment_administration_role_arn : ::String, "LocalDeploymentAdministrationRoleArn"

    # The ID of the configuration definition.
    member id : ::String, "Id"

    define_shape_methods
  end

  # Defines the preferences and options for a configuration definition.
  class ConfigurationDefinitionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the Quick Setup configuration.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # The parameters for the configuration definition type. Parameters for
    # configuration definitions vary based the configuration type. The
    # following tables outline the parameters for each configuration type.
    #
    # OpsCenter (Type: Amazon Web ServicesQuickSetupType-SSMOpsCenter)
    #
    # - `DelegatedAccountId` Description: (Required) The ID of the delegated
    #   administrator account.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Required) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Resource Scheduler (Type: Amazon Web ServicesQuickSetupType-Scheduler)
    #
    # - `TargetTagKey` Description: (Required) The tag key assigned to the
    #   instances you want to target.
    #
    # `TargetTagValue`
    #
    # - Description: (Required) The value of the tag key assigned to the
    #   instances you want to target.
    #
    # `ICalendarString`
    #
    # - Description: (Required) An iCalendar formatted string containing the
    #   schedule you want Change Manager to use.
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Default Host Management Configuration (Type: Amazon Web
    # ServicesQuickSetupType-DHMC)
    #
    # - `UpdateSSMAgent` Description: (Optional) A boolean value that
    #   determines whether the SSM Agent is updated on the target instances
    #   every 2 weeks. The default value is "`true`".
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Required) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Resource Explorer (Type: Amazon Web
    # ServicesQuickSetupType-ResourceExplorer)
    #
    # - `SelectedAggregatorRegion` Description: (Required) The Amazon Web
    #   Services Region where you want to create the aggregator index.
    #
    # `ReplaceExistingAggregator`
    #
    # - Description: (Required) A boolean value that determines whether to
    #   demote an existing aggregator if it is in a Region that differs from
    #   the value you specify for the `SelectedAggregatorRegion`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Required) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Change Manager (Type: Amazon Web ServicesQuickSetupType-SSMChangeMgr)
    #
    # - `DelegatedAccountId` Description: (Required) The ID of the delegated
    #   administrator account.
    #
    # `JobFunction`
    #
    # - Description: (Required) The name for the Change Manager job
    #   function.
    #
    # `PermissionType`
    #
    # - Description: (Optional) Specifies whether you want to use default
    #   administrator permissions for the job function role, or provide a
    #   custom IAM policy. The valid values are `CustomPermissions` and
    #   `AdminPermissions`. The default value for the parameter is
    #   `CustomerPermissions`.
    #
    # `CustomPermissions`
    #
    # - Description: (Optional) A JSON string containing the IAM policy you
    #   want your job function to use. You must provide a value for this
    #   parameter if you specify `CustomPermissions` for the
    #   `PermissionType` parameter.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Required) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # DevOps Guru (Type: Amazon Web ServicesQuickSetupType-DevOpsGuru)
    #
    # - `AnalyseAllResources` Description: (Optional) A boolean value that
    #   determines whether DevOps Guru analyzes all CloudFormation stacks in
    #   the account. The default value is "`false`".
    #
    # `EnableSnsNotifications`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   DevOps Guru sends notifications when an insight is created. The
    #   default value is "`true`".
    #
    # `EnableSsmOpsItems`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   DevOps Guru creates an OpsCenter OpsItem when an insight is created.
    #   The default value is "`true`".
    #
    # `EnableDriftRemediation`
    #
    # - Description: (Optional) A boolean value that determines whether a
    #   drift remediation schedule is used. The default value is "`false`".
    #
    # `RemediationSchedule`
    #
    # - Description: (Optional) A rate expression that defines the schedule
    #   for drift remediation. The valid values are `rate(30 days)`,
    #   `rate(14 days)`, `rate(1 days)`, and `none`. The default value is
    #   "`none`".
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Conformance Packs (Type: Amazon Web ServicesQuickSetupType-CFGCPacks)
    #
    # - `DelegatedAccountId` Description: (Optional) The ID of the delegated
    #   administrator account. This parameter is required for Organization
    #   deployments.
    #
    # `RemediationSchedule`
    #
    # - Description: (Optional) A rate expression that defines the schedule
    #   for drift remediation. The valid values are `rate(30 days)`,
    #   `rate(14 days)`, `rate(2 days)`, and `none`. The default value is
    #   "`none`".
    #
    # `CPackNames`
    #
    # - Description: (Required) A comma separated list of Config conformance
    #   packs.
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) The ID of the root of your Organization.
    #   This configuration type doesn't currently support choosing specific
    #   OUs. The configuration will be deployed to all the OUs in the
    #   Organization.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Config Recording (Type: Amazon Web
    # ServicesQuickSetupType-CFGRecording)
    #
    # - `RecordAllResources` Description: (Optional) A boolean value that
    #   determines whether all supported resources are recorded. The default
    #   value is "`true`".
    #
    # `ResourceTypesToRecord`
    #
    # - Description: (Optional) A comma separated list of resource types you
    #   want to record.
    #
    # `RecordGlobalResourceTypes`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   global resources are recorded with all resource configurations. The
    #   default value is "`false`".
    #
    # `GlobalResourceTypesRegion`
    #
    # - Description: (Optional) Determines the Amazon Web Services Region
    #   where global resources are recorded.
    #
    # `UseCustomBucket`
    #
    # - Description: (Optional) A boolean value that determines whether a
    #   custom Amazon S3 bucket is used for delivery. The default value is
    #   "`false`".
    #
    # `DeliveryBucketName`
    #
    # - Description: (Optional) The name of the Amazon S3 bucket you want
    #   Config to deliver configuration snapshots and configuration history
    #   files to.
    #
    # `DeliveryBucketPrefix`
    #
    # - Description: (Optional) The key prefix you want to use in the custom
    #   Amazon S3 bucket.
    #
    # `NotificationOptions`
    #
    # - Description: (Optional) Determines the notification configuration
    #   for the recorder. The valid values are `NoStreaming`,
    #   `UseExistingTopic`, and `CreateTopic`. The default value is
    #   `NoStreaming`.
    #
    # `CustomDeliveryTopicAccountId`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   where the Amazon SNS topic you want to use for notifications
    #   resides. You must specify a value for this parameter if you use the
    #   `UseExistingTopic` notification option.
    #
    # `CustomDeliveryTopicName`
    #
    # - Description: (Optional) The name of the Amazon SNS topic you want to
    #   use for notifications. You must specify a value for this parameter
    #   if you use the `UseExistingTopic` notification option.
    #
    # `RemediationSchedule`
    #
    # - Description: (Optional) A rate expression that defines the schedule
    #   for drift remediation. The valid values are `rate(30 days)`, `rate(7
    #   days)`, `rate(1 days)`, and `none`. The default value is "`none`".
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) The ID of the root of your Organization.
    #   This configuration type doesn't currently support choosing specific
    #   OUs. The configuration will be deployed to all the OUs in the
    #   Organization.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Host Management (Type: Amazon Web ServicesQuickSetupType-SSMHostMgmt)
    #
    # - `UpdateSSMAgent` Description: (Optional) A boolean value that
    #   determines whether the SSM Agent is updated on the target instances
    #   every 2 weeks. The default value is "`true`".
    #
    # `UpdateEc2LaunchAgent`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   EC2 Launch agent is updated on the target instances every month. The
    #   default value is "`false`".
    #
    # `CollectInventory`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   EC2 Launch agent is updated on the target instances every month. The
    #   default value is "`true`".
    #
    # `ScanInstances`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   target instances are scanned daily for available patches. The
    #   default value is "`true`".
    #
    # `InstallCloudWatchAgent`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   Amazon CloudWatch agent is installed on the target instances. The
    #   default value is "`false`".
    #
    # `UpdateCloudWatchAgent`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   Amazon CloudWatch agent is updated on the target instances every
    #   month. The default value is "`false`".
    #
    # `IsPolicyAttachAllowed`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   Quick Setup attaches policies to instances profiles already
    #   associated with the target instances. The default value is
    #   "`false`".
    #
    # `TargetType`
    #
    # - Description: (Optional) Determines how instances are targeted for
    #   local account deployments. Don't specify a value for this parameter
    #   if you're deploying to OUs. The valid values are `*`, `InstanceIds`,
    #   `ResourceGroups`, and `Tags`. Use `*` to target all instances in the
    #   account.
    #
    # `TargetInstances`
    #
    # - Description: (Optional) A comma separated list of instance IDs. You
    #   must provide a value for this parameter if you specify `InstanceIds`
    #   for the `TargetType` parameter.
    #
    # `TargetTagKey`
    #
    # - Description: (Optional) The tag key assigned to the instances you
    #   want to target. You must provide a value for this parameter if you
    #   specify `Tags` for the `TargetType` parameter.
    #
    # `TargetTagValue`
    #
    # - Description: (Optional) The value of the tag key assigned to the
    #   instances you want to target. You must provide a value for this
    #   parameter if you specify `Tags` for the `TargetType` parameter.
    #
    # `ResourceGroupName`
    #
    # - Description: (Optional) The name of the resource group associated
    #   with the instances you want to target. You must provide a value for
    #   this parameter if you specify `ResourceGroups` for the `TargetType`
    #   parameter.
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Distributor (Type: Amazon Web ServicesQuickSetupType-Distributor)
    #
    # - `PackagesToInstall` Description: (Required) A comma separated list
    #   of packages you want to install on the target instances. The valid
    #   values are `AWSEFSTools`, `AWSCWAgent`, and `AWSEC2LaunchAgent`.
    #
    # `RemediationSchedule`
    #
    # - Description: (Optional) A rate expression that defines the schedule
    #   for drift remediation. The valid values are `rate(30 days)`,
    #   `rate(14 days)`, `rate(2 days)`, and `none`. The default value is
    #   "`rate(30 days)`".
    #
    # `IsPolicyAttachAllowed`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   Quick Setup attaches policies to instances profiles already
    #   associated with the target instances. The default value is
    #   "`false`".
    #
    # `TargetType`
    #
    # - Description: (Optional) Determines how instances are targeted for
    #   local account deployments. Don't specify a value for this parameter
    #   if you're deploying to OUs. The valid values are `*`, `InstanceIds`,
    #   `ResourceGroups`, and `Tags`. Use `*` to target all instances in the
    #   account.
    #
    # `TargetInstances`
    #
    # - Description: (Optional) A comma separated list of instance IDs. You
    #   must provide a value for this parameter if you specify `InstanceIds`
    #   for the `TargetType` parameter.
    #
    # `TargetTagKey`
    #
    # - Description: (Required) The tag key assigned to the instances you
    #   want to target. You must provide a value for this parameter if you
    #   specify `Tags` for the `TargetType` parameter.
    #
    # `TargetTagValue`
    #
    # - Description: (Required) The value of the tag key assigned to the
    #   instances you want to target. You must provide a value for this
    #   parameter if you specify `Tags` for the `TargetType` parameter.
    #
    # `ResourceGroupName`
    #
    # - Description: (Required) The name of the resource group associated
    #   with the instances you want to target. You must provide a value for
    #   this parameter if you specify `ResourceGroups` for the `TargetType`
    #   parameter.
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    #
    # Patch Policy (Type: Amazon Web ServicesQuickSetupType-PatchPolicy)
    #
    # - `PatchPolicyName` Description: (Required) A name for the patch
    #   policy. The value you provide is applied to target Amazon EC2
    #   instances as a tag.
    #
    # `SelectedPatchBaselines`
    #
    # - Description: (Required) An array of JSON objects containing the
    #   information for the patch baselines to include in your patch policy.
    #
    # `PatchBaselineUseDefault`
    #
    # - Description: (Optional) A boolean value that determines whether the
    #   selected patch baselines are all Amazon Web Services provided.
    #
    # `ConfigurationOptionsPatchOperation`
    #
    # - Description: (Optional) Determines whether target instances scan for
    #   available patches, or scan and install available patches. The valid
    #   values are `Scan` and `ScanAndInstall`. The default value for the
    #   parameter is `Scan`.
    #
    # `ConfigurationOptionsScanValue`
    #
    # - Description: (Optional) A cron expression that is used as the
    #   schedule for when instances scan for available patches.
    #
    # `ConfigurationOptionsInstallValue`
    #
    # - Description: (Optional) A cron expression that is used as the
    #   schedule for when instances install available patches.
    #
    # `ConfigurationOptionsScanNextInterval`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   instances should scan for available patches at the next cron
    #   interval. The default value is "`false`".
    #
    # `ConfigurationOptionsInstallNextInterval`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   instances should scan for available patches at the next cron
    #   interval. The default value is "`false`".
    #
    # `RebootOption`
    #
    # - Description: (Optional) Determines whether instances are rebooted
    #   after patches are installed. Valid values are `RebootIfNeeded` and
    #   `NoReboot`.
    #
    # `IsPolicyAttachAllowed`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   Quick Setup attaches policies to instances profiles already
    #   associated with the target instances. The default value is
    #   "`false`".
    #
    # `OutputLogEnableS3`
    #
    # - Description: (Optional) A boolean value that determines whether
    #   command output logs are sent to Amazon S3.
    #
    # `OutputS3Location`
    #
    # - Description: (Optional) A JSON string containing information about
    #   the Amazon S3 bucket where you want to store the output details of
    #   the request. `OutputS3BucketRegion` Description: (Optional) The
    #   Amazon Web Services Region where the Amazon S3 bucket you want
    #   Config to deliver command output to is located.
    #
    # `OutputS3BucketName`
    #
    # - Description: (Optional) The name of the Amazon S3 bucket you want
    #   Config to deliver command output to.
    #
    # `OutputS3KeyPrefix`
    #
    # - Description: (Optional) The key prefix you want to use in the custom
    #   Amazon S3 bucket.
    #
    # `TargetType`
    #
    # - Description: (Optional) Determines how instances are targeted for
    #   local account deployments. Don't specify a value for this parameter
    #   if you're deploying to OUs. The valid values are `*`, `InstanceIds`,
    #   `ResourceGroups`, and `Tags`. Use `*` to target all instances in the
    #   account.
    #
    # `TargetInstances`
    #
    # - Description: (Optional) A comma separated list of instance IDs. You
    #   must provide a value for this parameter if you specify `InstanceIds`
    #   for the `TargetType` parameter.
    #
    # `TargetTagKey`
    #
    # - Description: (Required) The tag key assigned to the instances you
    #   want to target. You must provide a value for this parameter if you
    #   specify `Tags` for the `TargetType` parameter.
    #
    # `TargetTagValue`
    #
    # - Description: (Required) The value of the tag key assigned to the
    #   instances you want to target. You must provide a value for this
    #   parameter if you specify `Tags` for the `TargetType` parameter.
    #
    # `ResourceGroupName`
    #
    # - Description: (Required) The name of the resource group associated
    #   with the instances you want to target. You must provide a value for
    #   this parameter if you specify `ResourceGroups` for the `TargetType`
    #   parameter.
    #
    # `TargetAccounts`
    #
    # - Description: (Optional) The ID of the Amazon Web Services account
    #   initiating the configuration deployment. You only need to provide a
    #   value for this parameter if you want to deploy the configuration
    #   locally. A value must be provided for either `TargetAccounts` or
    #   `TargetOrganizationalUnits`.
    #
    # `TargetOrganizationalUnits`
    #
    # - Description: (Optional) A comma separated list of organizational
    #   units (OUs) you want to deploy the configuration to.
    #
    # `TargetRegions`
    #
    # - Description: (Required) A comma separated list of Amazon Web
    #   Services Regions you want to deploy the configuration to.
    member parameters : ::Hash(::String, ::String), "Parameters", required: true

    # The version of the Quick Setup type to use.
    member type_version : ::String, "TypeVersion"

    # The name of the IAM role used to deploy local configurations.
    member local_deployment_execution_role_name : ::String, "LocalDeploymentExecutionRoleName"

    # The ARN of the IAM role used to administrate local configuration
    # deployments.
    member local_deployment_administration_role_arn : ::String, "LocalDeploymentAdministrationRoleArn"

    define_shape_methods
  end

  # A summarized definition of a Quick Setup configuration definition.
  class ConfigurationDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the configuration definition.
    member id : ::String, "Id"

    # The type of the Quick Setup configuration used by the configuration
    # definition.
    member type_ : ::String, "Type"

    # The version of the Quick Setup type used by the configuration
    # definition.
    member type_version : ::String, "TypeVersion"

    # The common parameters and values for the configuration definition.
    member first_class_parameters : ::Hash(::String, ::String), "FirstClassParameters"

    define_shape_methods
  end

  # A summary of a Quick Setup configuration manager.
  class ConfigurationManagerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Quick Setup configuration.
    member manager_arn : ::String, "ManagerArn", required: true

    # The description of the configuration.
    member description : ::String, "Description"

    # The name of the configuration
    member name : ::String, "Name"

    # Summaries of the state of the configuration manager. These summaries
    # include an aggregate of the statuses from the configuration definition
    # associated with the configuration manager. This includes deployment
    # statuses, association statuses, drift statuses, health checks, and
    # more.
    member status_summaries : ::Array(AWS::SSMQuickSetup::StatusSummary), "StatusSummaries"

    # A summary of the Quick Setup configuration definition.
    member configuration_definition_summaries : ::Array(AWS::SSMQuickSetup::ConfigurationDefinitionSummary), "ConfigurationDefinitionSummaries"

    define_shape_methods
  end

  # Details for a Quick Setup configuration.
  class ConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A service generated identifier for the configuration.
    member id : ::String, "Id"

    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn"

    # The ID of the configuration definition.
    member configuration_definition_id : ::String, "ConfigurationDefinitionId"

    # The type of the Quick Setup configuration.
    member type_ : ::String, "Type"

    # The version of the Quick Setup type used.
    member type_version : ::String, "TypeVersion"

    # The Amazon Web Services Region where the configuration was deployed.
    member region : ::String, "Region"

    # The ID of the Amazon Web Services account where the configuration was
    # deployed.
    member account : ::String, "Account"

    # The datetime stamp when the configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The common parameters and values for the configuration definition.
    member first_class_parameters : ::Hash(::String, ::String), "FirstClassParameters"

    # A summary of the state of the configuration manager. This includes
    # deployment statuses, association statuses, drift statuses, health
    # checks, and more.
    member status_summaries : ::Array(AWS::SSMQuickSetup::StatusSummary), "StatusSummaries"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another request is being processed. Wait a few minutes and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateConfigurationManagerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A name for the configuration manager.
    member name : ::String, "Name"

    # A description of the configuration manager.
    member description : ::String, "Description"

    # **Required.**
    # The definition of the Quick Setup configuration that the configuration
    # manager deploys.
    member configuration_definitions : ::Array(AWS::SSMQuickSetup::ConfigurationDefinitionInput), "ConfigurationDefinitions", required: true

    # Key-value pairs of metadata to assign to the configuration manager.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", configuration_definitions="
      @configuration_definitions.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateConfigurationManagerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the newly created configuration manager.
    member manager_arn : ::String, "ManagerArn", required: true

    define_shape_methods
  end

  class DeleteConfigurationManagerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the configuration manager.
    member manager_arn : ::String, "ManagerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagerArn"}

    define_shape_methods
  end

  # A key-value pair to filter results.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key for the filter.
    member key : ::String, "Key", required: true

    # **Required.**
    # The values for the filter keys.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  class GetConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A service generated identifier for the configuration.
    member configuration_id : ::String, "ConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationId"}

    define_shape_methods
  end

  class GetConfigurationManagerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagerArn"}

    define_shape_methods
  end

  class GetConfigurationManagerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn", required: true

    # The description of the configuration manager.
    member description : ::String, "Description"

    # The name of the configuration manager.
    member name : ::String, "Name"

    # The datetime stamp when the configuration manager was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The datetime stamp when the configuration manager was last updated.
    member last_modified_at : ::Time, "LastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A summary of the state of the configuration manager. This includes
    # deployment statuses, association statuses, drift statuses, health
    # checks, and more.
    member status_summaries : ::Array(AWS::SSMQuickSetup::StatusSummary), "StatusSummaries"

    # The configuration definitions association with the configuration
    # manager.
    member configuration_definitions : ::Array(AWS::SSMQuickSetup::ConfigurationDefinition), "ConfigurationDefinitions"

    # Key-value pairs of metadata to assign to the configuration manager.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " manager_arn="
      @manager_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", status_summaries="
      @status_summaries.inspect(io)
      io << ", configuration_definitions="
      @configuration_definitions.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A service generated identifier for the configuration.
    member id : ::String, "Id"

    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn"

    # The ID of the configuration definition.
    member configuration_definition_id : ::String, "ConfigurationDefinitionId"

    # The type of the Quick Setup configuration.
    member type_ : ::String, "Type"

    # The version of the Quick Setup type used.
    member type_version : ::String, "TypeVersion"

    # The ID of the Amazon Web Services account where the configuration was
    # deployed.
    member account : ::String, "Account"

    # The Amazon Web Services Region where the configuration was deployed.
    member region : ::String, "Region"

    # The datetime stamp when the configuration manager was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The datetime stamp when the configuration manager was last updated.
    member last_modified_at : ::Time, "LastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A summary of the state of the configuration manager. This includes
    # deployment statuses, association statuses, drift statuses, health
    # checks, and more.
    member status_summaries : ::Array(AWS::SSMQuickSetup::StatusSummary), "StatusSummaries"

    # The parameters for the configuration definition type.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  class GetServiceSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns details about the settings for Quick Setup in the requesting
    # Amazon Web Services account and Amazon Web Services Region.
    member service_settings : AWS::SSMQuickSetup::ServiceSettings, "ServiceSettings"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred on the server side.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListConfigurationManagersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to use when requesting a specific set of items from a list.
    member starting_token : ::String, "StartingToken"

    # Specifies the maximum number of configuration managers that are
    # returned by the request.
    member max_items : ::Int32, "MaxItems"

    # Filters the results returned by the request.
    member filters : ::Array(AWS::SSMQuickSetup::Filter), "Filters"

    define_shape_methods
  end

  class ListConfigurationManagersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration managers returned by the request.
    member configuration_managers_list : ::Array(AWS::SSMQuickSetup::ConfigurationManagerSummary), "ConfigurationManagersList"

    # The token to use when requesting the next set of configuration
    # managers. If there are no additional operations to return, the string
    # is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to use when requesting a specific set of items from a list.
    member starting_token : ::String, "StartingToken"

    # Specifies the maximum number of configurations that are returned by
    # the request.
    member max_items : ::Int32, "MaxItems"

    # Filters the results returned by the request.
    member filters : ::Array(AWS::SSMQuickSetup::Filter), "Filters"

    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn"

    # The ID of the configuration definition.
    member configuration_definition_id : ::String, "ConfigurationDefinitionId"

    define_shape_methods
  end

  class ListConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of configurations.
    member configurations_list : ::Array(AWS::SSMQuickSetup::ConfigurationSummary), "ConfigurationsList"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQuickSetupTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of Quick Setup types.
    member quick_setup_type_list : ::Array(AWS::SSMQuickSetup::QuickSetupTypeOutput), "QuickSetupTypeList"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource the tag is assigned to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key-value pairs of metadata assigned to the resource.
    member tags : ::Array(AWS::SSMQuickSetup::TagEntry), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the Quick Setup type.
  class QuickSetupTypeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Quick Setup configuration.
    member type_ : ::String, "Type"

    # The latest version number of the configuration.
    member latest_version : ::String, "LatestVersion"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource couldn't be found. Check the ID or name and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Settings configured for Quick Setup.
  class ServiceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM role used to enable Explorer.
    member explorer_enabling_role_arn : ::String, "ExplorerEnablingRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMQuickSetup::Status, Status,
    {Initializing, "INITIALIZING", ""},
    {Deploying, "DEPLOYING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Deleting, "DELETING", ""},
    {Stopping, "STOPPING", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {StopFailed, "STOP_FAILED", ""},
    {None, "NONE", ""},
  )

  # A summarized description of the status.
  class StatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of a status summary.
    member status_type : (AWS::SSMQuickSetup::StatusType | ::String), "StatusType", converter: AWS::SSMQuickSetup::Converters::StatusType, required: true

    # **Required.**
    # The datetime stamp when the status was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The current status.
    member status : (AWS::SSMQuickSetup::Status | ::String), "Status", converter: AWS::SSMQuickSetup::Converters::Status

    # When applicable, returns an informational message relevant to the
    # current status and status type of the status summary object. We don't
    # recommend implementing parsing logic around this value since the
    # messages returned can vary in format.
    member status_message : ::String, "StatusMessage"

    # Details about the status.
    member status_details : ::Hash(::String, ::String), "StatusDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMQuickSetup::StatusType, StatusType,
    {Deployment, "Deployment", ""},
    {AsyncExecutions, "AsyncExecutions", ""},
  )

  # Key-value pairs of metadata.
  class TagEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the tag.
    member key : ::String, "Key"

    # The value for the tag.
    member value : ::String, "Value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Key-value pairs of metadata to assign to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request or operation exceeds the maximum allowed request rate per
  # Amazon Web Services account and Amazon Web Services Region.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateConfigurationDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the configuration manager associated with the definition to
    # update.
    member manager_arn : ::String, "ManagerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagerArn"}

    # **Required.**
    # The ID of the configuration definition you want to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The version of the Quick Setup type to use.
    member type_version : ::String, "TypeVersion"

    # The parameters for the configuration definition type.
    member parameters : ::Hash(::String, ::String), "Parameters"

    # The name of the IAM role used to deploy local configurations.
    member local_deployment_execution_role_name : ::String, "LocalDeploymentExecutionRoleName"

    # The ARN of the IAM role used to administrate local configuration
    # deployments.
    member local_deployment_administration_role_arn : ::String, "LocalDeploymentAdministrationRoleArn"

    define_shape_methods
  end

  class UpdateConfigurationManagerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the configuration manager.
    member manager_arn : ::String, "ManagerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagerArn"}

    # A name for the configuration manager.
    member name : ::String, "Name"

    # A description of the configuration manager.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateServiceSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IAM role used to enable Explorer.
    member explorer_enabling_role_arn : ::String, "ExplorerEnablingRoleArn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is invalid. Verify the values provided for the request
  # parameters are accurate.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
