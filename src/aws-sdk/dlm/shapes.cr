require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DLM
  # **[Event-based policies only]** Specifies an action for an event-based
  # policy.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A descriptive name for the action.
    member name : ::String, "Name", required: true

    # **Required.**
    # The rule for copying shared snapshots across Regions.
    member cross_region_copy : ::Array(AWS::DLM::CrossRegionCopyAction), "CrossRegionCopy", required: true

    define_shape_methods
  end

  # **[Custom snapshot policies only]** Specifies information about the
  # archive storage tier retention period.
  class ArchiveRetainRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about retention period in the Amazon EBS Snapshots
    # Archive. For more information, see 			[Archive Amazon 				EBS
    # snapshots](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/snapshot-archive.html).
    member retention_archive_tier : AWS::DLM::RetentionArchiveTier, "RetentionArchiveTier", required: true

    define_shape_methods
  end

  # **[Custom snapshot policies only]** Specifies a snapshot archiving rule
  # for a schedule.
  class ArchiveRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the retention period for the snapshot archiving
    # rule.
    member retain_rule : AWS::DLM::ArchiveRetainRule, "RetainRule", required: true

    define_shape_methods
  end

  # **[MultiAvailabilityZone policies only]** Specifies the interval at
  # which the policy copies snapshots to the 			destination Regions.
  class CopyInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The interval between copies, in the unit that you specify for
    # `IntervalUnit`.
    member interval : ::Int32, "Interval", required: true

    # **Required.**
    # The unit of time for the copy interval.
    #
    # - `HOURS`; The interval is specified in hours.
    # - `DAYS`; The interval is specified in days.
    member interval_unit : (AWS::DLM::CopyIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::CopyIntervalUnitValues, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::CopyIntervalUnitValues, CopyIntervalUnitValues,
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
  )

  class CreateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used to run the
    # operations specified by 			the lifecycle policy.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # A description of the lifecycle policy. The characters ^[0-9A-Za-z
    # _-]+$ are 			supported.
    member description : ::String, "Description", required: true

    # **Required.**
    # The activation state of the lifecycle policy after creation.
    member state : (AWS::DLM::SettablePolicyStateValues | ::String), "State", converter: AWS::DLM::Converters::SettablePolicyStateValues, required: true

    # The configuration details of the lifecycle policy.
    #
    # **Important:**
    #
    # If you create a default policy, you can specify the request parameters
    # either in 				the request body, or in the PolicyDetails request
    # structure, but not both.
    #
    # If you create a MultiAvailabilityZone policy, specify the request
    # parameters in 				the request body. You can't use the PolicyDetails
    # request structure.
    member policy_details : AWS::DLM::PolicyDetails, "PolicyDetails"

    # The tags to apply to the lifecycle policy during creation.
    member tags : ::Hash(::String, ::String), "Tags"

    # **[Default policies only]** Specify the type of default policy to
    # create.
    #
    # - To create a default policy for EBS snapshots, that creates snapshots
    #   of all volumes in the Region that do not have recent backups,
    #   specify `VOLUME`.
    # - To create a default policy for EBS-backed AMIs, that creates
    #   EBS-backed AMIs from all instances in the Region that do not have
    #   recent backups, specify `INSTANCE`.
    member default_policy : (AWS::DLM::DefaultPolicyTypeValues | ::String), "DefaultPolicy", converter: AWS::DLM::Converters::DefaultPolicyTypeValues

    # Specifies the class of the lifecycle policy. A policy's class defines
    # its overall 			behavior, including target selection, cadence, and
    # retention. Currently, the only 			supported class is:
    #
    # - `MULTI_AVAILABILITY_ZONE_POLICY` - Creates a MultiAvailabilityZone
    #   policy that takes a snapshot of each Multi-AZ volume every 15
    #   minutes and retains only the most recent completed snapshot. If a
    #   snapshot takes longer than 15 minutes, the policy creates the next
    #   snapshot as soon as the previous one completes.
    #   MultiAvailabilityZone policies create EBS snapshots only. They do
    #   not create EBS-backed AMIs. You can create one MultiAvailabilityZone
    #   policy per Region.
    member policy_class : (AWS::DLM::PolicyClassValues | ::String), "PolicyClass", converter: AWS::DLM::Converters::PolicyClassValues

    # **[Default policies only]** Specifies how often the policy should run
    # and create snapshots or AMIs. 			The creation frequency can range from
    # 1 to 7 days. If you do not specify a value, the 			default is 1.
    #
    # Default: 1
    member create_interval : ::Int32, "CreateInterval"

    # **[Default policies only]** Specifies how long the policy should
    # retain snapshots or AMIs before 			deleting them. The retention period
    # can range from 2 to 14 days, but it must be greater 			than the
    # creation frequency to ensure that the policy retains at least 1
    # snapshot or 			AMI at any given time. If you do not specify a value,
    # the default is 7.
    #
    # Default: 7
    member retain_interval : ::Int32, "RetainInterval"

    # **[Default and MultiAvailabilityZone policies only]** Indicates
    # whether the policy should copy tags from the source resource 			to the
    # snapshot or AMI. If you do not specify a value, the default is
    # `false`.
    #
    # Default: false
    member copy_tags : ::Bool, "CopyTags"

    # **[Default policies only]** Defines the snapshot or AMI retention
    # behavior for the policy if the 			source volume or instance is
    # deleted, or if the policy enters the error, disabled, or 			deleted
    # state.
    #
    # By default (**ExtendDeletion=false**):
    #
    # - If a source resource is deleted, Amazon Data Lifecycle Manager will
    #   continue to delete previously created snapshots or AMIs, up to but
    #   not including the last one, based on the specified retention period.
    #   If you want Amazon Data Lifecycle Manager to delete all snapshots or
    #   AMIs, including the last one, specify `true`.
    # - If a policy enters the error, disabled, or deleted state, Amazon
    #   Data Lifecycle Manager stops deleting snapshots and AMIs. If you
    #   want Amazon Data Lifecycle Manager to continue deleting snapshots or
    #   AMIs, including the last one, if the policy enters one of these
    #   states, specify `true`.
    #
    # If you enable extended deletion (**ExtendDeletion=true**), 			you
    # override both default behaviors simultaneously.
    #
    # If you do not specify a value, the default is `false`.
    #
    # Default: false
    member extend_deletion : ::Bool, "ExtendDeletion"

    # **[Default policies only]** Specifies destination Regions for snapshot
    # or AMI copies. You can specify 			up to 3 destination Regions. If you
    # do not want to create cross-Region copies, omit this 			parameter.
    #
    # **[MultiAvailabilityZone policies only]** Use
    # `CrossRegionCopyConfiguration` instead.
    member cross_region_copy_targets : ::Array(AWS::DLM::CrossRegionCopyTarget), "CrossRegionCopyTargets"

    # **[MultiAvailabilityZone policies only]** Specifies cross-Region copy
    # settings for the policy. You can copy each 			snapshot to up to 3
    # destination Regions, at a minimum copy interval of 1 hour. If you
    # 			do not want to create cross-Region copies, omit this parameter.
    member cross_region_copy_configuration : AWS::DLM::CrossRegionCopyConfiguration, "CrossRegionCopyConfiguration"

    # **[Default and MultiAvailabilityZone policies only]** Specifies
    # exclusion parameters for volumes or instances for which you 			do not
    # want to create snapshots or AMIs. The policy will not create snapshots
    # or AMIs 			for target resources that match any of the specified
    # exclusion parameters.
    member exclusions : AWS::DLM::Exclusions, "Exclusions"

    define_shape_methods
  end

  class CreateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId"

    define_shape_methods
  end

  # **[Custom snapshot and AMI policies only]** Specifies when the policy
  # should create snapshots or AMIs.
  #
  # **Note:**
  #
  # - You must specify either **CronExpression**, or **Interval**,
  #   **IntervalUnit**, and **Times**.
  # - If you need to specify an
  #   [ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html)
  #   for the schedule, then you must specify a creation frequency of at
  #   least 28 days.
  class CreateRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **[Custom snapshot policies only]** Specifies the destination for
    # snapshots created by the policy. The 			allowed destinations depend on
    # the location of the targeted resources.
    #
    # - If the policy targets resources in a Region, then you must create
    #   snapshots in the same Region as the source resource.
    # - If the policy targets resources in a Local Zone, you can create
    #   snapshots in the same Local Zone or in its parent Region.
    # - If the policy targets resources on an Outpost, then you can create
    #   snapshots on the same Outpost or in its parent Region.
    #
    # Specify one of the following values:
    #
    # - To create snapshots in the same Region as the source resource,
    #   specify `CLOUD`.
    # - To create snapshots in the same Local Zone as the source resource,
    #   specify `LOCAL_ZONE`.
    # - To create snapshots on the same Outpost as the source resource,
    #   specify `OUTPOST_LOCAL`.
    #
    # Default: `CLOUD`
    member location : (AWS::DLM::LocationValues | ::String), "Location", converter: AWS::DLM::Converters::LocationValues

    # The interval between snapshots. The supported values are 1, 2, 3, 4,
    # 6, 8, 12, and 24.
    member interval : ::Int32, "Interval"

    # The interval unit.
    member interval_unit : (AWS::DLM::IntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::IntervalUnitValues

    # The time, in UTC, to start the operation. The supported format is
    # hh:mm.
    #
    # The operation occurs within a one-hour window following the specified
    # time. If you do 			not specify a time, Amazon Data Lifecycle Manager
    # selects a time within the next 24 hours.
    member times : ::Array(::String), "Times"

    # The schedule, as a Cron expression. The schedule interval must be
    # between 1 hour and 1 			year. For more information, see the [Cron and
    # rate
    # expressions](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-scheduled-rule-pattern.html)
    # 			in the *Amazon EventBridge User Guide*.
    member cron_expression : ::String, "CronExpression"

    # **[Custom snapshot policies that target instances only]** Specifies
    # pre and/or post scripts for a snapshot lifecycle policy 			that
    # targets instances. This is useful for creating application-consistent
    # snapshots, or for 			performing specific administrative tasks before
    # or after Amazon Data Lifecycle Manager initiates snapshot creation.
    #
    # For more information, see [Automating 				application-consistent
    # snapshots with pre and post
    # scripts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/automate-app-consistent-backups.html).
    member scripts : ::Array(AWS::DLM::Script), "Scripts"

    define_shape_methods
  end

  # **[Event-based policies only]** Specifies a cross-Region copy action for
  # event-based policies.
  #
  # **Note:**
  #
  # To specify a cross-Region copy rule for snapshot and AMI policies, use
  # 				[CrossRegionCopyRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_CrossRegionCopyRule.html).
  class CrossRegionCopyAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target Region.
    member target : ::String, "Target", required: true

    # **Required.**
    # The encryption settings for the copied snapshot.
    member encryption_configuration : AWS::DLM::EncryptionConfiguration, "EncryptionConfiguration", required: true

    member retain_rule : AWS::DLM::CrossRegionCopyRetainRule, "RetainRule"

    define_shape_methods
  end

  # **[MultiAvailabilityZone policies only]** Specifies the cross-Region
  # copy settings for a MultiAvailabilityZone 			policy, including the copy
  # interval and destination Regions.
  class CrossRegionCopyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies how often the policy copies snapshots to the destination
    # Regions. The first 			cross-Region copy is created after the first
    # snapshot of the volume completes in-region. 			After that, the policy
    # copies cross-Region at the specified interval, each time copying
    # 			the most recent completed snapshot of the volume.
    member copy_interval : AWS::DLM::CopyInterval, "CopyInterval"

    # The destination Regions for the snapshot copies, specified as a list
    # of 			`CrossRegionCopyTarget`. You can specify up to 3 destinations.
    # You can specify 			each Region only once, and you can't specify the
    # Region in which the policy is created.
    member destinations : ::Array(AWS::DLM::CrossRegionCopyTarget), "Destinations"

    define_shape_methods
  end

  # **[Custom AMI policies only]** Specifies an AMI deprecation rule for
  # cross-Region AMI copies created by an AMI policy.
  class CrossRegionCopyDeprecateRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The period after which to deprecate the cross-Region AMI copies. The
    # period must be less than or 			equal to the cross-Region AMI copy
    # retention period, and it can't be greater than 10 years. This is
    # 			equivalent to 120 months, 520 weeks, or 3650 days.
    member interval : ::Int32, "Interval"

    # The unit of time in which to measure the **Interval**. For example,
    # 			to deprecate a cross-Region AMI copy after 3 months, specify
    # `Interval=3` and 			`IntervalUnit=MONTHS`.
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  # Specifies a retention rule for cross-Region snapshot copies created by
  # snapshot or 			event-based policies, or cross-Region AMI copies created
  # by AMI policies. After the 			retention period expires, the cross-Region
  # copy is deleted.
  class CrossRegionCopyRetainRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time to retain a cross-Region snapshot or AMI copy. The
    # maximum is 100 years. 			This is equivalent to 1200 months, 5200
    # weeks, or 36500 days.
    member interval : ::Int32, "Interval"

    # The unit of time for time-based retention. For example, to retain a
    # cross-Region copy for 			3 months, specify `Interval=3` and
    # `IntervalUnit=MONTHS`.
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  # **[Custom snapshot and AMI policies only]** Specifies a cross-Region
  # copy rule for a snapshot and AMI policies.
  #
  # **Note:**
  #
  # To specify a cross-Region copy action for event-based polices, use
  # 				[CrossRegionCopyAction](https://docs.aws.amazon.com/dlm/latest/APIReference/API_CrossRegionCopyAction.html).
  class CrossRegionCopyRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Note:**
    #
    # Use this parameter for AMI policies only. For snapshot policies, use
    # 				**Target** instead. For snapshot policies 				created before the
    # **Target** parameter 				was introduced, this parameter indicates the
    # target Region for snapshot 				copies.
    #
    # **[Custom AMI policies only]** The target Region or the Amazon
    # Resource Name (ARN) of the target Outpost for the 			snapshot copies.
    member target_region : ::String, "TargetRegion"

    # **Note:**
    #
    # Use this parameter for snapshot policies only. For AMI policies, use
    # 				**TargetRegion** instead.
    #
    # **[Custom snapshot policies only]** The target Region or the Amazon
    # Resource Name (ARN) of the target Outpost for the 			snapshot copies.
    member target : ::String, "Target"

    # **Required.**
    # To encrypt a copy of an unencrypted snapshot if encryption by default
    # is not enabled, 			enable encryption using this parameter. Copies of
    # encrypted snapshots are encrypted, 			even if this parameter is false
    # or if encryption by default is not enabled.
    member encrypted : ::Bool, "Encrypted", required: true

    # The Amazon Resource Name (ARN) of the KMS key to use for EBS
    # encryption. If this 			parameter is not specified, the default KMS key
    # for the account is used.
    member cmk_arn : ::String, "CmkArn"

    # Indicates whether to copy all user-defined tags from the source
    # snapshot or AMI to the 			cross-Region copy.
    member copy_tags : ::Bool, "CopyTags"

    # The retention rule that indicates how long the cross-Region snapshot
    # or AMI copies are 			to be retained in the destination Region.
    member retain_rule : AWS::DLM::CrossRegionCopyRetainRule, "RetainRule"

    # **[Custom AMI policies only]** The AMI deprecation rule for
    # cross-Region AMI copies created by the rule.
    member deprecate_rule : AWS::DLM::CrossRegionCopyDeprecateRule, "DeprecateRule"

    define_shape_methods
  end

  # **[Default and MultiAvailabilityZone policies only]** Specifies a
  # destination Region for cross-Region copy actions.
  class CrossRegionCopyTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target Region, for example `us-east-1`.
    member target_region : ::String, "TargetRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::DefaultPoliciesTypeValues, DefaultPoliciesTypeValues,
    {Volume, "VOLUME", ""},
    {Instance, "INSTANCE", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DLM::DefaultPolicyTypeValues, DefaultPolicyTypeValues,
    {Volume, "VOLUME", ""},
    {Instance, "INSTANCE", ""},
  )

  class DeleteLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyId"}

    define_shape_methods
  end

  class DeleteLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **[Custom AMI policies only]** Specifies an AMI deprecation rule for
  # AMIs created by an AMI lifecycle policy.
  #
  # For age-based schedules, you must specify **Interval** and
  # 			**IntervalUnit**. For count-based schedules, you must specify
  # 			**Count**.
  class DeprecateRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the schedule has a count-based retention rule, this parameter
    # specifies the number of oldest 			AMIs to deprecate. The count must be
    # less than or equal to the schedule's retention count, and it 			can't
    # be greater than 1000.
    member count : ::Int32, "Count"

    # If the schedule has an age-based retention rule, this parameter
    # specifies the period after which 			to deprecate AMIs created by the
    # schedule. The period must be less than or equal to the schedule's
    # 			retention period, and it can't be greater than 10 years. This is
    # equivalent to 120 months, 520 			weeks, or 3650 days.
    member interval : ::Int32, "Interval"

    # The unit of time in which to measure the **Interval**.
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  # **[Event-based policies only]** Specifies the encryption settings for
  # cross-Region snapshot copies created by 			event-based policies.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # To encrypt a copy of an unencrypted snapshot when encryption by
    # default is not enabled, enable 			encryption using this parameter.
    # Copies of encrypted snapshots are encrypted, even if this 			parameter
    # is false or when encryption by default is not enabled.
    member encrypted : ::Bool, "Encrypted", required: true

    # The Amazon Resource Name (ARN) of the KMS key to use for EBS
    # encryption. If 			this parameter is not specified, the default KMS key
    # for the account is used.
    member cmk_arn : ::String, "CmkArn"

    define_shape_methods
  end

  # **[Event-based policies only]** Specifies an event that activates an
  # event-based policy.
  class EventParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event. Currently, only snapshot sharing events are
    # supported.
    member event_type : (AWS::DLM::EventTypeValues | ::String), "EventType", converter: AWS::DLM::Converters::EventTypeValues, required: true

    # **Required.**
    # The IDs of the Amazon Web Services accounts that can trigger policy by
    # sharing snapshots with your account. 			The policy only runs if one of
    # the specified Amazon Web Services accounts shares a snapshot with your
    # account.
    member snapshot_owner : ::Array(::String), "SnapshotOwner", required: true

    # **Required.**
    # The snapshot description that can trigger the policy. The description
    # pattern is specified using 			a regular expression. The policy runs
    # only if a snapshot with a description that matches the 			specified
    # pattern is shared with your account.
    #
    # For example, specifying `^.*Created for policy:
    # policy-1234567890abcdef0.*$` 			configures the policy to run only if
    # snapshots created by policy `policy-1234567890abcdef0` 			are shared
    # with your account.
    member description_regex : ::String, "DescriptionRegex", required: true

    define_shape_methods
  end

  # **[Event-based policies only]** Specifies an event that activates an
  # event-based policy.
  class EventSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the event. Currently only managed Amazon EventBridge
    # (formerly known as Amazon CloudWatch) events are supported.
    member type_ : (AWS::DLM::EventSourceValues | ::String), "Type", converter: AWS::DLM::Converters::EventSourceValues, required: true

    # Information about the event.
    member parameters : AWS::DLM::EventParameters, "Parameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::EventSourceValues, EventSourceValues,
    {ManagedCwe, "MANAGED_CWE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DLM::EventTypeValues, EventTypeValues,
    {ShareSnapshot, "shareSnapshot", ""},
  )

  # **[Default and MultiAvailabilityZone policies only]** Specifies
  # exclusion parameters for volumes or instances for which you 			do not
  # want to create snapshots or AMIs. The policy will not create snapshots
  # or AMIs 			for target resources that match any of the specified
  # exclusion parameters.
  class Exclusions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **[Default and MultiAvailabilityZone policies for EBS snapshots
    # only]** Indicates whether to exclude volumes that are attached to
    # 			instances as the boot volume. If you exclude boot volumes, only
    # volumes attached as data 			(non-boot) volumes will be backed up by
    # the policy. To exclude boot volumes, specify 			`true`.
    member exclude_boot_volumes : ::Bool, "ExcludeBootVolumes"

    # **[Default and MultiAvailabilityZone policies for EBS snapshots
    # only]** Specifies the volume types to exclude. Volumes of the
    # specified 			types will not be targeted by the policy.
    member exclude_volume_types : ::Array(::String), "ExcludeVolumeTypes"

    # **[Default and MultiAvailabilityZone policies only]** Specifies the
    # tags of the volumes or instances to exclude. 			Resources that have
    # any of the specified tags are not targeted by the policy.
    member exclude_tags : ::Array(AWS::DLM::Tag), "ExcludeTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::ExecutionHandlerServiceValues, ExecutionHandlerServiceValues,
    {AwsSystemsManager, "AWS_SYSTEMS_MANAGER", ""},
  )

  # **[Custom snapshot policies only]** Specifies a rule for enabling fast
  # snapshot restore for snapshots created by 			snapshot policies. You can
  # enable fast snapshot restore based on either a count or a 			time
  # interval.
  class FastRestoreRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of snapshots to be enabled with fast snapshot restore.
    member count : ::Int32, "Count"

    # The amount of time to enable fast snapshot restore. The maximum is 100
    # years. This is 			equivalent to 1200 months, 5200 weeks, or 36500
    # days.
    member interval : ::Int32, "Interval"

    # The unit of time for enabling fast snapshot restore.
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    # The Availability Zones in which to enable fast snapshot restore.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The Availability Zone Ids in which to enable fast snapshot restore.
    member availability_zone_ids : ::Array(::String), "AvailabilityZoneIds"

    define_shape_methods
  end

  class GetLifecyclePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifiers of the data lifecycle policies.
    member policy_ids : ::Array(::String), "PolicyIds", ignore_serialize: true, http: {location: :query, wire: "policyIds", list: true}

    # The activation state.
    member state : (AWS::DLM::GettablePolicyStateValues | ::String), "State", converter: AWS::DLM::Converters::GettablePolicyStateValues, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The resource type.
    member resource_types : ::Array((AWS::DLM::ResourceTypeValues | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::DLM::Converters::ResourceTypeValues), ignore_serialize: true, http: {location: :query, wire: "resourceTypes", list: true}

    # The target tag for a policy.
    #
    # Tags are strings in the format `key=value`.
    member target_tags : ::Array(::String), "TargetTags", ignore_serialize: true, http: {location: :query, wire: "targetTags", list: true}

    # The tags to add to objects created by the policy.
    #
    # Tags are strings in the format `key=value`.
    #
    # These user-defined tags are added in addition to the Amazon Web
    # Services-added lifecycle tags.
    member tags_to_add : ::Array(::String), "TagsToAdd", ignore_serialize: true, http: {location: :query, wire: "tagsToAdd", list: true}

    # **[Default policies only]** Specifies the type of default policy to
    # get. Specify one of the following:
    #
    # - `VOLUME` - To get only the default policy for EBS snapshots
    # - `INSTANCE` - To get only the default policy for EBS-backed AMIs
    # - `ALL` - To get all default policies
    member default_policy_type : (AWS::DLM::DefaultPoliciesTypeValues | ::String), "DefaultPolicyType", converter: AWS::DLM::Converters::DefaultPoliciesTypeValues, ignore_serialize: true, http: {location: :query, wire: "defaultPolicyType"}

    # Specifies the class of policies to get. A policy's class defines its
    # overall behavior, 			including target selection, cadence, and
    # retention. Currently, the only supported value is:
    #
    # - `MULTI_AVAILABILITY_ZONE_POLICY` - To get only the
    #   MultiAvailabilityZone policy.
    member policy_class : (AWS::DLM::PolicyClassValues | ::String), "PolicyClass", converter: AWS::DLM::Converters::PolicyClassValues, ignore_serialize: true, http: {location: :query, wire: "policyClass"}

    define_shape_methods
  end

  class GetLifecyclePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about the lifecycle policies.
    member policies : ::Array(AWS::DLM::LifecyclePolicySummary), "Policies"

    define_shape_methods
  end

  class GetLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyId"}

    define_shape_methods
  end

  class GetLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about the lifecycle policy.
    member policy : AWS::DLM::LifecyclePolicy, "Policy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::GettablePolicyStateValues, GettablePolicyStateValues,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Error, "ERROR", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The service failed in an unexpected way.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::IntervalUnitValues, IntervalUnitValues,
    {Hours, "HOURS", ""},
  )

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # The request omitted one or more required parameters.
    member required_parameters : ::Array(::String), "RequiredParameters"

    # The request included parameters that cannot be provided together.
    member mutually_exclusive_parameters : ::Array(::String), "MutuallyExclusiveParameters"

    define_shape_methods
  end

  # Bad request. The request is missing required parameters or has invalid
  # 			parameters.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a lifecycle policy.
  class LifecyclePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId"

    # The description of the lifecycle policy.
    member description : ::String, "Description"

    # The activation state of the lifecycle policy.
    member state : (AWS::DLM::GettablePolicyStateValues | ::String), "State", converter: AWS::DLM::Converters::GettablePolicyStateValues

    # The description of the status.
    member status_message : ::String, "StatusMessage"

    # The Amazon Resource Name (ARN) of the IAM role used to run the
    # operations specified by 			the lifecycle policy.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The local date and time when the lifecycle policy was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::DateTimeStringConverter

    # The local date and time when the lifecycle policy was last modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::DateTimeStringConverter

    # The configuration of the lifecycle policy
    member policy_details : AWS::DLM::PolicyDetails, "PolicyDetails"

    # The tags.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "PolicyArn"

    # Indicates whether the policy is a default lifecycle policy or a custom
    # 			lifecycle policy.
    #
    # - `true` - the policy is a default policy.
    # - `false` - the policy is a custom policy or a MultiAvailabilityZone
    #   policy.
    member default_policy : ::Bool, "DefaultPolicy"

    # The class of the lifecycle policy. Returned only for policies that
    # have a class. 			Currently, the only value returned is
    # `MULTI_AVAILABILITY_ZONE_POLICY`.
    member policy_class : (AWS::DLM::PolicyClassValues | ::String), "PolicyClass", converter: AWS::DLM::Converters::PolicyClassValues

    define_shape_methods
  end

  # Summary information about a lifecycle policy.
  class LifecyclePolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId"

    # The description of the lifecycle policy.
    member description : ::String, "Description"

    # The activation state of the lifecycle policy.
    member state : (AWS::DLM::GettablePolicyStateValues | ::String), "State", converter: AWS::DLM::Converters::GettablePolicyStateValues

    # The tags.
    member tags : ::Hash(::String, ::String), "Tags"

    # The type of policy. `EBS_SNAPSHOT_MANAGEMENT` indicates that the
    # policy 			manages the lifecycle of Amazon EBS snapshots.
    # `IMAGE_MANAGEMENT` 			indicates that the policy manages the lifecycle
    # of EBS-backed AMIs. 			`EVENT_BASED_POLICY` indicates that the policy
    # automates cross-account 			snapshot copies for snapshots that are
    # shared with your account.
    member policy_type : (AWS::DLM::PolicyTypeValues | ::String), "PolicyType", converter: AWS::DLM::Converters::PolicyTypeValues

    # **[Default policies only]** The type of default policy. Values
    # include:
    #
    # - `VOLUME` - Default policy for EBS snapshots
    # - `INSTANCE` - Default policy for EBS-backed AMIs
    member default_policy : ::Bool, "DefaultPolicy"

    # The class of the lifecycle policy. Returned only for policies that
    # have a class. 			Currently, the only value returned is
    # `MULTI_AVAILABILITY_ZONE_POLICY`.
    member policy_class : (AWS::DLM::PolicyClassValues | ::String), "PolicyClass", converter: AWS::DLM::Converters::PolicyClassValues

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # Value is the type of resource for which a limit was exceeded.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request failed because a limit was exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::LocationValues, LocationValues,
    {Cloud, "CLOUD", ""},
    {OutpostLocal, "OUTPOST_LOCAL", ""},
    {LocalZone, "LOCAL_ZONE", ""},
  )

  # **[Custom snapshot and AMI policies only]** Specifies optional
  # parameters for snapshot and AMI policies. The 			set of valid parameters
  # depends on the combination of policy type and target resource 			type.
  #
  # If you choose to exclude boot volumes and you specify tags that
  # consequently exclude 			all of the additional data volumes attached to
  # an instance, then Amazon Data Lifecycle Manager will not create 			any
  # snapshots for the affected instance, and it will emit a
  # `SnapshotsCreateFailed` 			Amazon CloudWatch metric. For more
  # information, see [Monitor your policies 				using Amazon
  # CloudWatch](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/monitor-dlm-cw-metrics.html).
  class Parameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **[Custom snapshot policies that target instances only]** Indicates
    # whether to exclude the root volume from multi-volume 			snapshot sets.
    # The default is `false`. If you specify `true`, 			then the root
    # volumes attached to targeted instances will be excluded from the
    # multi-volume 			snapshot sets created by the policy.
    member exclude_boot_volume : ::Bool, "ExcludeBootVolume"

    # **[Custom AMI policies only]** Indicates whether targeted instances
    # are rebooted when the lifecycle policy 			runs. `true` indicates that
    # targeted instances are not rebooted when the policy 			runs. `false`
    # indicates that target instances are rebooted when the policy runs.
    # 			The default is `true` (instances are not rebooted).
    member no_reboot : ::Bool, "NoReboot"

    # **[Custom snapshot policies that target instances only]** The tags
    # used to identify data (non-root) volumes to exclude from
    # 			multi-volume snapshot sets.
    #
    # If you create a snapshot lifecycle policy that targets instances and
    # you specify tags for 			this parameter, then data volumes with the
    # specified tags that are attached to targeted 			instances will be
    # excluded from the multi-volume snapshot sets created by the policy.
    member exclude_data_volume_tags : ::Array(AWS::DLM::Tag), "ExcludeDataVolumeTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::PolicyClassValues, PolicyClassValues,
    {MultiAvailabilityZonePolicy, "MULTI_AVAILABILITY_ZONE_POLICY", ""},
  )

  # Specifies the configuration of a lifecycle policy.
  class PolicyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of policy. Specify `EBS_SNAPSHOT_MANAGEMENT` 			to create a
    # lifecycle policy that manages the lifecycle of Amazon EBS snapshots.
    # Specify `IMAGE_MANAGEMENT` 			to create a lifecycle policy that
    # manages the lifecycle of EBS-backed AMIs. Specify `EVENT_BASED_POLICY`
    # 			to create an event-based policy that performs specific actions when
    # a defined event occurs in your Amazon Web Services account.
    #
    # The default is `EBS_SNAPSHOT_MANAGEMENT`.
    member policy_type : (AWS::DLM::PolicyTypeValues | ::String), "PolicyType", converter: AWS::DLM::Converters::PolicyTypeValues

    # **[Custom snapshot policies only]** The target resource type for
    # snapshot and AMI lifecycle policies. Use `VOLUME`to 			create
    # snapshots of individual volumes or use `INSTANCE` to create
    # multi-volume 			snapshots from the volumes for an instance.
    member resource_types : ::Array((AWS::DLM::ResourceTypeValues | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::DLM::Converters::ResourceTypeValues)

    # **[Custom snapshot and AMI policies only]** The location of the
    # resources to backup.
    #
    # - If the source resources are located in a Region, specify `CLOUD`. In
    #   this case, the policy targets all resources of the specified type
    #   with matching target tags across all Availability Zones in the
    #   Region.
    # - **[Custom snapshot policies only]** If the source resources are
    #   located in a Local Zone, specify `LOCAL_ZONE`. In this case, the
    #   policy targets all resources of the specified type with matching
    #   target tags across all Local Zones in the Region.
    # - If the source resources are located on an Outpost in your account,
    #   specify `OUTPOST`. In this case, the policy targets all resources of
    #   the specified type with matching target tags across all of the
    #   Outposts in your account.
    member resource_locations : ::Array((AWS::DLM::ResourceLocationValues | ::String)), "ResourceLocations", converter: ::JSON::ArrayConverter(AWS::DLM::Converters::ResourceLocationValues)

    # **[Custom snapshot and AMI policies only]** The single tag that
    # identifies targeted resources for this policy.
    member target_tags : ::Array(AWS::DLM::Tag), "TargetTags"

    # **[Custom snapshot and AMI policies only]** The schedules of
    # policy-defined actions for snapshot and AMI lifecycle policies. A
    # policy 			can have up to four schedules—one mandatory schedule and
    # up to three optional schedules.
    member schedules : ::Array(AWS::DLM::Schedule), "Schedules"

    # **[Custom snapshot and AMI policies only]** A set of optional
    # parameters for snapshot and AMI lifecycle policies.
    #
    # **Note:**
    #
    # If you are modifying a policy that was created or previously modified
    # using the Amazon 				Data Lifecycle Manager console, then you must
    # include this parameter and specify either 				the default values or
    # the new values that you require. You can't omit this parameter or
    # 				set its values to null.
    member parameters : AWS::DLM::Parameters, "Parameters"

    # **[Event-based policies only]** The event that activates the
    # event-based policy.
    member event_source : AWS::DLM::EventSource, "EventSource"

    # **[Event-based policies only]** The actions to be performed when the
    # event-based policy is activated. You can specify 			only one action
    # per policy.
    member actions : ::Array(AWS::DLM::Action), "Actions"

    # The type of policy to create. Specify one of the following:
    #
    # - `SIMPLIFIED` To create a default or MultiAvailabilityZone policy.
    # - `STANDARD` To create a custom policy.
    member policy_language : (AWS::DLM::PolicyLanguageValues | ::String), "PolicyLanguage", converter: AWS::DLM::Converters::PolicyLanguageValues

    # **[Default policies only]** Specify the type of default policy to
    # create.
    #
    # - To create a default policy for EBS snapshots, that creates snapshots
    #   of all volumes in the Region that do not have recent backups,
    #   specify `VOLUME`.
    # - To create a default policy for EBS-backed AMIs, that creates
    #   EBS-backed AMIs from all instances in the Region that do not have
    #   recent backups, specify `INSTANCE`.
    #
    # **[MultiAvailabilityZone policies only]** For MultiAvailabilityZone
    # policies, this value is always `VOLUME`.
    member resource_type : (AWS::DLM::ResourceTypeValues | ::String), "ResourceType", converter: AWS::DLM::Converters::ResourceTypeValues

    # **[Default policies only]** Specifies how often the policy should run
    # and create snapshots or AMIs. 			The creation frequency can range from
    # 1 to 7 days. If you do not specify a value, the 			default is 1.
    #
    # Default: 1
    member create_interval : ::Int32, "CreateInterval"

    # **[Default policies only]** Specifies how long the policy should
    # retain snapshots or AMIs before 			deleting them. The retention period
    # can range from 2 to 14 days, but it must be greater 			than the
    # creation frequency to ensure that the policy retains at least 1
    # snapshot or 			AMI at any given time. If you do not specify a value,
    # the default is 7.
    #
    # Default: 7
    member retain_interval : ::Int32, "RetainInterval"

    # **[Default and MultiAvailabilityZone policies only]** Indicates
    # whether the policy should copy tags from the source resource 			to the
    # snapshot or AMI. If you do not specify a value, the default is
    # `false`.
    #
    # Default: false
    member copy_tags : ::Bool, "CopyTags"

    # **[Default policies only]** Specifies destination Regions for snapshot
    # or AMI copies. You can specify 			up to 3 destination Regions. If you
    # do not want to create cross-Region copies, omit this 			parameter.
    #
    # **[MultiAvailabilityZone policies only]** Use
    # `CrossRegionCopyConfiguration` instead.
    member cross_region_copy_targets : ::Array(AWS::DLM::CrossRegionCopyTarget), "CrossRegionCopyTargets"

    # **[MultiAvailabilityZone policies only]** Specifies the cross-Region
    # copy settings for the policy, including the copy 			interval and
    # destination Regions.
    member cross_region_copy_configuration : AWS::DLM::CrossRegionCopyConfiguration, "CrossRegionCopyConfiguration"

    # **[Default policies only]** Defines the snapshot or AMI retention
    # behavior for the policy if the 			source volume or instance is
    # deleted, or if the policy enters the error, disabled, or 			deleted
    # state.
    #
    # By default (**ExtendDeletion=false**):
    #
    # - If a source resource is deleted, Amazon Data Lifecycle Manager will
    #   continue to delete previously created snapshots or AMIs, up to but
    #   not including the last one, based on the specified retention period.
    #   If you want Amazon Data Lifecycle Manager to delete all snapshots or
    #   AMIs, including the last one, specify `true`.
    # - If a policy enters the error, disabled, or deleted state, Amazon
    #   Data Lifecycle Manager stops deleting snapshots and AMIs. If you
    #   want Amazon Data Lifecycle Manager to continue deleting snapshots or
    #   AMIs, including the last one, if the policy enters one of these
    #   states, specify `true`.
    #
    # If you enable extended deletion (**ExtendDeletion=true**), 			you
    # override both default behaviors simultaneously.
    #
    # If you do not specify a value, the default is `false`.
    #
    # Default: false
    member extend_deletion : ::Bool, "ExtendDeletion"

    # **[Default and MultiAvailabilityZone policies only]** Specifies
    # exclusion parameters for volumes or instances for which you 			do not
    # want to create snapshots or AMIs. The policy will not create snapshots
    # or AMIs 			for target resources that match any of the specified
    # exclusion parameters.
    member exclusions : AWS::DLM::Exclusions, "Exclusions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::PolicyLanguageValues, PolicyLanguageValues,
    {Simplified, "SIMPLIFIED", ""},
    {Standard, "STANDARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DLM::PolicyTypeValues, PolicyTypeValues,
    {EbsSnapshotManagement, "EBS_SNAPSHOT_MANAGEMENT", ""},
    {ImageManagement, "IMAGE_MANAGEMENT", ""},
    {EventBasedPolicy, "EVENT_BASED_POLICY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DLM::ResourceLocationValues, ResourceLocationValues,
    {Cloud, "CLOUD", ""},
    {Outpost, "OUTPOST", ""},
    {LocalZone, "LOCAL_ZONE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    # Value is the type of resource that was not found.
    member resource_type : ::String, "ResourceType"

    # Value is a list of resource IDs that were not found.
    member resource_ids : ::Array(::String), "ResourceIds"

    define_shape_methods
  end

  # A requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::ResourceTypeValues, ResourceTypeValues,
    {Volume, "VOLUME", ""},
    {Instance, "INSTANCE", ""},
  )

  # **[Custom snapshot and AMI policies only]** Specifies a retention rule
  # for snapshots created by snapshot policies, or for AMIs 			created by
  # AMI policies.
  #
  # **Note:**
  #
  # For snapshot policies that have an
  # [ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html),
  # this retention rule 				applies to standard tier retention. When the
  # retention threshold is met, snapshots 				are moved from the standard to
  # the archive tier.
  #
  # For snapshot policies that do not have an **ArchiveRule**, snapshots
  # 				are permanently deleted when this retention threshold is met.
  #
  # You can retain snapshots based on either a count or a time interval.
  #
  # - **Count-based retention** You must specify **Count**. If you specify
  #   an
  #   [ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html)
  #   for the schedule, then you can specify a retention count of `0` to
  #   archive snapshots immediately after creation. If you specify a
  #   [FastRestoreRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_FastRestoreRule.html),
  #   [ShareRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ShareRule.html),
  #   or a
  #   [CrossRegionCopyRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_CrossRegionCopyRule.html),
  #   then you must specify a retention count of `1` or more.
  # - **Age-based retention** You must specify **Interval** and
  #   **IntervalUnit**. If you specify an
  #   [ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html)
  #   for the schedule, then you can specify a retention interval of `0`
  #   days to archive snapshots immediately after creation. If you specify a
  #   [FastRestoreRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_FastRestoreRule.html),
  #   [ShareRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ShareRule.html),
  #   or a
  #   [CrossRegionCopyRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_CrossRegionCopyRule.html),
  #   then you must specify a retention interval of `1` day or more.
  class RetainRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of snapshots to retain for each volume, up to a maximum of
    # 1000. For example if you want to 			retain a maximum of three
    # snapshots, specify `3`. When the fourth snapshot is created, the
    # 			oldest retained snapshot is deleted, or it is moved to the archive
    # tier if you have specified an
    # 			[ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html).
    member count : ::Int32, "Count"

    # The amount of time to retain each snapshot. The maximum is 100 years.
    # This is 			equivalent to 1200 months, 5200 weeks, or 36500 days.
    member interval : ::Int32, "Interval"

    # The unit of time for time-based retention. For example, to retain
    # snapshots for 3 months, specify 			`Interval=3` and
    # `IntervalUnit=MONTHS`. Once the snapshot has been retained for 			3
    # months, it is deleted, or it is moved to the archive tier if you have
    # specified an
    # 			[ArchiveRule](https://docs.aws.amazon.com/dlm/latest/APIReference/API_ArchiveRule.html).
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  # **[Custom snapshot policies only]** Describes the retention rule for
  # archived snapshots. Once the archive 			retention threshold is met, the
  # snapshots are permanently deleted from the archive tier.
  #
  # **Note:**
  #
  # The archive retention rule must retain snapshots in the archive tier for
  # a minimum 				of 90 days.
  #
  # For **count-based schedules**, you must specify **Count**. For
  # **age-based 				schedules**, you must specify **Interval** and
  # 				**IntervalUnit**.
  #
  # For more information about using snapshot archiving, see [Considerations
  # for 			snapshot lifecycle
  # policies](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/snapshot-ami-policy.html#dlm-archive).
  class RetentionArchiveTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of snapshots to retain in the archive storage tier
    # for each volume. 			The count must ensure that each snapshot remains
    # in the archive tier for at least 		90 days. For example, if the
    # schedule creates snapshots every 30 days, you must specify a 		count
    # of 3 or more to ensure that each snapshot is archived for at least 90
    # days.
    member count : ::Int32, "Count"

    # Specifies the period of time to retain snapshots in the archive tier.
    # After this period 			expires, the snapshot is permanently deleted.
    member interval : ::Int32, "Interval"

    # The unit of time in which to measure the **Interval**. For 			example,
    # to retain a snapshots in the archive tier for 6 months, specify
    # `Interval=6` 			and `IntervalUnit=MONTHS`.
    member interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "IntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::RetentionIntervalUnitValues, RetentionIntervalUnitValues,
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )

  # **[Custom snapshot and AMI policies only]** Specifies a schedule for a
  # snapshot or AMI lifecycle policy.
  class Schedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the schedule.
    member name : ::String, "Name"

    # Copy all user-defined tags on a source volume to snapshots of the
    # volume created by 			this policy.
    member copy_tags : ::Bool, "CopyTags"

    # The tags to apply to policy-created resources. These user-defined tags
    # are in addition 			to the Amazon Web Services-added lifecycle tags.
    member tags_to_add : ::Array(AWS::DLM::Tag), "TagsToAdd"

    # **[AMI policies and snapshot policies that target instances only]**
    # 			A collection of key/value pairs with values determined dynamically
    # when the policy is 			executed. Keys may be any valid Amazon EC2 tag
    # key. Values must be in one of the two 			following formats:
    # `$(instance-id)` or `$(timestamp)`. Variable 			tags are only valid
    # for EBS Snapshot Management – Instance policies.
    member variable_tags : ::Array(AWS::DLM::Tag), "VariableTags"

    # The creation rule.
    member create_rule : AWS::DLM::CreateRule, "CreateRule"

    # The retention rule for snapshots or AMIs created by the policy.
    member retain_rule : AWS::DLM::RetainRule, "RetainRule"

    # **[Custom snapshot policies only]** The rule for enabling fast
    # snapshot restore.
    member fast_restore_rule : AWS::DLM::FastRestoreRule, "FastRestoreRule"

    # Specifies a rule for copying snapshots or AMIs across Regions.
    #
    # **Note:**
    #
    # You can't specify cross-Region copy rules for policies that create
    # snapshots on an 				Outpost or in a Local Zone. If the policy creates
    # snapshots in a Region, then snapshots 				can be copied to up to three
    # Regions or Outposts.
    member cross_region_copy_rules : ::Array(AWS::DLM::CrossRegionCopyRule), "CrossRegionCopyRules"

    # **[Custom snapshot policies only]** The rule for sharing snapshots
    # with other Amazon Web Services accounts.
    member share_rules : ::Array(AWS::DLM::ShareRule), "ShareRules"

    # **[Custom AMI policies only]** The AMI deprecation rule for the
    # schedule.
    member deprecate_rule : AWS::DLM::DeprecateRule, "DeprecateRule"

    # **[Custom snapshot policies that target volumes only]** The snapshot
    # archiving rule for the schedule. When you specify an archiving
    # 			rule, snapshots are automatically moved from the standard tier to
    # the archive tier once the schedule's 			retention threshold is met.
    # Snapshots are then retained in the archive tier for the archive
    # retention 			period that you specify.
    #
    # For more information about using snapshot archiving, see
    # [Considerations for 				snapshot lifecycle
    # policies](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/snapshot-ami-policy.html#dlm-archive).
    member archive_rule : AWS::DLM::ArchiveRule, "ArchiveRule"

    define_shape_methods
  end

  # **[Custom snapshot policies that target instances only]** Information
  # about pre and/or post scripts for a 			snapshot lifecycle policy that
  # targets instances. For more information, see 			[Automating
  # application-consistent snapshots with pre and post
  # scripts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/automate-app-consistent-backups.html).
  class Script
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicate which scripts Amazon Data Lifecycle Manager should run on
    # target instances. Pre scripts 			run before Amazon Data Lifecycle
    # Manager initiates snapshot creation. Post scripts run after Amazon
    # Data Lifecycle Manager 			initiates snapshot creation.
    #
    # - To run a pre script only, specify `PRE`. In this case, Amazon Data
    #   Lifecycle Manager calls the SSM document with the `pre-script`
    #   parameter before initiating snapshot creation.
    # - To run a post script only, specify `POST`. In this case, Amazon Data
    #   Lifecycle Manager calls the SSM document with the `post-script`
    #   parameter after initiating snapshot creation.
    # - To run both pre and post scripts, specify both `PRE` and `POST`. In
    #   this case, Amazon Data Lifecycle Manager calls the SSM document with
    #   the `pre-script` parameter before initiating snapshot creation, and
    #   then it calls the SSM document again with the `post-script`
    #   parameter after initiating snapshot creation.
    #
    # If you are automating VSS Backups, omit this parameter.
    #
    # Default: PRE and POST
    member stages : ::Array((AWS::DLM::StageValues | ::String)), "Stages", converter: ::JSON::ArrayConverter(AWS::DLM::Converters::StageValues)

    # Indicates the service used to execute the pre and/or post scripts.
    #
    # - If you are using custom SSM documents or automating
    #   application-consistent snapshots of SAP HANA workloads, specify
    #   `AWS_SYSTEMS_MANAGER`.
    # - If you are automating VSS Backups, omit this parameter.
    #
    # Default: AWS_SYSTEMS_MANAGER
    member execution_handler_service : (AWS::DLM::ExecutionHandlerServiceValues | ::String), "ExecutionHandlerService", converter: AWS::DLM::Converters::ExecutionHandlerServiceValues

    # **Required.**
    # The SSM document that includes the pre and/or post scripts to run.
    #
    # - If you are automating VSS backups, specify `AWS_VSS_BACKUP`. In this
    #   case, Amazon Data Lifecycle Manager automatically uses the
    #   `AWSEC2-CreateVssSnapshot` SSM document.
    # - If you are automating application-consistent snapshots for SAP HANA
    #   workloads, specify
    #   `AWSSystemsManagerSAP-CreateDLMSnapshotForSAPHANA`.
    # - If you are using a custom SSM document that you own, specify either
    #   the name or ARN of the SSM document. If you are using a custom SSM
    #   document that is shared with you, specify the ARN of the SSM
    #   document.
    member execution_handler : ::String, "ExecutionHandler", required: true

    # Indicates whether Amazon Data Lifecycle Manager should default to
    # crash-consistent snapshots if the 			pre script fails.
    #
    # - To default to crash consistent snapshot if the pre script fails,
    #   specify `true`.
    # - To skip the instance for snapshot creation if the pre script fails,
    #   specify `false`.
    #
    # This parameter is supported only if you run a pre script. If you run a
    # post 			script only, omit this parameter.
    #
    # Default: true
    member execute_operation_on_script_failure : ::Bool, "ExecuteOperationOnScriptFailure"

    # Specifies a timeout period, in seconds, after which Amazon Data
    # Lifecycle Manager fails the script 			run attempt if it has not
    # completed. If a script does not complete within its 			timeout period,
    # Amazon Data Lifecycle Manager fails the attempt. The timeout period
    # applies to the pre 			and post scripts individually.
    #
    # If you are automating VSS Backups, omit this parameter.
    #
    # Default: 10
    member execution_timeout : ::Int32, "ExecutionTimeout"

    # Specifies the number of times Amazon Data Lifecycle Manager should
    # retry scripts that fail.
    #
    # - If the pre script fails, Amazon Data Lifecycle Manager retries the
    #   entire snapshot creation process, including running the pre and post
    #   scripts.
    # - If the post script fails, Amazon Data Lifecycle Manager retries the
    #   post script only; in this case, the pre script will have completed
    #   and the snapshot might have been created.
    #
    # If you do not want Amazon Data Lifecycle Manager to retry failed
    # scripts, specify `0`.
    #
    # Default: 0
    member maximum_retry_count : ::Int32, "MaximumRetryCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::SettablePolicyStateValues, SettablePolicyStateValues,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # **[Custom snapshot policies only]** Specifies a rule for sharing
  # snapshots across Amazon Web Services accounts.
  class ShareRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the Amazon Web Services accounts with which to share the
    # snapshots.
    member target_accounts : ::Array(::String), "TargetAccounts", required: true

    # The period after which snapshots that are shared with other Amazon Web
    # Services accounts are automatically unshared.
    member unshare_interval : ::Int32, "UnshareInterval"

    # The unit of time for the automatic unsharing interval.
    member unshare_interval_unit : (AWS::DLM::RetentionIntervalUnitValues | ::String), "UnshareIntervalUnit", converter: AWS::DLM::Converters::RetentionIntervalUnitValues

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DLM::StageValues, StageValues,
    {Pre, "PRE", ""},
    {Post, "POST", ""},
  )

  # Specifies a tag for a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # One or more tags.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the lifecycle policy.
    member policy_id : ::String, "PolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyId"}

    # The Amazon Resource Name (ARN) of the IAM role used to run the
    # operations specified by 			the lifecycle policy.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The desired activation state of the lifecycle policy after creation.
    member state : (AWS::DLM::SettablePolicyStateValues | ::String), "State", converter: AWS::DLM::Converters::SettablePolicyStateValues

    # A description of the lifecycle policy.
    member description : ::String, "Description"

    # The configuration of the lifecycle policy. You cannot update the
    # policy type or the 			resource type.
    member policy_details : AWS::DLM::PolicyDetails, "PolicyDetails"

    # **[Default policies only]** Specifies how often the policy should run
    # and create snapshots or AMIs. 			The creation frequency can range from
    # 1 to 7 days.
    member create_interval : ::Int32, "CreateInterval"

    # **[Default policies only]** Specifies how long the policy should
    # retain snapshots or AMIs before 			deleting them. The retention period
    # can range from 2 to 14 days, but it must be greater 			than the
    # creation frequency to ensure that the policy retains at least 1
    # snapshot or 			AMI at any given time.
    member retain_interval : ::Int32, "RetainInterval"

    # **[Default and MultiAvailabilityZone policies only]** Indicates
    # whether the policy should copy tags from the source resource 			to the
    # snapshot or AMI.
    member copy_tags : ::Bool, "CopyTags"

    # **[Default policies only]** Defines the snapshot or AMI retention
    # behavior for the policy if the 			source volume or instance is
    # deleted, or if the policy enters the error, disabled, or 			deleted
    # state.
    #
    # By default (**ExtendDeletion=false**):
    #
    # - If a source resource is deleted, Amazon Data Lifecycle Manager will
    #   continue to delete previously created snapshots or AMIs, up to but
    #   not including the last one, based on the specified retention period.
    #   If you want Amazon Data Lifecycle Manager to delete all snapshots or
    #   AMIs, including the last one, specify `true`.
    # - If a policy enters the error, disabled, or deleted state, Amazon
    #   Data Lifecycle Manager stops deleting snapshots and AMIs. If you
    #   want Amazon Data Lifecycle Manager to continue deleting snapshots or
    #   AMIs, including the last one, if the policy enters one of these
    #   states, specify `true`.
    #
    # If you enable extended deletion (**ExtendDeletion=true**), 			you
    # override both default behaviors simultaneously.
    #
    # Default: false
    member extend_deletion : ::Bool, "ExtendDeletion"

    # **[Default policies only]** Specifies destination Regions for snapshot
    # or AMI copies. You can specify 			up to 3 destination Regions. If you
    # do not want to create cross-Region copies, omit this 			parameter.
    #
    # **[MultiAvailabilityZone policies only]** Use
    # `CrossRegionCopyConfiguration` instead.
    member cross_region_copy_targets : ::Array(AWS::DLM::CrossRegionCopyTarget), "CrossRegionCopyTargets"

    # **[MultiAvailabilityZone policies only]** Specifies a new
    # `CrossRegionCopyConfiguration` for the policy. 			The value you
    # specify replaces the existing `CrossRegionCopyConfiguration` 			on the
    # policy. To stop creating cross-Region copies, specify an empty
    # configuration 			(`{}`). To leave the existing configuration
    # unchanged, omit this parameter.
    member cross_region_copy_configuration : AWS::DLM::CrossRegionCopyConfiguration, "CrossRegionCopyConfiguration"

    # **[Default and MultiAvailabilityZone policies only]** Specifies
    # exclusion parameters for volumes or instances for which you 			do not
    # want to create snapshots or AMIs. The policy will not create snapshots
    # or AMIs 			for target resources that match any of the specified
    # exclusion parameters.
    member exclusions : AWS::DLM::Exclusions, "Exclusions"

    define_shape_methods
  end

  class UpdateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
