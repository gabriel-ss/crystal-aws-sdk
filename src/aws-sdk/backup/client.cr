require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Backup
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("backup", config, sdk_id: "Backup")
    end

    # Associates an MPA approval team with a backup vault.
    rest_operation associate_backup_vault_mpa_approval_team, "AssociateBackupVaultMpaApprovalTeam", ::AWS::Backup::AssociateBackupVaultMpaApprovalTeamRequest, nil, "PUT", "/backup-vaults/{BackupVaultName}/mpaApprovalTeam", return_type: Nil, path_shape: "AssociateBackupVaultMpaApprovalTeamInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Removes the specified legal hold on a recovery point. This action can
    # only be performed by a user with sufficient permissions.
    rest_operation cancel_legal_hold, "CancelLegalHold", ::AWS::Backup::CancelLegalHoldRequest, ::AWS::Backup::CancelLegalHoldResponse, "DELETE", "/legal-holds/{LegalHoldId}", path_shape: "CancelLegalHoldInput",
      errors: [InvalidParameterValueException, InvalidResourceStateException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates a backup access point for an Amazon S3 recovery point. A
    # backup access point provides on-demand, read-only access to the backup
    # data in a recovery point through an Amazon S3 access point, without
    # initiating a restore.
    #
    # While a backup access point is active for a recovery point, Backup
    # pauses lifecycle transitions and blocks deletion of that recovery
    # point.
    rest_operation create_backup_access_point, "CreateBackupAccessPoint", ::AWS::Backup::CreateBackupAccessPointRequest, ::AWS::Backup::CreateBackupAccessPointResponse, "PUT", "/backup-access-point/create",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, ConflictException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates a backup plan using a backup plan name and backup rules. A
    # backup plan is a document that contains information that Backup uses
    # to schedule tasks that create recovery points for resources.
    #
    # If you call `CreateBackupPlan` with a plan that already exists, you
    # receive an `AlreadyExistsException` exception.
    rest_operation create_backup_plan, "CreateBackupPlan", ::AWS::Backup::CreateBackupPlanRequest, ::AWS::Backup::CreateBackupPlanResponse, "PUT", "/backup/plans",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a JSON document that specifies a set of resources to assign to
    # a backup plan. For examples, see [Assigning resources
    # programmatically](https://docs.aws.amazon.com/aws-backup/latest/devguide/assigning-resources.html#assigning-resources-json).
    rest_operation create_backup_selection, "CreateBackupSelection", ::AWS::Backup::CreateBackupSelectionRequest, ::AWS::Backup::CreateBackupSelectionResponse, "PUT", "/backup/plans/{BackupPlanId}/selections", path_shape: "CreateBackupSelectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a logical container where backups are stored. A
    # `CreateBackupVault` request includes a name, optionally one or more
    # resource tags, an encryption key, and a request ID.
    #
    # **Note:**
    #
    # Do not include sensitive data, such as passport numbers, in the name
    # of a backup vault.
    rest_operation create_backup_vault, "CreateBackupVault", ::AWS::Backup::CreateBackupVaultRequest, ::AWS::Backup::CreateBackupVaultResponse, "PUT", "/backup-vaults/{BackupVaultName}", path_shape: "CreateBackupVaultInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a framework with one or more controls. A framework is a
    # collection of controls that you can use to evaluate your backup
    # practices. By using pre-built customizable controls to define your
    # policies, you can evaluate whether your backup practices comply with
    # your policies and which resources are not yet in compliance.
    rest_operation create_framework, "CreateFramework", ::AWS::Backup::CreateFrameworkRequest, ::AWS::Backup::CreateFrameworkResponse, "POST", "/audit/frameworks",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a legal hold on a recovery point (backup). A legal hold is a
    # restraint on altering or deleting a backup until an authorized user
    # cancels the legal hold. Any actions to delete or disassociate a
    # recovery point will fail with an error if one or more active legal
    # holds are on the recovery point.
    rest_operation create_legal_hold, "CreateLegalHold", ::AWS::Backup::CreateLegalHoldRequest, ::AWS::Backup::CreateLegalHoldResponse, "POST", "/legal-holds",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a local backup vault for a backup appliance. A local backup
    # vault represents, in the Amazon Web Services Cloud, the backup storage
    # on a backup appliance that runs in your own environment. Recovery
    # points in a local backup vault are stored on the appliance.
    #
    # Resources that you register with a backup appliance always back up to
    # the appliance's local backup vault. To store those recovery points in
    # the Amazon Web Services Cloud, copy them to a backup vault or a
    # logically air-gapped backup vault.
    #
    # Each backup appliance can have one local backup vault. A local backup
    # vault must be encrypted with a customer managed KMS key, and you can't
    # change the key after you create the vault.
    #
    # **Note:**
    #
    # Do not include sensitive data, such as passport numbers, in the name
    # of a backup vault.
    rest_operation create_local_backup_vault, "CreateLocalBackupVault", ::AWS::Backup::CreateLocalBackupVaultRequest, ::AWS::Backup::CreateLocalBackupVaultResponse, "PUT", "/local-backup-vaults/{BackupVaultName}", path_shape: "CreateLocalBackupVaultInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a logical container to where backups may be copied.
    #
    # This request includes a name, the Region, the maximum number of
    # retention days, the minimum number of retention days, and optionally
    # can include tags and a creator request ID.
    #
    # **Note:**
    #
    # Do not include sensitive data, such as passport numbers, in the name
    # of a backup vault.
    rest_operation create_logically_air_gapped_backup_vault, "CreateLogicallyAirGappedBackupVault", ::AWS::Backup::CreateLogicallyAirGappedBackupVaultRequest, ::AWS::Backup::CreateLogicallyAirGappedBackupVaultResponse, "PUT", "/logically-air-gapped-backup-vaults/{BackupVaultName}", path_shape: "CreateLogicallyAirGappedBackupVaultInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a report plan. A report plan is a document that contains
    # information about the contents of the report and where Backup will
    # deliver it.
    #
    # If you call `CreateReportPlan` with a plan that already exists, you
    # receive an `AlreadyExistsException` exception.
    rest_operation create_report_plan, "CreateReportPlan", ::AWS::Backup::CreateReportPlanRequest, ::AWS::Backup::CreateReportPlanResponse, "POST", "/audit/report-plans",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a restore access backup vault that provides temporary access
    # to recovery points in a logically air-gapped backup vault, subject to
    # MPA approval.
    rest_operation create_restore_access_backup_vault, "CreateRestoreAccessBackupVault", ::AWS::Backup::CreateRestoreAccessBackupVaultRequest, ::AWS::Backup::CreateRestoreAccessBackupVaultResponse, "PUT", "/restore-access-backup-vaults",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Creates a restore testing plan.
    #
    # The first of two steps to create a restore testing plan. After this
    # request is successful, finish the procedure using
    # CreateRestoreTestingSelection.
    rest_operation create_restore_testing_plan, "CreateRestoreTestingPlan", ::AWS::Backup::CreateRestoreTestingPlanRequest, ::AWS::Backup::CreateRestoreTestingPlanResponse, "PUT", "/restore-testing/plans",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, ConflictException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException]

    # This request can be sent after CreateRestoreTestingPlan request
    # returns successfully. This is the second part of creating a resource
    # testing plan, and it must be completed sequentially.
    #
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
    #
    # Cannot select by both protected resource types AND specific ARNs.
    # Request will fail if both are included.
    rest_operation create_restore_testing_selection, "CreateRestoreTestingSelection", ::AWS::Backup::CreateRestoreTestingSelectionRequest, ::AWS::Backup::CreateRestoreTestingSelectionResponse, "PUT", "/restore-testing/plans/{RestoreTestingPlanName}/selections", path_shape: "CreateRestoreTestingSelectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates a tiering configuration.
    #
    # A tiering configuration enables automatic movement of backup data to a
    # lower-cost storage tier based on the age of backed-up objects in the
    # backup vault.
    #
    # Each vault can only have one vault-specific tiering configuration, in
    # addition to any global configuration that applies to all vaults.
    rest_operation create_tiering_configuration, "CreateTieringConfiguration", ::AWS::Backup::CreateTieringConfigurationRequest, ::AWS::Backup::CreateTieringConfigurationResponse, "PUT", "/tiering-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, ConflictException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      idempotency_token: true

    # Deletes a backup access point. This deletes the underlying Amazon S3
    # access point and, if no other backup access points remain for the
    # recovery point, resumes lifecycle transitions for that recovery point.
    #
    # Always delete backup access points using this operation rather than
    # deleting the underlying Amazon S3 access point directly.
    rest_operation delete_backup_access_point, "DeleteBackupAccessPoint", ::AWS::Backup::DeleteBackupAccessPointRequest, nil, "DELETE", "/backup-access-point/delete/{AccessPointArn}", return_type: Nil, path_shape: "DeleteBackupAccessPointInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes a backup plan. A backup plan can only be deleted after all
    # associated selections of resources have been deleted. Deleting a
    # backup plan deletes the current version of a backup plan. Previous
    # versions, if any, will still exist.
    rest_operation delete_backup_plan, "DeleteBackupPlan", ::AWS::Backup::DeleteBackupPlanRequest, ::AWS::Backup::DeleteBackupPlanResponse, "DELETE", "/backup/plans/{BackupPlanId}", path_shape: "DeleteBackupPlanInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the resource selection associated with a backup plan that is
    # specified by the `SelectionId`.
    rest_operation delete_backup_selection, "DeleteBackupSelection", ::AWS::Backup::DeleteBackupSelectionRequest, nil, "DELETE", "/backup/plans/{BackupPlanId}/selections/{SelectionId}", return_type: Nil, path_shape: "DeleteBackupSelectionInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the backup vault identified by its name. A vault can be
    # deleted only if it is empty.
    rest_operation delete_backup_vault, "DeleteBackupVault", ::AWS::Backup::DeleteBackupVaultRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}", return_type: Nil, path_shape: "DeleteBackupVaultInput",
      errors: [ConflictException, InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the policy document that manages permissions on a backup
    # vault.
    rest_operation delete_backup_vault_access_policy, "DeleteBackupVaultAccessPolicy", ::AWS::Backup::DeleteBackupVaultAccessPolicyRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}/access-policy", return_type: Nil, path_shape: "DeleteBackupVaultAccessPolicyInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes Backup Vault Lock from a backup vault specified by a backup
    # vault name.
    #
    # If the Vault Lock configuration is immutable, then you cannot delete
    # Vault Lock using API operations, and you will receive an
    # `InvalidRequestException` if you attempt to do so. For more
    # information, see [Vault
    # Lock](https://docs.aws.amazon.com/aws-backup/latest/devguide/vault-lock.html)
    # in the *Backup Developer Guide*.
    rest_operation delete_backup_vault_lock_configuration, "DeleteBackupVaultLockConfiguration", ::AWS::Backup::DeleteBackupVaultLockConfigurationRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}/vault-lock", return_type: Nil, path_shape: "DeleteBackupVaultLockConfigurationInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes event notifications for the specified backup vault.
    rest_operation delete_backup_vault_notifications, "DeleteBackupVaultNotifications", ::AWS::Backup::DeleteBackupVaultNotificationsRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}/notification-configuration", return_type: Nil, path_shape: "DeleteBackupVaultNotificationsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the framework specified by a framework name.
    rest_operation delete_framework, "DeleteFramework", ::AWS::Backup::DeleteFrameworkRequest, nil, "DELETE", "/audit/frameworks/{FrameworkName}", return_type: Nil, path_shape: "DeleteFrameworkInput",
      errors: [ConflictException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the recovery point specified by a recovery point ID.
    #
    # If the recovery point ID belongs to a continuous backup, calling this
    # endpoint deletes the existing continuous backup and stops future
    # continuous backup.
    #
    # When an IAM role's permissions are insufficient to call this API, the
    # service sends back an HTTP 200 response with an empty HTTP body, but
    # the recovery point is not deleted. Instead, it enters an `EXPIRED`
    # state.
    #
    # `EXPIRED` recovery points can be deleted with this API once the IAM
    # role has the `iam:CreateServiceLinkedRole` action. To learn more about
    # adding this role, see [Troubleshooting manual
    # deletions](https://docs.aws.amazon.com/aws-backup/latest/devguide/deleting-backups.html#deleting-backups-troubleshooting).
    #
    # If the user or role is deleted or the permission within the role is
    # removed, the deletion will not be successful and will enter an
    # `EXPIRED` state.
    rest_operation delete_recovery_point, "DeleteRecoveryPoint", ::AWS::Backup::DeleteRecoveryPointRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}", return_type: Nil, path_shape: "DeleteRecoveryPointInput",
      errors: [InvalidParameterValueException, InvalidRequestException, InvalidResourceStateException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the report plan specified by a report plan name.
    rest_operation delete_report_plan, "DeleteReportPlan", ::AWS::Backup::DeleteReportPlanRequest, nil, "DELETE", "/audit/report-plans/{ReportPlanName}", return_type: Nil, path_shape: "DeleteReportPlanInput",
      errors: [ConflictException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This request deletes the specified restore testing plan.
    #
    # Deletion can only successfully occur if all associated restore testing
    # selections are deleted first.
    rest_operation delete_restore_testing_plan, "DeleteRestoreTestingPlan", ::AWS::Backup::DeleteRestoreTestingPlanRequest, nil, "DELETE", "/restore-testing/plans/{RestoreTestingPlanName}", return_type: Nil, path_shape: "DeleteRestoreTestingPlanInput",
      errors: [InvalidRequestException, ServiceUnavailableException]

    # Input the Restore Testing Plan name and Restore Testing Selection
    # name.
    #
    # All testing selections associated with a restore testing plan must be
    # deleted before the restore testing plan can be deleted.
    rest_operation delete_restore_testing_selection, "DeleteRestoreTestingSelection", ::AWS::Backup::DeleteRestoreTestingSelectionRequest, nil, "DELETE", "/restore-testing/plans/{RestoreTestingPlanName}/selections/{RestoreTestingSelectionName}", return_type: Nil, path_shape: "DeleteRestoreTestingSelectionInput",
      errors: [ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the tiering configuration specified by a tiering configuration
    # name.
    rest_operation delete_tiering_configuration, "DeleteTieringConfiguration", ::AWS::Backup::DeleteTieringConfigurationRequest, ::AWS::Backup::DeleteTieringConfigurationResponse, "DELETE", "/tiering-configurations/{TieringConfigurationName}", path_shape: "DeleteTieringConfigurationInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata about a backup access point, including its status and
    # the details of the underlying Amazon S3 access point.
    #
    # After a backup access point reaches the `AVAILABLE` status, use this
    # operation to retrieve the Amazon S3 access point ARN and alias that
    # you need to read the backup data.
    rest_operation describe_backup_access_point, "DescribeBackupAccessPoint", ::AWS::Backup::DescribeBackupAccessPointRequest, ::AWS::Backup::DescribeBackupAccessPointResponse, "GET", "/backup-access-point/{AccessPointArn}", path_shape: "DescribeBackupAccessPointInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns backup job details for the specified `BackupJobId`.
    rest_operation describe_backup_job, "DescribeBackupJob", ::AWS::Backup::DescribeBackupJobRequest, ::AWS::Backup::DescribeBackupJobResponse, "GET", "/backup-jobs/{BackupJobId}", path_shape: "DescribeBackupJobInput",
      errors: [DependencyFailureException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata about a backup vault specified by its name.
    rest_operation describe_backup_vault, "DescribeBackupVault", ::AWS::Backup::DescribeBackupVaultRequest, ::AWS::Backup::DescribeBackupVaultResponse, "GET", "/backup-vaults/{BackupVaultName}", path_shape: "DescribeBackupVaultInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata associated with creating a copy of a resource.
    rest_operation describe_copy_job, "DescribeCopyJob", ::AWS::Backup::DescribeCopyJobRequest, ::AWS::Backup::DescribeCopyJobResponse, "GET", "/copy-jobs/{CopyJobId}", path_shape: "DescribeCopyJobInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the framework details for the specified `FrameworkName`.
    rest_operation describe_framework, "DescribeFramework", ::AWS::Backup::DescribeFrameworkRequest, ::AWS::Backup::DescribeFrameworkResponse, "GET", "/audit/frameworks/{FrameworkName}", path_shape: "DescribeFrameworkInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Describes whether the Amazon Web Services account has enabled
    # different cross-account management options, including cross-account
    # backup, multi-party approval, and delegated administrator. Returns an
    # error if the account is not a member of an Organizations organization.
    # Example: `describe-global-settings --region us-west-2`
    rest_operation describe_global_settings, "DescribeGlobalSettings", ::AWS::Backup::DescribeGlobalSettingsRequest, ::AWS::Backup::DescribeGlobalSettingsResponse, "GET", "/global-settings",
      errors: [InvalidRequestException, ServiceUnavailableException]

    # Returns information about a saved resource, including the last time it
    # was backed up, its Amazon Resource Name (ARN), and the Amazon Web
    # Services service type of the saved resource.
    rest_operation describe_protected_resource, "DescribeProtectedResource", ::AWS::Backup::DescribeProtectedResourceRequest, ::AWS::Backup::DescribeProtectedResourceResponse, "GET", "/resources/{ResourceArn}", path_shape: "DescribeProtectedResourceInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata associated with a recovery point, including ID,
    # status, encryption, and lifecycle.
    rest_operation describe_recovery_point, "DescribeRecoveryPoint", ::AWS::Backup::DescribeRecoveryPointRequest, ::AWS::Backup::DescribeRecoveryPointResponse, "GET", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}", path_shape: "DescribeRecoveryPointInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the current service opt-in settings for the Region. If service
    # opt-in is enabled for a service, Backup tries to protect that
    # service's resources in this Region, when the resource is included in
    # an on-demand backup or scheduled backup plan. Otherwise, Backup does
    # not try to protect that service's resources in this Region.
    rest_operation describe_region_settings, "DescribeRegionSettings", ::AWS::Backup::DescribeRegionSettingsRequest, ::AWS::Backup::DescribeRegionSettingsResponse, "GET", "/account-settings",
      errors: [ServiceUnavailableException]

    # Returns the details associated with creating a report as specified by
    # its `ReportJobId`.
    rest_operation describe_report_job, "DescribeReportJob", ::AWS::Backup::DescribeReportJobRequest, ::AWS::Backup::DescribeReportJobResponse, "GET", "/audit/report-jobs/{ReportJobId}", path_shape: "DescribeReportJobInput",
      errors: [MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of all report plans for an Amazon Web Services account
    # and Amazon Web Services Region.
    rest_operation describe_report_plan, "DescribeReportPlan", ::AWS::Backup::DescribeReportPlanRequest, ::AWS::Backup::DescribeReportPlanResponse, "GET", "/audit/report-plans/{ReportPlanName}", path_shape: "DescribeReportPlanInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata associated with a restore job that is specified by a
    # job ID.
    rest_operation describe_restore_job, "DescribeRestoreJob", ::AWS::Backup::DescribeRestoreJobRequest, ::AWS::Backup::DescribeRestoreJobResponse, "GET", "/restore-jobs/{RestoreJobId}", path_shape: "DescribeRestoreJobInput",
      errors: [DependencyFailureException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns scan job details for the specified ScanJobID.
    rest_operation describe_scan_job, "DescribeScanJob", ::AWS::Backup::DescribeScanJobRequest, ::AWS::Backup::DescribeScanJobResponse, "GET", "/scan/jobs/{ScanJobId}", path_shape: "DescribeScanJobInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Removes the association between an MPA approval team and a backup
    # vault, disabling the MPA approval workflow for restore operations.
    rest_operation disassociate_backup_vault_mpa_approval_team, "DisassociateBackupVaultMpaApprovalTeam", ::AWS::Backup::DisassociateBackupVaultMpaApprovalTeamRequest, nil, "POST", "/backup-vaults/{BackupVaultName}/mpaApprovalTeam?delete", return_type: Nil, path_shape: "DisassociateBackupVaultMpaApprovalTeamInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the specified continuous backup recovery point from Backup and
    # releases control of that continuous backup to the source service, such
    # as Amazon RDS. The source service will continue to create and retain
    # continuous backups using the lifecycle that you specified in your
    # original backup plan.
    #
    # Does not support snapshot backup recovery points.
    rest_operation disassociate_recovery_point, "DisassociateRecoveryPoint", ::AWS::Backup::DisassociateRecoveryPointRequest, nil, "POST", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}/disassociate", return_type: Nil, path_shape: "DisassociateRecoveryPointInput",
      errors: [InvalidParameterValueException, InvalidRequestException, InvalidResourceStateException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This action to a specific child (nested) recovery point removes the
    # relationship between the specified recovery point and its parent
    # (composite) recovery point.
    rest_operation disassociate_recovery_point_from_parent, "DisassociateRecoveryPointFromParent", ::AWS::Backup::DisassociateRecoveryPointFromParentRequest, nil, "DELETE", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}/parentAssociation", return_type: Nil, path_shape: "DisassociateRecoveryPointFromParentInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the backup plan that is specified by the plan ID as a backup
    # template.
    rest_operation export_backup_plan_template, "ExportBackupPlanTemplate", ::AWS::Backup::ExportBackupPlanTemplateRequest, ::AWS::Backup::ExportBackupPlanTemplateResponse, "GET", "/backup/plans/{BackupPlanId}/toTemplate", path_shape: "ExportBackupPlanTemplateInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns `BackupPlan` details for the specified `BackupPlanId`. The
    # details are the body of a backup plan in JSON format, in addition to
    # plan metadata.
    rest_operation get_backup_plan, "GetBackupPlan", ::AWS::Backup::GetBackupPlanRequest, ::AWS::Backup::GetBackupPlanResponse, "GET", "/backup/plans/{BackupPlanId}", path_shape: "GetBackupPlanInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns a valid JSON document specifying a backup plan or an error.
    rest_operation get_backup_plan_from_json, "GetBackupPlanFromJSON", ::AWS::Backup::GetBackupPlanFromJSONRequest, ::AWS::Backup::GetBackupPlanFromJSONResponse, "POST", "/backup/template/json/toPlan",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns the template specified by its `templateId` as a backup plan.
    rest_operation get_backup_plan_from_template, "GetBackupPlanFromTemplate", ::AWS::Backup::GetBackupPlanFromTemplateRequest, ::AWS::Backup::GetBackupPlanFromTemplateResponse, "GET", "/backup/template/plans/{BackupPlanTemplateId}/toPlan", path_shape: "GetBackupPlanFromTemplateInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns selection metadata and a document in JSON format that
    # specifies a list of resources that are associated with a backup plan.
    rest_operation get_backup_selection, "GetBackupSelection", ::AWS::Backup::GetBackupSelectionRequest, ::AWS::Backup::GetBackupSelectionResponse, "GET", "/backup/plans/{BackupPlanId}/selections/{SelectionId}", path_shape: "GetBackupSelectionInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the access policy document that is associated with the named
    # backup vault.
    rest_operation get_backup_vault_access_policy, "GetBackupVaultAccessPolicy", ::AWS::Backup::GetBackupVaultAccessPolicyRequest, ::AWS::Backup::GetBackupVaultAccessPolicyResponse, "GET", "/backup-vaults/{BackupVaultName}/access-policy", path_shape: "GetBackupVaultAccessPolicyInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns event notifications for the specified backup vault.
    rest_operation get_backup_vault_notifications, "GetBackupVaultNotifications", ::AWS::Backup::GetBackupVaultNotificationsRequest, ::AWS::Backup::GetBackupVaultNotificationsResponse, "GET", "/backup-vaults/{BackupVaultName}/notification-configuration", path_shape: "GetBackupVaultNotificationsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This action returns details for a specified legal hold. The details
    # are the body of a legal hold in JSON format, in addition to metadata.
    rest_operation get_legal_hold, "GetLegalHold", ::AWS::Backup::GetLegalHoldRequest, ::AWS::Backup::GetLegalHoldResponse, "GET", "/legal-holds/{LegalHoldId}", path_shape: "GetLegalHoldInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the malware scan results for a specified point in time within
    # a continuous (point-in-time recovery) backup.
    rest_operation get_pitr_malware_scan_results, "GetPITRMalwareScanResults", ::AWS::Backup::GetPITRMalwareScanResultsRequest, ::AWS::Backup::GetPITRMalwareScanResultsResponse, "GET", "/scan/pitr-malware-scan-results",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This operation returns the metadata and details specific to the backup
    # index associated with the specified recovery point.
    rest_operation get_recovery_point_index_details, "GetRecoveryPointIndexDetails", ::AWS::Backup::GetRecoveryPointIndexDetailsRequest, ::AWS::Backup::GetRecoveryPointIndexDetailsResponse, "GET", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}/index", path_shape: "GetRecoveryPointIndexDetailsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a set of metadata key-value pairs that were used to create the
    # backup.
    rest_operation get_recovery_point_restore_metadata, "GetRecoveryPointRestoreMetadata", ::AWS::Backup::GetRecoveryPointRestoreMetadataRequest, ::AWS::Backup::GetRecoveryPointRestoreMetadataResponse, "GET", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}/restore-metadata", path_shape: "GetRecoveryPointRestoreMetadataInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # This request returns the metadata for the specified restore job.
    rest_operation get_restore_job_metadata, "GetRestoreJobMetadata", ::AWS::Backup::GetRestoreJobMetadataRequest, ::AWS::Backup::GetRestoreJobMetadataResponse, "GET", "/restore-jobs/{RestoreJobId}/metadata", path_shape: "GetRestoreJobMetadataInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # This request returns the minimal required set of metadata needed to
    # start a restore job with secure default settings. `BackupVaultName`
    # and `RecoveryPointArn` are required parameters. `BackupVaultAccountId`
    # is an optional parameter.
    rest_operation get_restore_testing_inferred_metadata, "GetRestoreTestingInferredMetadata", ::AWS::Backup::GetRestoreTestingInferredMetadataRequest, ::AWS::Backup::GetRestoreTestingInferredMetadataResponse, "GET", "/restore-testing/inferred-metadata",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns `RestoreTestingPlan` details for the specified
    # `RestoreTestingPlanName`. The details are the body of a restore
    # testing plan in JSON format, in addition to plan metadata.
    rest_operation get_restore_testing_plan, "GetRestoreTestingPlan", ::AWS::Backup::GetRestoreTestingPlanRequest, ::AWS::Backup::GetRestoreTestingPlanResponse, "GET", "/restore-testing/plans/{RestoreTestingPlanName}", path_shape: "GetRestoreTestingPlanInput",
      errors: [ResourceNotFoundException, ServiceUnavailableException]

    # Returns RestoreTestingSelection, which displays resources and elements
    # of the restore testing plan.
    rest_operation get_restore_testing_selection, "GetRestoreTestingSelection", ::AWS::Backup::GetRestoreTestingSelectionRequest, ::AWS::Backup::GetRestoreTestingSelectionResponse, "GET", "/restore-testing/plans/{RestoreTestingPlanName}/selections/{RestoreTestingSelectionName}", path_shape: "GetRestoreTestingSelectionInput",
      errors: [ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns the Amazon Web Services resource types supported by Backup.
    rest_operation get_supported_resource_types, "GetSupportedResourceTypes", nil, ::AWS::Backup::GetSupportedResourceTypesResponse, "GET", "/supported-resource-types",
      errors: [ServiceUnavailableException]

    # Returns `TieringConfiguration` details for the specified
    # `TieringConfigurationName`. The details are the body of a tiering
    # configuration in JSON format, in addition to configuration metadata.
    rest_operation get_tiering_configuration, "GetTieringConfiguration", ::AWS::Backup::GetTieringConfigurationRequest, ::AWS::Backup::GetTieringConfigurationResponse, "GET", "/tiering-configurations/{TieringConfigurationName}", path_shape: "GetTieringConfigurationInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of the backup access points in your account and Region.
    rest_operation list_backup_access_points, "ListBackupAccessPoints", ::AWS::Backup::ListBackupAccessPointsRequest, ::AWS::Backup::ListBackupAccessPointsResponse, "GET", "/backup-access-point",
      errors: [InvalidParameterValueException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns the backup access points associated with the specified
    # recovery point.
    #
    # If you own the recovery point and have shared it with other accounts,
    # the response includes backup access points created by those accounts.
    rest_operation list_backup_access_points_by_recovery_point, "ListBackupAccessPointsByRecoveryPoint", ::AWS::Backup::ListBackupAccessPointsByRecoveryPointRequest, ::AWS::Backup::ListBackupAccessPointsByRecoveryPointResponse, "POST", "/backup-access-point/recovery-point/{RecoveryPointArn}", path_shape: "ListBackupAccessPointsByRecoveryPointRequest",
      errors: [InvalidParameterValueException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns the backup access points associated with the specified
    # resource, such as an Amazon S3 bucket.
    rest_operation list_backup_access_points_by_resource, "ListBackupAccessPointsByResource", ::AWS::Backup::ListBackupAccessPointsByResourceRequest, ::AWS::Backup::ListBackupAccessPointsByResourceResponse, "POST", "/backup-access-point/resource/{ResourceArn}", path_shape: "ListBackupAccessPointsByResourceRequest",
      errors: [InvalidParameterValueException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns a list of existing backup jobs for an authenticated account
    # for the last 30 days. For a longer period of time, consider using
    # these [monitoring
    # tools](https://docs.aws.amazon.com/aws-backup/latest/devguide/monitoring.html).
    rest_operation list_backup_jobs, "ListBackupJobs", ::AWS::Backup::ListBackupJobsRequest, ::AWS::Backup::ListBackupJobsResponse, "GET", "/backup-jobs",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # This is a request for a summary of backup jobs created or running
    # within the most recent 14 days. You can include parameters AccountID,
    # State, ResourceType, MessageCategory, AggregationPeriod, MaxResults,
    # or NextToken to filter results.
    #
    # This request returns a summary that contains Region, Account, State,
    # ResourceType, MessageCategory, StartTime, EndTime, and Count of
    # included jobs.
    rest_operation list_backup_job_summaries, "ListBackupJobSummaries", ::AWS::Backup::ListBackupJobSummariesRequest, ::AWS::Backup::ListBackupJobSummariesResponse, "GET", "/audit/backup-job-summaries",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Lists the active backup plans for the account.
    rest_operation list_backup_plans, "ListBackupPlans", ::AWS::Backup::ListBackupPlansRequest, ::AWS::Backup::ListBackupPlansResponse, "GET", "/backup/plans",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists the backup plan templates.
    rest_operation list_backup_plan_templates, "ListBackupPlanTemplates", ::AWS::Backup::ListBackupPlanTemplatesRequest, ::AWS::Backup::ListBackupPlanTemplatesResponse, "GET", "/backup/template/plans",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns version metadata of your backup plans, including Amazon
    # Resource Names (ARNs), backup plan IDs, creation and deletion dates,
    # plan names, and version IDs.
    rest_operation list_backup_plan_versions, "ListBackupPlanVersions", ::AWS::Backup::ListBackupPlanVersionsRequest, ::AWS::Backup::ListBackupPlanVersionsResponse, "GET", "/backup/plans/{BackupPlanId}/versions", path_shape: "ListBackupPlanVersionsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns an array containing metadata of the resources associated with
    # the target backup plan.
    rest_operation list_backup_selections, "ListBackupSelections", ::AWS::Backup::ListBackupSelectionsRequest, ::AWS::Backup::ListBackupSelectionsResponse, "GET", "/backup/plans/{BackupPlanId}/selections", path_shape: "ListBackupSelectionsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of recovery point storage containers along with
    # information about them.
    rest_operation list_backup_vaults, "ListBackupVaults", ::AWS::Backup::ListBackupVaultsRequest, ::AWS::Backup::ListBackupVaultsResponse, "GET", "/backup-vaults",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns metadata about your copy jobs.
    rest_operation list_copy_jobs, "ListCopyJobs", ::AWS::Backup::ListCopyJobsRequest, ::AWS::Backup::ListCopyJobsResponse, "GET", "/copy-jobs",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # This request obtains a list of copy jobs created or running within the
    # the most recent 14 days. You can include parameters AccountID, State,
    # ResourceType, MessageCategory, AggregationPeriod, MaxResults, or
    # NextToken to filter results.
    #
    # This request returns a summary that contains Region, Account, State,
    # RestourceType, MessageCategory, StartTime, EndTime, and Count of
    # included jobs.
    rest_operation list_copy_job_summaries, "ListCopyJobSummaries", ::AWS::Backup::ListCopyJobSummariesRequest, ::AWS::Backup::ListCopyJobSummariesResponse, "GET", "/audit/copy-job-summaries",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns a list of all frameworks for an Amazon Web Services account
    # and Amazon Web Services Region.
    rest_operation list_frameworks, "ListFrameworks", ::AWS::Backup::ListFrameworksRequest, ::AWS::Backup::ListFrameworksResponse, "GET", "/audit/frameworks",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # This operation returns a list of recovery points that have an
    # associated index, belonging to the specified account.
    #
    # Optional parameters you can include are: MaxResults; NextToken;
    # SourceResourceArns; CreatedBefore; CreatedAfter; and ResourceType.
    rest_operation list_indexed_recovery_points, "ListIndexedRecoveryPoints", ::AWS::Backup::ListIndexedRecoveryPointsRequest, ::AWS::Backup::ListIndexedRecoveryPointsResponse, "GET", "/indexes/recovery-point",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This action returns metadata about active and previous legal holds.
    rest_operation list_legal_holds, "ListLegalHolds", ::AWS::Backup::ListLegalHoldsRequest, ::AWS::Backup::ListLegalHoldsResponse, "GET", "/legal-holds",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns an array of resources with recovery points created by Backup
    # (regardless of the recovery point's
    # [status](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_DescribeRecoveryPoint.html#Backup-DescribeRecoveryPoint-response-Status)),
    # including the time the resource was saved, an Amazon Resource Name
    # (ARN) of the resource, and a resource type.
    rest_operation list_protected_resources, "ListProtectedResources", ::AWS::Backup::ListProtectedResourcesRequest, ::AWS::Backup::ListProtectedResourcesResponse, "GET", "/resources",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # This request lists the protected resources corresponding to each
    # backup vault.
    rest_operation list_protected_resources_by_backup_vault, "ListProtectedResourcesByBackupVault", ::AWS::Backup::ListProtectedResourcesByBackupVaultRequest, ::AWS::Backup::ListProtectedResourcesByBackupVaultResponse, "GET", "/backup-vaults/{BackupVaultName}/resources", path_shape: "ListProtectedResourcesByBackupVaultInput",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns detailed information about the recovery points stored in a
    # backup vault.
    rest_operation list_recovery_points_by_backup_vault, "ListRecoveryPointsByBackupVault", ::AWS::Backup::ListRecoveryPointsByBackupVaultRequest, ::AWS::Backup::ListRecoveryPointsByBackupVaultResponse, "GET", "/backup-vaults/{BackupVaultName}/recovery-points", path_shape: "ListRecoveryPointsByBackupVaultInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This action returns recovery point ARNs (Amazon Resource Names) of the
    # specified legal hold.
    rest_operation list_recovery_points_by_legal_hold, "ListRecoveryPointsByLegalHold", ::AWS::Backup::ListRecoveryPointsByLegalHoldRequest, ::AWS::Backup::ListRecoveryPointsByLegalHoldResponse, "GET", "/legal-holds/{LegalHoldId}/recovery-points", path_shape: "ListRecoveryPointsByLegalHoldInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ServiceUnavailableException]

    # The information about the recovery points of the type specified by a
    # resource Amazon Resource Name (ARN).
    #
    # **Note:**
    #
    # For Amazon EFS and Amazon EC2, this action only lists recovery points
    # created by Backup.
    rest_operation list_recovery_points_by_resource, "ListRecoveryPointsByResource", ::AWS::Backup::ListRecoveryPointsByResourceRequest, ::AWS::Backup::ListRecoveryPointsByResourceResponse, "GET", "/resources/{ResourceArn}/recovery-points", path_shape: "ListRecoveryPointsByResourceInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns details about your report jobs.
    rest_operation list_report_jobs, "ListReportJobs", ::AWS::Backup::ListReportJobsRequest, ::AWS::Backup::ListReportJobsResponse, "GET", "/audit/report-jobs",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of your report plans. For detailed information about a
    # single report plan, use `DescribeReportPlan`.
    rest_operation list_report_plans, "ListReportPlans", ::AWS::Backup::ListReportPlansRequest, ::AWS::Backup::ListReportPlansResponse, "GET", "/audit/report-plans",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns a list of restore access backup vaults associated with a
    # specified backup vault.
    rest_operation list_restore_access_backup_vaults, "ListRestoreAccessBackupVaults", ::AWS::Backup::ListRestoreAccessBackupVaultsRequest, ::AWS::Backup::ListRestoreAccessBackupVaultsResponse, "GET", "/logically-air-gapped-backup-vaults/{BackupVaultName}/restore-access-backup-vaults", path_shape: "ListRestoreAccessBackupVaultsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of jobs that Backup initiated to restore a saved
    # resource, including details about the recovery process.
    rest_operation list_restore_jobs, "ListRestoreJobs", ::AWS::Backup::ListRestoreJobsRequest, ::AWS::Backup::ListRestoreJobsResponse, "GET", "/restore-jobs",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This returns restore jobs that contain the specified protected
    # resource.
    #
    # You must include `ResourceArn`. You can optionally include
    # `NextToken`, `ByStatus`, `MaxResults`,
    # `ByRecoveryPointCreationDateAfter` , and
    # `ByRecoveryPointCreationDateBefore`.
    rest_operation list_restore_jobs_by_protected_resource, "ListRestoreJobsByProtectedResource", ::AWS::Backup::ListRestoreJobsByProtectedResourceRequest, ::AWS::Backup::ListRestoreJobsByProtectedResourceResponse, "GET", "/resources/{ResourceArn}/restore-jobs", path_shape: "ListRestoreJobsByProtectedResourceInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This request obtains a summary of restore jobs created or running
    # within the the most recent 14 days. You can include parameters
    # AccountID, State, ResourceType, AggregationPeriod, MaxResults, or
    # NextToken to filter results.
    #
    # This request returns a summary that contains Region, Account, State,
    # RestourceType, MessageCategory, StartTime, EndTime, and Count of
    # included jobs.
    rest_operation list_restore_job_summaries, "ListRestoreJobSummaries", ::AWS::Backup::ListRestoreJobSummariesRequest, ::AWS::Backup::ListRestoreJobSummariesResponse, "GET", "/audit/restore-job-summaries",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns a list of restore testing plans.
    rest_operation list_restore_testing_plans, "ListRestoreTestingPlans", ::AWS::Backup::ListRestoreTestingPlansRequest, ::AWS::Backup::ListRestoreTestingPlansResponse, "GET", "/restore-testing/plans",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns a list of restore testing selections. Can be filtered by
    # `MaxResults` and `RestoreTestingPlanName`.
    rest_operation list_restore_testing_selections, "ListRestoreTestingSelections", ::AWS::Backup::ListRestoreTestingSelectionsRequest, ::AWS::Backup::ListRestoreTestingSelectionsResponse, "GET", "/restore-testing/plans/{RestoreTestingPlanName}/selections", path_shape: "ListRestoreTestingSelectionsInput",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of existing scan jobs for an authenticated account for
    # the last 30 days.
    rest_operation list_scan_jobs, "ListScanJobs", ::AWS::Backup::ListScanJobsRequest, ::AWS::Backup::ListScanJobsResponse, "GET", "/scan/jobs",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # This is a request for a summary of scan jobs created or running within
    # the most recent 14 days.
    rest_operation list_scan_job_summaries, "ListScanJobSummaries", ::AWS::Backup::ListScanJobSummariesRequest, ::AWS::Backup::ListScanJobSummariesResponse, "GET", "/audit/scan-job-summaries",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Returns the tags assigned to the resource, such as a target recovery
    # point, backup plan, or backup vault.
    #
    # This operation returns results depending on the resource type used in
    # the value for `resourceArn`. For example, recovery points of Amazon
    # DynamoDB with Advanced Settings have an ARN (Amazon Resource Name)
    # that begins with `arn:aws:backup`. Recovery points (backups) of
    # DynamoDB without Advanced Settings enabled have an ARN that begins
    # with `arn:aws:dynamodb`.
    #
    # When this operation is called and when you include values of
    # `resourceArn` that have an ARN other than `arn:aws:backup`, it may
    # return one of the exceptions listed below. To prevent this exception,
    # include only values representing resource types that are fully managed
    # by Backup. These have an ARN that begins `arn:aws:backup` and they are
    # noted in the [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table.
    rest_operation list_tags, "ListTags", ::AWS::Backup::ListTagsRequest, ::AWS::Backup::ListTagsResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsInput",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Returns a list of tiering configurations.
    rest_operation list_tiering_configurations, "ListTieringConfigurations", ::AWS::Backup::ListTieringConfigurationsRequest, ::AWS::Backup::ListTieringConfigurationsResponse, "GET", "/tiering-configurations",
      errors: [InvalidParameterValueException, ServiceUnavailableException]

    # Sets a resource-based policy that is used to manage access permissions
    # on the target backup vault. Requires a backup vault name and an access
    # policy document in JSON format.
    rest_operation put_backup_vault_access_policy, "PutBackupVaultAccessPolicy", ::AWS::Backup::PutBackupVaultAccessPolicyRequest, nil, "PUT", "/backup-vaults/{BackupVaultName}/access-policy", return_type: Nil, path_shape: "PutBackupVaultAccessPolicyInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Applies Backup Vault Lock to a backup vault, preventing attempts to
    # delete any recovery point stored in or created in a backup vault.
    # Vault Lock also prevents attempts to update the lifecycle policy that
    # controls the retention period of any recovery point currently stored
    # in a backup vault. If specified, Vault Lock enforces a minimum and
    # maximum retention period for future backup and copy jobs that target a
    # backup vault.
    #
    # **Note:**
    #
    # Backup Vault Lock has been assessed by Cohasset Associates for use in
    # environments that are subject to SEC 17a-4, CFTC, and FINRA
    # regulations. For more information about how Backup Vault Lock relates
    # to these regulations, see the [Cohasset Associates Compliance
    # Assessment.](https://docs.aws.amazon.com/aws-backup/latest/devguide/samples/cohassetreport.zip)
    #
    # For more information, see [Backup Vault
    # Lock](https://docs.aws.amazon.com/aws-backup/latest/devguide/vault-lock.html).
    rest_operation put_backup_vault_lock_configuration, "PutBackupVaultLockConfiguration", ::AWS::Backup::PutBackupVaultLockConfigurationRequest, nil, "PUT", "/backup-vaults/{BackupVaultName}/vault-lock", return_type: Nil, path_shape: "PutBackupVaultLockConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Turns on notifications on a backup vault for the specified topic and
    # events.
    rest_operation put_backup_vault_notifications, "PutBackupVaultNotifications", ::AWS::Backup::PutBackupVaultNotificationsRequest, nil, "PUT", "/backup-vaults/{BackupVaultName}/notification-configuration", return_type: Nil, path_shape: "PutBackupVaultNotificationsInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This request allows you to send your independent self-run restore test
    # validation results. `RestoreJobId` and `ValidationStatus` are
    # required. Optionally, you can input a `ValidationStatusMessage`.
    rest_operation put_restore_validation_result, "PutRestoreValidationResult", ::AWS::Backup::PutRestoreValidationResultRequest, nil, "PUT", "/restore-jobs/{RestoreJobId}/validations", return_type: Nil, path_shape: "PutRestoreValidationResultInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Revokes access to a restore access backup vault, removing the ability
    # to restore from its recovery points and permanently deleting the
    # vault.
    rest_operation revoke_restore_access_backup_vault, "RevokeRestoreAccessBackupVault", ::AWS::Backup::RevokeRestoreAccessBackupVaultRequest, nil, "DELETE", "/logically-air-gapped-backup-vaults/{BackupVaultName}/restore-access-backup-vaults/{RestoreAccessBackupVaultArn}", return_type: Nil, path_shape: "RevokeRestoreAccessBackupVaultInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Starts an on-demand backup job for the specified resource.
    rest_operation start_backup_job, "StartBackupJob", ::AWS::Backup::StartBackupJobRequest, ::AWS::Backup::StartBackupJobResponse, "PUT", "/backup-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Starts a job to create a one-time copy of the specified resource.
    #
    # Does not support continuous backups.
    #
    # See [Copy job
    # retry](https://docs.aws.amazon.com/aws-backup/latest/devguide/recov-point-create-a-copy.html#backup-copy-retry)
    # for information on how Backup retries copy job operations.
    rest_operation start_copy_job, "StartCopyJob", ::AWS::Backup::StartCopyJobRequest, ::AWS::Backup::StartCopyJobResponse, "PUT", "/copy-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Starts an on-demand report job for the specified report plan.
    rest_operation start_report_job, "StartReportJob", ::AWS::Backup::StartReportJobRequest, ::AWS::Backup::StartReportJobResponse, "POST", "/audit/report-jobs/{ReportPlanName}", path_shape: "StartReportJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Recovers the saved resource identified by an Amazon Resource Name
    # (ARN).
    rest_operation start_restore_job, "StartRestoreJob", ::AWS::Backup::StartRestoreJobRequest, ::AWS::Backup::StartRestoreJobResponse, "PUT", "/restore-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Starts scanning jobs for specific resources.
    rest_operation start_scan_job, "StartScanJob", ::AWS::Backup::StartScanJobRequest, ::AWS::Backup::StartScanJobResponse, "PUT", "/scan/job",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Attempts to cancel a job to create a one-time backup of a resource.
    #
    # This action is not supported for the following services:
    #
    # - Amazon Aurora
    # - Amazon DocumentDB (with MongoDB compatibility)
    # - Amazon FSx for Lustre
    # - Amazon FSx for NetApp ONTAP
    # - Amazon FSx for OpenZFS
    # - Amazon FSx for Windows File Server
    # - Amazon Neptune
    # - SAP HANA databases on Amazon EC2 instances
    # - Amazon RDS
    rest_operation stop_backup_job, "StopBackupJob", ::AWS::Backup::StopBackupJobRequest, nil, "POST", "/backup-jobs/{BackupJobId}", return_type: Nil, path_shape: "StopBackupJobInput",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Assigns a set of key-value pairs to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Backup::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Removes a set of key-value pairs from a recovery point, backup plan,
    # or backup vault identified by an Amazon Resource Name (ARN)
    #
    # This API is not supported for recovery points for resource types
    # including Aurora, Amazon DocumentDB. Amazon EBS, Amazon FSx, Neptune,
    # and Amazon RDS.
    rest_operation untag_resource, "UntagResource", ::AWS::Backup::UntagResourceRequest, nil, "POST", "/untag/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates the specified backup plan. The new version is uniquely
    # identified by its ID.
    rest_operation update_backup_plan, "UpdateBackupPlan", ::AWS::Backup::UpdateBackupPlanRequest, ::AWS::Backup::UpdateBackupPlanResponse, "POST", "/backup/plans/{BackupPlanId}", path_shape: "UpdateBackupPlanInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates the specified framework.
    rest_operation update_framework, "UpdateFramework", ::AWS::Backup::UpdateFrameworkRequest, ::AWS::Backup::UpdateFrameworkResponse, "PUT", "/audit/frameworks/{FrameworkName}", path_shape: "UpdateFrameworkInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, ConflictException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # Updates whether the Amazon Web Services account has enabled different
    # cross-account management options, including cross-account backup,
    # multi-party approval, and delegated administrator. Returns an error if
    # the account is not an Organizations management account. Use the
    # `DescribeGlobalSettings` API to determine the current settings.
    rest_operation update_global_settings, "UpdateGlobalSettings", ::AWS::Backup::UpdateGlobalSettingsRequest, nil, "PUT", "/global-settings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ServiceUnavailableException]

    # This operation updates the settings of a recovery point index.
    #
    # Required: BackupVaultName, RecoveryPointArn, and IAMRoleArn
    rest_operation update_recovery_point_index_settings, "UpdateRecoveryPointIndexSettings", ::AWS::Backup::UpdateRecoveryPointIndexSettingsRequest, ::AWS::Backup::UpdateRecoveryPointIndexSettingsResponse, "POST", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}/index", path_shape: "UpdateRecoveryPointIndexSettingsInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Sets the transition lifecycle of a recovery point.
    #
    # The lifecycle defines when a protected resource is transitioned to
    # cold storage and when it expires. Backup transitions and expires
    # backups automatically according to the lifecycle that you define.
    #
    # Resource types that can transition to cold storage are listed in the
    # [Feature availability by
    # resource](https://docs.aws.amazon.com/aws-backup/latest/devguide/backup-feature-availability.html#features-by-resource)
    # table. Backup ignores this expression for other resource types.
    #
    # Backups transitioned to cold storage must be stored in cold storage
    # for a minimum of 90 days. Therefore, the “retention” setting must
    # be 90 days greater than the “transition to cold after days”
    # setting. The “transition to cold after days” setting cannot be
    # changed after a backup has been transitioned to cold.
    #
    # **Important:**
    #
    # If your lifecycle currently uses the parameters `DeleteAfterDays` and
    # `MoveToColdStorageAfterDays`, include these parameters and their
    # values when you call this operation. Not including them may result in
    # your plan updating with null values.
    #
    # This operation does not support continuous backups.
    rest_operation update_recovery_point_lifecycle, "UpdateRecoveryPointLifecycle", ::AWS::Backup::UpdateRecoveryPointLifecycleRequest, ::AWS::Backup::UpdateRecoveryPointLifecycleResponse, "POST", "/backup-vaults/{BackupVaultName}/recovery-points/{RecoveryPointArn}", path_shape: "UpdateRecoveryPointLifecycleInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, InvalidRequestException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates the current service opt-in settings for the Region.
    #
    # Use the `DescribeRegionSettings` API to determine the resource types
    # that are supported.
    rest_operation update_region_settings, "UpdateRegionSettings", ::AWS::Backup::UpdateRegionSettingsRequest, nil, "PUT", "/account-settings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, MissingParameterValueException, ServiceUnavailableException]

    # Updates the specified report plan.
    rest_operation update_report_plan, "UpdateReportPlan", ::AWS::Backup::UpdateReportPlanRequest, ::AWS::Backup::UpdateReportPlanResponse, "PUT", "/audit/report-plans/{ReportPlanName}", path_shape: "UpdateReportPlanInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException],
      idempotency_token: true

    # This request will send changes to your specified restore testing plan.
    # `RestoreTestingPlanName` cannot be updated after it is created.
    #
    # `RecoveryPointSelection` can contain:
    #
    # - `Algorithm`
    # - `ExcludeVaults`
    # - `IncludeVaults`
    # - `RecoveryPointTypes`
    # - `SelectionWindowDays`
    rest_operation update_restore_testing_plan, "UpdateRestoreTestingPlan", ::AWS::Backup::UpdateRestoreTestingPlanRequest, ::AWS::Backup::UpdateRestoreTestingPlanResponse, "PUT", "/restore-testing/plans/{RestoreTestingPlanName}", path_shape: "UpdateRestoreTestingPlanInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates the specified restore testing selection.
    #
    # Most elements except the `RestoreTestingSelectionName` can be updated
    # with this request.
    #
    # You can use either protected resource ARNs or conditions, but not
    # both.
    rest_operation update_restore_testing_selection, "UpdateRestoreTestingSelection", ::AWS::Backup::UpdateRestoreTestingSelectionRequest, ::AWS::Backup::UpdateRestoreTestingSelectionResponse, "PUT", "/restore-testing/plans/{RestoreTestingPlanName}/selections/{RestoreTestingSelectionName}", path_shape: "UpdateRestoreTestingSelectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InvalidParameterValueException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    # This request will send changes to your specified tiering
    # configuration. `TieringConfigurationName` cannot be updated after it
    # is created.
    #
    # `ResourceSelection` can contain:
    #
    # - `Resources`
    # - `TieringDownSettingsInDays`
    # - `ResourceType`
    rest_operation update_tiering_configuration, "UpdateTieringConfiguration", ::AWS::Backup::UpdateTieringConfigurationRequest, ::AWS::Backup::UpdateTieringConfigurationResponse, "PUT", "/tiering-configurations/{TieringConfigurationName}", path_shape: "UpdateTieringConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, ConflictException, InvalidParameterValueException, LimitExceededException, MissingParameterValueException, ResourceNotFoundException, ServiceUnavailableException]

    def list_backup_access_points_pages(input : ListBackupAccessPointsRequest) : ::Iterator(ListBackupAccessPointsResponse)
      Paginators::ListBackupAccessPoints.new(self, input)
    end

    define_kwargs_overload(:list_backup_access_points_pages, ListBackupAccessPointsRequest, ::Iterator(ListBackupAccessPointsResponse))

    def list_backup_access_points_each_item(input : ListBackupAccessPointsRequest) : ::Iterator(ListAccessPointsMember)
      list_backup_access_points_pages(input).flat_map do |page|
        page.backup_access_points || ::Array(ListAccessPointsMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_access_points_each_item, ListBackupAccessPointsRequest, ::Iterator(ListAccessPointsMember))

    def list_backup_access_points_by_recovery_point_pages(input : ListBackupAccessPointsByRecoveryPointRequest) : ::Iterator(ListBackupAccessPointsByRecoveryPointResponse)
      Paginators::ListBackupAccessPointsByRecoveryPoint.new(self, input)
    end

    define_kwargs_overload(:list_backup_access_points_by_recovery_point_pages, ListBackupAccessPointsByRecoveryPointRequest, ::Iterator(ListBackupAccessPointsByRecoveryPointResponse))

    def list_backup_access_points_by_recovery_point_each_item(input : ListBackupAccessPointsByRecoveryPointRequest) : ::Iterator(ListAccessPointsMember)
      list_backup_access_points_by_recovery_point_pages(input).flat_map do |page|
        page.backup_access_points || ::Array(ListAccessPointsMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_access_points_by_recovery_point_each_item, ListBackupAccessPointsByRecoveryPointRequest, ::Iterator(ListAccessPointsMember))

    def list_backup_access_points_by_resource_pages(input : ListBackupAccessPointsByResourceRequest) : ::Iterator(ListBackupAccessPointsByResourceResponse)
      Paginators::ListBackupAccessPointsByResource.new(self, input)
    end

    define_kwargs_overload(:list_backup_access_points_by_resource_pages, ListBackupAccessPointsByResourceRequest, ::Iterator(ListBackupAccessPointsByResourceResponse))

    def list_backup_access_points_by_resource_each_item(input : ListBackupAccessPointsByResourceRequest) : ::Iterator(ListAccessPointsMember)
      list_backup_access_points_by_resource_pages(input).flat_map do |page|
        page.backup_access_points || ::Array(ListAccessPointsMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_access_points_by_resource_each_item, ListBackupAccessPointsByResourceRequest, ::Iterator(ListAccessPointsMember))

    def list_backup_jobs_pages(input : ListBackupJobsRequest) : ::Iterator(ListBackupJobsResponse)
      Paginators::ListBackupJobs.new(self, input)
    end

    define_kwargs_overload(:list_backup_jobs_pages, ListBackupJobsRequest, ::Iterator(ListBackupJobsResponse))

    def list_backup_jobs_each_item(input : ListBackupJobsRequest) : ::Iterator(BackupJob)
      list_backup_jobs_pages(input).flat_map do |page|
        page.backup_jobs || ::Array(BackupJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_jobs_each_item, ListBackupJobsRequest, ::Iterator(BackupJob))

    def list_backup_job_summaries_pages(input : ListBackupJobSummariesRequest) : ::Iterator(ListBackupJobSummariesResponse)
      Paginators::ListBackupJobSummaries.new(self, input)
    end

    define_kwargs_overload(:list_backup_job_summaries_pages, ListBackupJobSummariesRequest, ::Iterator(ListBackupJobSummariesResponse))

    def list_backup_job_summaries_each_item(input : ListBackupJobSummariesRequest) : ::Iterator(BackupJobSummary)
      list_backup_job_summaries_pages(input).flat_map do |page|
        page.backup_job_summaries || ::Array(BackupJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_job_summaries_each_item, ListBackupJobSummariesRequest, ::Iterator(BackupJobSummary))

    def list_backup_plans_pages(input : ListBackupPlansRequest) : ::Iterator(ListBackupPlansResponse)
      Paginators::ListBackupPlans.new(self, input)
    end

    define_kwargs_overload(:list_backup_plans_pages, ListBackupPlansRequest, ::Iterator(ListBackupPlansResponse))

    def list_backup_plans_each_item(input : ListBackupPlansRequest) : ::Iterator(BackupPlansListMember)
      list_backup_plans_pages(input).flat_map do |page|
        page.backup_plans_list || ::Array(BackupPlansListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_plans_each_item, ListBackupPlansRequest, ::Iterator(BackupPlansListMember))

    def list_backup_plan_templates_pages(input : ListBackupPlanTemplatesRequest) : ::Iterator(ListBackupPlanTemplatesResponse)
      Paginators::ListBackupPlanTemplates.new(self, input)
    end

    define_kwargs_overload(:list_backup_plan_templates_pages, ListBackupPlanTemplatesRequest, ::Iterator(ListBackupPlanTemplatesResponse))

    def list_backup_plan_templates_each_item(input : ListBackupPlanTemplatesRequest) : ::Iterator(BackupPlanTemplatesListMember)
      list_backup_plan_templates_pages(input).flat_map do |page|
        page.backup_plan_templates_list || ::Array(BackupPlanTemplatesListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_plan_templates_each_item, ListBackupPlanTemplatesRequest, ::Iterator(BackupPlanTemplatesListMember))

    def list_backup_plan_versions_pages(input : ListBackupPlanVersionsRequest) : ::Iterator(ListBackupPlanVersionsResponse)
      Paginators::ListBackupPlanVersions.new(self, input)
    end

    define_kwargs_overload(:list_backup_plan_versions_pages, ListBackupPlanVersionsRequest, ::Iterator(ListBackupPlanVersionsResponse))

    def list_backup_plan_versions_each_item(input : ListBackupPlanVersionsRequest) : ::Iterator(BackupPlansListMember)
      list_backup_plan_versions_pages(input).flat_map do |page|
        page.backup_plan_versions_list || ::Array(BackupPlansListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_plan_versions_each_item, ListBackupPlanVersionsRequest, ::Iterator(BackupPlansListMember))

    def list_backup_selections_pages(input : ListBackupSelectionsRequest) : ::Iterator(ListBackupSelectionsResponse)
      Paginators::ListBackupSelections.new(self, input)
    end

    define_kwargs_overload(:list_backup_selections_pages, ListBackupSelectionsRequest, ::Iterator(ListBackupSelectionsResponse))

    def list_backup_selections_each_item(input : ListBackupSelectionsRequest) : ::Iterator(BackupSelectionsListMember)
      list_backup_selections_pages(input).flat_map do |page|
        page.backup_selections_list || ::Array(BackupSelectionsListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_selections_each_item, ListBackupSelectionsRequest, ::Iterator(BackupSelectionsListMember))

    def list_backup_vaults_pages(input : ListBackupVaultsRequest) : ::Iterator(ListBackupVaultsResponse)
      Paginators::ListBackupVaults.new(self, input)
    end

    define_kwargs_overload(:list_backup_vaults_pages, ListBackupVaultsRequest, ::Iterator(ListBackupVaultsResponse))

    def list_backup_vaults_each_item(input : ListBackupVaultsRequest) : ::Iterator(BackupVaultListMember)
      list_backup_vaults_pages(input).flat_map do |page|
        page.backup_vault_list || ::Array(BackupVaultListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_backup_vaults_each_item, ListBackupVaultsRequest, ::Iterator(BackupVaultListMember))

    def list_copy_jobs_pages(input : ListCopyJobsRequest) : ::Iterator(ListCopyJobsResponse)
      Paginators::ListCopyJobs.new(self, input)
    end

    define_kwargs_overload(:list_copy_jobs_pages, ListCopyJobsRequest, ::Iterator(ListCopyJobsResponse))

    def list_copy_jobs_each_item(input : ListCopyJobsRequest) : ::Iterator(CopyJob)
      list_copy_jobs_pages(input).flat_map do |page|
        page.copy_jobs || ::Array(CopyJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_copy_jobs_each_item, ListCopyJobsRequest, ::Iterator(CopyJob))

    def list_copy_job_summaries_pages(input : ListCopyJobSummariesRequest) : ::Iterator(ListCopyJobSummariesResponse)
      Paginators::ListCopyJobSummaries.new(self, input)
    end

    define_kwargs_overload(:list_copy_job_summaries_pages, ListCopyJobSummariesRequest, ::Iterator(ListCopyJobSummariesResponse))

    def list_copy_job_summaries_each_item(input : ListCopyJobSummariesRequest) : ::Iterator(CopyJobSummary)
      list_copy_job_summaries_pages(input).flat_map do |page|
        page.copy_job_summaries || ::Array(CopyJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_copy_job_summaries_each_item, ListCopyJobSummariesRequest, ::Iterator(CopyJobSummary))

    def list_frameworks_pages(input : ListFrameworksRequest) : ::Iterator(ListFrameworksResponse)
      Paginators::ListFrameworks.new(self, input)
    end

    define_kwargs_overload(:list_frameworks_pages, ListFrameworksRequest, ::Iterator(ListFrameworksResponse))

    def list_frameworks_each_item(input : ListFrameworksRequest) : ::Iterator(Framework)
      list_frameworks_pages(input).flat_map do |page|
        page.frameworks || ::Array(Framework?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_frameworks_each_item, ListFrameworksRequest, ::Iterator(Framework))

    def list_indexed_recovery_points_pages(input : ListIndexedRecoveryPointsRequest) : ::Iterator(ListIndexedRecoveryPointsResponse)
      Paginators::ListIndexedRecoveryPoints.new(self, input)
    end

    define_kwargs_overload(:list_indexed_recovery_points_pages, ListIndexedRecoveryPointsRequest, ::Iterator(ListIndexedRecoveryPointsResponse))

    def list_indexed_recovery_points_each_item(input : ListIndexedRecoveryPointsRequest) : ::Iterator(IndexedRecoveryPoint)
      list_indexed_recovery_points_pages(input).flat_map do |page|
        page.indexed_recovery_points || ::Array(IndexedRecoveryPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indexed_recovery_points_each_item, ListIndexedRecoveryPointsRequest, ::Iterator(IndexedRecoveryPoint))

    def list_legal_holds_pages(input : ListLegalHoldsRequest) : ::Iterator(ListLegalHoldsResponse)
      Paginators::ListLegalHolds.new(self, input)
    end

    define_kwargs_overload(:list_legal_holds_pages, ListLegalHoldsRequest, ::Iterator(ListLegalHoldsResponse))

    def list_legal_holds_each_item(input : ListLegalHoldsRequest) : ::Iterator(LegalHold)
      list_legal_holds_pages(input).flat_map do |page|
        page.legal_holds || ::Array(LegalHold?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_legal_holds_each_item, ListLegalHoldsRequest, ::Iterator(LegalHold))

    def list_protected_resources_pages(input : ListProtectedResourcesRequest) : ::Iterator(ListProtectedResourcesResponse)
      Paginators::ListProtectedResources.new(self, input)
    end

    define_kwargs_overload(:list_protected_resources_pages, ListProtectedResourcesRequest, ::Iterator(ListProtectedResourcesResponse))

    def list_protected_resources_each_item(input : ListProtectedResourcesRequest) : ::Iterator(ProtectedResource)
      list_protected_resources_pages(input).flat_map do |page|
        page.results || ::Array(ProtectedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protected_resources_each_item, ListProtectedResourcesRequest, ::Iterator(ProtectedResource))

    def list_protected_resources_by_backup_vault_pages(input : ListProtectedResourcesByBackupVaultRequest) : ::Iterator(ListProtectedResourcesByBackupVaultResponse)
      Paginators::ListProtectedResourcesByBackupVault.new(self, input)
    end

    define_kwargs_overload(:list_protected_resources_by_backup_vault_pages, ListProtectedResourcesByBackupVaultRequest, ::Iterator(ListProtectedResourcesByBackupVaultResponse))

    def list_protected_resources_by_backup_vault_each_item(input : ListProtectedResourcesByBackupVaultRequest) : ::Iterator(ProtectedResource)
      list_protected_resources_by_backup_vault_pages(input).flat_map do |page|
        page.results || ::Array(ProtectedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_protected_resources_by_backup_vault_each_item, ListProtectedResourcesByBackupVaultRequest, ::Iterator(ProtectedResource))

    def list_recovery_points_by_backup_vault_pages(input : ListRecoveryPointsByBackupVaultRequest) : ::Iterator(ListRecoveryPointsByBackupVaultResponse)
      Paginators::ListRecoveryPointsByBackupVault.new(self, input)
    end

    define_kwargs_overload(:list_recovery_points_by_backup_vault_pages, ListRecoveryPointsByBackupVaultRequest, ::Iterator(ListRecoveryPointsByBackupVaultResponse))

    def list_recovery_points_by_backup_vault_each_item(input : ListRecoveryPointsByBackupVaultRequest) : ::Iterator(RecoveryPointByBackupVault)
      list_recovery_points_by_backup_vault_pages(input).flat_map do |page|
        page.recovery_points || ::Array(RecoveryPointByBackupVault?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_points_by_backup_vault_each_item, ListRecoveryPointsByBackupVaultRequest, ::Iterator(RecoveryPointByBackupVault))

    def list_recovery_points_by_legal_hold_pages(input : ListRecoveryPointsByLegalHoldRequest) : ::Iterator(ListRecoveryPointsByLegalHoldResponse)
      Paginators::ListRecoveryPointsByLegalHold.new(self, input)
    end

    define_kwargs_overload(:list_recovery_points_by_legal_hold_pages, ListRecoveryPointsByLegalHoldRequest, ::Iterator(ListRecoveryPointsByLegalHoldResponse))

    def list_recovery_points_by_legal_hold_each_item(input : ListRecoveryPointsByLegalHoldRequest) : ::Iterator(RecoveryPointMember)
      list_recovery_points_by_legal_hold_pages(input).flat_map do |page|
        page.recovery_points || ::Array(RecoveryPointMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_points_by_legal_hold_each_item, ListRecoveryPointsByLegalHoldRequest, ::Iterator(RecoveryPointMember))

    def list_recovery_points_by_resource_pages(input : ListRecoveryPointsByResourceRequest) : ::Iterator(ListRecoveryPointsByResourceResponse)
      Paginators::ListRecoveryPointsByResource.new(self, input)
    end

    define_kwargs_overload(:list_recovery_points_by_resource_pages, ListRecoveryPointsByResourceRequest, ::Iterator(ListRecoveryPointsByResourceResponse))

    def list_recovery_points_by_resource_each_item(input : ListRecoveryPointsByResourceRequest) : ::Iterator(RecoveryPointByResource)
      list_recovery_points_by_resource_pages(input).flat_map do |page|
        page.recovery_points || ::Array(RecoveryPointByResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_points_by_resource_each_item, ListRecoveryPointsByResourceRequest, ::Iterator(RecoveryPointByResource))

    def list_report_jobs_pages(input : ListReportJobsRequest) : ::Iterator(ListReportJobsResponse)
      Paginators::ListReportJobs.new(self, input)
    end

    define_kwargs_overload(:list_report_jobs_pages, ListReportJobsRequest, ::Iterator(ListReportJobsResponse))

    def list_report_jobs_each_item(input : ListReportJobsRequest) : ::Iterator(ReportJob)
      list_report_jobs_pages(input).flat_map do |page|
        page.report_jobs || ::Array(ReportJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_report_jobs_each_item, ListReportJobsRequest, ::Iterator(ReportJob))

    def list_report_plans_pages(input : ListReportPlansRequest) : ::Iterator(ListReportPlansResponse)
      Paginators::ListReportPlans.new(self, input)
    end

    define_kwargs_overload(:list_report_plans_pages, ListReportPlansRequest, ::Iterator(ListReportPlansResponse))

    def list_report_plans_each_item(input : ListReportPlansRequest) : ::Iterator(ReportPlan)
      list_report_plans_pages(input).flat_map do |page|
        page.report_plans || ::Array(ReportPlan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_report_plans_each_item, ListReportPlansRequest, ::Iterator(ReportPlan))

    def list_restore_access_backup_vaults_pages(input : ListRestoreAccessBackupVaultsRequest) : ::Iterator(ListRestoreAccessBackupVaultsResponse)
      Paginators::ListRestoreAccessBackupVaults.new(self, input)
    end

    define_kwargs_overload(:list_restore_access_backup_vaults_pages, ListRestoreAccessBackupVaultsRequest, ::Iterator(ListRestoreAccessBackupVaultsResponse))

    def list_restore_access_backup_vaults_each_item(input : ListRestoreAccessBackupVaultsRequest) : ::Iterator(RestoreAccessBackupVaultListMember)
      list_restore_access_backup_vaults_pages(input).flat_map do |page|
        page.restore_access_backup_vaults || ::Array(RestoreAccessBackupVaultListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_access_backup_vaults_each_item, ListRestoreAccessBackupVaultsRequest, ::Iterator(RestoreAccessBackupVaultListMember))

    def list_restore_jobs_pages(input : ListRestoreJobsRequest) : ::Iterator(ListRestoreJobsResponse)
      Paginators::ListRestoreJobs.new(self, input)
    end

    define_kwargs_overload(:list_restore_jobs_pages, ListRestoreJobsRequest, ::Iterator(ListRestoreJobsResponse))

    def list_restore_jobs_each_item(input : ListRestoreJobsRequest) : ::Iterator(RestoreJobsListMember)
      list_restore_jobs_pages(input).flat_map do |page|
        page.restore_jobs || ::Array(RestoreJobsListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_jobs_each_item, ListRestoreJobsRequest, ::Iterator(RestoreJobsListMember))

    def list_restore_jobs_by_protected_resource_pages(input : ListRestoreJobsByProtectedResourceRequest) : ::Iterator(ListRestoreJobsByProtectedResourceResponse)
      Paginators::ListRestoreJobsByProtectedResource.new(self, input)
    end

    define_kwargs_overload(:list_restore_jobs_by_protected_resource_pages, ListRestoreJobsByProtectedResourceRequest, ::Iterator(ListRestoreJobsByProtectedResourceResponse))

    def list_restore_jobs_by_protected_resource_each_item(input : ListRestoreJobsByProtectedResourceRequest) : ::Iterator(RestoreJobsListMember)
      list_restore_jobs_by_protected_resource_pages(input).flat_map do |page|
        page.restore_jobs || ::Array(RestoreJobsListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_jobs_by_protected_resource_each_item, ListRestoreJobsByProtectedResourceRequest, ::Iterator(RestoreJobsListMember))

    def list_restore_job_summaries_pages(input : ListRestoreJobSummariesRequest) : ::Iterator(ListRestoreJobSummariesResponse)
      Paginators::ListRestoreJobSummaries.new(self, input)
    end

    define_kwargs_overload(:list_restore_job_summaries_pages, ListRestoreJobSummariesRequest, ::Iterator(ListRestoreJobSummariesResponse))

    def list_restore_job_summaries_each_item(input : ListRestoreJobSummariesRequest) : ::Iterator(RestoreJobSummary)
      list_restore_job_summaries_pages(input).flat_map do |page|
        page.restore_job_summaries || ::Array(RestoreJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_job_summaries_each_item, ListRestoreJobSummariesRequest, ::Iterator(RestoreJobSummary))

    def list_restore_testing_plans_pages(input : ListRestoreTestingPlansRequest) : ::Iterator(ListRestoreTestingPlansResponse)
      Paginators::ListRestoreTestingPlans.new(self, input)
    end

    define_kwargs_overload(:list_restore_testing_plans_pages, ListRestoreTestingPlansRequest, ::Iterator(ListRestoreTestingPlansResponse))

    def list_restore_testing_plans_each_item(input : ListRestoreTestingPlansRequest) : ::Iterator(RestoreTestingPlanForList)
      list_restore_testing_plans_pages(input).flat_map do |page|
        page.restore_testing_plans || ::Array(RestoreTestingPlanForList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_testing_plans_each_item, ListRestoreTestingPlansRequest, ::Iterator(RestoreTestingPlanForList))

    def list_restore_testing_selections_pages(input : ListRestoreTestingSelectionsRequest) : ::Iterator(ListRestoreTestingSelectionsResponse)
      Paginators::ListRestoreTestingSelections.new(self, input)
    end

    define_kwargs_overload(:list_restore_testing_selections_pages, ListRestoreTestingSelectionsRequest, ::Iterator(ListRestoreTestingSelectionsResponse))

    def list_restore_testing_selections_each_item(input : ListRestoreTestingSelectionsRequest) : ::Iterator(RestoreTestingSelectionForList)
      list_restore_testing_selections_pages(input).flat_map do |page|
        page.restore_testing_selections || ::Array(RestoreTestingSelectionForList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_restore_testing_selections_each_item, ListRestoreTestingSelectionsRequest, ::Iterator(RestoreTestingSelectionForList))

    def list_scan_jobs_pages(input : ListScanJobsRequest) : ::Iterator(ListScanJobsResponse)
      Paginators::ListScanJobs.new(self, input)
    end

    define_kwargs_overload(:list_scan_jobs_pages, ListScanJobsRequest, ::Iterator(ListScanJobsResponse))

    def list_scan_jobs_each_item(input : ListScanJobsRequest) : ::Iterator(ScanJob)
      list_scan_jobs_pages(input).flat_map do |page|
        page.scan_jobs || ::Array(ScanJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scan_jobs_each_item, ListScanJobsRequest, ::Iterator(ScanJob))

    def list_scan_job_summaries_pages(input : ListScanJobSummariesRequest) : ::Iterator(ListScanJobSummariesResponse)
      Paginators::ListScanJobSummaries.new(self, input)
    end

    define_kwargs_overload(:list_scan_job_summaries_pages, ListScanJobSummariesRequest, ::Iterator(ListScanJobSummariesResponse))

    def list_scan_job_summaries_each_item(input : ListScanJobSummariesRequest) : ::Iterator(ScanJobSummary)
      list_scan_job_summaries_pages(input).flat_map do |page|
        page.scan_job_summaries || ::Array(ScanJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scan_job_summaries_each_item, ListScanJobSummariesRequest, ::Iterator(ScanJobSummary))

    def list_tags_pages(input : ListTagsRequest) : ::Iterator(ListTagsResponse)
      Paginators::ListTags.new(self, input)
    end

    define_kwargs_overload(:list_tags_pages, ListTagsRequest, ::Iterator(ListTagsResponse))

    def list_tiering_configurations_pages(input : ListTieringConfigurationsRequest) : ::Iterator(ListTieringConfigurationsResponse)
      Paginators::ListTieringConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_tiering_configurations_pages, ListTieringConfigurationsRequest, ::Iterator(ListTieringConfigurationsResponse))

    def list_tiering_configurations_each_item(input : ListTieringConfigurationsRequest) : ::Iterator(TieringConfigurationsListMember)
      list_tiering_configurations_pages(input).flat_map do |page|
        page.tiering_configurations || ::Array(TieringConfigurationsListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tiering_configurations_each_item, ListTieringConfigurationsRequest, ::Iterator(TieringConfigurationsListMember))
    OPERATIONS = {
      {name: :associate_backup_vault_mpa_approval_team, input: AssociateBackupVaultMpaApprovalTeamRequest, output: Nil, kind: :request},
      {name: :cancel_legal_hold, input: CancelLegalHoldRequest, output: CancelLegalHoldResponse, kind: :request},
      {name: :create_backup_access_point, input: CreateBackupAccessPointRequest, output: CreateBackupAccessPointResponse, kind: :request},
      {name: :create_backup_plan, input: CreateBackupPlanRequest, output: CreateBackupPlanResponse, kind: :request},
      {name: :create_backup_selection, input: CreateBackupSelectionRequest, output: CreateBackupSelectionResponse, kind: :request},
      {name: :create_backup_vault, input: CreateBackupVaultRequest, output: CreateBackupVaultResponse, kind: :request},
      {name: :create_framework, input: CreateFrameworkRequest, output: CreateFrameworkResponse, kind: :request},
      {name: :create_legal_hold, input: CreateLegalHoldRequest, output: CreateLegalHoldResponse, kind: :request},
      {name: :create_local_backup_vault, input: CreateLocalBackupVaultRequest, output: CreateLocalBackupVaultResponse, kind: :request},
      {name: :create_logically_air_gapped_backup_vault, input: CreateLogicallyAirGappedBackupVaultRequest, output: CreateLogicallyAirGappedBackupVaultResponse, kind: :request},
      {name: :create_report_plan, input: CreateReportPlanRequest, output: CreateReportPlanResponse, kind: :request},
      {name: :create_restore_access_backup_vault, input: CreateRestoreAccessBackupVaultRequest, output: CreateRestoreAccessBackupVaultResponse, kind: :request},
      {name: :create_restore_testing_plan, input: CreateRestoreTestingPlanRequest, output: CreateRestoreTestingPlanResponse, kind: :request},
      {name: :create_restore_testing_selection, input: CreateRestoreTestingSelectionRequest, output: CreateRestoreTestingSelectionResponse, kind: :request},
      {name: :create_tiering_configuration, input: CreateTieringConfigurationRequest, output: CreateTieringConfigurationResponse, kind: :request},
      {name: :delete_backup_access_point, input: DeleteBackupAccessPointRequest, output: Nil, kind: :request},
      {name: :delete_backup_plan, input: DeleteBackupPlanRequest, output: DeleteBackupPlanResponse, kind: :request},
      {name: :delete_backup_selection, input: DeleteBackupSelectionRequest, output: Nil, kind: :request},
      {name: :delete_backup_vault, input: DeleteBackupVaultRequest, output: Nil, kind: :request},
      {name: :delete_backup_vault_access_policy, input: DeleteBackupVaultAccessPolicyRequest, output: Nil, kind: :request},
      {name: :delete_backup_vault_lock_configuration, input: DeleteBackupVaultLockConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_backup_vault_notifications, input: DeleteBackupVaultNotificationsRequest, output: Nil, kind: :request},
      {name: :delete_framework, input: DeleteFrameworkRequest, output: Nil, kind: :request},
      {name: :delete_recovery_point, input: DeleteRecoveryPointRequest, output: Nil, kind: :request},
      {name: :delete_report_plan, input: DeleteReportPlanRequest, output: Nil, kind: :request},
      {name: :delete_restore_testing_plan, input: DeleteRestoreTestingPlanRequest, output: Nil, kind: :request},
      {name: :delete_restore_testing_selection, input: DeleteRestoreTestingSelectionRequest, output: Nil, kind: :request},
      {name: :delete_tiering_configuration, input: DeleteTieringConfigurationRequest, output: DeleteTieringConfigurationResponse, kind: :request},
      {name: :describe_backup_access_point, input: DescribeBackupAccessPointRequest, output: DescribeBackupAccessPointResponse, kind: :request},
      {name: :describe_backup_job, input: DescribeBackupJobRequest, output: DescribeBackupJobResponse, kind: :request},
      {name: :describe_backup_vault, input: DescribeBackupVaultRequest, output: DescribeBackupVaultResponse, kind: :request},
      {name: :describe_copy_job, input: DescribeCopyJobRequest, output: DescribeCopyJobResponse, kind: :request},
      {name: :describe_framework, input: DescribeFrameworkRequest, output: DescribeFrameworkResponse, kind: :request},
      {name: :describe_global_settings, input: DescribeGlobalSettingsRequest, output: DescribeGlobalSettingsResponse, kind: :request},
      {name: :describe_protected_resource, input: DescribeProtectedResourceRequest, output: DescribeProtectedResourceResponse, kind: :request},
      {name: :describe_recovery_point, input: DescribeRecoveryPointRequest, output: DescribeRecoveryPointResponse, kind: :request},
      {name: :describe_region_settings, input: DescribeRegionSettingsRequest, output: DescribeRegionSettingsResponse, kind: :request},
      {name: :describe_report_job, input: DescribeReportJobRequest, output: DescribeReportJobResponse, kind: :request},
      {name: :describe_report_plan, input: DescribeReportPlanRequest, output: DescribeReportPlanResponse, kind: :request},
      {name: :describe_restore_job, input: DescribeRestoreJobRequest, output: DescribeRestoreJobResponse, kind: :request},
      {name: :describe_scan_job, input: DescribeScanJobRequest, output: DescribeScanJobResponse, kind: :request},
      {name: :disassociate_backup_vault_mpa_approval_team, input: DisassociateBackupVaultMpaApprovalTeamRequest, output: Nil, kind: :request},
      {name: :disassociate_recovery_point, input: DisassociateRecoveryPointRequest, output: Nil, kind: :request},
      {name: :disassociate_recovery_point_from_parent, input: DisassociateRecoveryPointFromParentRequest, output: Nil, kind: :request},
      {name: :export_backup_plan_template, input: ExportBackupPlanTemplateRequest, output: ExportBackupPlanTemplateResponse, kind: :request},
      {name: :get_backup_plan, input: GetBackupPlanRequest, output: GetBackupPlanResponse, kind: :request},
      {name: :get_backup_plan_from_json, input: GetBackupPlanFromJSONRequest, output: GetBackupPlanFromJSONResponse, kind: :request},
      {name: :get_backup_plan_from_template, input: GetBackupPlanFromTemplateRequest, output: GetBackupPlanFromTemplateResponse, kind: :request},
      {name: :get_backup_selection, input: GetBackupSelectionRequest, output: GetBackupSelectionResponse, kind: :request},
      {name: :get_backup_vault_access_policy, input: GetBackupVaultAccessPolicyRequest, output: GetBackupVaultAccessPolicyResponse, kind: :request},
      {name: :get_backup_vault_notifications, input: GetBackupVaultNotificationsRequest, output: GetBackupVaultNotificationsResponse, kind: :request},
      {name: :get_legal_hold, input: GetLegalHoldRequest, output: GetLegalHoldResponse, kind: :request},
      {name: :get_pitr_malware_scan_results, input: GetPITRMalwareScanResultsRequest, output: GetPITRMalwareScanResultsResponse, kind: :request},
      {name: :get_recovery_point_index_details, input: GetRecoveryPointIndexDetailsRequest, output: GetRecoveryPointIndexDetailsResponse, kind: :request},
      {name: :get_recovery_point_restore_metadata, input: GetRecoveryPointRestoreMetadataRequest, output: GetRecoveryPointRestoreMetadataResponse, kind: :request},
      {name: :get_restore_job_metadata, input: GetRestoreJobMetadataRequest, output: GetRestoreJobMetadataResponse, kind: :request},
      {name: :get_restore_testing_inferred_metadata, input: GetRestoreTestingInferredMetadataRequest, output: GetRestoreTestingInferredMetadataResponse, kind: :request},
      {name: :get_restore_testing_plan, input: GetRestoreTestingPlanRequest, output: GetRestoreTestingPlanResponse, kind: :request},
      {name: :get_restore_testing_selection, input: GetRestoreTestingSelectionRequest, output: GetRestoreTestingSelectionResponse, kind: :request},
      {name: :get_supported_resource_types, input: ::Nil, output: GetSupportedResourceTypesResponse, kind: :unit_input},
      {name: :get_tiering_configuration, input: GetTieringConfigurationRequest, output: GetTieringConfigurationResponse, kind: :request},
      {name: :list_backup_access_points, input: ListBackupAccessPointsRequest, output: ListBackupAccessPointsResponse, kind: :request},
      {name: :list_backup_access_points_by_recovery_point, input: ListBackupAccessPointsByRecoveryPointRequest, output: ListBackupAccessPointsByRecoveryPointResponse, kind: :request},
      {name: :list_backup_access_points_by_resource, input: ListBackupAccessPointsByResourceRequest, output: ListBackupAccessPointsByResourceResponse, kind: :request},
      {name: :list_backup_jobs, input: ListBackupJobsRequest, output: ListBackupJobsResponse, kind: :request},
      {name: :list_backup_job_summaries, input: ListBackupJobSummariesRequest, output: ListBackupJobSummariesResponse, kind: :request},
      {name: :list_backup_plans, input: ListBackupPlansRequest, output: ListBackupPlansResponse, kind: :request},
      {name: :list_backup_plan_templates, input: ListBackupPlanTemplatesRequest, output: ListBackupPlanTemplatesResponse, kind: :request},
      {name: :list_backup_plan_versions, input: ListBackupPlanVersionsRequest, output: ListBackupPlanVersionsResponse, kind: :request},
      {name: :list_backup_selections, input: ListBackupSelectionsRequest, output: ListBackupSelectionsResponse, kind: :request},
      {name: :list_backup_vaults, input: ListBackupVaultsRequest, output: ListBackupVaultsResponse, kind: :request},
      {name: :list_copy_jobs, input: ListCopyJobsRequest, output: ListCopyJobsResponse, kind: :request},
      {name: :list_copy_job_summaries, input: ListCopyJobSummariesRequest, output: ListCopyJobSummariesResponse, kind: :request},
      {name: :list_frameworks, input: ListFrameworksRequest, output: ListFrameworksResponse, kind: :request},
      {name: :list_indexed_recovery_points, input: ListIndexedRecoveryPointsRequest, output: ListIndexedRecoveryPointsResponse, kind: :request},
      {name: :list_legal_holds, input: ListLegalHoldsRequest, output: ListLegalHoldsResponse, kind: :request},
      {name: :list_protected_resources, input: ListProtectedResourcesRequest, output: ListProtectedResourcesResponse, kind: :request},
      {name: :list_protected_resources_by_backup_vault, input: ListProtectedResourcesByBackupVaultRequest, output: ListProtectedResourcesByBackupVaultResponse, kind: :request},
      {name: :list_recovery_points_by_backup_vault, input: ListRecoveryPointsByBackupVaultRequest, output: ListRecoveryPointsByBackupVaultResponse, kind: :request},
      {name: :list_recovery_points_by_legal_hold, input: ListRecoveryPointsByLegalHoldRequest, output: ListRecoveryPointsByLegalHoldResponse, kind: :request},
      {name: :list_recovery_points_by_resource, input: ListRecoveryPointsByResourceRequest, output: ListRecoveryPointsByResourceResponse, kind: :request},
      {name: :list_report_jobs, input: ListReportJobsRequest, output: ListReportJobsResponse, kind: :request},
      {name: :list_report_plans, input: ListReportPlansRequest, output: ListReportPlansResponse, kind: :request},
      {name: :list_restore_access_backup_vaults, input: ListRestoreAccessBackupVaultsRequest, output: ListRestoreAccessBackupVaultsResponse, kind: :request},
      {name: :list_restore_jobs, input: ListRestoreJobsRequest, output: ListRestoreJobsResponse, kind: :request},
      {name: :list_restore_jobs_by_protected_resource, input: ListRestoreJobsByProtectedResourceRequest, output: ListRestoreJobsByProtectedResourceResponse, kind: :request},
      {name: :list_restore_job_summaries, input: ListRestoreJobSummariesRequest, output: ListRestoreJobSummariesResponse, kind: :request},
      {name: :list_restore_testing_plans, input: ListRestoreTestingPlansRequest, output: ListRestoreTestingPlansResponse, kind: :request},
      {name: :list_restore_testing_selections, input: ListRestoreTestingSelectionsRequest, output: ListRestoreTestingSelectionsResponse, kind: :request},
      {name: :list_scan_jobs, input: ListScanJobsRequest, output: ListScanJobsResponse, kind: :request},
      {name: :list_scan_job_summaries, input: ListScanJobSummariesRequest, output: ListScanJobSummariesResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_tiering_configurations, input: ListTieringConfigurationsRequest, output: ListTieringConfigurationsResponse, kind: :request},
      {name: :put_backup_vault_access_policy, input: PutBackupVaultAccessPolicyRequest, output: Nil, kind: :request},
      {name: :put_backup_vault_lock_configuration, input: PutBackupVaultLockConfigurationRequest, output: Nil, kind: :request},
      {name: :put_backup_vault_notifications, input: PutBackupVaultNotificationsRequest, output: Nil, kind: :request},
      {name: :put_restore_validation_result, input: PutRestoreValidationResultRequest, output: Nil, kind: :request},
      {name: :revoke_restore_access_backup_vault, input: RevokeRestoreAccessBackupVaultRequest, output: Nil, kind: :request},
      {name: :start_backup_job, input: StartBackupJobRequest, output: StartBackupJobResponse, kind: :request},
      {name: :start_copy_job, input: StartCopyJobRequest, output: StartCopyJobResponse, kind: :request},
      {name: :start_report_job, input: StartReportJobRequest, output: StartReportJobResponse, kind: :request},
      {name: :start_restore_job, input: StartRestoreJobRequest, output: StartRestoreJobResponse, kind: :request},
      {name: :start_scan_job, input: StartScanJobRequest, output: StartScanJobResponse, kind: :request},
      {name: :stop_backup_job, input: StopBackupJobRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_backup_plan, input: UpdateBackupPlanRequest, output: UpdateBackupPlanResponse, kind: :request},
      {name: :update_framework, input: UpdateFrameworkRequest, output: UpdateFrameworkResponse, kind: :request},
      {name: :update_global_settings, input: UpdateGlobalSettingsRequest, output: Nil, kind: :request},
      {name: :update_recovery_point_index_settings, input: UpdateRecoveryPointIndexSettingsRequest, output: UpdateRecoveryPointIndexSettingsResponse, kind: :request},
      {name: :update_recovery_point_lifecycle, input: UpdateRecoveryPointLifecycleRequest, output: UpdateRecoveryPointLifecycleResponse, kind: :request},
      {name: :update_region_settings, input: UpdateRegionSettingsRequest, output: Nil, kind: :request},
      {name: :update_report_plan, input: UpdateReportPlanRequest, output: UpdateReportPlanResponse, kind: :request},
      {name: :update_restore_testing_plan, input: UpdateRestoreTestingPlanRequest, output: UpdateRestoreTestingPlanResponse, kind: :request},
      {name: :update_restore_testing_selection, input: UpdateRestoreTestingSelectionRequest, output: UpdateRestoreTestingSelectionResponse, kind: :request},
      {name: :update_tiering_configuration, input: UpdateTieringConfigurationRequest, output: UpdateTieringConfigurationResponse, kind: :request},
    }
  end
end
