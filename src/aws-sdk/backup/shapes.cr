require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Backup
  ::AWS::Core.define_aws_enum(::AWS::Backup::AccessPointStatus, AccessPointStatus,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Disassociated, "DISASSOCIATED", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {Expired, "EXPIRED", ""},
    {Failed, "FAILED", ""},
  )

  # The backup options for each resource type.
  class AdvancedBackupSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies an object containing resource type and backup options. The
    # only supported resource type is Amazon EC2 instances with Windows
    # Volume Shadow Copy Service (VSS). For a CloudFormation example, see
    # the [sample CloudFormation template to enable Windows
    # VSS](https://docs.aws.amazon.com/aws-backup/latest/devguide/integrate-cloudformation-with-aws-backup.html)
    # in the *Backup User Guide*.
    #
    # Valid values: `EC2`.
    member resource_type : ::String, "ResourceType"

    # Specifies the backup option for a selected resource. This option is
    # available for Windows VSS backup jobs and S3 backups.
    #
    # Valid values:
    #
    # Set to `"WindowsVSS":"enabled"` to enable the `WindowsVSS` backup
    # option and create a Windows VSS backup.
    #
    # Set to `"WindowsVSS":"disabled"` to create a regular backup. The
    # `WindowsVSS` option is not enabled by default.
    #
    # For S3 backups, set to `"BackupACLs":"disabled"` to exclude ACLs from
    # the backup, or `"BackupObjectTags":"disabled"` to exclude object tags
    # from the backup. By default, both ACLs and object tags are included in
    # S3 backups.
    #
    # If you specify an invalid option, you get an
    # `InvalidParameterValueException` exception.
    #
    # For more information about Windows VSS backups, see [Creating a
    # VSS-Enabled Windows
    # Backup](https://docs.aws.amazon.com/aws-backup/latest/devguide/windows-backups.html).
    member backup_options : ::Hash(::String, ::String), "BackupOptions"

    define_shape_methods
  end

  # Contains aggregated scan results across multiple scan operations,
  # providing a summary of scan status and findings.
  class AggregatedScanResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value indicating whether any of the aggregated scans failed.
    member failed_scan : ::Bool, "FailedScan"

    # An array of findings discovered across all aggregated scans.
    member findings : ::Array((AWS::Backup::ScanFinding | ::String)), "Findings", converter: ::JSON::ArrayConverter(AWS::Backup::Converters::ScanFinding)

    # The timestamp when the aggregated scan result was last computed, in
    # Unix format and Coordinated Universal Time (UTC).
    member last_computed : ::Time, "LastComputed", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::AggregationPeriod, AggregationPeriod,
    {OneDay, "ONE_DAY", ""},
    {SevenDays, "SEVEN_DAYS", ""},
    {FourteenDays, "FOURTEEN_DAYS", ""},
  )

  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member creator_request_id : ::String, "CreatorRequestId"

    member arn : ::String, "Arn"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # The required resource already exists.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  class AssociateBackupVaultMpaApprovalTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the backup vault to associate with the MPA approval team.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the MPA approval team to associate
    # with the backup vault.
    member mpa_approval_team_arn : ::String, "MpaApprovalTeamArn", required: true

    # A comment provided by the requester explaining the association
    # request.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", mpa_approval_team_arn="
      @mpa_approval_team_arn.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains detailed information about a backup job.
  class BackupJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID that owns the backup job.
    member account_id : ::String, "AccountId"

    # Uniquely identifies a request to Backup to back up a resource.
    member backup_job_id : ::String, "BackupJobId"

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The type of backup vault where the recovery point is stored. Valid
    # values are `BACKUP_VAULT` for standard backup vaults,
    # `LOGICALLY_AIR_GAPPED_BACKUP_VAULT` for logically air-gapped vaults,
    # and `LOCAL_BACKUP_VAULT` for local backup vaults on a backup
    # appliance.
    member vault_type : ::String, "VaultType"

    # The lock state of the backup vault. For logically air-gapped vaults,
    # this indicates whether the vault is locked in compliance mode. Valid
    # values include `LOCKED` and `UNLOCKED`.
    member vault_lock_state : ::String, "VaultLockState"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    member recovery_point_lifecycle : AWS::Backup::Lifecycle, "RecoveryPointLifecycle"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # backup. This can be a customer-managed key or an Amazon Web Services
    # managed key, depending on the vault configuration.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A boolean value indicating whether the backup is encrypted. All
    # backups in Backup are encrypted, but this field indicates the
    # encryption status for transparency.
    member is_encrypted : ::Bool, "IsEncrypted", default: false

    # An ARN that uniquely identifies a resource. The format of the ARN
    # depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The date and time a backup job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a job to create a backup job is completed, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The current state of a backup job.
    member state : (AWS::Backup::BackupJobState | ::String), "State", converter: AWS::Backup::Converters::BackupJobState

    # A detailed message explaining the status of the job to back up a
    # resource.
    member status_message : ::String, "StatusMessage"

    # Contains an estimated percentage complete of a job at the time the job
    # status was queried.
    member percent_done : ::String, "PercentDone"

    # The size, in bytes, of a backup (recovery point).
    #
    # This value can render differently depending on the resource type as
    # Backup pulls in data information from other Amazon Web Services
    # services. For example, the value returned may show a value of `0`,
    # which may differ from the anticipated value.
    #
    # The expected behavior for values by resource type are described as
    # follows:
    #
    # - Amazon Aurora, Amazon DocumentDB, and Amazon Neptune do not have
    #   this value populate from the operation `GetBackupJobStatus`.
    # - For Amazon DynamoDB with advanced features, this value refers to the
    #   size of the recovery point (backup).
    # - Amazon EC2 and Amazon EBS show volume size (provisioned storage)
    #   returned as part of this value. Amazon EBS does not return backup
    #   size information; snapshot size will have the same value as the
    #   original resource that was backed up.
    # - For Amazon EFS, this value refers to the delta bytes transferred
    #   during a backup.
    # - For Amazon EKS, this value refers to the size of your nested EKS
    #   recovery point.
    # - Amazon FSx does not populate this value from the operation
    #   `GetBackupJobStatus` for FSx file systems.
    # - An Amazon RDS instance will show as `0`.
    # - For virtual machines running VMware, this value is passed to Backup
    #   through an asynchronous workflow, which can mean this displayed
    #   value can under-represent the actual backup size.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # Specifies the IAM role ARN used to create the target recovery point.
    # IAM roles other than the default role must include either `AWSBackup`
    # or `AwsBackup` in the role name. For example,
    # `arn:aws:iam::123456789012:role/AWSBackupRDSAccess`. Role names
    # without those strings lack permissions to perform backup jobs.
    member iam_role_arn : ::String, "IamRoleArn"

    # Contains identifying information about the creation of a backup job,
    # including the `BackupPlanArn`, `BackupPlanId`, `BackupPlanVersion`,
    # and `BackupRuleId` of the backup plan used to create it.
    member created_by : AWS::Backup::RecoveryPointCreator, "CreatedBy"

    # The date and time a job to back up resources is expected to be
    # completed, in Unix format and Coordinated Universal Time (UTC). The
    # value of `ExpectedCompletionDate` is accurate to milliseconds. For
    # example, the value 1516925490.087 represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member expected_completion_date : ::Time, "ExpectedCompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time in Unix format and Coordinated Universal Time (UTC)
    # when a backup job must be started before it is canceled. The value is
    # calculated by adding the start window to the scheduled time. So if the
    # scheduled time were 6:00 PM and the start window is 2 hours, the
    # `StartBy` time would be 8:00 PM on the date specified. The value of
    # `StartBy` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_by : ::Time, "StartBy", converter: AWS::JSON::EpochSecondsConverter

    # The type of Amazon Web Services resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database. For Windows Volume
    # Shadow Copy Service (VSS) backups, the only supported resource type is
    # Amazon EC2.
    member resource_type : ::String, "ResourceType"

    # The size in bytes transferred to a backup vault at the time that the
    # job status was queried.
    member bytes_transferred : ::Int64, "BytesTransferred"

    # Specifies the backup option for a selected resource. This option is
    # only available for Windows Volume Shadow Copy Service (VSS) backup
    # jobs.
    #
    # Valid values: Set to `"WindowsVSS":"enabled"` to enable the
    # `WindowsVSS` backup option and create a Windows VSS backup. Set to
    # `"WindowsVSS":"disabled"` to create a regular backup. If you specify
    # an invalid option, you get an `InvalidParameterValueException`
    # exception.
    member backup_options : ::Hash(::String, ::String), "BackupOptions"

    # Represents the type of backup for a backup job.
    member backup_type : ::String, "BackupType"

    # This uniquely identifies a request to Backup to back up a resource.
    # The return will be the parent (composite) job ID.
    member parent_job_id : ::String, "ParentJobId"

    # This is a boolean value indicating this is a parent (composite) backup
    # job.
    member is_parent : ::Bool, "IsParent", default: false

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # The date on which the backup job was initiated.
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # This parameter is the job count for the specified message category.
    #
    # Example strings may include `AccessDenied`, `SUCCESS`,
    # `AGGREGATE_ALL`, and `INVALIDPARAMETERS`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member message_category : ::String, "MessageCategory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::BackupJobState, BackupJobState,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Aborting, "ABORTING", ""},
    {Aborted, "ABORTED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
    {Partial, "PARTIAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::BackupJobStatus, BackupJobStatus,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Aborting, "ABORTING", ""},
    {Aborted, "ABORTED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
    {Partial, "PARTIAL", ""},
    {AggregateAll, "AGGREGATE_ALL", ""},
    {Any, "ANY", ""},
  )

  # This is a summary of jobs created or running within the most recent 14
  # days.
  #
  # The returned summary may contain the following: Region, Account, State,
  # RestourceType, MessageCategory, StartTime, EndTime, and Count of
  # included jobs.
  class BackupJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Regions within the job summary.
    member region : ::String, "Region"

    # The account ID that owns the jobs within the summary.
    member account_id : ::String, "AccountId"

    # This value is job count for jobs with the specified state.
    member state : (AWS::Backup::BackupJobStatus | ::String), "State", converter: AWS::Backup::Converters::BackupJobStatus

    # This value is the job count for the specified resource type. The
    # request `GetSupportedResourceTypes` returns strings for supported
    # resource types.
    member resource_type : ::String, "ResourceType"

    # This parameter is the job count for the specified message category.
    #
    # Example strings include `AccessDenied`, `Success`, and
    # `InvalidParameters`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member message_category : ::String, "MessageCategory"

    # The value as a number of jobs in a job summary.
    member count : ::Int32, "Count", default: 0

    # The value of time in number format of a job start time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The value of time in number format of a job end time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains an optional backup plan display name and an array of
  # `BackupRule` objects, each of which specifies a backup rule. Each rule
  # in a backup plan is a separate scheduled task and can back up a
  # different selection of Amazon Web Services resources.
  class BackupPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display name of a backup plan. Must contain only alphanumeric or
    # '-_.' special characters.
    #
    # If this is set in the console, it can contain 1 to 50 characters; if
    # this is set through CLI or API, it can contain 1 to 200 characters.
    member backup_plan_name : ::String, "BackupPlanName", required: true

    # **Required.**
    # An array of `BackupRule` objects, each of which specifies a scheduled
    # task that is used to back up a selection of resources.
    member rules : ::Array(AWS::Backup::BackupRule), "Rules", required: true

    # Contains a list of `BackupOptions` for each resource type.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    # Contains your scanning configuration for the backup plan and includes
    # the Malware scanner, your selected resources, and scanner role.
    member scan_settings : ::Array(AWS::Backup::ScanSetting), "ScanSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan_name="
      @backup_plan_name.inspect(io)
      io << ", rules="
      io << "[REDACTED]"
      io << ", advanced_backup_settings="
      @advanced_backup_settings.inspect(io)
      io << ", scan_settings="
      @scan_settings.inspect(io)
      io << ">"
    end
  end

  # Contains an optional backup plan display name and an array of
  # `BackupRule` objects, each of which specifies a backup rule. Each rule
  # in a backup plan is a separate scheduled task.
  class BackupPlanInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name of a backup plan. Must contain 1 to 50 alphanumeric
    # or '-_.' characters.
    member backup_plan_name : ::String, "BackupPlanName", required: true

    # **Required.**
    # An array of `BackupRule` objects, each of which specifies a scheduled
    # task that is used to back up a selection of resources.
    member rules : ::Array(AWS::Backup::BackupRuleInput), "Rules", required: true

    # Specifies a list of `BackupOptions` for each resource type. These
    # settings are only available for Windows Volume Shadow Copy Service
    # (VSS) backup jobs.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    # Contains your scanning configuration for the backup rule and includes
    # the malware scanner, and scan mode of either full or incremental.
    member scan_settings : ::Array(AWS::Backup::ScanSetting), "ScanSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan_name="
      @backup_plan_name.inspect(io)
      io << ", rules="
      io << "[REDACTED]"
      io << ", advanced_backup_settings="
      @advanced_backup_settings.inspect(io)
      io << ", scan_settings="
      @scan_settings.inspect(io)
      io << ">"
    end
  end

  # An object specifying metadata associated with a backup plan template.
  class BackupPlanTemplatesListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a stored backup plan template.
    member backup_plan_template_id : ::String, "BackupPlanTemplateId"

    # The optional display name of a backup plan template.
    member backup_plan_template_name : ::String, "BackupPlanTemplateName"

    define_shape_methods
  end

  # Contains metadata about a backup plan.
  class BackupPlansListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # The date and time a resource backup plan is created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a backup plan is deleted, in Unix format and
    # Coordinated Universal Time (UTC). The value of `DeletionDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member deletion_date : ::Time, "DeletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version IDs cannot be edited.
    member version_id : ::String, "VersionId"

    # The display name of a saved backup plan.
    member backup_plan_name : ::String, "BackupPlanName"

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # The last time this backup plan was run. A date and time, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `LastExecutionDate` is accurate to milliseconds. For example, the
    # value 1516925490.087 represents Friday, January 26, 2018 12:11:30.087
    # AM.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # Contains a list of `BackupOptions` for a resource type.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    define_shape_methods
  end

  # Specifies a scheduled task used to back up a selection of resources.
  class BackupRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A display name for a backup rule. Must contain 1 to 50 alphanumeric or
    # '-_.' characters.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member target_backup_vault_name : ::String, "TargetBackupVaultName", required: true

    # The ARN of a logically air-gapped vault. ARN must be in the same
    # account and Region. If provided, supported fully managed resources
    # back up directly to logically air-gapped vault, while other supported
    # resources create a temporary (billable) snapshot in backup vault, then
    # copy it to logically air-gapped vault. Unsupported resources only back
    # up to the specified backup vault.
    member target_logically_air_gapped_backup_vault_arn : ::String, "TargetLogicallyAirGappedBackupVaultArn"

    # A cron expression in UTC specifying when Backup initiates a backup
    # job. When no CRON expression is provided, Backup will use the default
    # expression `cron(0 5 ? * * *)`.
    #
    # For more information about Amazon Web Services cron expressions, see
    # [Schedule Expressions for
    # Rules](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html)
    # in the *Amazon CloudWatch Events User Guide*.
    #
    # Two examples of Amazon Web Services cron expressions are `15 * ? * *
    # *` (take a backup every hour at 15 minutes past the hour) and `0 12 *
    # * ? *` (take a backup every day at 12 noon UTC).
    #
    # For a table of examples, click the preceding link and scroll down the
    # page.
    member schedule_expression : ::String, "ScheduleExpression"

    # A value in minutes after a backup is scheduled before a job will be
    # canceled if it doesn't start successfully. This value is optional. If
    # this value is included, it must be at least 60 minutes to avoid
    # errors.
    #
    # During the start window, the backup job status remains in `CREATED`
    # status until it has successfully begun or until the start window time
    # has run out. If within the start window time Backup receives an error
    # that allows the job to be retried, Backup will automatically retry to
    # begin the job at least every 10 minutes until the backup successfully
    # begins (the job status changes to `RUNNING`) or until the job status
    # changes to `EXPIRED` (which is expected to occur when the start window
    # time is over).
    member start_window_minutes : ::Int64, "StartWindowMinutes"

    # A value in minutes after a backup job is successfully started before
    # it must be completed or it will be canceled by Backup. This value is
    # optional.
    member completion_window_minutes : ::Int64, "CompletionWindowMinutes"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # The tags that are assigned to resources that are associated with this
    # rule when restored from backup.
    member recovery_point_tags : ::Hash(::String, ::String), "RecoveryPointTags"

    # Uniquely identifies a rule that is used to schedule the backup of a
    # selection of resources.
    member rule_id : ::String, "RuleId"

    # An array of `CopyAction` objects, which contains the details of the
    # copy operation.
    member copy_actions : ::Array(AWS::Backup::CopyAction), "CopyActions"

    # Specifies whether Backup creates continuous backups. True causes
    # Backup to create continuous backups capable of point-in-time restore
    # (PITR). False (or not specified) causes Backup to create snapshot
    # backups.
    member enable_continuous_backup : ::Bool, "EnableContinuousBackup"

    # The timezone in which the schedule expression is set. By default,
    # ScheduleExpressions are in UTC. You can modify this to a specified
    # timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # IndexActions is an array you use to specify how backup data should be
    # indexed.
    #
    # eEach BackupRule can have 0 or 1 IndexAction, as each backup can have
    # up to one index associated with it.
    #
    # Within the array is ResourceType. Only one will be accepted for each
    # BackupRule.
    member index_actions : ::Array(AWS::Backup::IndexAction), "IndexActions"

    # Contains your scanning configuration for the backup rule and includes
    # the malware scanner, and scan mode of either full or incremental.
    member scan_actions : ::Array(AWS::Backup::ScanAction), "ScanActions"

    # Contains the backup settings for resources that you register with a
    # backup appliance. These settings apply only to registered resources,
    # which always back up to the local backup vault of their appliance. For
    # other resources, Backup ignores this setting.
    member local_backup_configuration : AWS::Backup::LocalBackupConfiguration, "LocalBackupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_name="
      @rule_name.inspect(io)
      io << ", target_backup_vault_name="
      @target_backup_vault_name.inspect(io)
      io << ", target_logically_air_gapped_backup_vault_arn="
      @target_logically_air_gapped_backup_vault_arn.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", start_window_minutes="
      @start_window_minutes.inspect(io)
      io << ", completion_window_minutes="
      @completion_window_minutes.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", recovery_point_tags="
      io << "[REDACTED]"
      io << ", rule_id="
      @rule_id.inspect(io)
      io << ", copy_actions="
      @copy_actions.inspect(io)
      io << ", enable_continuous_backup="
      @enable_continuous_backup.inspect(io)
      io << ", schedule_expression_timezone="
      @schedule_expression_timezone.inspect(io)
      io << ", index_actions="
      @index_actions.inspect(io)
      io << ", scan_actions="
      @scan_actions.inspect(io)
      io << ", local_backup_configuration="
      @local_backup_configuration.inspect(io)
      io << ">"
    end
  end

  # Specifies a scheduled task used to back up a selection of resources.
  class BackupRuleInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A display name for a backup rule. Must contain 1 to 50 alphanumeric or
    # '-_.' characters.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member target_backup_vault_name : ::String, "TargetBackupVaultName", required: true

    # The ARN of a logically air-gapped vault. ARN must be in the same
    # account and Region. If provided, supported fully managed resources
    # back up directly to logically air-gapped vault, while other supported
    # resources create a temporary (billable) snapshot in backup vault, then
    # copy it to logically air-gapped vault. Unsupported resources only back
    # up to the specified backup vault.
    member target_logically_air_gapped_backup_vault_arn : ::String, "TargetLogicallyAirGappedBackupVaultArn"

    # A CRON expression in UTC specifying when Backup initiates a backup
    # job. When no CRON expression is provided, Backup will use the default
    # expression `cron(0 5 ? * * *)`.
    member schedule_expression : ::String, "ScheduleExpression"

    # A value in minutes after a backup is scheduled before a job will be
    # canceled if it doesn't start successfully. This value is optional. If
    # this value is included, it must be at least 60 minutes to avoid
    # errors.
    #
    # This parameter has a maximum value of 100 years (52,560,000 minutes).
    #
    # During the start window, the backup job status remains in `CREATED`
    # status until it has successfully begun or until the start window time
    # has run out. If within the start window time Backup receives an error
    # that allows the job to be retried, Backup will automatically retry to
    # begin the job at least every 10 minutes until the backup successfully
    # begins (the job status changes to `RUNNING`) or until the job status
    # changes to `EXPIRED` (which is expected to occur when the start window
    # time is over).
    member start_window_minutes : ::Int64, "StartWindowMinutes"

    # A value in minutes after a backup job is successfully started before
    # it must be completed or it will be canceled by Backup. This value is
    # optional.
    member completion_window_minutes : ::Int64, "CompletionWindowMinutes"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup will transition and expire
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold storage.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    #
    # This parameter has a maximum value of 100 years (36,500 days).
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # The tags to assign to the resources.
    member recovery_point_tags : ::Hash(::String, ::String), "RecoveryPointTags"

    # An array of `CopyAction` objects, which contains the details of the
    # copy operation.
    member copy_actions : ::Array(AWS::Backup::CopyAction), "CopyActions"

    # Specifies whether Backup creates continuous backups. True causes
    # Backup to create continuous backups capable of point-in-time restore
    # (PITR). False (or not specified) causes Backup to create snapshot
    # backups.
    member enable_continuous_backup : ::Bool, "EnableContinuousBackup"

    # The timezone in which the schedule expression is set. By default,
    # ScheduleExpressions are in UTC. You can modify this to a specified
    # timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # There can up to one IndexAction in each BackupRule, as each backup can
    # have 0 or 1 backup index associated with it.
    #
    # Within the array is ResourceTypes. Only 1 resource type will be
    # accepted for each BackupRule. Valid values:
    #
    # - `EBS` for Amazon Elastic Block Store
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    member index_actions : ::Array(AWS::Backup::IndexAction), "IndexActions"

    # Contains your scanning configuration for the backup rule and includes
    # the malware scanner, and scan mode of either full or incremental.
    member scan_actions : ::Array(AWS::Backup::ScanAction), "ScanActions"

    # Contains the backup settings for resources that you register with a
    # backup appliance. These settings apply only to registered resources,
    # which always back up to the local backup vault of their appliance. For
    # other resources, Backup ignores this setting.
    #
    # If you don't specify this setting, local backups are copied to the
    # target backup vault of the rule and are retained in the local backup
    # vault for the number of days in the rule's `Lifecycle`. For snapshot
    # backups, Backup also deletes a local backup earlier if a newer backup
    # of the same resource exists in the local backup vault and the copy to
    # the target backup vault has completed successfully.
    member local_backup_configuration : AWS::Backup::LocalBackupConfiguration, "LocalBackupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_name="
      @rule_name.inspect(io)
      io << ", target_backup_vault_name="
      @target_backup_vault_name.inspect(io)
      io << ", target_logically_air_gapped_backup_vault_arn="
      @target_logically_air_gapped_backup_vault_arn.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", start_window_minutes="
      @start_window_minutes.inspect(io)
      io << ", completion_window_minutes="
      @completion_window_minutes.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", recovery_point_tags="
      io << "[REDACTED]"
      io << ", copy_actions="
      @copy_actions.inspect(io)
      io << ", enable_continuous_backup="
      @enable_continuous_backup.inspect(io)
      io << ", schedule_expression_timezone="
      @schedule_expression_timezone.inspect(io)
      io << ", index_actions="
      @index_actions.inspect(io)
      io << ", scan_actions="
      @scan_actions.inspect(io)
      io << ", local_backup_configuration="
      @local_backup_configuration.inspect(io)
      io << ">"
    end
  end

  # Used to specify a set of resources to a backup plan.
  #
  # We recommend that you specify conditions, tags, or resources to include
  # or exclude. Otherwise, Backup attempts to select all supported and
  # opted-in storage resources, which could have unintended cost
  # implications.
  #
  # For more information, see [Assigning resources
  # programmatically](https://docs.aws.amazon.com/aws-backup/latest/devguide/assigning-resources.html#assigning-resources-json).
  class BackupSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name of a resource selection document. Must contain 1 to
    # 50 alphanumeric or '-_.' characters.
    member selection_name : ::String, "SelectionName", required: true

    # **Required.**
    # The ARN of the IAM role that Backup uses to authenticate when backing
    # up the target resource; for example,
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # The Amazon Resource Names (ARNs) of the resources to assign to a
    # backup plan. The maximum number of ARNs is 500 without wildcards, or
    # 30 ARNs with wildcards.
    #
    # If you need to assign many resources to a backup plan, consider a
    # different resource selection strategy, such as assigning all resources
    # of a resource type or refining your resource selection using tags.
    #
    # If you specify multiple ARNs, the resources much match any of the ARNs
    # (OR logic).
    #
    # **Note:**
    #
    # When using wildcards in ARN patterns for backup selections, the
    # asterisk (*) must appear at the end of the ARN string (prefix
    # pattern). For example, `arn:aws:s3:::my-bucket-*` is valid, but
    # `arn:aws:s3:::*-logs` is not supported.
    member resources : ::Array(::String), "Resources"

    # The conditions that you define to assign resources to your backup
    # plans using tags. For example, `"StringEquals": { "ConditionKey":
    # "backup", "ConditionValue": "daily"}`.
    #
    # `ListOfTags` supports only `StringEquals`. Condition operators are
    # case sensitive.
    #
    # If you specify multiple conditions, the resources much match any of
    # the conditions (OR logic).
    member list_of_tags : ::Array(AWS::Backup::Condition), "ListOfTags"

    # The Amazon Resource Names (ARNs) of the resources to exclude from a
    # backup plan. The maximum number of ARNs is 500 without wildcards, or
    # 30 ARNs with wildcards.
    #
    # If you need to exclude many resources from a backup plan, consider a
    # different resource selection strategy, such as assigning only one or a
    # few resource types or refining your resource selection using tags.
    member not_resources : ::Array(::String), "NotResources"

    # The conditions that you define to assign resources to your backup
    # plans using tags. For example, `"StringEquals": { "ConditionKey":
    # "aws:ResourceTag/backup", "ConditionValue": "daily" }`.
    #
    # `Conditions` supports `StringEquals`, `StringLike`, `StringNotEquals`,
    # and `StringNotLike`. Condition operators are case sensitive.
    #
    # If you specify multiple conditions, the resources much match all
    # conditions (AND logic).
    member conditions : AWS::Backup::Conditions, "Conditions"

    define_shape_methods
  end

  # Contains metadata about a `BackupSelection` object.
  class BackupSelectionsListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a request to assign a set of resources to a backup
    # plan.
    member selection_id : ::String, "SelectionId"

    # The display name of a resource selection document.
    member selection_name : ::String, "SelectionName"

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # The date and time a backup plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # Specifies the IAM role Amazon Resource Name (ARN) to create the target
    # recovery point; for example,
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::BackupVaultEvent, BackupVaultEvent,
    {BackupJobStarted, "BACKUP_JOB_STARTED", ""},
    {BackupJobCompleted, "BACKUP_JOB_COMPLETED", ""},
    {BackupJobSuccessful, "BACKUP_JOB_SUCCESSFUL", ""},
    {BackupJobFailed, "BACKUP_JOB_FAILED", ""},
    {BackupJobExpired, "BACKUP_JOB_EXPIRED", ""},
    {RestoreJobStarted, "RESTORE_JOB_STARTED", ""},
    {RestoreJobCompleted, "RESTORE_JOB_COMPLETED", ""},
    {RestoreJobSuccessful, "RESTORE_JOB_SUCCESSFUL", ""},
    {RestoreJobFailed, "RESTORE_JOB_FAILED", ""},
    {CopyJobStarted, "COPY_JOB_STARTED", ""},
    {CopyJobSuccessful, "COPY_JOB_SUCCESSFUL", ""},
    {CopyJobFailed, "COPY_JOB_FAILED", ""},
    {RecoveryPointModified, "RECOVERY_POINT_MODIFIED", ""},
    {BackupPlanCreated, "BACKUP_PLAN_CREATED", ""},
    {BackupPlanModified, "BACKUP_PLAN_MODIFIED", ""},
    {S3BackupObjectFailed, "S3_BACKUP_OBJECT_FAILED", ""},
    {S3RestoreObjectFailed, "S3_RESTORE_OBJECT_FAILED", ""},
    {ContinuousBackupInterrupted, "CONTINUOUS_BACKUP_INTERRUPTED", ""},
    {RecoveryPointIndexCompleted, "RECOVERY_POINT_INDEX_COMPLETED", ""},
    {RecoveryPointIndexDeleted, "RECOVERY_POINT_INDEX_DELETED", ""},
    {RecoveryPointIndexingFailed, "RECOVERY_POINT_INDEXING_FAILED", ""},
    {EksRestoreObjectFailed, "EKS_RESTORE_OBJECT_FAILED", ""},
    {EksRestoreObjectSkipped, "EKS_RESTORE_OBJECT_SKIPPED", ""},
    {EksBackupObjectFailed, "EKS_BACKUP_OBJECT_FAILED", ""},
    {EksRestoreModificationSuccess, "EKS_RESTORE_MODIFICATION_SUCCESS", ""},
    {EksRestoreModificationFailed, "EKS_RESTORE_MODIFICATION_FAILED", ""},
    {LogBackupPending, "LOG_BACKUP_PENDING", ""},
    {LogBackupCapturing, "LOG_BACKUP_CAPTURING", ""},
    {LogBackupNotCapturing, "LOG_BACKUP_NOT_CAPTURING", ""},
    {LogBackupUnknown, "LOG_BACKUP_UNKNOWN", ""},
    {LogBackupRangeBreak, "LOG_BACKUP_RANGE_BREAK", ""},
    {AccessPointAvailable, "ACCESS_POINT_AVAILABLE", ""},
    {AccessPointCreationFailed, "ACCESS_POINT_CREATION_FAILED", ""},
    {AccessPointDeleted, "ACCESS_POINT_DELETED", ""},
    {AccessPointDeletionFailed, "ACCESS_POINT_DELETION_FAILED", ""},
    {AccessPointExpired, "ACCESS_POINT_EXPIRED", ""},
    {AccessPointDisassociated, "ACCESS_POINT_DISASSOCIATED", ""},
  )

  # Contains metadata about a backup vault.
  class BackupVaultListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The type of vault in which the described recovery point is stored.
    member vault_type : (AWS::Backup::VaultType | ::String), "VaultType", converter: AWS::Backup::Converters::VaultType

    # The current state of the vault.
    member vault_state : (AWS::Backup::VaultState | ::String), "VaultState", converter: AWS::Backup::Converters::VaultState

    # The date and time a resource backup is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A server-side encryption key you can specify to encrypt your backups
    # from services that support full Backup management; for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # If you specify a key, you must specify its ARN, not its alias. If you
    # do not specify a key, Backup creates a KMS key for you by default.
    #
    # To learn which Backup services support full Backup management and how
    # Backup handles encryption for backups from services that do not yet
    # support full Backup, see [Encryption for backups in
    # Backup](https://docs.aws.amazon.com/aws-backup/latest/devguide/encryption.html)
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # The number of recovery points that are stored in a backup vault.
    # Recovery point count value displayed in the console can be an
    # approximation.
    member number_of_recovery_points : ::Int64, "NumberOfRecoveryPoints", default: 0_i64

    # A Boolean value that indicates whether Backup Vault Lock applies to
    # the selected backup vault. If `true`, Vault Lock prevents delete and
    # update operations on the recovery points in the selected vault.
    member locked : ::Bool, "Locked"

    # The Backup Vault Lock setting that specifies the minimum retention
    # period that the vault retains its recovery points. If this parameter
    # is not specified, Vault Lock does not enforce a minimum retention
    # period.
    #
    # If specified, any backup or copy job to the vault must have a
    # lifecycle policy with a retention period equal to or longer than the
    # minimum retention period. If the job's retention period is shorter
    # than that minimum retention period, then the vault fails the backup or
    # copy job, and you should either modify your lifecycle settings or use
    # a different vault. Recovery points already stored in the vault prior
    # to Vault Lock are not affected.
    member min_retention_days : ::Int64, "MinRetentionDays"

    # The Backup Vault Lock setting that specifies the maximum retention
    # period that the vault retains its recovery points. If this parameter
    # is not specified, Vault Lock does not enforce a maximum retention
    # period on the recovery points in the vault (allowing indefinite
    # storage).
    #
    # If specified, any backup or copy job to the vault must have a
    # lifecycle policy with a retention period equal to or shorter than the
    # maximum retention period. If the job's retention period is longer than
    # that maximum retention period, then the vault fails the backup or copy
    # job, and you should either modify your lifecycle settings or use a
    # different vault. Recovery points already stored in the vault prior to
    # Vault Lock are not affected.
    member max_retention_days : ::Int64, "MaxRetentionDays"

    # The date and time when Backup Vault Lock configuration becomes
    # immutable, meaning it cannot be changed or deleted.
    #
    # If you applied Vault Lock to your vault without specifying a lock
    # date, you can change your Vault Lock settings, or delete Vault Lock
    # from the vault entirely, at any time.
    #
    # This value is in Unix format, Coordinated Universal Time (UTC), and
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member lock_date : ::Time, "LockDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of encryption key used for the backup vault. Valid values are
    # CUSTOMER_MANAGED_KMS_KEY for customer-managed keys or Amazon Web
    # Services_OWNED_KMS_KEY for Amazon Web Services-owned keys.
    member encryption_key_type : (AWS::Backup::EncryptionKeyType | ::String), "EncryptionKeyType", converter: AWS::Backup::Converters::EncryptionKeyType

    # The Amazon Resource Name (ARN) of the backup appliance that the local
    # backup vault is associated with. This value is returned only for local
    # backup vaults.
    member appliance_arn : ::String, "ApplianceArn"

    define_shape_methods
  end

  # Contains `DeleteAt` and `MoveToColdStorageAt` timestamps, which are used
  # to specify a lifecycle for a recovery point.
  #
  # The lifecycle defines when a protected resource is transitioned to cold
  # storage and when it expires. Backup transitions and expires backups
  # automatically according to the lifecycle that you define.
  #
  # Backups transitioned to cold storage must be stored in cold storage for
  # a minimum of 90 days. Therefore, the “retention” setting must be 90
  # days greater than the “transition to cold after days” setting. The
  # “transition to cold after days” setting cannot be changed after a
  # backup has been transitioned to cold.
  #
  # Resource types that can transition to cold storage are listed in the
  # [Feature availability by
  # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
  # table. Backup ignores this expression for other resource types.
  class CalculatedLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A timestamp that specifies when to transition a recovery point to cold
    # storage.
    member move_to_cold_storage_at : ::Time, "MoveToColdStorageAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp that specifies when to delete a recovery point.
    member delete_at : ::Time, "DeleteAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CancelLegalHoldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId", ignore_serialize: true, required: true, http: {location: :label, wire: "LegalHoldId"}

    # **Required.**
    # A string the describes the reason for removing the legal hold.
    member cancel_description : ::String, "CancelDescription", ignore_serialize: true, required: true, http: {location: :query, wire: "cancelDescription"}

    # The integer amount, in days, after which to remove legal hold.
    member retain_record_in_days : ::Int64, "RetainRecordInDays", ignore_serialize: true, http: {location: :query, wire: "retainRecordInDays"}

    define_shape_methods
  end

  class CancelLegalHoldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains an array of triplets made up of a condition type (such as
  # `StringEquals`), a key, and a value. Used to filter resources using
  # their tags and assign them to a backup plan. Case sensitive.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An operation applied to a key-value pair used to assign resources to
    # your backup plan. Condition only supports `StringEquals`. For more
    # flexible assignment options, including `StringLike` and the ability to
    # exclude resources from your backup plan, use `Conditions` (with an "s"
    # on the end) for your
    # [`BackupSelection`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_BackupSelection.html).
    member condition_type : (AWS::Backup::ConditionType | ::String), "ConditionType", converter: AWS::Backup::Converters::ConditionType, required: true

    # **Required.**
    # The key in a key-value pair. For example, in the tag `Department:
    # Accounting`, `Department` is the key.
    member condition_key : ::String, "ConditionKey", required: true

    # **Required.**
    # The value in a key-value pair. For example, in the tag `Department:
    # Accounting`, `Accounting` is the value.
    member condition_value : ::String, "ConditionValue", required: true

    define_shape_methods
  end

  # Includes information about tags you define to assign tagged resources to
  # a backup plan.
  #
  # Include the prefix `aws:ResourceTag` in your tags. For example,
  # `"aws:ResourceTag/TagKey1": "Value1"`.
  class ConditionParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key in a key-value pair. For example, in the tag `Department:
    # Accounting`, `Department` is the key.
    member condition_key : ::String, "ConditionKey"

    # The value in a key-value pair. For example, in the tag `Department:
    # Accounting`, `Accounting` is the value.
    member condition_value : ::String, "ConditionValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ConditionType, ConditionType,
    {Stringequals, "STRINGEQUALS", ""},
  )

  # Contains information about which resources to include or exclude from a
  # backup plan using their tags. Conditions are case sensitive.
  class Conditions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the values of your tagged resources for only those resources
    # that you tagged with the same value. Also called "exact matching."
    member string_equals : ::Array(AWS::Backup::ConditionParameter), "StringEquals"

    # Filters the values of your tagged resources for only those resources
    # that you tagged that do not have the same value. Also called "negated
    # matching."
    member string_not_equals : ::Array(AWS::Backup::ConditionParameter), "StringNotEquals"

    # Filters the values of your tagged resources for matching tag values
    # with the use of a wildcard character (*) anywhere in the string. For
    # example, "prod*" or "*rod*" matches the tag value "production".
    member string_like : ::Array(AWS::Backup::ConditionParameter), "StringLike"

    # Filters the values of your tagged resources for non-matching tag
    # values with the use of a wildcard character (*) anywhere in the
    # string.
    member string_not_like : ::Array(AWS::Backup::ConditionParameter), "StringNotLike"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # Backup can't perform the action that you requested until it finishes
  # performing a previous action. Try again later.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # The parameters for a control. A control can have zero, one, or more than
  # one parameter. An example of a control with two parameters is: "backup
  # plan frequency is at least `daily` and the retention period is at least
  # `1 year`". The first parameter is `daily`. The second parameter is `1
  # year`.
  class ControlInputParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of a parameter, for example, `BackupPlanFrequency`.
    member parameter_name : ::String, "ParameterName"

    # The value of parameter, for example, `hourly`.
    member parameter_value : ::String, "ParameterValue"

    define_shape_methods
  end

  # A framework consists of one or more controls. Each control has its own
  # control scope. The control scope can include one or more resource types,
  # a combination of a tag key and value, or a combination of one resource
  # type and one resource ID. If no scope is specified, evaluations for the
  # rule are triggered when any resource in your recording group changes in
  # configuration.
  #
  # **Note:**
  #
  # To set a control scope that includes all of a particular resource, leave
  # the `ControlScope` empty or do not pass it when calling
  # `CreateFramework`.
  class ControlScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the only Amazon Web Services resource that you want your
    # control scope to contain.
    member compliance_resource_ids : ::Array(::String), "ComplianceResourceIds"

    # Describes whether the control scope includes one or more types of
    # resources, such as `EFS` or `RDS`.
    member compliance_resource_types : ::Array(::String), "ComplianceResourceTypes"

    # The tag key-value pair applied to those Amazon Web Services resources
    # that you want to trigger an evaluation for a rule. A maximum of one
    # key-value pair can be provided. The tag value is optional, but it
    # cannot be an empty string if you are creating or editing a framework
    # from the console (though the value can be an empty string when
    # included in a CloudFormation template).
    #
    # The structure to assign a tag is:
    # `[{"Key":"string","Value":"string"}]`.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The details of the copy operation.
  class CopyAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies the destination
    # backup vault for the copied backup. For example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member destination_backup_vault_arn : ::String, "DestinationBackupVaultArn", required: true

    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    define_shape_methods
  end

  # Contains detailed information about a copy job.
  class CopyJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID that owns the copy job.
    member account_id : ::String, "AccountId"

    # Uniquely identifies a copy job.
    member copy_job_id : ::String, "CopyJobId"

    # An Amazon Resource Name (ARN) that uniquely identifies a source copy
    # vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member source_backup_vault_arn : ::String, "SourceBackupVaultArn"

    # An ARN that uniquely identifies a source recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member source_recovery_point_arn : ::String, "SourceRecoveryPointArn"

    # An Amazon Resource Name (ARN) that uniquely identifies a destination
    # copy vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member destination_backup_vault_arn : ::String, "DestinationBackupVaultArn"

    # The type of destination backup vault where the copied recovery point
    # is stored. Valid values are `BACKUP_VAULT` for standard backup vaults
    # and `LOGICALLY_AIR_GAPPED_BACKUP_VAULT` for logically air-gapped
    # vaults.
    member destination_vault_type : ::String, "DestinationVaultType"

    # The lock state of the destination backup vault. For logically
    # air-gapped vaults, this indicates whether the vault is locked in
    # compliance mode. Valid values include `LOCKED` and `UNLOCKED`.
    member destination_vault_lock_state : ::String, "DestinationVaultLockState"

    # An ARN that uniquely identifies a destination recovery point; for
    # example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member destination_recovery_point_arn : ::String, "DestinationRecoveryPointArn"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # copied backup in the destination vault. This can be a customer-managed
    # key or an Amazon Web Services managed key.
    member destination_encryption_key_arn : ::String, "DestinationEncryptionKeyArn"

    member destination_recovery_point_lifecycle : AWS::Backup::Lifecycle, "DestinationRecoveryPointLifecycle"

    # The Amazon Web Services resource to be copied; for example, an Amazon
    # Elastic Block Store (Amazon EBS) volume or an Amazon Relational
    # Database Service (Amazon RDS) database.
    member resource_arn : ::String, "ResourceArn"

    # The date and time a copy job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a copy job is completed, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The current state of a copy job.
    member state : (AWS::Backup::CopyJobState | ::String), "State", converter: AWS::Backup::Converters::CopyJobState

    # A detailed message explaining the status of the job to copy a
    # resource.
    member status_message : ::String, "StatusMessage"

    # The size, in bytes, of a copy job.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # Specifies the IAM role ARN used to copy the target recovery point; for
    # example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    member created_by : AWS::Backup::RecoveryPointCreator, "CreatedBy"

    # The backup job ID that initiated this copy job. Only applicable to
    # scheduled copy jobs and automatic copy jobs to logically air-gapped
    # vault.
    member created_by_backup_job_id : ::String, "CreatedByBackupJobId"

    # The type of Amazon Web Services resource to be copied; for example, an
    # Amazon Elastic Block Store (Amazon EBS) volume or an Amazon Relational
    # Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType"

    # This uniquely identifies a request to Backup to copy a resource. The
    # return will be the parent (composite) job ID.
    member parent_job_id : ::String, "ParentJobId"

    # This is a boolean value indicating this is a parent (composite) copy
    # job.
    member is_parent : ::Bool, "IsParent", default: false

    # The identifier of a resource within a composite group, such as nested
    # (child) recovery point belonging to a composite (parent) stack. The ID
    # is transferred from the [logical
    # ID](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resources-section-structure.html#resources-section-structure-syntax)
    # within a stack.
    member composite_member_identifier : ::String, "CompositeMemberIdentifier"

    # The number of child (nested) copy jobs.
    member number_of_child_jobs : ::Int64, "NumberOfChildJobs"

    # This returns the statistics of the included child (nested) copy jobs.
    member child_jobs_in_state : ::Hash((AWS::Backup::CopyJobState | ::String), ::Int64), "ChildJobsInState", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Backup::CopyJobState, AWS::JSON::IdentityConverter(::Int64))

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # This parameter is the job count for the specified message category.
    #
    # Example strings may include `AccessDenied`, `SUCCESS`,
    # `AGGREGATE_ALL`, and `InvalidParameters`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum
    member message_category : ::String, "MessageCategory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::CopyJobState, CopyJobState,
    {Created, "CREATED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Partial, "PARTIAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::CopyJobStatus, CopyJobStatus,
    {Created, "CREATED", ""},
    {Running, "RUNNING", ""},
    {Aborting, "ABORTING", ""},
    {Aborted, "ABORTED", ""},
    {Completing, "COMPLETING", ""},
    {Completed, "COMPLETED", ""},
    {Failing, "FAILING", ""},
    {Failed, "FAILED", ""},
    {Partial, "PARTIAL", ""},
    {AggregateAll, "AGGREGATE_ALL", ""},
    {Any, "ANY", ""},
  )

  # This is a summary of copy jobs created or running within the most recent
  # 14 days.
  #
  # The returned summary may contain the following: Region, Account, State,
  # RestourceType, MessageCategory, StartTime, EndTime, and Count of
  # included jobs.
  class CopyJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Regions within the job summary.
    member region : ::String, "Region"

    # The account ID that owns the jobs within the summary.
    member account_id : ::String, "AccountId"

    # This value is job count for jobs with the specified state.
    member state : (AWS::Backup::CopyJobStatus | ::String), "State", converter: AWS::Backup::Converters::CopyJobStatus

    # This value is the job count for the specified resource type. The
    # request `GetSupportedResourceTypes` returns strings for supported
    # resource types
    member resource_type : ::String, "ResourceType"

    # This parameter is the job count for the specified message category.
    #
    # Example strings include `AccessDenied`, `Success`, and
    # `InvalidParameters`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member message_category : ::String, "MessageCategory"

    # The value as a number of jobs in a job summary.
    member count : ::Int32, "Count", default: 0

    # The value of time in number format of a job start time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The value of time in number format of a job end time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateBackupAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Metadata for the backup access point. For continuous (point-in-time)
    # recovery points, you must include an `AccessPointInTime` timestamp (in
    # format `2021-11-27T03:30:27Z`). The access point provides access to
    # the content present in the backup at that specific time. You can
    # specify any time within the continuous backup's retention period, up
    # to the latest restorable time. For snapshot recovery points, do not
    # include `AccessPointInTime`.
    member access_point_metadata : ::Hash(::String, ::String), "AccessPointMetadata"

    # An optional resource-based policy, in JSON format, to apply to the
    # underlying Amazon S3 access point. The policy controls how backup data
    # can be accessed through the access point. If you do not specify a
    # policy, access is governed by the caller's IAM permissions. For more
    # information, see [Configuring IAM policies for using access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-policies.html)
    # in the *Amazon S3 User Guide*.
    member access_point_policy : ::String, "AccessPointPolicy"

    # **Required.**
    # The name of the backup access point. This name is shared with the
    # Amazon S3 access point namespace. It must be unique within your
    # account and Region and cannot conflict with an existing Amazon S3
    # access point. For more information about access point naming, see
    # [Access points naming rules, restrictions, and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-restrictions-limitations-naming-rules.html)
    # in the *Amazon S3 User Guide*.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recovery point for which to
    # create the backup access point. The recovery point must be an Amazon
    # S3 recovery point in the `AVAILABLE`, `STOPPED`, or `COMPLETED` state.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # The tags to assign to the backup access point.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_point_metadata="
      io << "[REDACTED]"
      io << ", access_point_policy="
      @access_point_policy.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", recovery_point_arn="
      @recovery_point_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBackupAccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the created
    # backup access point.
    member access_point_arn : ::String, "AccessPointArn", required: true

    # **Required.**
    # The current status of the backup access point. A newly created backup
    # access point begins in the `CREATING` state and becomes usable when it
    # reaches `AVAILABLE`.
    member status : (AWS::Backup::AccessPointStatus | ::String), "Status", converter: AWS::Backup::Converters::AccessPointStatus, required: true

    define_shape_methods
  end

  class CreateBackupPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The body of a backup plan. Includes a `BackupPlanName` and one or more
    # sets of `Rules`.
    member backup_plan : AWS::Backup::BackupPlanInput, "BackupPlan", required: true

    # The tags to assign to the backup plan.
    member backup_plan_tags : ::Hash(::String, ::String), "BackupPlanTags"

    # Identifies the request and allows failed requests to be retried
    # without the risk of running the operation twice. If the request
    # includes a `CreatorRequestId` that matches an existing backup plan,
    # that plan is returned. This parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan="
      io << "[REDACTED]"
      io << ", backup_plan_tags="
      io << "[REDACTED]"
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ">"
    end
  end

  class CreateBackupPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # The date and time that a backup plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. They cannot be edited.
    member version_id : ::String, "VersionId"

    # The settings for a resource type. This option is only available for
    # Windows Volume Shadow Copy Service (VSS) backup jobs.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    define_shape_methods
  end

  class CreateBackupSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # **Required.**
    # The body of a request to assign a set of resources to a backup plan.
    member backup_selection : AWS::Backup::BackupSelection, "BackupSelection", required: true

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBackupSelectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies the body of a request to assign a set of resources
    # to a backup plan.
    member selection_id : ::String, "SelectionId"

    # The ID of the backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # The date and time a backup selection is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    # They consist of letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The tags to assign to the backup vault.
    member backup_vault_tags : ::Hash(::String, ::String), "BackupVaultTags"

    # The server-side encryption key that is used to protect your backups;
    # for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", backup_vault_tags="
      io << "[REDACTED]"
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ">"
    end
  end

  class CreateBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created. They consist of
    # lowercase letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The date and time a backup vault is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the framework. The name must be between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member framework_name : ::String, "FrameworkName", required: true

    # An optional description of the framework with a maximum of 1,024
    # characters.
    member framework_description : ::String, "FrameworkDescription"

    # **Required.**
    # The controls that make up the framework. Each control in the list has
    # a name, input parameters, and scope.
    member framework_controls : ::Array(AWS::Backup::FrameworkControl), "FrameworkControls", required: true

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `CreateFrameworkInput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    # The tags to assign to the framework.
    member framework_tags : ::Hash(::String, ::String), "FrameworkTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the framework. The name must be between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member framework_name : ::String, "FrameworkName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member framework_arn : ::String, "FrameworkArn"

    define_shape_methods
  end

  class CreateLegalHoldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title of the legal hold.
    member title : ::String, "Title", required: true

    # **Required.**
    # The description of the legal hold.
    member description : ::String, "Description", required: true

    # This is a user-chosen string used to distinguish between otherwise
    # identical calls. Retrying a successful request with the same
    # idempotency token results in a success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    # The criteria to assign a set of resources, such as resource types or
    # backup vaults.
    member recovery_point_selection : AWS::Backup::RecoveryPointSelection, "RecoveryPointSelection"

    # Optional tags to include. A tag is a key-value pair you can use to
    # manage, filter, and search for your resources. Allowed characters
    # include UTF-8 letters, numbers, spaces, and the following characters:
    # + - = . _ : /.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", idempotency_token="
      @idempotency_token.inspect(io)
      io << ", recovery_point_selection="
      @recovery_point_selection.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLegalHoldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the legal hold.
    member title : ::String, "Title"

    # The status of the legal hold.
    member status : (AWS::Backup::LegalHoldStatus | ::String), "Status", converter: AWS::Backup::Converters::LegalHoldStatus

    # The description of the legal hold.
    member description : ::String, "Description"

    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId"

    # The Amazon Resource Name (ARN) of the legal hold.
    member legal_hold_arn : ::String, "LegalHoldArn"

    # The time when the legal hold was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The criteria to assign to a set of resources, such as resource types
    # or backup vaults.
    member recovery_point_selection : AWS::Backup::RecoveryPointSelection, "RecoveryPointSelection"

    define_shape_methods
  end

  class CreateLocalBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup appliance to associate
    # with the local backup vault. The appliance must be activated and exist
    # in the same account and Region. You cannot create a local backup vault
    # for an appliance that is pending activation or being deleted.
    member appliance_arn : ::String, "ApplianceArn", required: true

    # **Required.**
    # The name of the local backup vault. The local backup vault represents,
    # in the Amazon Web Services Cloud, the backup storage on the backup
    # appliance. Recovery points in a local backup vault are stored on the
    # appliance, not in the Amazon Web Services Cloud. Backup vault names
    # are unique to the account used to create them and the Amazon Web
    # Services Region where they are created. They consist of letters,
    # numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The tags to assign to the local backup vault.
    member backup_vault_tags : ::Hash(::String, ::String), "BackupVaultTags"

    # **Required.**
    # The ARN of the customer managed KMS key that is used to encrypt
    # backups in the local backup vault; for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    #
    # A local backup vault can't use an Amazon Web Services owned key. You
    # can't change the key after the vault is created.
    member encryption_key_arn : ::String, "EncryptionKeyArn", required: true

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " appliance_arn="
      @appliance_arn.inspect(io)
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", backup_vault_tags="
      io << "[REDACTED]"
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ">"
    end
  end

  class CreateLocalBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the local backup vault. Backup vault names are unique to
    # the account used to create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies the local
    # backup vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The date and time when the local backup vault was created.
    #
    # This value is in Unix format, Coordinated Universal Time (UTC), and
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateLogicallyAirGappedBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Logically
    # air-gapped backup vaults are identified by names that are unique to
    # the account used to create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The tags to assign to the vault.
    member backup_vault_tags : ::Hash(::String, ::String), "BackupVaultTags"

    # The ID of the creation request.
    #
    # This parameter is optional. If used, this parameter must contain 1 to
    # 50 alphanumeric or '-_.' characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # **Required.**
    # This setting specifies the minimum retention period that the vault
    # retains its recovery points.
    #
    # The minimum value accepted is 7 days.
    member min_retention_days : ::Int64, "MinRetentionDays", required: true

    # **Required.**
    # The maximum retention period that the vault retains its recovery
    # points.
    member max_retention_days : ::Int64, "MaxRetentionDays", required: true

    # The ARN of the customer-managed KMS key to use for encrypting the
    # logically air-gapped backup vault. If not specified, the vault will be
    # encrypted with an Amazon Web Services-owned key managed by Amazon Web
    # Services Backup.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", backup_vault_tags="
      io << "[REDACTED]"
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ", min_retention_days="
      @min_retention_days.inspect(io)
      io << ", max_retention_days="
      @max_retention_days.inspect(io)
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ">"
    end
  end

  class CreateLogicallyAirGappedBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Logically
    # air-gapped backup vaults are identified by names that are unique to
    # the account used to create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # The ARN (Amazon Resource Name) of the vault.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The date and time when the vault was created.
    #
    # This value is in Unix format, Coordinated Universal Time (UTC), and
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the vault.
    member vault_state : (AWS::Backup::VaultState | ::String), "VaultState", converter: AWS::Backup::Converters::VaultState

    define_shape_methods
  end

  class CreateReportPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the report plan. The name must be between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member report_plan_name : ::String, "ReportPlanName", required: true

    # An optional description of the report plan with a maximum of 1,024
    # characters.
    member report_plan_description : ::String, "ReportPlanDescription"

    # **Required.**
    # A structure that contains information about where and how to deliver
    # your reports, specifically your Amazon S3 bucket name, S3 key prefix,
    # and the formats of your reports.
    member report_delivery_channel : AWS::Backup::ReportDeliveryChannel, "ReportDeliveryChannel", required: true

    # **Required.**
    # Identifies the report template for the report. Reports are built using
    # a report template. The report templates are:
    #
    # `RESOURCE_COMPLIANCE_REPORT | CONTROL_COMPLIANCE_REPORT |
    # BACKUP_JOB_REPORT | COPY_JOB_REPORT | RESTORE_JOB_REPORT |
    # SCAN_JOB_REPORT`
    #
    # If the report template is `RESOURCE_COMPLIANCE_REPORT` or
    # `CONTROL_COMPLIANCE_REPORT`, this API resource also describes the
    # report coverage by Amazon Web Services Regions and frameworks.
    member report_setting : AWS::Backup::ReportSetting, "ReportSetting", required: true

    # The tags to assign to the report plan.
    member report_plan_tags : ::Hash(::String, ::String), "ReportPlanTags"

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `CreateReportPlanInput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateReportPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the report plan.
    member report_plan_name : ::String, "ReportPlanName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member report_plan_arn : ::String, "ReportPlanArn"

    # The date and time a backup vault is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateRestoreAccessBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the source backup vault containing the recovery points to
    # which temporary access is requested.
    member source_backup_vault_arn : ::String, "SourceBackupVaultArn", required: true

    # The name of the backup vault to associate with an MPA approval team.
    member backup_vault_name : ::String, "BackupVaultName"

    # Optional tags to assign to the restore access backup vault.
    member backup_vault_tags : ::Hash(::String, ::String), "BackupVaultTags"

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of executing the operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # A comment explaining the reason for requesting restore access to the
    # backup vault.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_backup_vault_arn="
      @source_backup_vault_arn.inspect(io)
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", backup_vault_tags="
      io << "[REDACTED]"
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRestoreAccessBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that uniquely identifies the created restore access backup
    # vault.
    member restore_access_backup_vault_arn : ::String, "RestoreAccessBackupVaultArn"

    # The current state of the restore access backup vault.
    member vault_state : (AWS::Backup::VaultState | ::String), "VaultState", converter: AWS::Backup::Converters::VaultState

    # The name of the created restore access backup vault.
    member restore_access_backup_vault_name : ::String, "RestoreAccessBackupVaultName"

    # >The date and time when the restore access backup vault was created,
    # in Unix format and Coordinated Universal Time
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateRestoreTestingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This is a unique string that identifies the request and allows failed
    # requests to be retriedwithout the risk of running the operation twice.
    # This parameter is optional. If used, this parameter must contain 1 to
    # 50 alphanumeric or '-_.' characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # **Required.**
    # A restore testing plan must contain a unique `RestoreTestingPlanName`
    # string you create and must contain a `ScheduleExpression` cron. You
    # may optionally include a `StartWindowHours` integer and a
    # `CreatorRequestId` string.
    #
    # The `RestoreTestingPlanName` is a unique string that is the name of
    # the restore testing plan. This cannot be changed after creation, and
    # it must consist of only alphanumeric characters and underscores.
    member restore_testing_plan : AWS::Backup::RestoreTestingPlanForCreate, "RestoreTestingPlan", required: true

    # The tags to assign to the restore testing plan.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creator_request_id="
      @creator_request_id.inspect(io)
      io << ", restore_testing_plan="
      @restore_testing_plan.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRestoreTestingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time a restore testing plan was created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies the created
    # restore testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # This unique string is the name of the restore testing plan.
    #
    # The name cannot be changed after creation. The name consists of only
    # alphanumeric characters and underscores. Maximum length is 50.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    define_shape_methods
  end

  class CreateRestoreTestingSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This is an optional unique string that identifies the request and
    # allows failed requests to be retried without the risk of running the
    # operation twice. If used, this parameter must contain 1 to 50
    # alphanumeric or '-_.' characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # **Required.**
    # Input the restore testing plan name that was returned from the related
    # CreateRestoreTestingPlan request.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    # **Required.**
    # This consists of `RestoreTestingSelectionName`,
    # `ProtectedResourceType`, and one of the following:
    #
    # - `ProtectedResourceArns`
    # - `ProtectedResourceConditions`
    #
    # Each protected resource type can have one single value.
    #
    # A restore testing selection can include a wildcard value ("*") for
    # `ProtectedResourceArns` along with `ProtectedResourceConditions`.
    # Alternatively, you can include up to 30 specific protected resource
    # ARNs in `ProtectedResourceArns`.
    member restore_testing_selection : AWS::Backup::RestoreTestingSelectionForCreate, "RestoreTestingSelection", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creator_request_id="
      @creator_request_id.inspect(io)
      io << ", restore_testing_plan_name="
      @restore_testing_plan_name.inspect(io)
      io << ", restore_testing_selection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRestoreTestingSelectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time that the resource testing selection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the restore testing plan with which the restore testing
    # selection is associated.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # The name of the restore testing plan.
    #
    # The name cannot be changed after creation. The name consists of only
    # alphanumeric characters and underscores. Maximum length is 50.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # The name of the restore testing selection for the related restore
    # testing plan.
    #
    # The name cannot be changed after creation. The name consists of only
    # alphanumeric characters and underscores. Maximum length is 50.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", required: true

    define_shape_methods
  end

  class CreateTieringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A tiering configuration must contain a unique
    # `TieringConfigurationName` string you create and must contain a
    # `BackupVaultName` and `ResourceSelection`. You may optionally include
    # a `CreatorRequestId` string.
    #
    # The `TieringConfigurationName` is a unique string that is the name of
    # the tiering configuration. This cannot be changed after creation, and
    # it must consist of only alphanumeric characters and underscores.
    member tiering_configuration : AWS::Backup::TieringConfigurationInputForCreate, "TieringConfiguration", required: true

    # The tags to assign to the tiering configuration.
    member tiering_configuration_tags : ::Hash(::String, ::String), "TieringConfigurationTags"

    # This is a unique string that identifies the request and allows failed
    # requests to be retried without the risk of running the operation
    # twice. This parameter is optional. If used, this parameter must
    # contain 1 to 50 alphanumeric or '-_.' characters.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tiering_configuration="
      @tiering_configuration.inspect(io)
      io << ", tiering_configuration_tags="
      io << "[REDACTED]"
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ">"
    end
  end

  class CreateTieringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies the created
    # tiering configuration.
    member tiering_configuration_arn : ::String, "TieringConfigurationArn"

    # This unique string is the name of the tiering configuration.
    #
    # The name cannot be changed after creation. The name consists of only
    # alphanumeric characters and underscores. Maximum length is 200.
    member tiering_configuration_name : ::String, "TieringConfigurationName"

    # The date and time a tiering configuration was created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This is a resource filter containing FromDate: DateTime and ToDate:
  # DateTime. Both values are required. Future DateTime values are not
  # permitted.
  #
  # The date and time are in Unix format and Coordinated Universal Time
  # (UTC), and it is accurate to milliseconds ((milliseconds are optional).
  # For example, the value 1516925490.087 represents Friday, January 26,
  # 2018 12:11:30.087 AM.
  class DateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This value is the beginning date, inclusive.
    #
    # The date and time are in Unix format and Coordinated Universal Time
    # (UTC), and it is accurate to milliseconds (milliseconds are optional).
    member from_date : ::Time, "FromDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This value is the end date, inclusive.
    #
    # The date and time are in Unix format and Coordinated Universal Time
    # (UTC), and it is accurate to milliseconds (milliseconds are optional).
    member to_date : ::Time, "ToDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteBackupAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup access point to delete.
    member access_point_arn : ::String, "AccessPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AccessPointArn"}

    define_shape_methods
  end

  class DeleteBackupPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    define_shape_methods
  end

  class DeleteBackupPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # The date and time a backup plan is deleted, in Unix format and
    # Coordinated Universal Time (UTC). The value of `DeletionDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member deletion_date : ::Time, "DeletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version IDs cannot be edited.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class DeleteBackupSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # **Required.**
    # Uniquely identifies the body of a request to assign a set of resources
    # to a backup plan.
    member selection_id : ::String, "SelectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SelectionId"}

    define_shape_methods
  end

  class DeleteBackupVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    # They consist of lowercase letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class DeleteBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class DeleteBackupVaultLockConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the backup vault from which to delete Backup Vault Lock.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class DeleteBackupVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class DeleteFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a framework.
    member framework_name : ::String, "FrameworkName", ignore_serialize: true, required: true, http: {location: :label, wire: "FrameworkName"}

    define_shape_methods
  end

  class DeleteRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  class DeleteReportPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a report plan.
    member report_plan_name : ::String, "ReportPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportPlanName"}

    define_shape_methods
  end

  class DeleteRestoreTestingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required unique name of the restore testing plan you wish to delete.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    define_shape_methods
  end

  class DeleteRestoreTestingSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required unique name of the restore testing plan that contains the
    # restore testing selection you wish to delete.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    # **Required.**
    # Required unique name of the restore testing selection you wish to
    # delete.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingSelectionName"}

    define_shape_methods
  end

  class DeleteTieringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a tiering configuration.
    member tiering_configuration_name : ::String, "TieringConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "TieringConfigurationName"}

    define_shape_methods
  end

  class DeleteTieringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DependencyFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # A dependent Amazon Web Services service or resource returned an error to
  # the Backup service, and the action cannot be completed.
  class DependencyFailureException < ServiceError
    json_error DependencyFailureExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeBackupAccessPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup access point to describe.
    member access_point_arn : ::String, "AccessPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AccessPointArn"}

    define_shape_methods
  end

  class DescribeBackupAccessPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the backup
    # access point.
    member access_point_arn : ::String, "AccessPointArn", required: true

    # **Required.**
    # The name of the backup vault that contains the recovery point.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    # The date and time that the backup access point was created, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the backup access point.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recovery point that the backup
    # access point provides access to.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that was backed up,
    # such as an Amazon S3 bucket.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The type of Amazon Web Services resource associated with the recovery
    # point. For example, `S3` for Amazon Simple Storage Service.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The current status of the backup access point.
    member status : (AWS::Backup::AccessPointStatus | ::String), "Status", converter: AWS::Backup::Converters::AccessPointStatus, required: true

    # Metadata for the backup access point. After the backup access point
    # reaches the `AVAILABLE` status, this map contains `S3AccessPointArn`
    # and `S3AccessPointAlias`, which you use with standard Amazon S3 read
    # APIs to access the backup data. For continuous recovery points, this
    # map also contains `AccessPointInTime` (in format
    # `2021-11-27T03:30:27Z`). The access point provides access to the
    # content present in the backup at that specific time.
    member access_point_metadata : ::Hash(::String, ::String), "AccessPointMetadata"

    # The Amazon Resource Name (ARN) of the backup vault that contains the
    # recovery point.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # A message that provides additional detail about the status of the
    # backup access point, such as the reason a creation or deletion attempt
    # failed.
    member status_message : ::String, "StatusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_point_arn="
      @access_point_arn.inspect(io)
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", recovery_point_arn="
      @recovery_point_arn.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", access_point_metadata="
      io << "[REDACTED]"
      io << ", backup_vault_arn="
      @backup_vault_arn.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ">"
    end
  end

  class DescribeBackupJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a request to Backup to back up a resource.
    member backup_job_id : ::String, "BackupJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupJobId"}

    define_shape_methods
  end

  class DescribeBackupJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the account ID that owns the backup job.
    member account_id : ::String, "AccountId"

    # Uniquely identifies a request to Backup to back up a resource.
    member backup_job_id : ::String, "BackupJobId"

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    member recovery_point_lifecycle : AWS::Backup::Lifecycle, "RecoveryPointLifecycle"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The type of backup vault where the recovery point is stored. Valid
    # values are `BACKUP_VAULT` for standard backup vaults,
    # `LOGICALLY_AIR_GAPPED_BACKUP_VAULT` for logically air-gapped vaults,
    # and `LOCAL_BACKUP_VAULT` for local backup vaults on a backup
    # appliance.
    member vault_type : ::String, "VaultType"

    # The lock state of the backup vault. For logically air-gapped vaults,
    # this indicates whether the vault is locked in compliance mode. Valid
    # values include `LOCKED` and `UNLOCKED`.
    member vault_lock_state : ::String, "VaultLockState"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # backup. This can be a customer-managed key or an Amazon Web Services
    # managed key, depending on the vault configuration.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A boolean value indicating whether the backup is encrypted. All
    # backups in Backup are encrypted, but this field indicates the
    # encryption status for transparency.
    member is_encrypted : ::Bool, "IsEncrypted", default: false

    # An ARN that uniquely identifies a saved resource. The format of the
    # ARN depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The date and time that a backup job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a job to create a backup job is completed, in
    # Unix format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The current state of a backup job.
    member state : (AWS::Backup::BackupJobState | ::String), "State", converter: AWS::Backup::Converters::BackupJobState

    # A detailed message explaining the status of the job to back up a
    # resource.
    member status_message : ::String, "StatusMessage"

    # Contains an estimated percentage that is complete of a job at the time
    # the job status was queried.
    member percent_done : ::String, "PercentDone"

    # The size, in bytes, of a backup (recovery point).
    #
    # This value can render differently depending on the resource type as
    # Backup pulls in data information from other Amazon Web Services
    # services. For example, the value returned may show a value of `0`,
    # which may differ from the anticipated value.
    #
    # The expected behavior for values by resource type are described as
    # follows:
    #
    # - Amazon Aurora, Amazon DocumentDB, and Amazon Neptune do not have
    #   this value populate from the operation `GetBackupJobStatus`.
    # - For Amazon DynamoDB with advanced features, this value refers to the
    #   size of the recovery point (backup).
    # - Amazon EC2 and Amazon EBS show volume size (provisioned storage)
    #   returned as part of this value. Amazon EBS does not return backup
    #   size information; snapshot size will have the same value as the
    #   original resource that was backed up.
    # - For Amazon EFS, this value refers to the delta bytes transferred
    #   during a backup.
    # - For Amazon EKS, this value refers to the size of your nested EKS
    #   recovery point.
    # - Amazon FSx does not populate this value from the operation
    #   `GetBackupJobStatus` for FSx file systems.
    # - An Amazon RDS instance will show as `0`.
    # - For virtual machines running VMware, this value is passed to Backup
    #   through an asynchronous workflow, which can mean this displayed
    #   value can under-represent the actual backup size.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # Contains identifying information about the creation of a backup job,
    # including the `BackupPlanArn`, `BackupPlanId`, `BackupPlanVersion`,
    # and `BackupRuleId` of the backup plan that is used to create it.
    member created_by : AWS::Backup::RecoveryPointCreator, "CreatedBy"

    # The type of Amazon Web Services resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType"

    # The size in bytes transferred to a backup vault at the time that the
    # job status was queried.
    member bytes_transferred : ::Int64, "BytesTransferred"

    # The date and time that a job to back up resources is expected to be
    # completed, in Unix format and Coordinated Universal Time (UTC). The
    # value of `ExpectedCompletionDate` is accurate to milliseconds. For
    # example, the value 1516925490.087 represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member expected_completion_date : ::Time, "ExpectedCompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time in Unix format and Coordinated Universal Time (UTC)
    # when a backup job must be started before it is canceled. The value is
    # calculated by adding the start window to the scheduled time. So if the
    # scheduled time were 6:00 PM and the start window is 2 hours, the
    # `StartBy` time would be 8:00 PM on the date specified. The value of
    # `StartBy` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_by : ::Time, "StartBy", converter: AWS::JSON::EpochSecondsConverter

    # Represents the options specified as part of backup plan or on-demand
    # backup job.
    member backup_options : ::Hash(::String, ::String), "BackupOptions"

    # Represents the actual backup type selected for a backup job. For
    # example, if a successful Windows Volume Shadow Copy Service (VSS)
    # backup was taken, `BackupType` returns `"WindowsVSS"`. If `BackupType`
    # is empty, then the backup type was a regular backup.
    member backup_type : ::String, "BackupType"

    # This returns the parent (composite) resource backup job ID.
    member parent_job_id : ::String, "ParentJobId"

    # This returns the boolean value that a backup job is a parent
    # (composite) job.
    member is_parent : ::Bool, "IsParent", default: false

    # This returns the number of child (nested) backup jobs.
    member number_of_child_jobs : ::Int64, "NumberOfChildJobs"

    # This returns the statistics of the included child (nested) backup
    # jobs.
    member child_jobs_in_state : ::Hash((AWS::Backup::BackupJobState | ::String), ::Int64), "ChildJobsInState", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Backup::BackupJobState, AWS::JSON::IdentityConverter(::Int64))

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # The date a backup job was initiated.
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # The job count for the specified message category.
    #
    # Example strings may include `AccessDenied`, `SUCCESS`,
    # `AGGREGATE_ALL`, and `INVALIDPARAMETERS`. View
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of accepted MessageCategory strings.
    member message_category : ::String, "MessageCategory"

    # A code that gives more detail about the progress of a running backup
    # job. For example, for log backups of resources that you register with
    # a backup appliance, this code shows the log capture status of the job.
    member job_status_code : ::String, "JobStatusCode"

    define_shape_methods
  end

  class DescribeBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The account ID of the specified backup vault.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "backupVaultAccountId"}

    define_shape_methods
  end

  class DescribeBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The type of vault described.
    member vault_type : (AWS::Backup::VaultType | ::String), "VaultType", converter: AWS::Backup::Converters::VaultType

    # The current state of the vault.->
    member vault_state : (AWS::Backup::VaultState | ::String), "VaultState", converter: AWS::Backup::Converters::VaultState

    # The server-side encryption key that is used to protect your backups;
    # for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The date and time that a backup vault is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice. This
    # parameter is optional. If used, this parameter must contain 1 to 50
    # alphanumeric or '-_.' characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # The number of recovery points that are stored in a backup vault.
    #
    # Recovery point count value displayed in the console can be an
    # approximation. Use
    # [`ListRecoveryPointsByBackupVault`](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_ListRecoveryPointsByBackupVault.html)
    # API to obtain the exact count.
    member number_of_recovery_points : ::Int64, "NumberOfRecoveryPoints", default: 0_i64

    # A Boolean that indicates whether Backup Vault Lock is currently
    # protecting the backup vault. `True` means that Vault Lock causes
    # delete or update operations on the recovery points stored in the vault
    # to fail.
    member locked : ::Bool, "Locked"

    # The Backup Vault Lock setting that specifies the minimum retention
    # period that the vault retains its recovery points. If this parameter
    # is not specified, Vault Lock will not enforce a minimum retention
    # period.
    #
    # If specified, any backup or copy job to the vault must have a
    # lifecycle policy with a retention period equal to or longer than the
    # minimum retention period. If the job's retention period is shorter
    # than that minimum retention period, then the vault fails the backup or
    # copy job, and you should either modify your lifecycle settings or use
    # a different vault. Recovery points already stored in the vault prior
    # to Vault Lock are not affected.
    member min_retention_days : ::Int64, "MinRetentionDays"

    # The Backup Vault Lock setting that specifies the maximum retention
    # period that the vault retains its recovery points. If this parameter
    # is not specified, Vault Lock does not enforce a maximum retention
    # period on the recovery points in the vault (allowing indefinite
    # storage).
    #
    # If specified, any backup or copy job to the vault must have a
    # lifecycle policy with a retention period equal to or shorter than the
    # maximum retention period. If the job's retention period is longer than
    # that maximum retention period, then the vault fails the backup or copy
    # job, and you should either modify your lifecycle settings or use a
    # different vault. Recovery points already stored in the vault prior to
    # Vault Lock are not affected.
    member max_retention_days : ::Int64, "MaxRetentionDays"

    # The date and time when Backup Vault Lock configuration cannot be
    # changed or deleted.
    #
    # If you applied Vault Lock to your vault without specifying a lock
    # date, you can change any of your Vault Lock settings, or delete Vault
    # Lock from the vault entirely, at any time.
    #
    # This value is in Unix format, Coordinated Universal Time (UTC), and
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member lock_date : ::Time, "LockDate", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the source backup vault from which this restore access
    # backup vault was created.
    member source_backup_vault_arn : ::String, "SourceBackupVaultArn"

    # The ARN of the MPA approval team associated with this backup vault.
    member mpa_approval_team_arn : ::String, "MpaApprovalTeamArn"

    # The ARN of the MPA session associated with this backup vault.
    member mpa_session_arn : ::String, "MpaSessionArn"

    # Information about the latest update to the MPA approval team
    # association for this backup vault.
    member latest_mpa_approval_team_update : AWS::Backup::LatestMpaApprovalTeamUpdate, "LatestMpaApprovalTeamUpdate"

    # The type of encryption key used for the backup vault. Valid values are
    # CUSTOMER_MANAGED_KMS_KEY for customer-managed keys or Amazon Web
    # Services_OWNED_KMS_KEY for Amazon Web Services-owned keys.
    member encryption_key_type : (AWS::Backup::EncryptionKeyType | ::String), "EncryptionKeyType", converter: AWS::Backup::Converters::EncryptionKeyType

    # The Amazon Resource Name (ARN) of the backup appliance that the local
    # backup vault is associated with. This value is returned only for local
    # backup vaults.
    member appliance_arn : ::String, "ApplianceArn"

    define_shape_methods
  end

  class DescribeCopyJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a copy job.
    member copy_job_id : ::String, "CopyJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "CopyJobId"}

    define_shape_methods
  end

  class DescribeCopyJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains detailed information about a copy job.
    member copy_job : AWS::Backup::CopyJob, "CopyJob"

    define_shape_methods
  end

  class DescribeFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a framework.
    member framework_name : ::String, "FrameworkName", ignore_serialize: true, required: true, http: {location: :label, wire: "FrameworkName"}

    define_shape_methods
  end

  class DescribeFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of a framework.
    member framework_name : ::String, "FrameworkName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member framework_arn : ::String, "FrameworkArn"

    # An optional description of the framework.
    member framework_description : ::String, "FrameworkDescription"

    # The controls that make up the framework. Each control in the list has
    # a name, input parameters, and scope.
    member framework_controls : ::Array(AWS::Backup::FrameworkControl), "FrameworkControls"

    # The date and time that a framework is created, in ISO 8601
    # representation. The value of `CreationTime` is accurate to
    # milliseconds. For example, 2020-07-10T15:00:00.000-08:00 represents
    # the 10th of July 2020 at 3:00 PM 8 hours behind UTC.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The deployment status of a framework. The statuses are:
    #
    # `CREATE_IN_PROGRESS | UPDATE_IN_PROGRESS | DELETE_IN_PROGRESS |
    # COMPLETED | FAILED`
    member deployment_status : ::String, "DeploymentStatus"

    # A framework consists of one or more controls. Each control governs a
    # resource, such as backup plans, backup selections, backup vaults, or
    # recovery points. You can also turn Config recording on or off for each
    # resource. The statuses are:
    #
    # - `ACTIVE` when recording is turned on for all resources governed by
    #   the framework.
    # - `PARTIALLY_ACTIVE` when recording is turned off for at least one
    #   resource governed by the framework.
    # - `INACTIVE` when recording is turned off for all resources governed
    #   by the framework.
    # - `UNAVAILABLE` when Backup is unable to validate recording status at
    #   this time.
    member framework_status : ::String, "FrameworkStatus"

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `DescribeFrameworkOutput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods
  end

  class DescribeGlobalSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeGlobalSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the flags `isCrossAccountBackupEnabled`, `isMpaEnabled`
    # ('Mpa' refers to multi-party approval), and
    # `isDelegatedAdministratorEnabled`.
    #
    # - `isCrossAccountBackupEnabled`: Allow accounts in your organization
    #   to copy backups to other accounts.
    # - `isMpaEnabled`: Add cross-account access to your organization with
    #   the option to assign a Multi-party approval team to a logically
    #   air-gapped vault.
    # - `isDelegatedAdministratorEnabled`: Allow Backup to automatically
    #   synchronize delegated administrator permissions with Organizations.
    member global_settings : ::Hash(::String, ::String), "GlobalSettings"

    # The date and time that the supported flags were last updated. This
    # update is in Unix format and Coordinated Universal Time (UTC). The
    # value of `LastUpdateTime` is accurate to milliseconds. For example,
    # the value 1516925490.087 represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeProtectedResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class DescribeProtectedResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a resource. The format of the ARN
    # depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The type of Amazon Web Services resource saved as a recovery point;
    # for example, an Amazon EBS volume or an Amazon RDS database.
    member resource_type : ::String, "ResourceType"

    # The date and time that a resource was last backed up, in Unix format
    # and Coordinated Universal Time (UTC). The value of `LastBackupTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member last_backup_time : ::Time, "LastBackupTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the resource that belongs to the specified backup.
    member resource_name : ::String, "ResourceName"

    # The ARN (Amazon Resource Name) of the backup vault that contains the
    # most recent backup recovery point.
    member last_backup_vault_arn : ::String, "LastBackupVaultArn"

    # The ARN (Amazon Resource Name) of the most recent recovery point.
    member last_recovery_point_arn : ::String, "LastRecoveryPointArn"

    # The time, in minutes, that the most recent restore job took to
    # complete.
    member latest_restore_execution_time_minutes : ::Int64, "LatestRestoreExecutionTimeMinutes"

    # The creation date of the most recent restore job.
    member latest_restore_job_creation_date : ::Time, "LatestRestoreJobCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the most recent recovery point was created.
    member latest_restore_recovery_point_creation_date : ::Time, "LatestRestoreRecoveryPointCreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    # The account ID of the specified backup vault.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "backupVaultAccountId"}

    define_shape_methods
  end

  class DescribeRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An ARN that uniquely identifies a backup vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # An Amazon Resource Name (ARN) that uniquely identifies the source
    # vault where the resource was originally backed up in; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`. If
    # the recovery is restored to the same Amazon Web Services account or
    # Region, this value will be `null`.
    member source_backup_vault_arn : ::String, "SourceBackupVaultArn"

    # An ARN that uniquely identifies a saved resource. The format of the
    # ARN depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The type of Amazon Web Services resource to save as a recovery point;
    # for example, an Amazon Elastic Block Store (Amazon EBS) volume or an
    # Amazon Relational Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType"

    # Contains identifying information about the creation of a recovery
    # point, including the `BackupPlanArn`, `BackupPlanId`,
    # `BackupPlanVersion`, and `BackupRuleId` of the backup plan used to
    # create it.
    member created_by : AWS::Backup::RecoveryPointCreator, "CreatedBy"

    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # A status code specifying the state of the recovery point. For more
    # information, see [Recovery point
    # status](https://docs.aws.amazon.com/aws-backup/latest/devguide/applicationstackbackups.html#cfnrecoverypointstatus)
    # in the *Backup Developer Guide*.
    #
    # - `CREATING` status indicates that an Backup job has been initiated
    #   for a resource. The backup process has started and is actively
    #   processing a backup job for the associated recovery point.
    # - `AVAILABLE` status indicates that the backup was successfully
    #   created for the recovery point. The backup process has completed
    #   without any issues, and the recovery point is now ready for use.
    # - `PARTIAL` status indicates a composite recovery point has one or
    #   more nested recovery points that were not in the backup.
    # - `EXPIRED` status indicates that the recovery point has exceeded its
    #   retention period, but Backup lacks permission or is otherwise unable
    #   to delete it. To manually delete these recovery points, see [Step 3:
    #   Delete the recovery
    #   points](https://docs.aws.amazon.com/aws-backup/latest/devguide/gs-cleanup-resources.html#cleanup-backups)
    #   in the *Clean up resources* section of *Getting started*.
    # - `STOPPED` status occurs on a continuous backup where a user has
    #   taken some action that causes the continuous backup to be disabled.
    #   This can be caused by the removal of permissions, turning off
    #   versioning, turning off events being sent to EventBridge, or
    #   disabling the EventBridge rules that are put in place by Backup. For
    #   recovery points of Amazon S3, Amazon RDS, and Amazon Aurora
    #   resources, this status occurs when the retention period of a
    #   continuous backup rule is changed. To resolve `STOPPED` status,
    #   ensure that all requested permissions are in place and that
    #   versioning is enabled on the S3 bucket. Once these conditions are
    #   met, the next instance of a backup rule running will result in a new
    #   continuous recovery point being created. The recovery points with
    #   STOPPED status do not need to be deleted. For SAP HANA on Amazon EC2
    #   `STOPPED` status occurs due to user action, application
    #   misconfiguration, or backup failure. To ensure that future
    #   continuous backups succeed, refer to the recovery point status and
    #   check SAP HANA for details.
    member status : (AWS::Backup::RecoveryPointStatus | ::String), "Status", converter: AWS::Backup::Converters::RecoveryPointStatus

    # A status message explaining the status of the recovery point.
    member status_message : ::String, "StatusMessage"

    # The date and time that a recovery point is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the backup job that created this recovery point
    # was initiated, in Unix format and Coordinated Universal Time (UTC).
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a job to create a recovery point is completed,
    # in Unix format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The size, in bytes, of a backup.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # A `CalculatedLifecycle` object containing `DeleteAt` and
    # `MoveToColdStorageAt` timestamps.
    member calculated_lifecycle : AWS::Backup::CalculatedLifecycle, "CalculatedLifecycle"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Backups that are transitioned to cold storage must be stored in cold
    # storage for a minimum of 90 days. Therefore, the “retention”
    # setting must be 90 days greater than the “transition to cold after
    # days” setting. The “transition to cold after days” setting
    # cannot be changed after a backup has been transitioned to cold.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # The server-side encryption key used to protect your backups; for
    # example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A Boolean value that is returned as `TRUE` if the specified recovery
    # point is encrypted, or `FALSE` if the recovery point is not encrypted.
    member is_encrypted : ::Bool, "IsEncrypted", default: false

    # Specifies the storage class of the recovery point. Valid values are
    # `WARM` or `COLD`.
    member storage_class : (AWS::Backup::StorageClass | ::String), "StorageClass", converter: AWS::Backup::Converters::StorageClass

    # The date and time that a recovery point was last restored, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `LastRestoreTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member last_restore_time : ::Time, "LastRestoreTime", converter: AWS::JSON::EpochSecondsConverter

    # This is an ARN that uniquely identifies a parent (composite) recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member parent_recovery_point_arn : ::String, "ParentRecoveryPointArn"

    # The identifier of a resource within a composite group, such as nested
    # (child) recovery point belonging to a composite (parent) stack. The ID
    # is transferred from the [logical
    # ID](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resources-section-structure.html#resources-section-structure-syntax)
    # within a stack.
    member composite_member_identifier : ::String, "CompositeMemberIdentifier"

    # This returns the boolean value that a recovery point is a parent
    # (composite) job.
    member is_parent : ::Bool, "IsParent", default: false

    # The name of the resource that belongs to the specified backup.
    member resource_name : ::String, "ResourceName"

    # The type of vault in which the described recovery point is stored.
    member vault_type : (AWS::Backup::VaultType | ::String), "VaultType", converter: AWS::Backup::Converters::VaultType

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # A string in the form of a detailed message explaining the status of a
    # backup index associated with the recovery point.
    member index_status_message : ::String, "IndexStatusMessage"

    # The type of encryption key used for the recovery point. Valid values
    # are CUSTOMER_MANAGED_KMS_KEY for customer-managed keys or Amazon Web
    # Services_OWNED_KMS_KEY for Amazon Web Services-owned keys.
    member encryption_key_type : (AWS::Backup::EncryptionKeyType | ::String), "EncryptionKeyType", converter: AWS::Backup::Converters::EncryptionKeyType

    # Contains the latest scanning results against the recovery point and
    # currently include `MalwareScanner`, `ScanJobState`, `Findings`, and
    # `LastScanTimestamp`
    member scan_results : ::Array(AWS::Backup::ScanResult), "ScanResults"

    define_shape_methods
  end

  class DescribeRegionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeRegionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The services along with the opt-in preferences in the Region.
    member resource_type_opt_in_preference : ::Hash(::String, ::Bool), "ResourceTypeOptInPreference"

    # Returns whether Backup fully manages the backups for a resource type.
    #
    # For the benefits of full Backup management, see [Full Backup
    # management](https://docs.aws.amazon.com/aws-backup/latest/devguide/whatisbackup.html#full-management).
    #
    # For a list of resource types and whether each supports full Backup
    # management, see the [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table.
    #
    # If `"DynamoDB":false`, you can enable full Backup management for
    # DynamoDB backup by enabling [Backup's advanced DynamoDB backup
    # features](https://docs.aws.amazon.com/aws-backup/latest/devguide/advanced-ddb-backup.html#advanced-ddb-backup-enable-cli).
    member resource_type_management_preference : ::Hash(::String, ::Bool), "ResourceTypeManagementPreference"

    # Specifies whether you have opted in to incremental backups for each
    # resource type in the Region. When you opt in, each backup captures
    # only the changes made since your previous backup. Incremental backup
    # opt-in is currently available for Amazon DynamoDB.
    #
    # Consider opting in if your resources are large and change
    # infrequently, because incremental backups can reduce your backup
    # storage and backup time. To opt in, use the `UpdateRegionSettings`
    # API. For a list of the Backup features that each resource type
    # supports, see [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource).
    member resource_type_opt_in_incremental : ::Hash(::String, ::Bool), "ResourceTypeOptInIncremental"

    define_shape_methods
  end

  class DescribeReportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the report job. A unique, randomly generated,
    # Unicode, UTF-8 encoded string that is at most 1,024 bytes long. The
    # report job ID cannot be edited.
    member report_job_id : ::String, "ReportJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportJobId"}

    define_shape_methods
  end

  class DescribeReportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about a report job, including its completion and
    # creation times, report destination, unique report job ID, Amazon
    # Resource Name (ARN), report template, status, and status message.
    member report_job : AWS::Backup::ReportJob, "ReportJob"

    define_shape_methods
  end

  class DescribeReportPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a report plan.
    member report_plan_name : ::String, "ReportPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportPlanName"}

    define_shape_methods
  end

  class DescribeReportPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns details about the report plan that is specified by its name.
    # These details include the report plan's Amazon Resource Name (ARN),
    # description, settings, delivery channel, deployment status, creation
    # time, and last attempted and successful run times.
    member report_plan : AWS::Backup::ReportPlan, "ReportPlan"

    define_shape_methods
  end

  class DescribeRestoreJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies the job that restores a recovery point.
    member restore_job_id : ::String, "RestoreJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreJobId"}

    define_shape_methods
  end

  class DescribeRestoreJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the account ID that owns the restore job.
    member account_id : ::String, "AccountId"

    # Uniquely identifies the job that restores a recovery point.
    member restore_job_id : ::String, "RestoreJobId"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The Amazon Resource Name (ARN) of the original resource that was
    # backed up. This provides context about what resource is being
    # restored.
    member source_resource_arn : ::String, "SourceResourceArn"

    # The Amazon Resource Name (ARN) of the backup vault containing the
    # recovery point being restored. This helps identify vault access
    # policies and permissions.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The date and time that a restore job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a job to restore a recovery point is completed,
    # in Unix format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # Status code specifying the state of the job that is initiated by
    # Backup to restore a recovery point.
    member status : (AWS::Backup::RestoreJobStatus | ::String), "Status", converter: AWS::Backup::Converters::RestoreJobStatus

    # A message showing the status of a job to restore a recovery point.
    member status_message : ::String, "StatusMessage"

    # Contains an estimated percentage that is complete of a job at the time
    # the job status was queried.
    member percent_done : ::String, "PercentDone"

    # The size, in bytes, of the restored resource.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # The amount of time in minutes that a job restoring a recovery point is
    # expected to take.
    member expected_completion_time_minutes : ::Int64, "ExpectedCompletionTimeMinutes"

    # The Amazon Resource Name (ARN) of the resource that was created by the
    # restore job.
    #
    # The format of the ARN depends on the resource type of the backed-up
    # resource.
    member created_resource_arn : ::String, "CreatedResourceArn"

    # Returns metadata associated with a restore job listed by resource
    # type.
    member resource_type : ::String, "ResourceType"

    # The creation date of the recovery point made by the specifed restore
    # job.
    member recovery_point_creation_date : ::Time, "RecoveryPointCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Contains identifying information about the creation of a restore job.
    member created_by : AWS::Backup::RestoreJobCreator, "CreatedBy"

    # The status of validation run on the indicated restore job.
    member validation_status : (AWS::Backup::RestoreValidationStatus | ::String), "ValidationStatus", converter: AWS::Backup::Converters::RestoreValidationStatus

    # The status message.
    member validation_status_message : ::String, "ValidationStatusMessage"

    # The status of the data generated by the restore test.
    member deletion_status : (AWS::Backup::RestoreDeletionStatus | ::String), "DeletionStatus", converter: AWS::Backup::Converters::RestoreDeletionStatus

    # This describes the restore job deletion status.
    member deletion_status_message : ::String, "DeletionStatusMessage"

    # This is a boolean value indicating whether the restore job is a parent
    # (composite) restore job.
    member is_parent : ::Bool, "IsParent", default: false

    # This is the unique identifier of the parent restore job for the
    # selected restore job.
    member parent_job_id : ::String, "ParentJobId"

    define_shape_methods
  end

  class DescribeScanJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a request to Backup to scan a resource.
    member scan_job_id : ::String, "ScanJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "ScanJobId"}

    define_shape_methods
  end

  class DescribeScanJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the account ID that owns the scan job.
    #
    # Pattern: `^[0-9]{12}$`
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`
    member backup_vault_arn : ::String, "BackupVaultArn", required: true

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    #
    # Pattern: `^[a-zA-Z0-9\-\_\.]{2,50}$`
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    member created_by : AWS::Backup::ScanJobCreator, "CreatedBy", required: true

    # **Required.**
    # The date and time that a backup index finished creation, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The scanning engine used for the corresponding scan job. Currently
    # only `GUARDUTY` is supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, required: true

    # **Required.**
    # An ARN that uniquely identifies the target recovery point for
    # scanning.; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # An ARN that uniquely identifies the source resource of the
    # corresponding recovery point ARN.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The type of Amazon Web Services Resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume.
    #
    # Pattern: `^[a-zA-Z0-9\-\_\.]{1,50}$`
    member resource_type : (AWS::Backup::ScanResourceType | ::String), "ResourceType", converter: AWS::Backup::Converters::ScanResourceType, required: true

    # **Required.**
    # The scan job ID that uniquely identified the request to Backup.
    member scan_job_id : ::String, "ScanJobId", required: true

    # **Required.**
    # Specifies the scan type used for the scan job.
    member scan_mode : (AWS::Backup::ScanMode | ::String), "ScanMode", converter: AWS::Backup::Converters::ScanMode, required: true

    # **Required.**
    # Specifies the scanner IAM role ARN used to for the scan job.
    member scanner_role_arn : ::String, "ScannerRoleArn", required: true

    # **Required.**
    # The current state of a scan job.
    member state : (AWS::Backup::ScanState | ::String), "State", converter: AWS::Backup::Converters::ScanState, required: true

    # The date and time that a backup index finished creation, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The point in time the scan job scanned up to for a continuous backup.
    member continuous_scan_end_time : ::Time, "ContinuousScanEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The point in time the scan job started scan from for a continuous
    # backup.
    member continuous_scan_start_time : ::Time, "ContinuousScanStartTime", converter: AWS::JSON::EpochSecondsConverter

    # An ARN that uniquely identifies the base recovery point for scanning.
    # This field will only be populated when an incremental scan job has
    # taken place.
    member scan_base_recovery_point_arn : ::String, "ScanBaseRecoveryPointArn"

    # The scan ID generated by Amazon GuardDuty for the corresponding Scan
    # Job ID request from Backup.
    member scan_id : ::String, "ScanId"

    # Contains the `ScanResultsStatus` for the scanning job and returns
    # `THREATS_FOUND` or `NO_THREATS_FOUND` for completed jobs.
    member scan_result : AWS::Backup::ScanResultInfo, "ScanResult"

    # A detailed message explaining the status of the job to back up a
    # resource.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  class DisassociateBackupVaultMpaApprovalTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the backup vault from which to disassociate the MPA
    # approval team.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # An optional comment explaining the reason for disassociating the MPA
    # approval team from the backup vault.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateRecoveryPointFromParentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where the child (nested) recovery
    # point is stored. Backup vaults are identified by names that are unique
    # to the account used to create them and the Amazon Web Services Region
    # where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the child
    # (nested) recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45.`
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  class DisassociateRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of an Backup vault.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies an Backup
    # recovery point.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::EncryptionKeyType, EncryptionKeyType,
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
  )

  class ExportBackupPlanTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    define_shape_methods
  end

  class ExportBackupPlanTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The body of a backup plan template in JSON format.
    #
    # **Note:**
    #
    # This is a signed JSON document that cannot be modified before being
    # passed to `GetBackupPlanFromJSON.`
    member backup_plan_template_json : ::String, "BackupPlanTemplateJson"

    define_shape_methods
  end

  # Contains detailed information about a framework. Frameworks contain
  # controls, which evaluate and report on your backup events and resources.
  # Frameworks generate daily compliance results.
  class Framework
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of a framework. This name is between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member framework_name : ::String, "FrameworkName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member framework_arn : ::String, "FrameworkArn"

    # An optional description of the framework with a maximum 1,024
    # characters.
    member framework_description : ::String, "FrameworkDescription"

    # The number of controls contained by the framework.
    member number_of_controls : ::Int32, "NumberOfControls", default: 0

    # The date and time that a framework is created, in ISO 8601
    # representation. The value of `CreationTime` is accurate to
    # milliseconds. For example, 2020-07-10T15:00:00.000-08:00 represents
    # the 10th of July 2020 at 3:00 PM 8 hours behind UTC.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The deployment status of a framework. The statuses are:
    #
    # `CREATE_IN_PROGRESS | UPDATE_IN_PROGRESS | DELETE_IN_PROGRESS |
    # COMPLETED | FAILED`
    member deployment_status : ::String, "DeploymentStatus"

    define_shape_methods
  end

  # Contains detailed information about all of the controls of a framework.
  # Each framework must contain at least one control.
  class FrameworkControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a control. This name is between 1 and 256 characters.
    member control_name : ::String, "ControlName", required: true

    # The name/value pairs.
    member control_input_parameters : ::Array(AWS::Backup::ControlInputParameter), "ControlInputParameters"

    # The scope of a control. The control scope defines what the control
    # will evaluate. Three examples of control scopes are: a specific backup
    # plan, all backup plans with a specific tag, or all backup plans.
    #
    # For more information, see
    # [`ControlScope`.](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_ControlScope.html)
    member control_scope : AWS::Backup::ControlScope, "ControlScope"

    define_shape_methods
  end

  class GetBackupPlanFromJSONRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A customer-supplied backup plan document in JSON format.
    member backup_plan_template_json : ::String, "BackupPlanTemplateJson", required: true

    define_shape_methods
  end

  class GetBackupPlanFromJSONResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the body of a backup plan. Includes a `BackupPlanName` and
    # one or more sets of `Rules`.
    member backup_plan : AWS::Backup::BackupPlan, "BackupPlan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBackupPlanFromTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a stored backup plan template.
    member backup_plan_template_id : ::String, "BackupPlanTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanTemplateId"}

    define_shape_methods
  end

  class GetBackupPlanFromTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the body of a backup plan based on the target template,
    # including the name, rules, and backup vault of the plan.
    member backup_plan_document : AWS::Backup::BackupPlan, "BackupPlanDocument"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan_document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBackupPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version IDs cannot be edited.
    member version_id : ::String, "VersionId", ignore_serialize: true, http: {location: :query, wire: "versionId"}

    # Number of future scheduled backup runs to preview. When set to 0
    # (default), no scheduled runs preview is included in the response.
    # Valid range is 0-10.
    member max_scheduled_runs_preview : ::Int32, "MaxScheduledRunsPreview", ignore_serialize: true, http: {location: :query, wire: "MaxScheduledRunsPreview"}

    define_shape_methods
  end

  class GetBackupPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the body of a backup plan. Includes a `BackupPlanName` and
    # one or more sets of `Rules`.
    member backup_plan : AWS::Backup::BackupPlan, "BackupPlan"

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version IDs cannot be edited.
    member version_id : ::String, "VersionId"

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time that a backup plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a backup plan is deleted, in Unix format and
    # Coordinated Universal Time (UTC). The value of `DeletionDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member deletion_date : ::Time, "DeletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The last time this backup plan was run. A date and time, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `LastExecutionDate` is accurate to milliseconds. For example, the
    # value 1516925490.087 represents Friday, January 26, 2018 12:11:30.087
    # AM.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # Contains a list of `BackupOptions` for each resource type. The list is
    # populated only if the advanced option is set for the backup plan.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    # List of upcoming scheduled backup runs. Only included when
    # `MaxScheduledRunsPreview` parameter is greater than 0. Contains up to
    # 10 future backup executions with their scheduled times, execution
    # types, and associated rule IDs.
    member scheduled_runs_preview : ::Array(AWS::Backup::ScheduledPlanExecutionMember), "ScheduledRunsPreview"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan="
      io << "[REDACTED]"
      io << ", backup_plan_id="
      @backup_plan_id.inspect(io)
      io << ", backup_plan_arn="
      @backup_plan_arn.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", deletion_date="
      @deletion_date.inspect(io)
      io << ", last_execution_date="
      @last_execution_date.inspect(io)
      io << ", advanced_backup_settings="
      @advanced_backup_settings.inspect(io)
      io << ", scheduled_runs_preview="
      @scheduled_runs_preview.inspect(io)
      io << ">"
    end
  end

  class GetBackupSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # **Required.**
    # Uniquely identifies the body of a request to assign a set of resources
    # to a backup plan.
    member selection_id : ::String, "SelectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SelectionId"}

    define_shape_methods
  end

  class GetBackupSelectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the body of a request to assign a set of resources to a
    # backup plan.
    member backup_selection : AWS::Backup::BackupSelection, "BackupSelection"

    # Uniquely identifies the body of a request to assign a set of resources
    # to a backup plan.
    member selection_id : ::String, "SelectionId"

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # The date and time a backup selection is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A unique string that identifies the request and allows failed requests
    # to be retried without the risk of running the operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    define_shape_methods
  end

  class GetBackupVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class GetBackupVaultAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The backup vault access policy document in JSON format.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetBackupVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    define_shape_methods
  end

  class GetBackupVaultNotificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # An ARN that uniquely identifies an Amazon Simple Notification Service
    # (Amazon SNS) topic; for example,
    # `arn:aws:sns:us-west-2:111122223333:MyTopic`.
    member sns_topic_arn : ::String, "SNSTopicArn"

    # An array of events that indicate the status of jobs to back up
    # resources to the backup vault.
    member backup_vault_events : ::Array((AWS::Backup::BackupVaultEvent | ::String)), "BackupVaultEvents", converter: ::JSON::ArrayConverter(AWS::Backup::Converters::BackupVaultEvent)

    # The configuration that Backup uses to deliver file-level error reports
    # for jobs in this local backup vault to an Amazon S3 bucket. This value
    # is returned only for local backup vaults that have reports configured.
    member reports_in_s3 : AWS::Backup::ReportsInS3Configuration, "ReportsInS3"

    define_shape_methods
  end

  class GetLegalHoldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId", ignore_serialize: true, required: true, http: {location: :label, wire: "LegalHoldId"}

    define_shape_methods
  end

  class GetLegalHoldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the legal hold.
    member title : ::String, "Title"

    # The status of the legal hold.
    member status : (AWS::Backup::LegalHoldStatus | ::String), "Status", converter: AWS::Backup::Converters::LegalHoldStatus

    # The description of the legal hold.
    member description : ::String, "Description"

    # The reason for removing the legal hold.
    member cancel_description : ::String, "CancelDescription"

    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId"

    # The framework ARN for the specified legal hold. The format of the ARN
    # depends on the resource type.
    member legal_hold_arn : ::String, "LegalHoldArn"

    # The time when the legal hold was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time when the legal hold was cancelled.
    member cancellation_date : ::Time, "CancellationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time until which the legal hold record is retained.
    member retain_record_until : ::Time, "RetainRecordUntil", converter: AWS::JSON::EpochSecondsConverter

    # The criteria to assign a set of resources, such as resource types or
    # backup vaults.
    member recovery_point_selection : AWS::Backup::RecoveryPointSelection, "RecoveryPointSelection"

    define_shape_methods
  end

  class GetPITRMalwareScanResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ARN that uniquely identifies the target recovery point for
    # scanning; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :query, wire: "RecoveryPointArn"}

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :query, wire: "BackupVaultName"}

    # **Required.**
    # The point in time within the continuous backup to examine for malware
    # scan results.
    member scan_end_time : ::Time, "ScanEndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "ScanEndTime"}

    # **Required.**
    # The scanning engine used for the corresponding scan job. Currently
    # only `GUARDDUTY` is supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, ignore_serialize: true, required: true, http: {location: :query, wire: "MalwareScanner"}

    define_shape_methods
  end

  class GetPITRMalwareScanResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The point in time that was queried. This echoes back the time
    # specified in the request.
    member scan_end_time : ::Time, "ScanEndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Contains the `ScanResultStatus` for the scan and returns
    # `THREATS_FOUND`, `NO_THREATS_FOUND`, or `UNKNOWN`.
    member scan_result : AWS::Backup::ScanResultInfo, "ScanResult", required: true

    # The completion time of the most recent scan job that covered the
    # specified point in time.
    member last_scan_job_time : ::Time, "LastScanJobTime", converter: AWS::JSON::EpochSecondsConverter

    # The scan ID generated by Amazon GuardDuty for the corresponding Scan
    # Job ID request from Backup.
    member scan_id : ::String, "ScanId"

    # Specifies the scan type used for the scan job.
    member scan_mode : (AWS::Backup::ScanMode | ::String), "ScanMode", converter: AWS::Backup::Converters::ScanMode

    define_shape_methods
  end

  class GetRecoveryPointIndexDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    #
    # Accepted characters include lowercase letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  class GetRecoveryPointIndexDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # An ARN that uniquely identifies the backup vault where the recovery
    # point index is stored.
    #
    # For example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # A string of the Amazon Resource Name (ARN) that uniquely identifies
    # the source resource.
    member source_resource_arn : ::String, "SourceResourceArn"

    # The date and time that a backup index was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member index_creation_date : ::Time, "IndexCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a backup index was deleted, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member index_deletion_date : ::Time, "IndexDeletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a backup index finished creation, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member index_completion_date : ::Time, "IndexCompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # A detailed message explaining the status of a backup index associated
    # with the recovery point.
    member index_status_message : ::String, "IndexStatusMessage"

    # Count of items within the backup index associated with the recovery
    # point.
    member total_items_indexed : ::Int64, "TotalItemsIndexed"

    define_shape_methods
  end

  class GetRecoveryPointRestoreMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    # The account ID of the specified backup vault.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "backupVaultAccountId"}

    define_shape_methods
  end

  class GetRecoveryPointRestoreMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a backup vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The set of metadata key-value pairs that describe the original
    # configuration of the backed-up resource. These values vary depending
    # on the service that is being restored.
    member restore_metadata : ::Hash(::String, ::String), "RestoreMetadata"

    # The resource type of the recovery point.
    member resource_type : ::String, "ResourceType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_arn="
      @backup_vault_arn.inspect(io)
      io << ", recovery_point_arn="
      @recovery_point_arn.inspect(io)
      io << ", restore_metadata="
      io << "[REDACTED]"
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ">"
    end
  end

  class GetRestoreJobMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is a unique identifier of a restore job within Backup.
    member restore_job_id : ::String, "RestoreJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreJobId"}

    define_shape_methods
  end

  class GetRestoreJobMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is a unique identifier of a restore job within Backup.
    member restore_job_id : ::String, "RestoreJobId"

    # This contains the metadata of the specified backup job.
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " restore_job_id="
      @restore_job_id.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRestoreTestingInferredMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account ID of the specified backup vault.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "BackupVaultAccountId"}

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web ServicesRegion where they are created.
    # They consist of letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :query, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :query, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  class GetRestoreTestingInferredMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is a string map of the metadata inferred from the request.
    member inferred_metadata : ::Hash(::String, ::String), "InferredMetadata", required: true

    define_shape_methods
  end

  class GetRestoreTestingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required unique name of the restore testing plan.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    define_shape_methods
  end

  class GetRestoreTestingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the body of a restore testing plan. Includes
    # `RestoreTestingPlanName`.
    member restore_testing_plan : AWS::Backup::RestoreTestingPlanForGet, "RestoreTestingPlan", required: true

    define_shape_methods
  end

  class GetRestoreTestingSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required unique name of the restore testing plan.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    # **Required.**
    # Required unique name of the restore testing selection.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingSelectionName"}

    define_shape_methods
  end

  class GetRestoreTestingSelectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique name of the restore testing selection.
    member restore_testing_selection : AWS::Backup::RestoreTestingSelectionForGet, "RestoreTestingSelection", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " restore_testing_selection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSupportedResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a string with the supported Amazon Web Services resource
    # types:
    #
    # - `Aurora` for Amazon Aurora
    # - `CloudFormation` for CloudFormation
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `EKS` for Amazon Elastic Kubernetes Service
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `Redshift` for Amazon Redshift
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    # - `SAP HANA on Amazon EC2` for SAP HANA databases on Amazon Elastic
    #   Compute Cloud instances
    # - `Storage Gateway` for Storage Gateway
    # - `Timestream` for Amazon Timestream
    # - `VirtualMachine` for VMware virtual machines
    member resource_types : ::Array(::String), "ResourceTypes"

    define_shape_methods
  end

  class GetTieringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a tiering configuration.
    member tiering_configuration_name : ::String, "TieringConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "TieringConfigurationName"}

    define_shape_methods
  end

  class GetTieringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the body of a tiering configuration. Includes
    # `TieringConfigurationName`.
    member tiering_configuration : AWS::Backup::TieringConfiguration, "TieringConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::Index, Index,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This is an optional array within a BackupRule.
  #
  # IndexAction consists of one ResourceTypes.
  class IndexAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # 0 or 1 index action will be accepted for each BackupRule.
    #
    # Valid values:
    #
    # - `EBS` for Amazon Elastic Block Store
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    member resource_types : ::Array(::String), "ResourceTypes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::IndexStatus, IndexStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # This is a recovery point that has an associated backup index.
  #
  # Only recovery points with a backup index can be included in a search.
  class IndexedRecoveryPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # A string of the Amazon Resource Name (ARN) that uniquely identifies
    # the source resource.
    member source_resource_arn : ::String, "SourceResourceArn"

    # This specifies the IAM role ARN used for this operation.
    #
    # For example, arn:aws:iam::123456789012:role/S3Access
    member iam_role_arn : ::String, "IamRoleArn"

    # The date and time that a backup was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member backup_creation_date : ::Time, "BackupCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The resource type of the indexed recovery point.
    #
    # - `EBS` for Amazon Elastic Block Store
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    member resource_type : ::String, "ResourceType"

    # The date and time that a backup index was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member index_creation_date : ::Time, "IndexCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # A string in the form of a detailed message explaining the status of a
    # backup index associated with the recovery point.
    member index_status_message : ::String, "IndexStatusMessage"

    # An ARN that uniquely identifies the backup vault where the recovery
    # point index is stored.
    #
    # For example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    define_shape_methods
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # Indicates that something is wrong with a parameter's value. For example,
  # the value is out of range.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # Indicates that something is wrong with the input to the request. For
  # example, a parameter is of the wrong type.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidResourceStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # Backup is already performing an action on this recovery point. It can't
  # perform the action you requested until the first action finishes. Try
  # again later.
  class InvalidResourceStateException < ServiceError
    json_error InvalidResourceStateExceptionPayload, message: message, message_key: "Message"
  end

  # Pair of two related strings. Allowed characters are letters, white
  # space, and numbers that can be represented in UTF-8 and the following
  # characters: `+ - = . _ : /`
  class KeyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key (String). The key can't start with `aws:`.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 128.
    #
    # Pattern: `^(?![aA]{1}[wW]{1}[sS]{1}:)([\p{L}\p{Z}\p{N}_.:/=+\-@]+)$`
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the key.
    #
    # Length Constraints: Maximum length of 256.
    #
    # Pattern: `^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$`
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Contains information about the latest update to an MPA approval team
  # association.
  class LatestMpaApprovalTeamUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the MPA session associated with this update.
    member mpa_session_arn : ::String, "MpaSessionArn"

    # The current status of the MPA approval team update.
    member status : (AWS::Backup::MpaSessionStatus | ::String), "Status", converter: AWS::Backup::Converters::MpaSessionStatus

    # A message describing the current status of the MPA approval team
    # update.
    member status_message : ::String, "StatusMessage"

    # The date and time when the MPA approval team update was initiated.
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the MPA approval team update will expire.
    member expiry_date : ::Time, "ExpiryDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about the latest request to revoke access to a
  # backup vault.
  class LatestRevokeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the MPA session associated with this revoke request.
    member mpa_session_arn : ::String, "MpaSessionArn"

    # The current status of the revoke request.
    member status : (AWS::Backup::MpaRevokeSessionStatus | ::String), "Status", converter: AWS::Backup::Converters::MpaRevokeSessionStatus

    # A message describing the current status of the revoke request.
    member status_message : ::String, "StatusMessage"

    # The date and time when the revoke request was initiated.
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the revoke request will expire.
    member expiry_date : ::Time, "ExpiryDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A legal hold is an administrative tool that helps prevent backups from
  # being deleted while under a hold. While the hold is in place, backups
  # under a hold cannot be deleted and lifecycle policies that would alter
  # the backup status (such as transition to cold storage) are delayed until
  # the legal hold is removed. A backup can have more than one legal hold.
  # Legal holds are applied to one or more backups (also known as recovery
  # points). These backups can be filtered by resource types and by resource
  # IDs.
  class LegalHold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of a legal hold.
    member title : ::String, "Title"

    # The status of the legal hold.
    member status : (AWS::Backup::LegalHoldStatus | ::String), "Status", converter: AWS::Backup::Converters::LegalHoldStatus

    # The description of a legal hold.
    member description : ::String, "Description"

    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId"

    # The Amazon Resource Name (ARN) of the legal hold; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member legal_hold_arn : ::String, "LegalHoldArn"

    # The time when the legal hold was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time when the legal hold was cancelled.
    member cancellation_date : ::Time, "CancellationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::LegalHoldStatus, LegalHoldStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Canceling, "CANCELING", ""},
    {Canceled, "CANCELED", ""},
  )

  # Specifies the time period, in days, before a recovery point transitions
  # to cold storage or is deleted.
  #
  # Backups transitioned to cold storage must be stored in cold storage for
  # a minimum of 90 days. Therefore, on the console, the retention setting
  # must be 90 days greater than the transition to cold after days setting.
  # The transition to cold after days setting can't be changed after a
  # backup has been transitioned to cold.
  #
  # Resource types that can transition to cold storage are listed in the
  # [Feature availability by
  # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
  # table. Backup ignores this expression for other resource types.
  #
  # To remove the existing lifecycle and retention periods and keep your
  # recovery points indefinitely, specify -1 for
  # `MoveToColdStorageAfterDays` and `DeleteAfterDays`.
  class Lifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days after creation that a recovery point is moved to
    # cold storage.
    member move_to_cold_storage_after_days : ::Int64, "MoveToColdStorageAfterDays"

    # The number of days after creation that a recovery point is deleted.
    # This value must be at least 90 days after the number of days specified
    # in `MoveToColdStorageAfterDays`.
    member delete_after_days : ::Int64, "DeleteAfterDays"

    # If the value is true, your backup plan transitions supported resources
    # to archive (cold) storage tier in accordance with your lifecycle
    # settings.
    member opt_in_to_archive_for_supported_resources : ::Bool, "OptInToArchiveForSupportedResources"

    # The event after which a recovery point is deleted. A recovery point
    # with both `DeleteAfterDays` and `DeleteAfterEvent` will delete after
    # whichever condition is satisfied first. Not valid as an input.
    #
    # Valid values: `DELETE_AFTER_COPY` | `DELETE_AFTER_NEXT_BACKUP`.
    member delete_after_event : (AWS::Backup::LifecycleDeleteAfterEvent | ::String), "DeleteAfterEvent", converter: AWS::Backup::Converters::LifecycleDeleteAfterEvent

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::LifecycleDeleteAfterEvent, LifecycleDeleteAfterEvent,
    {DeleteAfterCopy, "DELETE_AFTER_COPY", ""},
    {DeleteAfterNextBackup, "DELETE_AFTER_NEXT_BACKUP", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # A limit in the request has been exceeded; for example, a maximum number
  # of items allowed in a request.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Contains metadata about a backup access point.
  class ListAccessPointsMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the backup
    # access point.
    member access_point_arn : ::String, "AccessPointArn", required: true

    # **Required.**
    # Metadata for the backup access point. After the backup access point
    # reaches the `AVAILABLE` status, this map contains `S3AccessPointArn`
    # and `S3AccessPointAlias`, which you use with standard Amazon S3 read
    # APIs to access the backup data. For continuous recovery points, this
    # map also contains `AccessPointInTime` (in format
    # `2021-11-27T03:30:27Z`). The access point provides access to the
    # content present in the backup at that specific time.
    member access_point_metadata : ::Hash(::String, ::String), "AccessPointMetadata", required: true

    # **Required.**
    # The name of the backup vault that contains the recovery point.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    # The date and time that the backup access point was created, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the backup access point.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recovery point that the backup
    # access point provides access to.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that was backed up,
    # such as an Amazon S3 bucket.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The type of Amazon Web Services resource associated with the recovery
    # point. For example, `S3` for Amazon Simple Storage Service.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The current status of the backup access point.
    member status : (AWS::Backup::AccessPointStatus | ::String), "Status", converter: AWS::Backup::Converters::AccessPointStatus, required: true

    # The Amazon Resource Name (ARN) of the backup vault that contains the
    # recovery point.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # A message that provides additional detail about the status of the
    # backup access point, such as the reason a creation or deletion attempt
    # failed.
    member status_message : ::String, "StatusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_point_arn="
      @access_point_arn.inspect(io)
      io << ", access_point_metadata="
      io << "[REDACTED]"
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", recovery_point_arn="
      @recovery_point_arn.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", backup_vault_arn="
      @backup_vault_arn.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ">"
    end
  end

  class ListBackupAccessPointsByRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the recovery point whose backup
    # access points you want to list.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    define_shape_methods
  end

  class ListBackupAccessPointsByRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of backup access points, each containing metadata such as its
    # name, ARN, status, and associated recovery point.
    member backup_access_points : ::Array(AWS::Backup::ListAccessPointsMember), "BackupAccessPoints", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_access_points="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBackupAccessPointsByResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose backup access
    # points you want to list.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListBackupAccessPointsByResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of backup access points, each containing metadata such as its
    # name, ARN, status, and associated recovery point.
    member backup_access_points : ::Array(AWS::Backup::ListAccessPointsMember), "BackupAccessPoints", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_access_points="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBackupAccessPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListBackupAccessPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of backup access points, each containing metadata such as its
    # name, ARN, status, and associated recovery point.
    member backup_access_points : ::Array(AWS::Backup::ListAccessPointsMember), "BackupAccessPoints", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_access_points="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBackupJobSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns the job count for the specified account.
    #
    # If the request is sent from a member account or an account not part of
    # Amazon Web Services Organizations, jobs within requestor's account
    # will be returned.
    #
    # Root, admin, and delegated administrator accounts can use the value
    # ANY to return job counts from every account in the organization.
    #
    # `AGGREGATE_ALL` aggregates job counts from all accounts within the
    # authenticated organization, then returns the sum.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    # This parameter returns the job count for jobs with the specified
    # state.
    #
    # The the value ANY returns count of all states.
    #
    # `AGGREGATE_ALL` aggregates job counts for all states and returns the
    # sum.
    #
    # `Completed with issues` is a status found only in the Backup console.
    # For API, this status refers to jobs with a state of `COMPLETED` and a
    # `MessageCategory` with a value other than `SUCCESS`; that is, the
    # status is completed but comes with a status message. To obtain the job
    # count for `Completed with issues`, run two GET requests, and subtract
    # the second, smaller number:
    #
    # GET
    # /audit/backup-job-summaries?AggregationPeriod=FOURTEEN_DAYS&State=COMPLETED
    #
    # GET
    # /audit/backup-job-summaries?AggregationPeriod=FOURTEEN_DAYS&MessageCategory=SUCCESS&State=COMPLETED
    member state : (AWS::Backup::BackupJobStatus | ::String), "State", converter: AWS::Backup::Converters::BackupJobStatus, ignore_serialize: true, http: {location: :query, wire: "State"}

    # Returns the job count for the specified resource type. Use request
    # `GetSupportedResourceTypes` to obtain strings for supported resource
    # types.
    #
    # The the value ANY returns count of all resource types.
    #
    # `AGGREGATE_ALL` aggregates job counts for all resource types and
    # returns the sum.
    #
    # The type of Amazon Web Services resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "ResourceType"}

    # This parameter returns the job count for the specified message
    # category.
    #
    # Example accepted strings include `AccessDenied`, `Success`, and
    # `InvalidParameters`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of accepted MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member message_category : ::String, "MessageCategory", ignore_serialize: true, http: {location: :query, wire: "MessageCategory"}

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : (AWS::Backup::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::Backup::Converters::AggregationPeriod, ignore_serialize: true, http: {location: :query, wire: "AggregationPeriod"}

    # The maximum number of items to be returned.
    #
    # The value is an integer. Range of accepted values is from 1 to 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListBackupJobSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary information.
    member backup_job_summaries : ::Array(AWS::Backup::BackupJobSummary), "BackupJobSummaries"

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : ::String, "AggregationPeriod"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBackupJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Returns only backup jobs that match the specified resource Amazon
    # Resource Name (ARN).
    member by_resource_arn : ::String, "ByResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # Returns only backup jobs that are in the specified state.
    #
    # `Completed with issues` is a status found only in the Backup console.
    # For API, this status refers to jobs with a state of `COMPLETED` and a
    # `MessageCategory` with a value other than `SUCCESS`; that is, the
    # status is completed but comes with a status message.
    #
    # To obtain the job count for `Completed with issues`, run two GET
    # requests, and subtract the second, smaller number:
    #
    # GET /backup-jobs/?state=COMPLETED
    #
    # GET /backup-jobs/?messageCategory=SUCCESS&state=COMPLETED
    member by_state : (AWS::Backup::BackupJobState | ::String), "ByState", converter: AWS::Backup::Converters::BackupJobState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # Returns only backup jobs that will be stored in the specified backup
    # vault. Backup vaults are identified by names that are unique to the
    # account used to create them and the Amazon Web Services Region where
    # they are created.
    member by_backup_vault_name : ::String, "ByBackupVaultName", ignore_serialize: true, http: {location: :query, wire: "backupVaultName"}

    # Returns only backup jobs that were created before the specified date.
    member by_created_before : ::Time, "ByCreatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore"}

    # Returns only backup jobs that were created after the specified date.
    member by_created_after : ::Time, "ByCreatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter"}

    # Returns only backup jobs for the specified resources:
    #
    # - `Aurora` for Amazon Aurora
    # - `CloudFormation` for CloudFormation
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `EKS` for Amazon Elastic Kubernetes Service
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `Redshift` for Amazon Redshift
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    # - `SAP HANA on Amazon EC2` for SAP HANA databases on Amazon Elastic
    #   Compute Cloud instances
    # - `Storage Gateway` for Storage Gateway
    # - `Timestream` for Amazon Timestream
    # - `VirtualMachine` for VMware virtual machines
    member by_resource_type : ::String, "ByResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The account ID to list the jobs from. Returns only backup jobs
    # associated with the specified account ID.
    #
    # If used from an Organizations management account, passing `*` returns
    # all jobs across the organization.
    member by_account_id : ::String, "ByAccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # Returns only backup jobs completed after a date expressed in Unix
    # format and Coordinated Universal Time (UTC).
    member by_complete_after : ::Time, "ByCompleteAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeAfter"}

    # Returns only backup jobs completed before a date expressed in Unix
    # format and Coordinated Universal Time (UTC).
    member by_complete_before : ::Time, "ByCompleteBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeBefore"}

    # This is a filter to list child (nested) jobs based on parent job ID.
    member by_parent_job_id : ::String, "ByParentJobId", ignore_serialize: true, http: {location: :query, wire: "parentJobId"}

    # This is an optional parameter that can be used to filter out jobs with
    # a MessageCategory which matches the value you input.
    #
    # Example strings may include `AccessDenied`, `SUCCESS`,
    # `AGGREGATE_ALL`, and `InvalidParameters`.
    #
    # View
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    #
    # The wildcard () returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member by_message_category : ::String, "ByMessageCategory", ignore_serialize: true, http: {location: :query, wire: "messageCategory"}

    define_shape_methods
  end

  class ListBackupJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures containing metadata about your backup jobs
    # returned in JSON format.
    member backup_jobs : ::Array(AWS::Backup::BackupJob), "BackupJobs"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBackupPlanTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBackupPlanTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # An array of template list items containing metadata about your saved
    # templates.
    member backup_plan_templates_list : ::Array(AWS::Backup::BackupPlanTemplatesListMember), "BackupPlanTemplatesList"

    define_shape_methods
  end

  class ListBackupPlanVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBackupPlanVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # An array of version list items containing metadata about your backup
    # plans.
    member backup_plan_versions_list : ::Array(AWS::Backup::BackupPlansListMember), "BackupPlanVersionsList"

    define_shape_methods
  end

  class ListBackupPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A Boolean value with a default value of `FALSE` that returns deleted
    # backup plans when set to `TRUE`.
    member include_deleted : ::Bool, "IncludeDeleted", ignore_serialize: true, http: {location: :query, wire: "includeDeleted"}

    define_shape_methods
  end

  class ListBackupPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # Information about the backup plans.
    member backup_plans_list : ::Array(AWS::Backup::BackupPlansListMember), "BackupPlansList"

    define_shape_methods
  end

  class ListBackupSelectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBackupSelectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # An array of backup selection list items containing metadata about each
    # resource in the list.
    member backup_selections_list : ::Array(AWS::Backup::BackupSelectionsListMember), "BackupSelectionsList"

    define_shape_methods
  end

  class ListBackupVaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This parameter will sort the list of vaults by vault type.
    member by_vault_type : (AWS::Backup::VaultType | ::String), "ByVaultType", converter: AWS::Backup::Converters::VaultType, ignore_serialize: true, http: {location: :query, wire: "vaultType"}

    # This parameter will sort the list of vaults by shared vaults.
    member by_shared : ::Bool, "ByShared", ignore_serialize: true, http: {location: :query, wire: "shared"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBackupVaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of backup vault list members containing vault metadata,
    # including Amazon Resource Name (ARN), display name, creation date,
    # number of saved recovery points, and encryption information if the
    # resources saved in the backup vault are encrypted.
    member backup_vault_list : ::Array(AWS::Backup::BackupVaultListMember), "BackupVaultList"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCopyJobSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns the job count for the specified account.
    #
    # If the request is sent from a member account or an account not part of
    # Amazon Web Services Organizations, jobs within requestor's account
    # will be returned.
    #
    # Root, admin, and delegated administrator accounts can use the value
    # ANY to return job counts from every account in the organization.
    #
    # `AGGREGATE_ALL` aggregates job counts from all accounts within the
    # authenticated organization, then returns the sum.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    # This parameter returns the job count for jobs with the specified
    # state.
    #
    # The the value ANY returns count of all states.
    #
    # `AGGREGATE_ALL` aggregates job counts for all states and returns the
    # sum.
    member state : (AWS::Backup::CopyJobStatus | ::String), "State", converter: AWS::Backup::Converters::CopyJobStatus, ignore_serialize: true, http: {location: :query, wire: "State"}

    # Returns the job count for the specified resource type. Use request
    # `GetSupportedResourceTypes` to obtain strings for supported resource
    # types.
    #
    # The the value ANY returns count of all resource types.
    #
    # `AGGREGATE_ALL` aggregates job counts for all resource types and
    # returns the sum.
    #
    # The type of Amazon Web Services resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "ResourceType"}

    # This parameter returns the job count for the specified message
    # category.
    #
    # Example accepted strings include `AccessDenied`, `Success`, and
    # `InvalidParameters`. See
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of accepted MessageCategory strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member message_category : ::String, "MessageCategory", ignore_serialize: true, http: {location: :query, wire: "MessageCategory"}

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : (AWS::Backup::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::Backup::Converters::AggregationPeriod, ignore_serialize: true, http: {location: :query, wire: "AggregationPeriod"}

    # This parameter sets the maximum number of items to be returned.
    #
    # The value is an integer. Range of accepted values is from 1 to 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCopyJobSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This return shows a summary that contains Region, Account, State,
    # ResourceType, MessageCategory, StartTime, EndTime, and Count of
    # included jobs.
    member copy_job_summaries : ::Array(AWS::Backup::CopyJobSummary), "CopyJobSummaries"

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : ::String, "AggregationPeriod"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCopyJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return MaxResults number of items, NextToken
    # allows you to return more items in your list starting at the location
    # pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Returns only copy jobs that match the specified resource Amazon
    # Resource Name (ARN).
    member by_resource_arn : ::String, "ByResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # Returns only copy jobs that are in the specified state.
    member by_state : (AWS::Backup::CopyJobState | ::String), "ByState", converter: AWS::Backup::Converters::CopyJobState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # Returns only copy jobs that were created before the specified date.
    member by_created_before : ::Time, "ByCreatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore"}

    # Returns only copy jobs that were created after the specified date.
    member by_created_after : ::Time, "ByCreatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter"}

    # Returns only backup jobs for the specified resources:
    #
    # - `Aurora` for Amazon Aurora
    # - `CloudFormation` for CloudFormation
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `EKS` for Amazon Elastic Kubernetes Service
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `Redshift` for Amazon Redshift
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    # - `SAP HANA on Amazon EC2` for SAP HANA databases on Amazon Elastic
    #   Compute Cloud instances
    # - `Storage Gateway` for Storage Gateway
    # - `Timestream` for Amazon Timestream
    # - `VirtualMachine` for VMware virtual machines
    member by_resource_type : ::String, "ByResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # An Amazon Resource Name (ARN) that uniquely identifies a source backup
    # vault to copy from; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member by_destination_vault_arn : ::String, "ByDestinationVaultArn", ignore_serialize: true, http: {location: :query, wire: "destinationVaultArn"}

    # The account ID to list the jobs from. Returns only copy jobs
    # associated with the specified account ID.
    member by_account_id : ::String, "ByAccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # Returns only copy jobs completed before a date expressed in Unix
    # format and Coordinated Universal Time (UTC).
    member by_complete_before : ::Time, "ByCompleteBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeBefore"}

    # Returns only copy jobs completed after a date expressed in Unix format
    # and Coordinated Universal Time (UTC).
    member by_complete_after : ::Time, "ByCompleteAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeAfter"}

    # This is a filter to list child (nested) jobs based on parent job ID.
    member by_parent_job_id : ::String, "ByParentJobId", ignore_serialize: true, http: {location: :query, wire: "parentJobId"}

    # This is an optional parameter that can be used to filter out jobs with
    # a MessageCategory which matches the value you input.
    #
    # Example strings may include `AccessDenied`, `SUCCESS`,
    # `AGGREGATE_ALL`, and `INVALIDPARAMETERS`.
    #
    # View
    # [Monitoring](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html)
    # for a list of accepted strings.
    #
    # The the value ANY returns count of all message categories.
    #
    # `AGGREGATE_ALL` aggregates job counts for all message categories and
    # returns the sum.
    member by_message_category : ::String, "ByMessageCategory", ignore_serialize: true, http: {location: :query, wire: "messageCategory"}

    # Filters copy jobs by the specified source recovery point ARN.
    member by_source_recovery_point_arn : ::String, "BySourceRecoveryPointArn", ignore_serialize: true, http: {location: :query, wire: "sourceRecoveryPointArn"}

    define_shape_methods
  end

  class ListCopyJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures containing metadata about your copy jobs
    # returned in JSON format.
    member copy_jobs : ::Array(AWS::Backup::CopyJob), "CopyJobs"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return MaxResults number of items, NextToken
    # allows you to return more items in your list starting at the location
    # pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFrameworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of desired results from 1 to 1000. Optional. If
    # unspecified, the query will return 1 MB of data.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListFrameworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The frameworks with details for each framework, including the
    # framework name, Amazon Resource Name (ARN), description, number of
    # controls, creation time, and deployment status.
    member frameworks : ::Array(AWS::Backup::Framework), "Frameworks"

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndexedRecoveryPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned recovery points.
    #
    # For example, if a request is made to return `MaxResults` number of
    # indexed recovery points, `NextToken` allows you to return more items
    # in your list starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A string of the Amazon Resource Name (ARN) that uniquely identifies
    # the source resource.
    member source_resource_arn : ::String, "SourceResourceArn", ignore_serialize: true, http: {location: :query, wire: "sourceResourceArn"}

    # Returns only indexed recovery points that were created before the
    # specified date.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore"}

    # Returns only indexed recovery points that were created after the
    # specified date.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter"}

    # Returns a list of indexed recovery points for the specified resource
    # type(s).
    #
    # Accepted values include:
    #
    # - `EBS` for Amazon Elastic Block Store
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # Include this parameter to filter the returned list by the indicated
    # statuses.
    #
    # Accepted values: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus, ignore_serialize: true, http: {location: :query, wire: "indexStatus"}

    define_shape_methods
  end

  class ListIndexedRecoveryPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is a list of recovery points that have an associated index,
    # belonging to the specified account.
    member indexed_recovery_points : ::Array(AWS::Backup::IndexedRecoveryPoint), "IndexedRecoveryPoints"

    # The next item following a partial list of returned recovery points.
    #
    # For example, if a request is made to return `MaxResults` number of
    # indexed recovery points, `NextToken` allows you to return more items
    # in your list starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLegalHoldsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLegalHoldsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # This is an array of returned legal holds, both active and previous.
    member legal_holds : ::Array(AWS::Backup::LegalHold), "LegalHolds"

    define_shape_methods
  end

  class ListProtectedResourcesByBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of protected resources by backup vault within the vault(s)
    # you specify by name.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The list of protected resources by backup vault within the vault(s)
    # you specify by account ID.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "backupVaultAccountId"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProtectedResourcesByBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # These are the results returned for the request
    # ListProtectedResourcesByBackupVault.
    member results : ::Array(AWS::Backup::ProtectedResource), "Results"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProtectedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProtectedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of resources successfully backed up by Backup including the
    # time the resource was saved, an Amazon Resource Name (ARN) of the
    # resource, and a resource type.
    member results : ::Array(AWS::Backup::ProtectedResource), "Results"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecoveryPointsByBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    #
    # **Note:**
    #
    # Backup vault name might not be available when a supported service
    # creates the backup.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # This parameter will sort the list of recovery points by account ID.
    member backup_vault_account_id : ::String, "BackupVaultAccountId", ignore_serialize: true, http: {location: :query, wire: "backupVaultAccountId"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Returns only recovery points that match the specified resource Amazon
    # Resource Name (ARN).
    member by_resource_arn : ::String, "ByResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # Returns only recovery points that match the specified resource
    # type(s):
    #
    # - `Aurora` for Amazon Aurora
    # - `CloudFormation` for CloudFormation
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `EKS` for Amazon Elastic Kubernetes Service
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `Redshift` for Amazon Redshift
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    # - `SAP HANA on Amazon EC2` for SAP HANA databases on Amazon Elastic
    #   Compute Cloud instances
    # - `Storage Gateway` for Storage Gateway
    # - `Timestream` for Amazon Timestream
    # - `VirtualMachine` for VMware virtual machines
    member by_resource_type : ::String, "ByResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # Returns only recovery points that match the specified backup plan ID.
    member by_backup_plan_id : ::String, "ByBackupPlanId", ignore_serialize: true, http: {location: :query, wire: "backupPlanId"}

    # Returns only recovery points that were created before the specified
    # timestamp.
    member by_created_before : ::Time, "ByCreatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore"}

    # Returns only recovery points that were created after the specified
    # timestamp.
    member by_created_after : ::Time, "ByCreatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter"}

    # This returns only recovery points that match the specified parent
    # (composite) recovery point Amazon Resource Name (ARN).
    member by_parent_recovery_point_arn : ::String, "ByParentRecoveryPointArn", ignore_serialize: true, http: {location: :query, wire: "parentRecoveryPointArn"}

    define_shape_methods
  end

  class ListRecoveryPointsByBackupVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # An array of objects that contain detailed information about recovery
    # points saved in a backup vault.
    member recovery_points : ::Array(AWS::Backup::RecoveryPointByBackupVault), "RecoveryPoints"

    define_shape_methods
  end

  class ListRecoveryPointsByLegalHoldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the legal hold.
    member legal_hold_id : ::String, "LegalHoldId", ignore_serialize: true, required: true, http: {location: :label, wire: "LegalHoldId"}

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRecoveryPointsByLegalHoldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recovery points.
    member recovery_points : ::Array(AWS::Backup::RecoveryPointMember), "RecoveryPoints"

    # The next item following a partial list of returned resources.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecoveryPointsByResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ARN that uniquely identifies a resource. The format of the ARN
    # depends on the resource type.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    #
    # **Note:**
    #
    # Amazon RDS requires a value of at least 20.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # This attribute filters recovery points based on ownership.
    #
    # If this is set to `TRUE`, the response will contain recovery points
    # associated with the selected resources that are managed by Backup.
    #
    # If this is set to `FALSE`, the response will contain all recovery
    # points associated with the selected resource, except for EBS snapshots
    # copied within the same Region and account.
    #
    # Type: Boolean
    member managed_by_aws_backup_only : ::Bool, "ManagedByAWSBackupOnly", ignore_serialize: true, http: {location: :query, wire: "managedByAWSBackupOnly"}

    define_shape_methods
  end

  class ListRecoveryPointsByResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # An array of objects that contain detailed information about recovery
    # points of the specified resource type.
    #
    # **Note:**
    #
    # Only Amazon EFS and Amazon EC2 recovery points return BackupVaultName.
    member recovery_points : ::Array(AWS::Backup::RecoveryPointByResource), "RecoveryPoints"

    define_shape_methods
  end

  class ListReportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns only report jobs with the specified report plan name.
    member by_report_plan_name : ::String, "ByReportPlanName", ignore_serialize: true, http: {location: :query, wire: "ReportPlanName"}

    # Returns only report jobs that were created before the date and time
    # specified in Unix format and Coordinated Universal Time (UTC). For
    # example, the value 1516925490 represents Friday, January 26, 2018
    # 12:11:30 AM.
    member by_creation_before : ::Time, "ByCreationBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "CreationBefore"}

    # Returns only report jobs that were created after the date and time
    # specified in Unix format and Coordinated Universal Time (UTC). For
    # example, the value 1516925490 represents Friday, January 26, 2018
    # 12:11:30 AM.
    member by_creation_after : ::Time, "ByCreationAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "CreationAfter"}

    # Returns only report jobs that are in the specified status. The
    # statuses are:
    #
    # `CREATED | RUNNING | COMPLETED | FAILED | COMPLETED_WITH_ISSUES`
    #
    # Please note that only scanning jobs finish with state completed with
    # issues. For backup jobs this is a console interpretation of a job that
    # finishes in completed state and has a status message.
    member by_status : ::String, "ByStatus", ignore_serialize: true, http: {location: :query, wire: "Status"}

    # The number of desired results from 1 to 1000. Optional. If
    # unspecified, the query will return 1 MB of data.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListReportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about your report jobs in JSON format.
    member report_jobs : ::Array(AWS::Backup::ReportJob), "ReportJobs"

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReportPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of desired results from 1 to 1000. Optional. If
    # unspecified, the query will return 1 MB of data.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListReportPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The report plans with detailed information for each plan. This
    # information includes the Amazon Resource Name (ARN), report plan name,
    # description, settings, delivery channel, deployment status, creation
    # time, and last times the report plan attempted to and successfully
    # ran.
    member report_plans : ::Array(AWS::Backup::ReportPlan), "ReportPlans"

    # An identifier that was returned from the previous call to this
    # operation, which can be used to return the next set of items in the
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRestoreAccessBackupVaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the backup vault for which to list associated restore
    # access backup vaults.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The pagination token from a previous request to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRestoreAccessBackupVaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to use in a subsequent request to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    # A list of restore access backup vaults associated with the specified
    # backup vault.
    member restore_access_backup_vaults : ::Array(AWS::Backup::RestoreAccessBackupVaultListMember), "RestoreAccessBackupVaults"

    define_shape_methods
  end

  class ListRestoreJobSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns the job count for the specified account.
    #
    # If the request is sent from a member account or an account not part of
    # Amazon Web Services Organizations, jobs within requestor's account
    # will be returned.
    #
    # Root, admin, and delegated administrator accounts can use the value
    # ANY to return job counts from every account in the organization.
    #
    # `AGGREGATE_ALL` aggregates job counts from all accounts within the
    # authenticated organization, then returns the sum.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    # This parameter returns the job count for jobs with the specified
    # state.
    #
    # The the value ANY returns count of all states.
    #
    # `AGGREGATE_ALL` aggregates job counts for all states and returns the
    # sum.
    member state : (AWS::Backup::RestoreJobState | ::String), "State", converter: AWS::Backup::Converters::RestoreJobState, ignore_serialize: true, http: {location: :query, wire: "State"}

    # Returns the job count for the specified resource type. Use request
    # `GetSupportedResourceTypes` to obtain strings for supported resource
    # types.
    #
    # The the value ANY returns count of all resource types.
    #
    # `AGGREGATE_ALL` aggregates job counts for all resource types and
    # returns the sum.
    #
    # The type of Amazon Web Services resource to be backed up; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "ResourceType"}

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : (AWS::Backup::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::Backup::Converters::AggregationPeriod, ignore_serialize: true, http: {location: :query, wire: "AggregationPeriod"}

    # This parameter sets the maximum number of items to be returned.
    #
    # The value is an integer. Range of accepted values is from 1 to 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListRestoreJobSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This return contains a summary that contains Region, Account, State,
    # ResourceType, MessageCategory, StartTime, EndTime, and Count of
    # included jobs.
    member restore_job_summaries : ::Array(AWS::Backup::RestoreJobSummary), "RestoreJobSummaries"

    # The period for the returned results.
    #
    # - `ONE_DAY` - The daily job count for the prior 14 days.
    # - `SEVEN_DAYS` - The aggregated job count for the prior 7 days.
    # - `FOURTEEN_DAYS` - The aggregated job count for prior 14 days.
    member aggregation_period : ::String, "AggregationPeriod"

    # The next item following a partial list of returned resources. For
    # example, if a request is made to return `MaxResults` number of
    # resources, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRestoreJobsByProtectedResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Returns only restore jobs that match the specified resource Amazon
    # Resource Name (ARN).
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # Returns only restore jobs associated with the specified job status.
    member by_status : (AWS::Backup::RestoreJobStatus | ::String), "ByStatus", converter: AWS::Backup::Converters::RestoreJobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Returns only restore jobs of recovery points that were created after
    # the specified date.
    member by_recovery_point_creation_date_after : ::Time, "ByRecoveryPointCreationDateAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "recoveryPointCreationDateAfter"}

    # Returns only restore jobs of recovery points that were created before
    # the specified date.
    member by_recovery_point_creation_date_before : ::Time, "ByRecoveryPointCreationDateBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "recoveryPointCreationDateBefore"}

    # The next item following a partial list of returned items. For example,
    # if a request ismade to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRestoreJobsByProtectedResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain detailed information about jobs to
    # restore saved resources.>
    member restore_jobs : ::Array(AWS::Backup::RestoreJobsListMember), "RestoreJobs"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows youto return more items in your list starting at
    # the location pointed to by the next token
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRestoreJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The account ID to list the jobs from. Returns only restore jobs
    # associated with the specified account ID.
    member by_account_id : ::String, "ByAccountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # Include this parameter to return only restore jobs for the specified
    # resources:
    #
    # - `Aurora` for Amazon Aurora
    # - `CloudFormation` for CloudFormation
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `EKS` for Amazon Elastic Kubernetes Service
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `Redshift` for Amazon Redshift
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    # - `SAP HANA on Amazon EC2` for SAP HANA databases on Amazon Elastic
    #   Compute Cloud instances
    # - `Storage Gateway` for Storage Gateway
    # - `Timestream` for Amazon Timestream
    # - `VirtualMachine` for VMware virtual machines
    member by_resource_type : ::String, "ByResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # Returns only restore jobs that were created before the specified date.
    member by_created_before : ::Time, "ByCreatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore"}

    # Returns only restore jobs that were created after the specified date.
    member by_created_after : ::Time, "ByCreatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter"}

    # Returns only restore jobs associated with the specified job status.
    member by_status : (AWS::Backup::RestoreJobStatus | ::String), "ByStatus", converter: AWS::Backup::Converters::RestoreJobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Returns only copy jobs completed before a date expressed in Unix
    # format and Coordinated Universal Time (UTC).
    member by_complete_before : ::Time, "ByCompleteBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeBefore"}

    # Returns only copy jobs completed after a date expressed in Unix format
    # and Coordinated Universal Time (UTC).
    member by_complete_after : ::Time, "ByCompleteAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completeAfter"}

    # This returns only restore testing jobs that match the specified
    # resource Amazon Resource Name (ARN).
    member by_restore_testing_plan_arn : ::String, "ByRestoreTestingPlanArn", ignore_serialize: true, http: {location: :query, wire: "restoreTestingPlanArn"}

    # This is a filter to list child (nested) restore jobs based on parent
    # restore job ID.
    member by_parent_job_id : ::String, "ByParentJobId", ignore_serialize: true, http: {location: :query, wire: "parentJobId"}

    define_shape_methods
  end

  class ListRestoreJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain detailed information about jobs to
    # restore saved resources.
    member restore_jobs : ::Array(AWS::Backup::RestoreJobsListMember), "RestoreJobs"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRestoreTestingPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the nexttoken.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListRestoreTestingPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is a returned list of restore testing plans.
    member restore_testing_plans : ::Array(AWS::Backup::RestoreTestingPlanForList), "RestoreTestingPlans", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the nexttoken.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRestoreTestingSelectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the nexttoken.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # Returns restore testing selections by the specified restore testing
    # plan name.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    define_shape_methods
  end

  class ListRestoreTestingSelectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned restore testing selections associated with the restore
    # testing plan.
    member restore_testing_selections : ::Array(AWS::Backup::RestoreTestingSelectionForList), "RestoreTestingSelections", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the nexttoken.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScanJobSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns the job count for the specified account.
    #
    # If the request is sent from a member account or an account not part of
    # Amazon Web Services Organizations, jobs within requestor's account
    # will be returned.
    #
    # Root, admin, and delegated administrator accounts can use the value
    # `ANY` to return job counts from every account in the organization.
    #
    # `AGGREGATE_ALL` aggregates job counts from all accounts within the
    # authenticated organization, then returns the sum.
    member account_id : ::String, "AccountId", ignore_serialize: true, http: {location: :query, wire: "AccountId"}

    # Returns the job count for the specified resource type. Use request
    # `GetSupportedResourceTypes` to obtain strings for supported resource
    # types.
    #
    # The the value `ANY` returns count of all resource types.
    #
    # `AGGREGATE_ALL` aggregates job counts for all resource types and
    # returns the sum.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "ResourceType"}

    # Returns only the scan jobs for the specified malware scanner.
    # Currently the only MalwareScanner is `GUARDDUTY`. But the field also
    # supports `ANY`, and `AGGREGATE_ALL`.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, ignore_serialize: true, http: {location: :query, wire: "MalwareScanner"}

    # Returns only the scan jobs for the specified scan results.
    member scan_result_status : (AWS::Backup::ScanResultStatus | ::String), "ScanResultStatus", converter: AWS::Backup::Converters::ScanResultStatus, ignore_serialize: true, http: {location: :query, wire: "ScanResultStatus"}

    # Returns only the scan jobs for the specified scanning job state.
    member state : (AWS::Backup::ScanJobStatus | ::String), "State", converter: AWS::Backup::Converters::ScanJobStatus, ignore_serialize: true, http: {location: :query, wire: "State"}

    # The period for the returned results.
    #
    # - `ONE_DAY`The daily job count for the prior 1 day.
    # - `SEVEN_DAYS`The daily job count for the prior 7 days.
    # - `FOURTEEN_DAYS`The daily job count for the prior 14 days.
    member aggregation_period : (AWS::Backup::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::Backup::Converters::AggregationPeriod, ignore_serialize: true, http: {location: :query, wire: "AggregationPeriod"}

    # The maximum number of items to be returned.
    #
    # The value is an integer. Range of accepted values is from 1 to 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListScanJobSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary information.
    member scan_job_summaries : ::Array(AWS::Backup::ScanJobSummary), "ScanJobSummaries"

    # The period for the returned results.
    #
    # - `ONE_DAY`The daily job count for the prior 1 day.
    # - `SEVEN_DAYS`The daily job count for the prior 7 days.
    # - `FOURTEEN_DAYS`The daily job count for the prior 14 days.
    #
    # Valid Values: `'ONE_DAY'` | `'SEVEN_DAYS'` | `'FOURTEEN_DAYS'`
    member aggregation_period : ::String, "AggregationPeriod"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScanJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account ID to list the jobs from. Returns only backup jobs
    # associated with the specified account ID.
    #
    # If used from an Amazon Web Services Organizations management account,
    # passing `*` returns all jobs across the organization.
    #
    # Pattern: `^[0-9]{12}$`
    member by_account_id : ::String, "ByAccountId", ignore_serialize: true, http: {location: :query, wire: "ByAccountId"}

    # Returns only scan jobs that will be stored in the specified backup
    # vault. Backup vaults are identified by names that are unique to the
    # account used to create them and the Amazon Web Services Region where
    # they are created.
    #
    # Pattern: `^[a-zA-Z0-9\-\_\.]{2,50}$`
    member by_backup_vault_name : ::String, "ByBackupVaultName", ignore_serialize: true, http: {location: :query, wire: "ByBackupVaultName"}

    # Returns only scan jobs completed after a date expressed in Unix format
    # and Coordinated Universal Time (UTC).
    member by_complete_after : ::Time, "ByCompleteAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "ByCompleteAfter"}

    # Returns only backup jobs completed before a date expressed in Unix
    # format and Coordinated Universal Time (UTC).
    member by_complete_before : ::Time, "ByCompleteBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "ByCompleteBefore"}

    # Returns only the scan jobs for the specified malware scanner.
    # Currently only supports `GUARDDUTY`.
    member by_malware_scanner : (AWS::Backup::MalwareScanner | ::String), "ByMalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, ignore_serialize: true, http: {location: :query, wire: "ByMalwareScanner"}

    # Returns only the scan jobs that are ran against the specified recovery
    # point.
    member by_recovery_point_arn : ::String, "ByRecoveryPointArn", ignore_serialize: true, http: {location: :query, wire: "ByRecoveryPointArn"}

    # Returns only scan jobs that match the specified resource Amazon
    # Resource Name (ARN).
    member by_resource_arn : ::String, "ByResourceArn", ignore_serialize: true, http: {location: :query, wire: "ByResourceArn"}

    # Returns restore testing selections by the specified restore testing
    # plan name.
    #
    # - `EBS`for Amazon Elastic Block Store
    # - `EC2`for Amazon Elastic Compute Cloud
    # - `S3`for Amazon Simple Storage Service (Amazon S3)
    #
    # Pattern: `^[a-zA-Z0-9\-\_\.]{1,50}$`
    member by_resource_type : (AWS::Backup::ScanResourceType | ::String), "ByResourceType", converter: AWS::Backup::Converters::ScanResourceType, ignore_serialize: true, http: {location: :query, wire: "ByResourceType"}

    # Returns only the scan jobs for the specified scan results:
    #
    # - `THREATS_FOUND`
    # - `NO_THREATS_FOUND`
    member by_scan_result_status : (AWS::Backup::ScanResultStatus | ::String), "ByScanResultStatus", converter: AWS::Backup::Converters::ScanResultStatus, ignore_serialize: true, http: {location: :query, wire: "ByScanResultStatus"}

    # Returns only the scan jobs for the specified scanning job state.
    member by_state : (AWS::Backup::ScanState | ::String), "ByState", converter: AWS::Backup::Converters::ScanState, ignore_serialize: true, http: {location: :query, wire: "ByState"}

    # The maximum number of items to be returned.
    #
    # Valid Range: Minimum value of 1. Maximum value of 1000.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListScanJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures containing metadata about your scan jobs
    # returned in JSON format.
    member scan_jobs : ::Array(AWS::Backup::ScanJob), "ScanJobs", required: true

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the type of resource. Valid targets for
    # `ListTags` are recovery points, backup plans, and backup vaults.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTieringConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTieringConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of tiering configurations returned by the
    # `ListTieringConfigurations` call.
    member tiering_configurations : ::Array(AWS::Backup::TieringConfigurationsListMember), "TieringConfigurations"

    # The next item following a partial list of returned items. For example,
    # if a request is made to return `MaxResults` number of items,
    # `NextToken` allows you to return more items in your list starting at
    # the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies how Backup handles backups of resources that you register with
  # a backup appliance. Backups of these resources are stored in the local
  # backup vault of the appliance. By default, Backup then copies each
  # backup to the target backup vault of the backup rule.
  #
  # Retention that you set here applies only to the backup in the local
  # backup vault. It doesn't apply to copies in other vaults. Local backup
  # vaults don't support cold storage.
  class LocalBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of days after creation that a backup in the local backup
    # vault is deleted. This retention period applies only to the local
    # backup, not to its copies in other backup vaults.
    member delete_after_days : ::Int64, "DeleteAfterDays", required: true

    # If the value is true, Backup stores backups only in the local backup
    # vault of the appliance and doesn't copy them to the target backup
    # vault of the backup rule. The default is false.
    member backup_to_local_vault_only : ::Bool, "BackupToLocalVaultOnly"

    # If the value is true, Backup deletes a backup in the local backup
    # vault only when both of the following are true: a newer backup of the
    # same resource exists in the same local backup vault, and the scheduled
    # copy of the backup to the target backup vault has completed
    # successfully. If `BackupToLocalVaultOnly` is true, there is no copy,
    # so only the first condition applies. The backup is also deleted when
    # the `DeleteAfterDays` retention period ends, whichever happens first.
    #
    # This setting applies only to snapshot backups. Log backups follow the
    # `DeleteAfterDays` retention period.
    member delete_after_next_backup : ::Bool, "DeleteAfterNextBackup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::MalwareScanner, MalwareScanner,
    {Guardduty, "GUARDDUTY", ""},
  )

  struct MissingParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # Indicates that a required parameter is missing.
  class MissingParameterValueException < ServiceError
    json_error MissingParameterValueExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::MpaRevokeSessionStatus, MpaRevokeSessionStatus,
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::MpaSessionStatus, MpaSessionStatus,
    {Pending, "PENDING", ""},
    {Approved, "APPROVED", ""},
    {Failed, "FAILED", ""},
  )

  # A structure that contains information about a backed-up resource.
  class ProtectedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The type of Amazon Web Services resource; for example, an Amazon
    # Elastic Block Store (Amazon EBS) volume or an Amazon Relational
    # Database Service (Amazon RDS) database. For Windows Volume Shadow Copy
    # Service (VSS) backups, the only supported resource type is Amazon EC2.
    member resource_type : ::String, "ResourceType"

    # The date and time a resource was last backed up, in Unix format and
    # Coordinated Universal Time (UTC). The value of `LastBackupTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member last_backup_time : ::Time, "LastBackupTime", converter: AWS::JSON::EpochSecondsConverter

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # The ARN (Amazon Resource Name) of the backup vault that contains the
    # most recent backup recovery point.
    member last_backup_vault_arn : ::String, "LastBackupVaultArn"

    # The ARN (Amazon Resource Name) of the most recent recovery point.
    member last_recovery_point_arn : ::String, "LastRecoveryPointArn"

    define_shape_methods
  end

  # The conditions that you define for resources in your restore testing
  # plan using tags.
  class ProtectedResourceConditions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the values of your tagged resources for only those resources
    # that you tagged with the same value. Also called "exact matching."
    member string_equals : ::Array(AWS::Backup::KeyValue), "StringEquals"

    # Filters the values of your tagged resources for only those resources
    # that you tagged that do not have the same value. Also called "negated
    # matching."
    member string_not_equals : ::Array(AWS::Backup::KeyValue), "StringNotEquals"

    define_shape_methods
  end

  class PutBackupVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The backup vault access policy document in JSON format.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class PutBackupVaultLockConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Backup Vault Lock configuration that specifies the name of the
    # backup vault it protects.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # The Backup Vault Lock configuration that specifies the minimum
    # retention period that the vault retains its recovery points. This
    # setting can be useful if, for example, your organization's policies
    # require you to retain certain data for at least seven years (2555
    # days).
    #
    # This parameter is required when a vault lock is created through
    # CloudFormation; otherwise, this parameter is optional. If this
    # parameter is not specified, Vault Lock will not enforce a minimum
    # retention period.
    #
    # If this parameter is specified, any backup or copy job to the vault
    # must have a lifecycle policy with a retention period equal to or
    # longer than the minimum retention period. If the job's retention
    # period is shorter than that minimum retention period, then the vault
    # fails that backup or copy job, and you should either modify your
    # lifecycle settings or use a different vault. The shortest minimum
    # retention period you can specify is 1 day. Recovery points already
    # saved in the vault prior to Vault Lock are not affected.
    member min_retention_days : ::Int64, "MinRetentionDays"

    # The Backup Vault Lock configuration that specifies the maximum
    # retention period that the vault retains its recovery points. This
    # setting can be useful if, for example, your organization's policies
    # require you to destroy certain data after retaining it for four years
    # (1460 days).
    #
    # If this parameter is not included, Vault Lock does not enforce a
    # maximum retention period on the recovery points in the vault. If this
    # parameter is included without a value, Vault Lock will not enforce a
    # maximum retention period.
    #
    # If this parameter is specified, any backup or copy job to the vault
    # must have a lifecycle policy with a retention period equal to or
    # shorter than the maximum retention period. If the job's retention
    # period is longer than that maximum retention period, then the vault
    # fails the backup or copy job, and you should either modify your
    # lifecycle settings or use a different vault. The longest maximum
    # retention period you can specify is 36500 days (approximately 100
    # years). Recovery points already saved in the vault prior to Vault Lock
    # are not affected.
    member max_retention_days : ::Int64, "MaxRetentionDays"

    # The Backup Vault Lock configuration that specifies the number of days
    # before the lock date. For example, setting `ChangeableForDays` to 30
    # on Jan. 1, 2022 at 8pm UTC will set the lock date to Jan. 31, 2022 at
    # 8pm UTC.
    #
    # Backup enforces a 72-hour cooling-off period before Vault Lock takes
    # effect and becomes immutable. Therefore, you must set
    # `ChangeableForDays` to 3 or greater.
    #
    # The maximum value you can specify is 36,500 days (approximately 100
    # years).
    #
    # Before the lock date, you can delete Vault Lock from the vault using
    # `DeleteBackupVaultLockConfiguration` or change the Vault Lock
    # configuration using `PutBackupVaultLockConfiguration`. On and after
    # the lock date, the Vault Lock becomes immutable and cannot be changed
    # or deleted.
    #
    # If this parameter is not specified, you can delete Vault Lock from the
    # vault using `DeleteBackupVaultLockConfiguration` or change the Vault
    # Lock configuration using `PutBackupVaultLockConfiguration` at any
    # time.
    member changeable_for_days : ::Int64, "ChangeableForDays"

    define_shape_methods
  end

  class PutBackupVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # The Amazon Resource Name (ARN) that specifies the topic for a backup
    # vault’s events; for example,
    # `arn:aws:sns:us-west-2:111122223333:MyVaultTopic`.
    member sns_topic_arn : ::String, "SNSTopicArn", required: true

    # **Required.**
    # An array of events that indicate the status of jobs to back up
    # resources to the backup vault. For the list of supported events,
    # common use cases, and code samples, see [Notification options with
    # Backup](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-notifications.html).
    member backup_vault_events : ::Array((AWS::Backup::BackupVaultEvent | ::String)), "BackupVaultEvents", converter: ::JSON::ArrayConverter(AWS::Backup::Converters::BackupVaultEvent), required: true

    # The configuration for delivering file-level error reports to an Amazon
    # S3 bucket. A file-level error report lists the individual files that
    # Backup could not back up or restore during a job.
    #
    # This parameter is supported only for local backup vaults.
    member reports_in_s3 : AWS::Backup::ReportsInS3Configuration, "ReportsInS3"

    define_shape_methods
  end

  class PutRestoreValidationResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is a unique identifier of a restore job within Backup.
    member restore_job_id : ::String, "RestoreJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreJobId"}

    # **Required.**
    # The status of your restore validation.
    member validation_status : (AWS::Backup::RestoreValidationStatus | ::String), "ValidationStatus", converter: AWS::Backup::Converters::RestoreValidationStatus, required: true

    # This is an optional message string you can input to describe the
    # validation status for the restore test validation.
    member validation_status_message : ::String, "ValidationStatusMessage"

    define_shape_methods
  end

  # Contains detailed information about the recovery points stored in a
  # backup vault.
  class RecoveryPointByBackupVault
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An ARN that uniquely identifies a backup vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The backup vault where the recovery point was originally copied from.
    # If the recovery point is restored to the same account this value will
    # be `null`.
    member source_backup_vault_arn : ::String, "SourceBackupVaultArn"

    # An ARN that uniquely identifies a resource. The format of the ARN
    # depends on the resource type.
    member resource_arn : ::String, "ResourceArn"

    # The type of Amazon Web Services resource saved as a recovery point;
    # for example, an Amazon Elastic Block Store (Amazon EBS) volume or an
    # Amazon Relational Database Service (Amazon RDS) database. For Windows
    # Volume Shadow Copy Service (VSS) backups, the only supported resource
    # type is Amazon EC2.
    member resource_type : ::String, "ResourceType"

    # Contains identifying information about the creation of a recovery
    # point, including the `BackupPlanArn`, `BackupPlanId`,
    # `BackupPlanVersion`, and `BackupRuleId` of the backup plan that is
    # used to create it.
    member created_by : AWS::Backup::RecoveryPointCreator, "CreatedBy"

    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # A status code specifying the state of the recovery point.
    member status : (AWS::Backup::RecoveryPointStatus | ::String), "Status", converter: AWS::Backup::Converters::RecoveryPointStatus

    # A message explaining the current status of the recovery point.
    member status_message : ::String, "StatusMessage"

    # The date and time a recovery point is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the backup job that created this recovery point
    # was initiated, in Unix format and Coordinated Universal Time (UTC).
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a job to restore a recovery point is completed, in
    # Unix format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The size, in bytes, of a backup.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # A `CalculatedLifecycle` object containing `DeleteAt` and
    # `MoveToColdStorageAt` timestamps.
    member calculated_lifecycle : AWS::Backup::CalculatedLifecycle, "CalculatedLifecycle"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # The server-side encryption key that is used to protect your backups;
    # for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # A Boolean value that is returned as `TRUE` if the specified recovery
    # point is encrypted, or `FALSE` if the recovery point is not encrypted.
    member is_encrypted : ::Bool, "IsEncrypted", default: false

    # The date and time a recovery point was last restored, in Unix format
    # and Coordinated Universal Time (UTC). The value of `LastRestoreTime`
    # is accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member last_restore_time : ::Time, "LastRestoreTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the parent (composite) recovery
    # point.
    member parent_recovery_point_arn : ::String, "ParentRecoveryPointArn"

    # The identifier of a resource within a composite group, such as nested
    # (child) recovery point belonging to a composite (parent) stack. The ID
    # is transferred from the [logical
    # ID](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resources-section-structure.html#resources-section-structure-syntax)
    # within a stack.
    member composite_member_identifier : ::String, "CompositeMemberIdentifier"

    # This is a boolean value indicating this is a parent (composite)
    # recovery point.
    member is_parent : ::Bool, "IsParent", default: false

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # The type of vault in which the described recovery point is stored.
    member vault_type : (AWS::Backup::VaultType | ::String), "VaultType", converter: AWS::Backup::Converters::VaultType

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # A string in the form of a detailed message explaining the status of a
    # backup index associated with the recovery point.
    member index_status_message : ::String, "IndexStatusMessage"

    # The type of encryption key used for the recovery point. Valid values
    # are CUSTOMER_MANAGED_KMS_KEY for customer-managed keys or Amazon Web
    # Services_OWNED_KMS_KEY for Amazon Web Services-owned keys.
    member encryption_key_type : (AWS::Backup::EncryptionKeyType | ::String), "EncryptionKeyType", converter: AWS::Backup::Converters::EncryptionKeyType

    # Contains the latest scanning results against the recovery point and
    # currently include `FailedScan`, `Findings`, `LastComputed`.
    member aggregated_scan_result : AWS::Backup::AggregatedScanResult, "AggregatedScanResult"

    define_shape_methods
  end

  # Contains detailed information about a saved recovery point.
  class RecoveryPointByResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The date and time a recovery point is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A status code specifying the state of the recovery point.
    member status : (AWS::Backup::RecoveryPointStatus | ::String), "Status", converter: AWS::Backup::Converters::RecoveryPointStatus

    # A message explaining the current status of the recovery point.
    member status_message : ::String, "StatusMessage"

    # The server-side encryption key that is used to protect your backups;
    # for example,
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The size, in bytes, of a backup.
    member backup_size_bytes : ::Int64, "BackupSizeBytes"

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # This is a boolean value indicating this is a parent (composite)
    # recovery point.
    member is_parent : ::Bool, "IsParent", default: false

    # The Amazon Resource Name (ARN) of the parent (composite) recovery
    # point.
    member parent_recovery_point_arn : ::String, "ParentRecoveryPointArn"

    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName"

    # The type of vault in which the described recovery point is stored.
    member vault_type : (AWS::Backup::VaultType | ::String), "VaultType", converter: AWS::Backup::Converters::VaultType

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # A string in the form of a detailed message explaining the status of a
    # backup index associated with the recovery point.
    member index_status_message : ::String, "IndexStatusMessage"

    # The type of encryption key used for the recovery point. Valid values
    # are CUSTOMER_MANAGED_KMS_KEY for customer-managed keys or Amazon Web
    # Services_OWNED_KMS_KEY for Amazon Web Services-owned keys.
    member encryption_key_type : (AWS::Backup::EncryptionKeyType | ::String), "EncryptionKeyType", converter: AWS::Backup::Converters::EncryptionKeyType

    # Contains the latest scanning results against the recovery point and
    # currently include `FailedScan`, `Findings`, `LastComputed`.
    member aggregated_scan_result : AWS::Backup::AggregatedScanResult, "AggregatedScanResult"

    define_shape_methods
  end

  # Contains information about the backup plan and rule that Backup used to
  # initiate the recovery point backup.
  class RecoveryPointCreator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # The name of the backup plan that created this recovery point. This
    # provides human-readable context about which backup plan was
    # responsible for the backup job.
    member backup_plan_name : ::String, "BackupPlanName"

    # Version IDs are unique, randomly generated, Unicode, UTF-8 encoded
    # strings that are at most 1,024 bytes long. They cannot be edited.
    member backup_plan_version : ::String, "BackupPlanVersion"

    # Uniquely identifies a rule used to schedule the backup of a selection
    # of resources.
    member backup_rule_id : ::String, "BackupRuleId"

    # The name of the backup rule within the backup plan that created this
    # recovery point. This helps identify which specific rule triggered the
    # backup job.
    member backup_rule_name : ::String, "BackupRuleName"

    # The cron expression that defines the schedule for the backup rule.
    # This shows the frequency and timing of when backups are automatically
    # triggered.
    member backup_rule_cron : ::String, "BackupRuleCron"

    # The timezone used for the backup rule schedule. This provides context
    # for when backups are scheduled to run in the specified timezone.
    member backup_rule_timezone : ::String, "BackupRuleTimezone"

    define_shape_methods
  end

  # This is a recovery point which is a child (nested) recovery point of a
  # parent (composite) recovery point. These recovery points can be
  # disassociated from their parent (composite) recovery point, in which
  # case they will no longer be a member.
  class RecoveryPointMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the parent (composite) recovery
    # point.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The Amazon Resource Name (ARN) that uniquely identifies a saved
    # resource.
    member resource_arn : ::String, "ResourceArn"

    # The Amazon Web Services resource type that is saved as a recovery
    # point.
    member resource_type : ::String, "ResourceType"

    # The name of the backup vault (the logical container in which backups
    # are stored).
    member backup_vault_name : ::String, "BackupVaultName"

    define_shape_methods
  end

  # This specifies criteria to assign a set of resources, such as resource
  # types or backup vaults.
  class RecoveryPointSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # These are the names of the vaults in which the selected recovery
    # points are contained.
    member vault_names : ::Array(::String), "VaultNames"

    # These are the resources included in the resource selection (including
    # type of resources and vaults).
    member resource_identifiers : ::Array(::String), "ResourceIdentifiers"

    member date_range : AWS::Backup::DateRange, "DateRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RecoveryPointStatus, RecoveryPointStatus,
    {Completed, "COMPLETED", ""},
    {Partial, "PARTIAL", ""},
    {Deleting, "DELETING", ""},
    {Expired, "EXPIRED", ""},
    {Available, "AVAILABLE", ""},
    {Stopped, "STOPPED", ""},
    {Creating, "CREATING", ""},
  )

  # Contains information from your report plan about where to deliver your
  # reports, specifically your Amazon S3 bucket name, S3 key prefix, and the
  # formats of your reports.
  class ReportDeliveryChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the S3 bucket that receives your reports.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # The prefix for where Backup Audit Manager delivers your reports to
    # Amazon S3. The prefix is this part of the following path:
    # s3://your-bucket-name/`prefix`/Backup/us-west-2/year/month/day/report-name.
    # If not specified, there is no prefix.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # The format of your reports: `CSV`, `JSON`, or both. If not specified,
    # the default format is `CSV`.
    member formats : ::Array(::String), "Formats"

    define_shape_methods
  end

  # Contains information from your report job about your report destination.
  class ReportDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the Amazon S3 bucket that receives your reports.
    member s3_bucket_name : ::String, "S3BucketName"

    # The object key that uniquely identifies your reports in your S3
    # bucket.
    member s3_keys : ::Array(::String), "S3Keys"

    define_shape_methods
  end

  # Contains detailed information about a report job. A report job compiles
  # a report based on a report plan and publishes it to Amazon S3.
  class ReportJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for a report job. A unique, randomly generated,
    # Unicode, UTF-8 encoded string that is at most 1,024 bytes long. Report
    # job IDs cannot be edited.
    member report_job_id : ::String, "ReportJobId"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member report_plan_arn : ::String, "ReportPlanArn"

    # Identifies the report template for the report. Reports are built using
    # a report template. The report templates are:
    #
    # `RESOURCE_COMPLIANCE_REPORT | CONTROL_COMPLIANCE_REPORT |
    # BACKUP_JOB_REPORT | COPY_JOB_REPORT | RESTORE_JOB_REPORT`
    member report_template : ::String, "ReportTemplate"

    # The date and time that a report job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a report job is completed, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of a report job. The statuses are:
    #
    # `CREATED | RUNNING | COMPLETED | FAILED`
    #
    # `COMPLETED` means that the report is available for your review at your
    # designated destination. If the status is `FAILED`, review the
    # `StatusMessage` for the reason.
    member status : ::String, "Status"

    # A message explaining the status of the report job.
    member status_message : ::String, "StatusMessage"

    # The S3 bucket name and S3 keys for the destination where the report
    # job publishes the report.
    member report_destination : AWS::Backup::ReportDestination, "ReportDestination"

    define_shape_methods
  end

  # Contains detailed information about a report plan.
  class ReportPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member report_plan_arn : ::String, "ReportPlanArn"

    # The unique name of the report plan. This name is between 1 and 256
    # characters starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member report_plan_name : ::String, "ReportPlanName"

    # An optional description of the report plan with a maximum 1,024
    # characters.
    member report_plan_description : ::String, "ReportPlanDescription"

    # Identifies the report template for the report. Reports are built using
    # a report template. The report templates are:
    #
    # `RESOURCE_COMPLIANCE_REPORT | CONTROL_COMPLIANCE_REPORT |
    # BACKUP_JOB_REPORT | COPY_JOB_REPORT | RESTORE_JOB_REPORT`
    #
    # If the report template is `RESOURCE_COMPLIANCE_REPORT` or
    # `CONTROL_COMPLIANCE_REPORT`, this API resource also describes the
    # report coverage by Amazon Web Services Regions and frameworks.
    member report_setting : AWS::Backup::ReportSetting, "ReportSetting"

    # Contains information about where and how to deliver your reports,
    # specifically your Amazon S3 bucket name, S3 key prefix, and the
    # formats of your reports.
    member report_delivery_channel : AWS::Backup::ReportDeliveryChannel, "ReportDeliveryChannel"

    # The deployment status of a report plan. The statuses are:
    #
    # `CREATE_IN_PROGRESS | UPDATE_IN_PROGRESS | DELETE_IN_PROGRESS |
    # COMPLETED`
    member deployment_status : ::String, "DeploymentStatus"

    # The date and time that a report plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a report job associated with this report plan
    # last attempted to run, in Unix format and Coordinated Universal Time
    # (UTC). The value of `LastAttemptedExecutionTime` is accurate to
    # milliseconds. For example, the value 1516925490.087 represents Friday,
    # January 26, 2018 12:11:30.087 AM.
    member last_attempted_execution_time : ::Time, "LastAttemptedExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a report job associated with this report plan
    # last successfully ran, in Unix format and Coordinated Universal Time
    # (UTC). The value of `LastSuccessfulExecutionTime` is accurate to
    # milliseconds. For example, the value 1516925490.087 represents Friday,
    # January 26, 2018 12:11:30.087 AM.
    member last_successful_execution_time : ::Time, "LastSuccessfulExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains detailed information about a report setting.
  class ReportSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the report template for the report. Reports are built using
    # a report template. The report templates are:
    #
    # `RESOURCE_COMPLIANCE_REPORT | CONTROL_COMPLIANCE_REPORT |
    # BACKUP_JOB_REPORT | COPY_JOB_REPORT | RESTORE_JOB_REPORT |
    # SCAN_JOB_REPORT`
    member report_template : ::String, "ReportTemplate", required: true

    # The Amazon Resource Names (ARNs) of the frameworks a report covers.
    member framework_arns : ::Array(::String), "FrameworkArns"

    # The number of frameworks a report covers.
    member number_of_frameworks : ::Int32, "NumberOfFrameworks", default: 0

    # These are the accounts to be included in the report.
    #
    # Use string value of `ROOT` to include all organizational units.
    member accounts : ::Array(::String), "Accounts"

    # These are the Organizational Units to be included in the report.
    member organization_units : ::Array(::String), "OrganizationUnits"

    # These are the Regions to be included in the report.
    #
    # Use the wildcard as the string value to include all Regions.
    member regions : ::Array(::String), "Regions"

    define_shape_methods
  end

  # Contains information about where Backup delivers file-level error
  # reports for jobs in a local backup vault, and which resource types the
  # reports cover.
  class ReportsInS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket that receives the reports.
    #
    # The name must be between 3 and 63 characters and can contain only
    # lowercase letters, numbers, periods (.), and hyphens (-).
    member bucket_name : ::String, "BucketName", required: true

    # **Required.**
    # The 12-digit account ID of the owner of the Amazon S3 bucket. The
    # account must be your own account or an account in the same
    # organization in Amazon Web Services Organizations. If the bucket is
    # owned by a different account, Backup doesn't deliver the report.
    member expected_bucket_owner : ::String, "ExpectedBucketOwner", required: true

    # **Required.**
    # The resource types to deliver file-level error reports for. Specify at
    # least one resource type, and specify each resource type only once.
    # Each resource type must support file-level error reports.
    #
    # To get the resource types available in your account, use the
    # `GetSupportedResourceTypes` API.
    member resource_types : ::Array(::String), "ResourceTypes", required: true

    # The prefix that Backup adds to the object key of each report. If not
    # specified, there is no prefix.
    #
    # The prefix can be up to 200 characters and can contain letters,
    # numbers, and the characters ! - _ . * ' ( ) /.
    member key_prefix : ::String, "KeyPrefix"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # A resource that is required for the action doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # This contains metadata about resource selection for tiering
  # configurations.
  #
  # You can specify up to 5 different resource selections per tiering
  # configuration. Data moved to lower-cost tier remains there until
  # deletion (one-way transition).
  class ResourceSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of strings that either contains ARNs of the associated
    # resources or contains a wildcard `*` to specify all resources. You can
    # specify up to 100 specific resources per tiering configuration.
    member resources : ::Array(::String), "Resources", required: true

    # **Required.**
    # The number of days after creation within a backup vault that an object
    # can transition to the low cost warm storage tier. Must be a positive
    # integer between 60 and 36500 days.
    member tiering_down_settings_in_days : ::Int32, "TieringDownSettingsInDays", required: true

    # **Required.**
    # The type of Amazon Web Services resource; for example, `S3` for Amazon
    # S3. For tiering configurations, this is currently limited to `S3`.
    member resource_type : ::String, "ResourceType", required: true

    define_shape_methods
  end

  # Contains information about a restore access backup vault.
  class RestoreAccessBackupVaultListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the restore access backup vault.
    member restore_access_backup_vault_arn : ::String, "RestoreAccessBackupVaultArn"

    # The date and time when the restore access backup vault was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the restore access backup vault was approved.
    member approval_date : ::Time, "ApprovalDate", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the restore access backup vault.
    member vault_state : (AWS::Backup::VaultState | ::String), "VaultState", converter: AWS::Backup::Converters::VaultState

    # Information about the latest request to revoke access to this backup
    # vault.
    member latest_revoke_request : AWS::Backup::LatestRevokeRequest, "LatestRevokeRequest"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreDeletionStatus, RestoreDeletionStatus,
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Successful, "SUCCESSFUL", ""},
  )

  # Contains information about the restore testing plan that Backup used to
  # initiate the restore job.
  class RestoreJobCreator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies a restore
    # testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreJobState, RestoreJobState,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Aborted, "ABORTED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {AggregateAll, "AGGREGATE_ALL", ""},
    {Any, "ANY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreJobStatus, RestoreJobStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Aborted, "ABORTED", ""},
    {Failed, "FAILED", ""},
  )

  # This is a summary of restore jobs created or running within the most
  # recent 14 days.
  #
  # The returned summary may contain the following: Region, Account, State,
  # ResourceType, MessageCategory, StartTime, EndTime, and Count of included
  # jobs.
  class RestoreJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Regions within the job summary.
    member region : ::String, "Region"

    # The account ID that owns the jobs within the summary.
    member account_id : ::String, "AccountId"

    # This value is job count for jobs with the specified state.
    member state : (AWS::Backup::RestoreJobState | ::String), "State", converter: AWS::Backup::Converters::RestoreJobState

    # This value is the job count for the specified resource type. The
    # request `GetSupportedResourceTypes` returns strings for supported
    # resource types.
    member resource_type : ::String, "ResourceType"

    # The value as a number of jobs in a job summary.
    member count : ::Int32, "Count", default: 0

    # The value of time in number format of a job start time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The value of time in number format of a job end time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains metadata about a restore job.
  class RestoreJobsListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID that owns the restore job.
    member account_id : ::String, "AccountId"

    # Uniquely identifies the job that restores a recovery point.
    member restore_job_id : ::String, "RestoreJobId"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The Amazon Resource Name (ARN) of the original resource that was
    # backed up. This provides context about what resource is being
    # restored.
    member source_resource_arn : ::String, "SourceResourceArn"

    # The Amazon Resource Name (ARN) of the backup vault containing the
    # recovery point being restored. This helps identify vault access
    # policies and permissions.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # The date and time a restore job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a job to restore a recovery point is completed, in
    # Unix format and Coordinated Universal Time (UTC). The value of
    # `CompletionDate` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # A status code specifying the state of the job initiated by Backup to
    # restore a recovery point.
    member status : (AWS::Backup::RestoreJobStatus | ::String), "Status", converter: AWS::Backup::Converters::RestoreJobStatus

    # A detailed message explaining the status of the job to restore a
    # recovery point.
    member status_message : ::String, "StatusMessage"

    # Contains an estimated percentage complete of a job at the time the job
    # status was queried.
    member percent_done : ::String, "PercentDone"

    # The size, in bytes, of the restored resource.
    member backup_size_in_bytes : ::Int64, "BackupSizeInBytes"

    # The IAM role ARN used to create the target recovery point; for
    # example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # The amount of time in minutes that a job restoring a recovery point is
    # expected to take.
    member expected_completion_time_minutes : ::Int64, "ExpectedCompletionTimeMinutes"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member created_resource_arn : ::String, "CreatedResourceArn"

    # The resource type of the listed restore jobs; for example, an Amazon
    # Elastic Block Store (Amazon EBS) volume or an Amazon Relational
    # Database Service (Amazon RDS) database. For Windows Volume Shadow Copy
    # Service (VSS) backups, the only supported resource type is Amazon EC2.
    member resource_type : ::String, "ResourceType"

    # The date on which a recovery point was created.
    member recovery_point_creation_date : ::Time, "RecoveryPointCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # This is a boolean value indicating whether the restore job is a parent
    # (composite) restore job.
    member is_parent : ::Bool, "IsParent", default: false

    # This is the unique identifier of the parent restore job for the
    # selected restore job.
    member parent_job_id : ::String, "ParentJobId"

    # Contains identifying information about the creation of a restore job.
    member created_by : AWS::Backup::RestoreJobCreator, "CreatedBy"

    # The status of validation run on the indicated restore job.
    member validation_status : (AWS::Backup::RestoreValidationStatus | ::String), "ValidationStatus", converter: AWS::Backup::Converters::RestoreValidationStatus

    # This describes the status of validation run on the indicated restore
    # job.
    member validation_status_message : ::String, "ValidationStatusMessage"

    # This notes the status of the data generated by the restore test. The
    # status may be `Deleting`, `Failed`, or `Successful`.
    member deletion_status : (AWS::Backup::RestoreDeletionStatus | ::String), "DeletionStatus", converter: AWS::Backup::Converters::RestoreDeletionStatus

    # This describes the restore job deletion status.
    member deletion_status_message : ::String, "DeletionStatusMessage"

    define_shape_methods
  end

  # This contains metadata about a restore testing plan.
  class RestoreTestingPlanForCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # `RecoveryPointSelection` has five parameters (three required and two
    # optional). The values you specify determine which recovery point is
    # included in the restore test. You must indicate with `Algorithm` if
    # you want the latest recovery point within your `SelectionWindowDays`
    # or if you want a random recovery point, and you must indicate through
    # `IncludeVaults` from which vaults the recovery points can be chosen.
    #
    # `Algorithm` (*required*) Valid values: "`LATEST_WITHIN_WINDOW`" or
    # "`RANDOM_WITHIN_WINDOW`".
    #
    # `Recovery point types` (*required*) Valid values: "`SNAPSHOT`" and/or
    # "`CONTINUOUS`". Include `SNAPSHOT` to restore only snapshot recovery
    # points; include `CONTINUOUS` to restore continuous recovery points
    # (point in time restore / PITR); use both to restore either a snapshot
    # or a continuous recovery point. The recovery point will be determined
    # by the value for `Algorithm`.
    #
    # `IncludeVaults` (*required*). You must include one or more backup
    # vaults. Use the wildcard ["*"] or specific ARNs.
    #
    # `SelectionWindowDays` (*optional*) Value must be an integer (in days)
    # from 1 to 365. If not included, the value defaults to `30`.
    #
    # `ExcludeVaults` (*optional*). You can choose to input one or more
    # specific backup vault ARNs to exclude those vaults' contents from
    # restore eligibility. Or, you can include a list of selectors. If this
    # parameter and its value are not included, it defaults to empty list.
    member recovery_point_selection : AWS::Backup::RestoreTestingRecoveryPointSelection, "RecoveryPointSelection", required: true

    # **Required.**
    # The RestoreTestingPlanName is a unique string that is the name of the
    # restore testing plan. This cannot be changed after creation, and it
    # must consist of only alphanumeric characters and underscores.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # A CRON expression in specified timezone when a restore testing plan is
    # executed. When no CRON expression is provided, Backup will use the
    # default expression `cron(0 5 ? * * *)`.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # Optional. This is the timezone in which the schedule expression is
    # set. By default, ScheduleExpressions are in UTC. You can modify this
    # to a specified timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Defaults to 24 hours.
    #
    # A value in hours after a restore test is scheduled before a job will
    # be canceled if it doesn't start successfully. This value is optional.
    # If this value is included, this parameter has a maximum value of 168
    # hours (one week).
    member start_window_hours : ::Int32, "StartWindowHours", default: 0

    define_shape_methods
  end

  # This contains metadata about a restore testing plan.
  class RestoreTestingPlanForGet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that a restore testing plan was created, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The specified criteria to assign a set of resources, such as recovery
    # point types or backup vaults.
    member recovery_point_selection : AWS::Backup::RestoreTestingRecoveryPointSelection, "RecoveryPointSelection", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a restore
    # testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # The restore testing plan name.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # A CRON expression in specified timezone when a restore testing plan is
    # executed. When no CRON expression is provided, Backup will use the
    # default expression `cron(0 5 ? * * *)`.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # This identifies the request and allows failed requests to be retried
    # without the risk of running the operation twice. If the request
    # includes a `CreatorRequestId` that matches an existing backup plan,
    # that plan is returned. This parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # The last time a restore test was run with the specified restore
    # testing plan. A date and time, in Unix format and Coordinated
    # Universal Time (UTC). The value of `LastExecutionDate` is accurate to
    # milliseconds. For example, the value 1516925490.087 represents Friday,
    # January 26, 2018 12:11:30.087 AM.
    member last_execution_time : ::Time, "LastExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the restore testing plan was updated. This
    # update is in Unix format and Coordinated Universal Time (UTC). The
    # value of `LastUpdateTime` is accurate to milliseconds. For example,
    # the value 1516925490.087 represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Optional. This is the timezone in which the schedule expression is
    # set. By default, ScheduleExpressions are in UTC. You can modify this
    # to a specified timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Defaults to 24 hours.
    #
    # A value in hours after a restore test is scheduled before a job will
    # be canceled if it doesn't start successfully. This value is optional.
    # If this value is included, this parameter has a maximum value of 168
    # hours (one week).
    member start_window_hours : ::Int32, "StartWindowHours", default: 0

    define_shape_methods
  end

  # This contains metadata about a restore testing plan.
  class RestoreTestingPlanForList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that a restore testing plan was created, in Unix
    # format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifiesa restore
    # testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # The restore testing plan name.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # A CRON expression in specified timezone when a restore testing plan is
    # executed. When no CRON expression is provided, Backup will use the
    # default expression `cron(0 5 ? * * *)`.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # The last time a restore test was run with the specified restore
    # testing plan. A date and time, in Unix format and Coordinated
    # Universal Time (UTC). The value of `LastExecutionDate` is accurate to
    # milliseconds. For example, the value 1516925490.087 represents Friday,
    # January 26, 2018 12:11:30.087 AM.
    member last_execution_time : ::Time, "LastExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the restore testing plan was updated. This
    # update is in Unix format and Coordinated Universal Time (UTC). The
    # value of `LastUpdateTime` is accurate to milliseconds. For example,
    # the value 1516925490.087 represents Friday, January 26, 2018
    # 12:11:30.087 AM.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Optional. This is the timezone in which the schedule expression is
    # set. By default, ScheduleExpressions are in UTC. You can modify this
    # to a specified timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Defaults to 24 hours.
    #
    # A value in hours after a restore test is scheduled before a job will
    # be canceled if it doesn't start successfully. This value is optional.
    # If this value is included, this parameter has a maximum value of 168
    # hours (one week).
    member start_window_hours : ::Int32, "StartWindowHours", default: 0

    define_shape_methods
  end

  # This contains metadata about a restore testing plan.
  class RestoreTestingPlanForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Required: `Algorithm`; `RecoveryPointTypes`; `IncludeVaults` (*one or
    # more*).
    #
    # Optional: *SelectionWindowDays* (*'30' if not specified*);
    # `ExcludeVaults` (defaults to empty list if not listed).
    member recovery_point_selection : AWS::Backup::RestoreTestingRecoveryPointSelection, "RecoveryPointSelection"

    # A CRON expression in specified timezone when a restore testing plan is
    # executed. When no CRON expression is provided, Backup will use the
    # default expression `cron(0 5 ? * * *)`.
    member schedule_expression : ::String, "ScheduleExpression"

    # Optional. This is the timezone in which the schedule expression is
    # set. By default, ScheduleExpressions are in UTC. You can modify this
    # to a specified timezone.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Defaults to 24 hours.
    #
    # A value in hours after a restore test is scheduled before a job will
    # be canceled if it doesn't start successfully. This value is optional.
    # If this value is included, this parameter has a maximum value of 168
    # hours (one week).
    member start_window_hours : ::Int32, "StartWindowHours", default: 0

    define_shape_methods
  end

  # `RecoveryPointSelection` has five parameters (three required and two
  # optional). The values you specify determine which recovery point is
  # included in the restore test. You must indicate with `Algorithm` if you
  # want the latest recovery point within your `SelectionWindowDays` or if
  # you want a random recovery point, and you must indicate through
  # `IncludeVaults` from which vaults the recovery points can be chosen.
  #
  # `Algorithm` (*required*) Valid values: "`LATEST_WITHIN_WINDOW`" or
  # "`RANDOM_WITHIN_WINDOW`".
  #
  # `Recovery point types` (*required*) Valid values: "`SNAPSHOT`" and/or
  # "`CONTINUOUS`". Include `SNAPSHOT` to restore only snapshot recovery
  # points; include `CONTINUOUS` to restore continuous recovery points
  # (point in time restore / PITR); use both to restore either a snapshot or
  # a continuous recovery point. The recovery point will be determined by
  # the value for `Algorithm`.
  #
  # `IncludeVaults` (*required*). You must include one or more backup
  # vaults. Use the wildcard ["*"] or specific ARNs.
  #
  # `SelectionWindowDays` (*optional*) Value must be an integer (in days)
  # from 1 to 365. If not included, the value defaults to `30`.
  #
  # `ExcludeVaults` (*optional*). You can choose to input one or more
  # specific backup vault ARNs to exclude those vaults' contents from
  # restore eligibility. Or, you can include a list of selectors. If this
  # parameter and its value are not included, it defaults to empty list.
  class RestoreTestingRecoveryPointSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Acceptable values include "LATEST_WITHIN_WINDOW" or
    # "RANDOM_WITHIN_WINDOW"
    member algorithm : (AWS::Backup::RestoreTestingRecoveryPointSelectionAlgorithm | ::String), "Algorithm", converter: AWS::Backup::Converters::RestoreTestingRecoveryPointSelectionAlgorithm

    # Accepted values include specific ARNs or list of selectors. Defaults
    # to empty list if not listed.
    member exclude_vaults : ::Array(::String), "ExcludeVaults"

    # Accepted values include wildcard ["*"] or by specific ARNs or ARN
    # wilcard replacement
    # ["arn:aws:backup:us-west-2:123456789012:backup-vault:asdf", ...]
    # ["arn:aws:backup:*:*:backup-vault:asdf-*", ...]
    member include_vaults : ::Array(::String), "IncludeVaults"

    # These are the types of recovery points.
    #
    # Include `SNAPSHOT` to restore only snapshot recovery points; include
    # `CONTINUOUS` to restore continuous recovery points (point in time
    # restore / PITR); use both to restore either a snapshot or a continuous
    # recovery point. The recovery point will be determined by the value for
    # `Algorithm`.
    member recovery_point_types : ::Array((AWS::Backup::RestoreTestingRecoveryPointType | ::String)), "RecoveryPointTypes", converter: ::JSON::ArrayConverter(AWS::Backup::Converters::RestoreTestingRecoveryPointType)

    # Accepted values are integers from 1 to 365. If not included, the value
    # defaults to 30. The selection window is calculated from the actual job
    # execution time, not the plan's scheduled start time.
    member selection_window_days : ::Int32, "SelectionWindowDays", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreTestingRecoveryPointSelectionAlgorithm, RestoreTestingRecoveryPointSelectionAlgorithm,
    {LatestWithinWindow, "LATEST_WITHIN_WINDOW", ""},
    {RandomWithinWindow, "RANDOM_WITHIN_WINDOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreTestingRecoveryPointType, RestoreTestingRecoveryPointType,
    {Continuous, "CONTINUOUS", ""},
    {Snapshot, "SNAPSHOT", ""},
  )

  # This contains metadata about a specific restore testing selection.
  #
  # ProtectedResourceType is required, such as Amazon EBS or Amazon EC2.
  #
  # This consists of `RestoreTestingSelectionName`, `ProtectedResourceType`,
  # and one of the following:
  #
  # - `ProtectedResourceArns`
  # - `ProtectedResourceConditions`
  #
  # Each protected resource type can have one single value.
  #
  # A restore testing selection can include a wildcard value ("*") for
  # `ProtectedResourceArns` along with `ProtectedResourceConditions`.
  # Alternatively, you can include up to 30 specific protected resource ARNs
  # in `ProtectedResourceArns`.
  #
  # `ProtectedResourceConditions` examples include as `StringEquals` and
  # `StringNotEquals`.
  class RestoreTestingSelectionForCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Backup uses to
    # create the target resource; for example:
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The type of Amazon Web Services resource included in a restore testing
    # selection; for example, an Amazon EBS volume or an Amazon RDS
    # database.
    #
    # Supported resource types accepted include:
    #
    # - `Aurora` for Amazon Aurora
    # - `DocumentDB` for Amazon DocumentDB (with MongoDB compatibility)
    # - `DynamoDB` for Amazon DynamoDB
    # - `EBS` for Amazon Elastic Block Store
    # - `EC2` for Amazon Elastic Compute Cloud
    # - `EFS` for Amazon Elastic File System
    # - `FSx` for Amazon FSx
    # - `Neptune` for Amazon Neptune
    # - `RDS` for Amazon Relational Database Service
    # - `S3` for Amazon S3
    member protected_resource_type : ::String, "ProtectedResourceType", required: true

    # **Required.**
    # The unique name of the restore testing selection that belongs to the
    # related restore testing plan.
    #
    # The name consists of only alphanumeric characters and underscores.
    # Maximum length is 50.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", required: true

    # Each protected resource can be filtered by its specific ARNs, such as
    # `ProtectedResourceArns: ["arn:aws:...", "arn:aws:..."]` or by a
    # wildcard: `ProtectedResourceArns: ["*"]`, but not both.
    member protected_resource_arns : ::Array(::String), "ProtectedResourceArns"

    # If you have included the wildcard in ProtectedResourceArns, you can
    # include resource conditions, such as `ProtectedResourceConditions: {
    # StringEquals: [{ key: "XXXX", value: "YYYY" }]`.
    member protected_resource_conditions : AWS::Backup::ProtectedResourceConditions, "ProtectedResourceConditions"

    # You can override certain restore metadata keys by including the
    # parameter `RestoreMetadataOverrides` in the body of
    # `RestoreTestingSelection`. Key values are not case sensitive.
    #
    # See the complete list of [restore testing inferred
    # metadata](https://docs.aws.amazon.com/aws-backup/latest/devguide/restore-testing-inferred-metadata.html).
    member restore_metadata_overrides : ::Hash(::String, ::String), "RestoreMetadataOverrides"

    # This is amount of hours (0 to 168) available to run a validation
    # script on the data. The data will be deleted upon the completion of
    # the validation script or the end of the specified retention period,
    # whichever comes first.
    member validation_window_hours : ::Int32, "ValidationWindowHours", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", protected_resource_type="
      @protected_resource_type.inspect(io)
      io << ", restore_testing_selection_name="
      @restore_testing_selection_name.inspect(io)
      io << ", protected_resource_arns="
      @protected_resource_arns.inspect(io)
      io << ", protected_resource_conditions="
      @protected_resource_conditions.inspect(io)
      io << ", restore_metadata_overrides="
      io << "[REDACTED]"
      io << ", validation_window_hours="
      @validation_window_hours.inspect(io)
      io << ">"
    end
  end

  # This contains metadata about a restore testing selection.
  class RestoreTestingSelectionForGet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that a restore testing selection was created, in
    # Unix format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 201812:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Backup uses to
    # create the target resource; for
    # example:`arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The type of Amazon Web Services resource included in a resource
    # testing selection; for example, an Amazon EBS volume or an Amazon RDS
    # database.
    member protected_resource_type : ::String, "ProtectedResourceType", required: true

    # **Required.**
    # The RestoreTestingPlanName is a unique string that is the name of the
    # restore testing plan.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # The unique name of the restore testing selection that belongs to the
    # related restore testing plan.
    #
    # The name consists of only alphanumeric characters and underscores.
    # Maximum length is 50.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", required: true

    # This identifies the request and allows failed requests to be retried
    # without the risk of running the operation twice. If the request
    # includes a `CreatorRequestId` that matches an existing backup plan,
    # that plan is returned. This parameter is optional.
    #
    # If used, this parameter must contain 1 to 50 alphanumeric or '-_.'
    # characters.
    member creator_request_id : ::String, "CreatorRequestId"

    # You can include specific ARNs, such as `ProtectedResourceArns:
    # ["arn:aws:...", "arn:aws:..."]` or you can include a wildcard:
    # `ProtectedResourceArns: ["*"]`, but not both.
    member protected_resource_arns : ::Array(::String), "ProtectedResourceArns"

    # In a resource testing selection, this parameter filters by specific
    # conditions such as `StringEquals` or `StringNotEquals`.
    member protected_resource_conditions : AWS::Backup::ProtectedResourceConditions, "ProtectedResourceConditions"

    # You can override certain restore metadata keys by including the
    # parameter `RestoreMetadataOverrides` in the body of
    # `RestoreTestingSelection`. Key values are not case sensitive.
    #
    # See the complete list of [restore testing inferred
    # metadata](https://docs.aws.amazon.com/aws-backup/latest/devguide/restore-testing-inferred-metadata.html).
    member restore_metadata_overrides : ::Hash(::String, ::String), "RestoreMetadataOverrides"

    # This is amount of hours (1 to 168) available to run a validation
    # script on the data. The data will be deleted upon the completion of
    # the validation script or the end of the specified retention period,
    # whichever comes first.
    member validation_window_hours : ::Int32, "ValidationWindowHours", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " creation_time="
      @creation_time.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", protected_resource_type="
      @protected_resource_type.inspect(io)
      io << ", restore_testing_plan_name="
      @restore_testing_plan_name.inspect(io)
      io << ", restore_testing_selection_name="
      @restore_testing_selection_name.inspect(io)
      io << ", creator_request_id="
      @creator_request_id.inspect(io)
      io << ", protected_resource_arns="
      @protected_resource_arns.inspect(io)
      io << ", protected_resource_conditions="
      @protected_resource_conditions.inspect(io)
      io << ", restore_metadata_overrides="
      io << "[REDACTED]"
      io << ", validation_window_hours="
      @validation_window_hours.inspect(io)
      io << ">"
    end
  end

  # This contains metadata about a restore testing selection.
  class RestoreTestingSelectionForList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that a restore testing selection was created, in
    # Unix format and Coordinated Universal Time (UTC). The value of
    # `CreationTime` is accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26,2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Backup uses to
    # create the target resource; for example:
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The type of Amazon Web Services resource included in a restore testing
    # selection; for example, an Amazon EBS volume or an Amazon RDS
    # database.
    member protected_resource_type : ::String, "ProtectedResourceType", required: true

    # **Required.**
    # Unique string that is the name of the restore testing plan.
    #
    # The name cannot be changed after creation. The name must consist of
    # only alphanumeric characters and underscores. Maximum length is 50.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # Unique name of a restore testing selection.
    #
    # The name consists of only alphanumeric characters and underscores.
    # Maximum length is 50.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", required: true

    # This value represents the time, in hours, data is retained after a
    # restore test so that optional validation can be completed.
    #
    # Accepted value is an integer between 0 and 168 (the hourly equivalent
    # of seven days).
    member validation_window_hours : ::Int32, "ValidationWindowHours", default: 0

    define_shape_methods
  end

  # This contains metadata about a restore testing selection.
  class RestoreTestingSelectionForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the IAM role that Backup uses to
    # create the target resource; for example:
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # You can include a list of specific ARNs, such as
    # `ProtectedResourceArns: ["arn:aws:...", "arn:aws:..."]` or you can
    # include a wildcard: `ProtectedResourceArns: ["*"]`, but not both.
    member protected_resource_arns : ::Array(::String), "ProtectedResourceArns"

    # The conditions that you define for resources in your restore testing
    # plan using tags.
    member protected_resource_conditions : AWS::Backup::ProtectedResourceConditions, "ProtectedResourceConditions"

    # You can override certain restore metadata keys by including the
    # parameter `RestoreMetadataOverrides` in the body of
    # `RestoreTestingSelection`. Key values are not case sensitive.
    #
    # See the complete list of [restore testing inferred
    # metadata](https://docs.aws.amazon.com/aws-backup/latest/devguide/restore-testing-inferred-metadata.html).
    member restore_metadata_overrides : ::Hash(::String, ::String), "RestoreMetadataOverrides"

    # This value represents the time, in hours, data is retained after a
    # restore test so that optional validation can be completed.
    #
    # Accepted value is an integer between 0 and 168 (the hourly equivalent
    # of seven days).
    member validation_window_hours : ::Int32, "ValidationWindowHours", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", protected_resource_arns="
      @protected_resource_arns.inspect(io)
      io << ", protected_resource_conditions="
      @protected_resource_conditions.inspect(io)
      io << ", restore_metadata_overrides="
      io << "[REDACTED]"
      io << ", validation_window_hours="
      @validation_window_hours.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RestoreValidationStatus, RestoreValidationStatus,
    {Failed, "FAILED", ""},
    {Successful, "SUCCESSFUL", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Validating, "VALIDATING", ""},
  )

  class RevokeRestoreAccessBackupVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source backup vault associated with the restore access
    # backup vault to be revoked.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # The ARN of the restore access backup vault to revoke.
    member restore_access_backup_vault_arn : ::String, "RestoreAccessBackupVaultArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreAccessBackupVaultArn"}

    # A comment explaining the reason for revoking access to the restore
    # access backup vault.
    member requester_comment : ::String, "RequesterComment", ignore_serialize: true, http: {location: :query, wire: "requesterComment"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", restore_access_backup_vault_arn="
      @restore_access_backup_vault_arn.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::RuleExecutionType, RuleExecutionType,
    {Continuous, "CONTINUOUS", ""},
    {Snapshots, "SNAPSHOTS", ""},
    {ContinuousAndSnapshots, "CONTINUOUS_AND_SNAPSHOTS", ""},
  )

  # Defines a scanning action that specifies the malware scanner and scan
  # mode to use.
  class ScanAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The malware scanner to use for the scan action. Currently only
    # `GUARDDUTY` is supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner

    # The scanning mode to use for the scan action.
    #
    # Valid values: `FULL_SCAN` | `INCREMENTAL_SCAN`.
    member scan_mode : (AWS::Backup::ScanMode | ::String), "ScanMode", converter: AWS::Backup::Converters::ScanMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanFinding, ScanFinding,
    {Malware, "MALWARE", ""},
  )

  # Contains metadata about a scan job, including information about the
  # scanning process, results, and associated resources.
  class ScanJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID that owns the scan job.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a backup vault;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn", required: true

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    # Contains identifying information about the creation of a scan job.
    member created_by : AWS::Backup::ScanJobCreator, "CreatedBy", required: true

    # **Required.**
    # The date and time that a scan job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the IAM role ARN used to create the scan job; for example,
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The scanning engine used for the scan job. Currently only `GUARDDUTY`
    # is supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, required: true

    # **Required.**
    # An ARN that uniquely identifies the recovery point being scanned; for
    # example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # An ARN that uniquely identifies the source resource of the recovery
    # point being scanned.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The non-unique name of the resource that belongs to the specified
    # backup.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The type of Amazon Web Services resource being scanned; for example,
    # an Amazon Elastic Block Store (Amazon EBS) volume or an Amazon
    # Relational Database Service (Amazon RDS) database.
    member resource_type : (AWS::Backup::ScanResourceType | ::String), "ResourceType", converter: AWS::Backup::Converters::ScanResourceType, required: true

    # **Required.**
    # The unique identifier that identifies the scan job request to Backup.
    member scan_job_id : ::String, "ScanJobId", required: true

    # **Required.**
    # Specifies the scan type use for the scan job.
    #
    # Includes:
    #
    # `FULL_SCAN` will scan the entire data lineage within the backup.
    #
    # `INCREMENTAL_SCAN` will scan the data difference between the target
    # recovery point and base recovery point ARN.
    member scan_mode : (AWS::Backup::ScanMode | ::String), "ScanMode", converter: AWS::Backup::Converters::ScanMode, required: true

    # **Required.**
    # Specifies the scanner IAM role ARN used for the scan job.
    member scanner_role_arn : ::String, "ScannerRoleArn", required: true

    # The date and time that a scan job is completed, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The point in time the scan job scanned up to for a continuous backup.
    member continuous_scan_end_time : ::Time, "ContinuousScanEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The point in time the scan job started scan from for a continuous
    # backup.
    member continuous_scan_start_time : ::Time, "ContinuousScanStartTime", converter: AWS::JSON::EpochSecondsConverter

    # An ARN that uniquely identifies the base recovery point for scanning.
    # This field is populated when an incremental scan job has taken place.
    member scan_base_recovery_point_arn : ::String, "ScanBaseRecoveryPointArn"

    # The scan ID generated by the malware scanner for the corresponding
    # scan job.
    member scan_id : ::String, "ScanId"

    # Contains the scan results information, including the status of threats
    # found during scanning.
    member scan_result : AWS::Backup::ScanResultInfo, "ScanResult"

    # The current state of the scan job.
    #
    # Valid values: `CREATED` | `RUNNING` | `COMPLETED` |
    # `COMPLETED_WITH_ISSUES` | `FAILED` | `CANCELED`.
    member state : (AWS::Backup::ScanState | ::String), "State", converter: AWS::Backup::Converters::ScanState

    # A detailed message explaining the status of the scan job.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # Contains identifying information about the creation of a scan job,
  # including the backup plan and rule that initiated the scan.
  class ScanJobCreator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn", required: true

    # **Required.**
    # The ID of the backup plan.
    member backup_plan_id : ::String, "BackupPlanId", required: true

    # **Required.**
    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version IDs cannot be edited.
    member backup_plan_version : ::String, "BackupPlanVersion", required: true

    # **Required.**
    # Uniquely identifies the backup rule that initiated the scan job.
    member backup_rule_id : ::String, "BackupRuleId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanJobState, ScanJobState,
    {Completed, "COMPLETED", ""},
    {CompletedWithIssues, "COMPLETED_WITH_ISSUES", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanJobStatus, ScanJobStatus,
    {Created, "CREATED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithIssues, "COMPLETED_WITH_ISSUES", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
    {AggregateAll, "AGGREGATE_ALL", ""},
    {Any, "ANY", ""},
  )

  # Contains summary information about scan jobs, including counts and
  # metadata for a specific time period and criteria.
  class ScanJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region where the scan jobs were executed.
    member region : ::String, "Region"

    # The account ID that owns the scan jobs included in this summary.
    member account_id : ::String, "AccountId"

    # The state of the scan jobs included in this summary.
    #
    # Valid values: `CREATED` | `RUNNING` | `COMPLETED` |
    # `COMPLETED_WITH_ISSUES` | `FAILED` | `CANCELED`.
    member state : (AWS::Backup::ScanJobStatus | ::String), "State", converter: AWS::Backup::Converters::ScanJobStatus

    # The type of Amazon Web Services resource for the scan jobs included in
    # this summary.
    member resource_type : ::String, "ResourceType"

    # The number of scan jobs that match the specified criteria.
    member count : ::Int32, "Count", default: 0

    # The value of time in number format of a job start time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The value of time in number format of a job end time.
    #
    # This value is the time in Unix format, Coordinated Universal Time
    # (UTC), and accurate to milliseconds. For example, the value
    # 1516925490.087 represents Friday, January 26, 2018 12:11:30.087 AM.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the malware scanner used during the scan job. Currently only
    # supports `GUARDDUTY`.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner

    # The scan result status for the scan jobs included in this summary.
    #
    # Valid values: `THREATS_FOUND` | `NO_THREATS_FOUND`.
    member scan_result_status : (AWS::Backup::ScanResultStatus | ::String), "ScanResultStatus", converter: AWS::Backup::Converters::ScanResultStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanMode, ScanMode,
    {FullScan, "FULL_SCAN", ""},
    {IncrementalScan, "INCREMENTAL_SCAN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanResourceType, ScanResourceType,
    {Ebs, "EBS", ""},
    {Ec2, "EC2", ""},
    {S3, "S3", ""},
  )

  # Contains the results of a security scan, including scanner information,
  # scan state, and any findings discovered.
  class ScanResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The malware scanner used to perform the scan. Currently only
    # `GUARDDUTY` is supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner

    # The final state of the scan job.
    #
    # Valid values: `COMPLETED` | `FAILED` | `CANCELED`.
    member scan_job_state : (AWS::Backup::ScanJobState | ::String), "ScanJobState", converter: AWS::Backup::Converters::ScanJobState

    # The timestamp of when the last scan was performed, in Unix format and
    # Coordinated Universal Time (UTC).
    member last_scan_timestamp : ::Time, "LastScanTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # An array of findings discovered during the scan.
    member findings : ::Array((AWS::Backup::ScanFinding | ::String)), "Findings", converter: ::JSON::ArrayConverter(AWS::Backup::Converters::ScanFinding)

    define_shape_methods
  end

  # Contains information about the results of a scan job.
  class ScanResultInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the scan results.
    #
    # Valid values: `THREATS_FOUND` | `NO_THREATS_FOUND` | `UNKNOWN`.
    member scan_result_status : (AWS::Backup::ScanResultStatus | ::String), "ScanResultStatus", converter: AWS::Backup::Converters::ScanResultStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanResultStatus, ScanResultStatus,
    {NoThreatsFound, "NO_THREATS_FOUND", ""},
    {ThreatsFound, "THREATS_FOUND", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Contains configuration settings for malware scanning, including the
  # scanner type, target resource types, and scanner role.
  class ScanSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The malware scanner to use for scanning. Currently only `GUARDDUTY` is
    # supported.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner

    # An array of resource types to be scanned for malware.
    member resource_types : ::Array(::String), "ResourceTypes"

    # The Amazon Resource Name (ARN) of the IAM role that the scanner uses
    # to access resources; for example,
    # `arn:aws:iam::123456789012:role/ScannerRole`.
    member scanner_role_arn : ::String, "ScannerRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::ScanState, ScanState,
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithIssues, "COMPLETED_WITH_ISSUES", ""},
    {Created, "CREATED", ""},
    {Failed, "FAILED", ""},
    {Running, "RUNNING", ""},
  )

  # Contains information about a scheduled backup plan execution, including
  # the execution time, rule type, and associated rule identifier.
  class ScheduledPlanExecutionMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the backup is scheduled to run, in Unix format and
    # Coordinated Universal Time (UTC). The value is accurate to
    # milliseconds.
    member execution_time : ::Time, "ExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the backup rule that will execute at the
    # scheduled time.
    member rule_id : ::String, "RuleId"

    # The type of backup rule execution. Valid values are `CONTINUOUS`
    # (point-in-time recovery), `SNAPSHOTS` (snapshot backups), or
    # `CONTINUOUS_AND_SNAPSHOTS` (both types combined).
    member rule_execution_type : (AWS::Backup::RuleExecutionType | ::String), "RuleExecutionType", converter: AWS::Backup::Converters::RuleExecutionType

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    member type_ : ::String, "Type"

    member context : ::String, "Context"

    define_shape_methods
  end

  # The request failed due to a temporary failure of the server.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  class StartBackupJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # The ARN of a logically air-gapped vault. ARN must be in the same
    # account and Region. If provided, supported fully managed resources
    # back up directly to logically air-gapped vault, while other supported
    # resources create a temporary (billable) snapshot in backup vault, then
    # copy it to logically air-gapped vault. Unsupported resources only back
    # up to the specified backup vault.
    member logically_air_gapped_backup_vault_arn : ::String, "LogicallyAirGappedBackupVaultArn"

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `StartBackupJob`. Retrying a successful
    # request with the same idempotency token results in a success message
    # with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    # A value in minutes after a backup is scheduled before a job will be
    # canceled if it doesn't start successfully. This value is optional, and
    # the default is 8 hours. If this value is included, it must be at least
    # 60 minutes to avoid errors.
    #
    # This parameter has a maximum value of 100 years (52,560,000 minutes).
    #
    # During the start window, the backup job status remains in `CREATED`
    # status until it has successfully begun or until the start window time
    # has run out. If within the start window time Backup receives an error
    # that allows the job to be retried, Backup will automatically retry to
    # begin the job at least every 10 minutes until the backup successfully
    # begins (the job status changes to `RUNNING`) or until the job status
    # changes to `EXPIRED` (which is expected to occur when the start window
    # time is over).
    member start_window_minutes : ::Int64, "StartWindowMinutes"

    # A value in minutes during which a successfully started backup must
    # complete, or else Backup will cancel the job. This value is optional.
    # This value begins counting down from when the backup was scheduled. It
    # does not add additional time for `StartWindowMinutes`, or if the
    # backup started later than scheduled.
    #
    # Like `StartWindowMinutes`, this parameter has a maximum value of 100
    # years (52,560,000 minutes).
    member complete_window_minutes : ::Int64, "CompleteWindowMinutes"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup will transition and expire
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    #
    # This parameter has a maximum value of 100 years (36,500 days).
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # The tags to assign to the resources.
    member recovery_point_tags : ::Hash(::String, ::String), "RecoveryPointTags"

    # The backup option for a selected resource. This option is only
    # available for Windows Volume Shadow Copy Service (VSS) backup jobs.
    #
    # Valid values: Set to `"WindowsVSS":"enabled"` to enable the
    # `WindowsVSS` backup option and create a Windows VSS backup. Set to
    # `"WindowsVSS""disabled"` to create a regular backup. The `WindowsVSS`
    # option is not enabled by default.
    member backup_options : ::Hash(::String, ::String), "BackupOptions"

    # Include this parameter to enable index creation if your backup job has
    # a resource type that supports backup indexes.
    #
    # Resource types that support backup indexes include:
    #
    # - `EBS` for Amazon Elastic Block Store
    # - `S3` for Amazon Simple Storage Service (Amazon S3)
    #
    # Index can have 1 of 2 possible values, either `ENABLED` or `DISABLED`.
    #
    # To create a backup index for an eligible `ACTIVE` recovery point that
    # does not yet have a backup index, set value to `ENABLED`.
    #
    # To delete a backup index, set value to `DISABLED`.
    member index : (AWS::Backup::Index | ::String), "Index", converter: AWS::Backup::Converters::Index

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", logically_air_gapped_backup_vault_arn="
      @logically_air_gapped_backup_vault_arn.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", idempotency_token="
      @idempotency_token.inspect(io)
      io << ", start_window_minutes="
      @start_window_minutes.inspect(io)
      io << ", complete_window_minutes="
      @complete_window_minutes.inspect(io)
      io << ", lifecycle="
      @lifecycle.inspect(io)
      io << ", recovery_point_tags="
      io << "[REDACTED]"
      io << ", backup_options="
      @backup_options.inspect(io)
      io << ", index="
      @index.inspect(io)
      io << ">"
    end
  end

  class StartBackupJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a request to Backup to back up a resource.
    member backup_job_id : ::String, "BackupJobId"

    # *Note: This field is only returned for Amazon EFS and Advanced
    # DynamoDB resources.*
    #
    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The date and time that a backup job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # This is a returned boolean value indicating this is a parent
    # (composite) backup job.
    member is_parent : ::Bool, "IsParent", default: false

    define_shape_methods
  end

  class StartCopyJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ARN that uniquely identifies a recovery point to use for the copy
    # job; for example,
    # arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # The name of a logical source container where backups are stored.
    # Backup vaults are identified by names that are unique to the account
    # used to create them and the Amazon Web Services Region where they are
    # created.
    member source_backup_vault_name : ::String, "SourceBackupVaultName", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a destination
    # backup vault to copy to; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member destination_backup_vault_arn : ::String, "DestinationBackupVaultArn", required: true

    # **Required.**
    # Specifies the IAM role ARN used to copy the target recovery point; for
    # example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `StartCopyJob`. Retrying a successful
    # request with the same idempotency token results in a success message
    # with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCopyJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a copy job.
    member copy_job_id : ::String, "CopyJobId"

    # The date and time that a copy job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # This is a returned boolean value indicating this is a parent
    # (composite) copy job.
    member is_parent : ::Bool, "IsParent", default: false

    define_shape_methods
  end

  class StartReportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a report plan.
    member report_plan_name : ::String, "ReportPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportPlanName"}

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `StartReportJobInput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartReportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the report job. A unique, randomly generated,
    # Unicode, UTF-8 encoded string that is at most 1,024 bytes long. The
    # report job ID cannot be edited.
    member report_job_id : ::String, "ReportJobId"

    define_shape_methods
  end

  class StartRestoreJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # **Required.**
    # A set of metadata key-value pairs.
    #
    # You can get configuration metadata about a resource at the time it was
    # backed up by calling `GetRecoveryPointRestoreMetadata`. However,
    # values in addition to those provided by
    # `GetRecoveryPointRestoreMetadata` might be required to restore a
    # resource. For example, you might need to provide a new resource name
    # if the original already exists.
    #
    # For more information about the metadata for each resource, see the
    # following:
    #
    # - [Metadata for Amazon
    #   Aurora](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-aur.html#aur-restore-cli)
    # - [Metadata for Amazon
    #   DocumentDB](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-docdb.html#docdb-restore-cli)
    # - [Metadata for
    #   CloudFormation](https://docs.aws.amazon.com/aws-backup/latest/devguide/restore-application-stacks.html#restoring-cfn-cli)
    # - [Metadata for Amazon
    #   DynamoDB](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-dynamodb.html#ddb-restore-cli)
    # - [Metadata for Amazon
    #   EBS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-ebs.html#ebs-restore-cli)
    # - [Metadata for Amazon
    #   EC2](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-ec2.html#restoring-ec2-cli)
    # - [Metadata for Amazon
    #   EFS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-efs.html#efs-restore-cli)
    # - [Metadata for Amazon
    #   EKS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-eks.html#eks-restore-backup-section)
    # - [Metadata for Amazon
    #   FSx](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-fsx.html#fsx-restore-cli)
    # - [Metadata for Amazon
    #   Neptune](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-nep.html#nep-restore-cli)
    # - [Metadata for Amazon
    #   RDS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-rds.html#rds-restore-cli)
    # - [Metadata for Amazon
    #   Redshift](https://docs.aws.amazon.com/aws-backup/latest/devguide/redshift-restores.html#redshift-restore-api)
    # - [Metadata for Storage
    #   Gateway](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-storage-gateway.html#restoring-sgw-cli)
    # - [Metadata for Amazon
    #   S3](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-s3.html#s3-restore-cli)
    # - [Metadata for Amazon
    #   Timestream](https://docs.aws.amazon.com/aws-backup/latest/devguide/timestream-restore.html#timestream-restore-api)
    # - [Metadata for virtual
    #   machines](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-vm.html#vm-restore-cli)
    member metadata : ::Hash(::String, ::String), "Metadata", required: true

    # The Amazon Resource Name (ARN) of the IAM role that Backup uses to
    # create the target resource; for example:
    # `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn"

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `StartRestoreJob`. Retrying a successful
    # request with the same idempotency token results in a success message
    # with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    # Starts a job to restore a recovery point for one of the following
    # resources:
    #
    # - `Aurora` - Amazon Aurora
    # - `DocumentDB` - Amazon DocumentDB
    # - `CloudFormation` - CloudFormation
    # - `DynamoDB` - Amazon DynamoDB
    # - `EBS` - Amazon Elastic Block Store
    # - `EC2` - Amazon Elastic Compute Cloud
    # - `EFS` - Amazon Elastic File System
    # - `EKS` - Amazon Elastic Kubernetes Service
    # - `FSx` - Amazon FSx
    # - `Neptune` - Amazon Neptune
    # - `RDS` - Amazon Relational Database Service
    # - `Redshift` - Amazon Redshift
    # - `Storage Gateway` - Storage Gateway
    # - `S3` - Amazon Simple Storage Service
    # - `Timestream` - Amazon Timestream
    # - `VirtualMachine` - Virtual machines
    member resource_type : ::String, "ResourceType"

    # This is an optional parameter. If this equals `True`, tags included in
    # the backup will be copied to the restored resource.
    #
    # This can only be applied to backups created through Backup.
    member copy_source_tags_to_restored_resource : ::Bool, "CopySourceTagsToRestoredResource"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_point_arn="
      @recovery_point_arn.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", idempotency_token="
      @idempotency_token.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", copy_source_tags_to_restored_resource="
      @copy_source_tags_to_restored_resource.inspect(io)
      io << ">"
    end
  end

  class StartRestoreJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies the job that restores a recovery point.
    member restore_job_id : ::String, "RestoreJobId"

    define_shape_methods
  end

  class StartScanJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    #
    # Pattern: `^[a-zA-Z0-9\-\_]{2,50}$`
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # The point in time the scan job will scan up to for a continuous
    # backup.
    member continuous_scan_end_time : ::Time, "ContinuousScanEndTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # Specifies the IAM role ARN used to create the target recovery point;
    # for example, `arn:aws:iam::123456789012:role/S3Access`.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `StartScanJob`. Retrying a successful
    # request with the same idempotency token results in a success message
    # with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    # **Required.**
    # Specifies the malware scanner used during the scan job. Currently only
    # supports `GUARDDUTY`.
    member malware_scanner : (AWS::Backup::MalwareScanner | ::String), "MalwareScanner", converter: AWS::Backup::Converters::MalwareScanner, required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point. This is your target recovery point for a full scan. If you are
    # running an incremental scan, this will be your a recovery point which
    # has been created after your base recovery point selection.
    member recovery_point_arn : ::String, "RecoveryPointArn", required: true

    # An ARN that uniquely identifies the base recovery point to be used for
    # incremental scanning.
    member scan_base_recovery_point_arn : ::String, "ScanBaseRecoveryPointArn"

    # **Required.**
    # Specifies the scan type use for the scan job.
    #
    # Includes:
    #
    # - `FULL_SCAN` will scan the entire data lineage within the backup.
    # - `INCREMENTAL_SCAN` will scan the data difference between the target
    #   recovery point and base recovery point ARN.
    member scan_mode : (AWS::Backup::ScanMode | ::String), "ScanMode", converter: AWS::Backup::Converters::ScanMode, required: true

    # **Required.**
    # Specified the IAM scanner role ARN.
    member scanner_role_arn : ::String, "ScannerRoleArn", required: true

    define_shape_methods
  end

  class StartScanJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that a backup job is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Uniquely identifies a request to Backup to back up a resource.
    member scan_job_id : ::String, "ScanJobId", required: true

    define_shape_methods
  end

  class StopBackupJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies a request to Backup to back up a resource.
    member backup_job_id : ::String, "BackupJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupJobId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::StorageClass, StorageClass,
    {Warm, "WARM", ""},
    {Cold, "COLD", ""},
    {Deleted, "DELETED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN that uniquely identifies the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Key-value pairs that are used to help organize your resources. You can
    # assign your own metadata to the resources you create. For clarity,
    # this is the structure to assign tags:
    # `[{"Key":"string","Value":"string"}]`.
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

  # This contains metadata about a tiering configuration.
  class TieringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the tiering configuration. This cannot be changed
    # after creation, and it must consist of only alphanumeric characters
    # and underscores.
    member tiering_configuration_name : ::String, "TieringConfigurationName", required: true

    # **Required.**
    # The name of the backup vault where the tiering configuration applies.
    # Use `*` to apply to all backup vaults.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    # An array of resource selection objects that specify which resources
    # are included in the tiering configuration and their tiering settings.
    member resource_selection : ::Array(AWS::Backup::ResourceSelection), "ResourceSelection", required: true

    # An Amazon Resource Name (ARN) that uniquely identifies the tiering
    # configuration.
    member tiering_configuration_arn : ::String, "TieringConfigurationArn"

    # This is a unique string that identifies the request and allows failed
    # requests to be retried without the risk of running the operation
    # twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time a tiering configuration was created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a tiering configuration was updated, in Unix format
    # and Coordinated Universal Time (UTC). The value of `LastUpdatedTime`
    # is accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # This contains metadata about a tiering configuration for create
  # operations.
  class TieringConfigurationInputForCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the tiering configuration. This cannot be changed
    # after creation, and it must consist of only alphanumeric characters
    # and underscores.
    member tiering_configuration_name : ::String, "TieringConfigurationName", required: true

    # **Required.**
    # The name of the backup vault where the tiering configuration applies.
    # Use `*` to apply to all backup vaults.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    # **Required.**
    # An array of resource selection objects that specify which resources
    # are included in the tiering configuration and their tiering settings.
    member resource_selection : ::Array(AWS::Backup::ResourceSelection), "ResourceSelection", required: true

    define_shape_methods
  end

  # This contains metadata about a tiering configuration for update
  # operations.
  class TieringConfigurationInputForUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of resource selection objects that specify which resources
    # are included in the tiering configuration and their tiering settings.
    member resource_selection : ::Array(AWS::Backup::ResourceSelection), "ResourceSelection", required: true

    # **Required.**
    # The name of the backup vault where the tiering configuration applies.
    # Use `*` to apply to all backup vaults.
    member backup_vault_name : ::String, "BackupVaultName", required: true

    define_shape_methods
  end

  # This contains metadata about a tiering configuration returned in a list.
  class TieringConfigurationsListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies the tiering
    # configuration.
    member tiering_configuration_arn : ::String, "TieringConfigurationArn"

    # The unique name of the tiering configuration.
    member tiering_configuration_name : ::String, "TieringConfigurationName"

    # The name of the backup vault where the tiering configuration applies.
    # Use `*` to apply to all backup vaults.
    member backup_vault_name : ::String, "BackupVaultName"

    # The date and time a tiering configuration was created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a tiering configuration was updated, in Unix format
    # and Coordinated Universal Time (UTC). The value of `LastUpdatedTime`
    # is accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ARN that uniquely identifies a resource. The format of the ARN
    # depends on the type of the tagged resource.
    #
    # ARNs that do not include `backup` are incompatible with tagging.
    # `TagResource` and `UntagResource` with invalid ARNs will result in an
    # error. Acceptable ARN content can include `arn:aws:backup:us-east`.
    # Invalid ARN content may look like `arn:aws:ec2:us-east`.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The keys to identify which key-value tags to remove from a resource.
    member tag_key_list : ::Array(::String), "TagKeyList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_key_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBackupPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the backup plan.
    member backup_plan_id : ::String, "BackupPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupPlanId"}

    # **Required.**
    # The body of a backup plan. Includes a `BackupPlanName` and one or more
    # sets of `Rules`.
    member backup_plan : AWS::Backup::BackupPlanInput, "BackupPlan", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_plan_id="
      @backup_plan_id.inspect(io)
      io << ", backup_plan="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBackupPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies a backup plan.
    member backup_plan_id : ::String, "BackupPlanId"

    # An Amazon Resource Name (ARN) that uniquely identifies a backup plan;
    # for example,
    # `arn:aws:backup:us-east-1:123456789012:plan:8F81F553-3A74-4A3F-B93D-B3360DC80C50`.
    member backup_plan_arn : ::String, "BackupPlanArn"

    # The date and time a backup plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationDate` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Unique, randomly generated, Unicode, UTF-8 encoded strings that are at
    # most 1,024 bytes long. Version Ids cannot be edited.
    member version_id : ::String, "VersionId"

    # Contains a list of `BackupOptions` for each resource type.
    member advanced_backup_settings : ::Array(AWS::Backup::AdvancedBackupSetting), "AdvancedBackupSettings"

    # Contains your scanning configuration for the backup plan and includes
    # the Malware scanner, your selected resources, and scanner role.
    member scan_settings : ::Array(AWS::Backup::ScanSetting), "ScanSettings"

    define_shape_methods
  end

  class UpdateFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a framework. This name is between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member framework_name : ::String, "FrameworkName", ignore_serialize: true, required: true, http: {location: :label, wire: "FrameworkName"}

    # An optional description of the framework with a maximum 1,024
    # characters.
    member framework_description : ::String, "FrameworkDescription"

    # The controls that make up the framework. Each control in the list has
    # a name, input parameters, and scope.
    member framework_controls : ::Array(AWS::Backup::FrameworkControl), "FrameworkControls"

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `UpdateFrameworkInput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of a framework. This name is between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member framework_name : ::String, "FrameworkName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member framework_arn : ::String, "FrameworkArn"

    # The date and time that a framework is created, in ISO 8601
    # representation. The value of `CreationTime` is accurate to
    # milliseconds. For example, 2020-07-10T15:00:00.000-08:00 represents
    # the 10th of July 2020 at 3:00 PM 8 hours behind UTC.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateGlobalSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Inputs can include:
    #
    # A value for `isCrossAccountBackupEnabled`. Values can be true or
    # false. Example: `update-global-settings --global-settings
    # isCrossAccountBackupEnabled=false`.
    #
    # A value for Multi-party approval, styled as `isMpaEnabled`. Values can
    # be true or false. Example: `update-global-settings --global-settings
    # isMpaEnabled=false`.
    #
    # A value for Backup Service-Linked Role creation, styled as
    # `isDelegatedAdministratorEnabled`. Values can be true or false.
    # Example: `update-global-settings --global-settings
    # isDelegatedAdministratorEnabled=false`.
    member global_settings : ::Hash(::String, ::String), "GlobalSettings"

    define_shape_methods
  end

  class UpdateRecoveryPointIndexSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    #
    # Accepted characters include lowercase letters, numbers, and hyphens.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    # This specifies the IAM role ARN used for this operation.
    #
    # For example, arn:aws:iam::123456789012:role/S3Access
    member iam_role_arn : ::String, "IamRoleArn"

    # **Required.**
    # Index can have 1 of 2 possible values, either `ENABLED` or `DISABLED`.
    #
    # To create a backup index for an eligible `ACTIVE` recovery point that
    # does not yet have a backup index, set value to `ENABLED`.
    #
    # To delete a backup index, set value to `DISABLED`.
    member index : (AWS::Backup::Index | ::String), "Index", converter: AWS::Backup::Converters::Index, required: true

    define_shape_methods
  end

  class UpdateRecoveryPointIndexSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName"

    # An ARN that uniquely identifies a recovery point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # This is the current status for the backup index associated with the
    # specified recovery point.
    #
    # Statuses are: `PENDING` | `ACTIVE` | `FAILED` | `DELETING`
    #
    # A recovery point with an index that has the status of `ACTIVE` can be
    # included in a search.
    member index_status : (AWS::Backup::IndexStatus | ::String), "IndexStatus", converter: AWS::Backup::Converters::IndexStatus

    # Index can have 1 of 2 possible values, either `ENABLED` or `DISABLED`.
    #
    # A value of `ENABLED` means a backup index for an eligible `ACTIVE`
    # recovery point has been created.
    #
    # A value of `DISABLED` means a backup index was deleted.
    member index : (AWS::Backup::Index | ::String), "Index", converter: AWS::Backup::Converters::Index

    define_shape_methods
  end

  class UpdateRecoveryPointLifecycleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a logical container where backups are stored. Backup
    # vaults are identified by names that are unique to the account used to
    # create them and the Amazon Web Services Region where they are created.
    member backup_vault_name : ::String, "BackupVaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackupVaultName"}

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RecoveryPointArn"}

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    define_shape_methods
  end

  class UpdateRecoveryPointLifecycleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN that uniquely identifies a backup vault; for example,
    # `arn:aws:backup:us-east-1:123456789012:backup-vault:aBackupVault`.
    member backup_vault_arn : ::String, "BackupVaultArn"

    # An Amazon Resource Name (ARN) that uniquely identifies a recovery
    # point; for example,
    # `arn:aws:backup:us-east-1:123456789012:recovery-point:1EB3B5E7-9EB0-435A-A80B-108B488B0D45`.
    member recovery_point_arn : ::String, "RecoveryPointArn"

    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    member lifecycle : AWS::Backup::Lifecycle, "Lifecycle"

    # A `CalculatedLifecycle` object containing `DeleteAt` and
    # `MoveToColdStorageAt` timestamps.
    member calculated_lifecycle : AWS::Backup::CalculatedLifecycle, "CalculatedLifecycle"

    define_shape_methods
  end

  class UpdateRegionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Updates the list of services along with the opt-in preferences for the
    # Region.
    #
    # If resource assignments are only based on tags, then service opt-in
    # settings are applied. If a resource type is explicitly assigned to a
    # backup plan, such as Amazon S3, Amazon EC2, or Amazon RDS, it will be
    # included in the backup even if the opt-in is not enabled for that
    # particular service. If both a resource type and tags are specified in
    # a resource assignment, the resource type specified in the backup plan
    # takes priority over the tag condition. Service opt-in settings are
    # disregarded in this situation.
    member resource_type_opt_in_preference : ::Hash(::String, ::Bool), "ResourceTypeOptInPreference"

    # Enables or disables full Backup management of backups for a resource
    # type. To enable full Backup management for DynamoDB along with
    # [Backup's advanced DynamoDB backup
    # features](https://docs.aws.amazon.com/aws-backup/latest/devguide/advanced-ddb-backup.html),
    # follow the procedure to [enable advanced DynamoDB backup
    # programmatically](https://docs.aws.amazon.com/aws-backup/latest/devguide/advanced-ddb-backup.html#advanced-ddb-backup-enable-cli).
    member resource_type_management_preference : ::Hash(::String, ::Bool), "ResourceTypeManagementPreference"

    # Specifies whether you opt in to incremental backups for each resource
    # type in the Region. Opt in when you want to reduce backup storage and
    # backup time for large resources that change infrequently. Incremental
    # backup opt-in is currently available for Amazon DynamoDB.
    #
    # To view your current incremental backup settings, use the
    # `DescribeRegionSettings` API. For the resource types that each Backup
    # feature supports, see the [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table.
    member resource_type_opt_in_incremental : ::Hash(::String, ::Bool), "ResourceTypeOptInIncremental"

    define_shape_methods
  end

  class UpdateReportPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the report plan. This name is between 1 and 256
    # characters, starting with a letter, and consisting of letters (a-z,
    # A-Z), numbers (0-9), and underscores (_).
    member report_plan_name : ::String, "ReportPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportPlanName"}

    # An optional description of the report plan with a maximum 1,024
    # characters.
    member report_plan_description : ::String, "ReportPlanDescription"

    # The information about where to deliver your reports, specifically your
    # Amazon S3 bucket name, S3 key prefix, and the formats of your reports.
    member report_delivery_channel : AWS::Backup::ReportDeliveryChannel, "ReportDeliveryChannel"

    # The report template for the report. Reports are built using a report
    # template. The report templates are:
    #
    # `RESOURCE_COMPLIANCE_REPORT | CONTROL_COMPLIANCE_REPORT |
    # BACKUP_JOB_REPORT | COPY_JOB_REPORT | RESTORE_JOB_REPORT`
    #
    # If the report template is `RESOURCE_COMPLIANCE_REPORT` or
    # `CONTROL_COMPLIANCE_REPORT`, this API resource also describes the
    # report coverage by Amazon Web Services Regions and frameworks.
    member report_setting : AWS::Backup::ReportSetting, "ReportSetting"

    # A customer-chosen string that you can use to distinguish between
    # otherwise identical calls to `UpdateReportPlanInput`. Retrying a
    # successful request with the same idempotency token results in a
    # success message with no action taken.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateReportPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the report plan.
    member report_plan_name : ::String, "ReportPlanName"

    # An Amazon Resource Name (ARN) that uniquely identifies a resource. The
    # format of the ARN depends on the resource type.
    member report_plan_arn : ::String, "ReportPlanArn"

    # The date and time that a report plan is created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateRestoreTestingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the body of a restore testing plan.
    member restore_testing_plan : AWS::Backup::RestoreTestingPlanForUpdate, "RestoreTestingPlan", required: true

    # **Required.**
    # The name of the restore testing plan name.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    define_shape_methods
  end

  class UpdateRestoreTestingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the resource testing plan was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Unique ARN (Amazon Resource Name) of the restore testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # The name cannot be changed after creation. The name consists of only
    # alphanumeric characters and underscores. Maximum length is 50.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # The time the update completed for the restore testing plan.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateRestoreTestingSelectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The restore testing plan name is required to update the indicated
    # testing plan.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingPlanName"}

    # **Required.**
    # To update your restore testing selection, you can use either protected
    # resource ARNs or conditions, but not both. That is, if your selection
    # has `ProtectedResourceArns`, requesting an update with the parameter
    # `ProtectedResourceConditions` will be unsuccessful.
    member restore_testing_selection : AWS::Backup::RestoreTestingSelectionForUpdate, "RestoreTestingSelection", required: true

    # **Required.**
    # The required restore testing selection name of the restore testing
    # selection you wish to update.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "RestoreTestingSelectionName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " restore_testing_plan_name="
      @restore_testing_plan_name.inspect(io)
      io << ", restore_testing_selection="
      io << "[REDACTED]"
      io << ", restore_testing_selection_name="
      @restore_testing_selection_name.inspect(io)
      io << ">"
    end
  end

  class UpdateRestoreTestingSelectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the resource testing selection was updated successfully.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Unique string that is the name of the restore testing plan.
    member restore_testing_plan_arn : ::String, "RestoreTestingPlanArn", required: true

    # **Required.**
    # The restore testing plan with which the updated restore testing
    # selection is associated.
    member restore_testing_plan_name : ::String, "RestoreTestingPlanName", required: true

    # **Required.**
    # The returned restore testing selection name.
    member restore_testing_selection_name : ::String, "RestoreTestingSelectionName", required: true

    # **Required.**
    # The time the update completed for the restore testing selection.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateTieringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a tiering configuration to update.
    member tiering_configuration_name : ::String, "TieringConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "TieringConfigurationName"}

    # **Required.**
    # Specifies the body of a tiering configuration.
    member tiering_configuration : AWS::Backup::TieringConfigurationInputForUpdate, "TieringConfiguration", required: true

    define_shape_methods
  end

  class UpdateTieringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) that uniquely identifies the updated
    # tiering configuration.
    member tiering_configuration_arn : ::String, "TieringConfigurationArn"

    # This unique string is the name of the tiering configuration.
    member tiering_configuration_name : ::String, "TieringConfigurationName"

    # The date and time a tiering configuration was created, in Unix format
    # and Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time a tiering configuration was updated, in Unix format
    # and Coordinated Universal Time (UTC). The value of `LastUpdatedTime`
    # is accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087AM.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Backup::VaultState, VaultState,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Backup::VaultType, VaultType,
    {BackupVault, "BACKUP_VAULT", ""},
    {LogicallyAirGappedBackupVault, "LOGICALLY_AIR_GAPPED_BACKUP_VAULT", ""},
    {RestoreAccessBackupVault, "RESTORE_ACCESS_BACKUP_VAULT", ""},
    {LocalBackupVault, "LOCAL_BACKUP_VAULT", ""},
  )
end
