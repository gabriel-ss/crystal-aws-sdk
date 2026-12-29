require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AuditManager
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("auditmanager", config, sdk_id: "AuditManager")
    end

    # Associates an evidence folder to an assessment report in an Audit
    # Manager assessment.
    rest_operation associate_assessment_report_evidence_folder, "AssociateAssessmentReportEvidenceFolder", ::AWS::AuditManager::AssociateAssessmentReportEvidenceFolderRequest, ::AWS::AuditManager::AssociateAssessmentReportEvidenceFolderResponse, "PUT", "/assessments/{assessmentId}/associateToAssessmentReport", path_shape: "AssociateAssessmentReportEvidenceFolderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Associates a list of evidence to an assessment report in an Audit
    # Manager assessment.
    rest_operation batch_associate_assessment_report_evidence, "BatchAssociateAssessmentReportEvidence", ::AWS::AuditManager::BatchAssociateAssessmentReportEvidenceRequest, ::AWS::AuditManager::BatchAssociateAssessmentReportEvidenceResponse, "PUT", "/assessments/{assessmentId}/batchAssociateToAssessmentReport", path_shape: "BatchAssociateAssessmentReportEvidenceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates a batch of delegations for an assessment in Audit Manager.
    rest_operation batch_create_delegation_by_assessment, "BatchCreateDelegationByAssessment", ::AWS::AuditManager::BatchCreateDelegationByAssessmentRequest, ::AWS::AuditManager::BatchCreateDelegationByAssessmentResponse, "POST", "/assessments/{assessmentId}/delegations", path_shape: "BatchCreateDelegationByAssessmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a batch of delegations for an assessment in Audit Manager.
    rest_operation batch_delete_delegation_by_assessment, "BatchDeleteDelegationByAssessment", ::AWS::AuditManager::BatchDeleteDelegationByAssessmentRequest, ::AWS::AuditManager::BatchDeleteDelegationByAssessmentResponse, "PUT", "/assessments/{assessmentId}/delegations", path_shape: "BatchDeleteDelegationByAssessmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Disassociates a list of evidence from an assessment report in Audit
    # Manager.
    rest_operation batch_disassociate_assessment_report_evidence, "BatchDisassociateAssessmentReportEvidence", ::AWS::AuditManager::BatchDisassociateAssessmentReportEvidenceRequest, ::AWS::AuditManager::BatchDisassociateAssessmentReportEvidenceResponse, "PUT", "/assessments/{assessmentId}/batchDisassociateFromAssessmentReport", path_shape: "BatchDisassociateAssessmentReportEvidenceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds one or more pieces of evidence to a control in an Audit Manager
    # assessment.
    #
    # You can import manual evidence from any S3 bucket by specifying the S3
    # URI of the object. You can also upload a file from your browser, or
    # enter plain text in response to a risk assessment question.
    #
    # The following restrictions apply to this action:
    #
    # - `manualEvidence` can be only one of the following:
    #   `evidenceFileName`, `s3ResourcePath`, or `textResponse`
    # - Maximum size of an individual evidence file: 100 MB
    # - Number of daily manual evidence uploads per control: 100
    # - Supported file formats: See [Supported file types for manual
    #   evidence](https://docs.aws.amazon.com/audit-manager/latest/userguide/upload-evidence.html#supported-manual-evidence-files)
    #   in the *Audit Manager User Guide*
    #
    # For more information about Audit Manager service restrictions, see
    # [Quotas and restrictions for Audit
    # Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/service-quotas.html).
    rest_operation batch_import_evidence_to_assessment_control, "BatchImportEvidenceToAssessmentControl", ::AWS::AuditManager::BatchImportEvidenceToAssessmentControlRequest, ::AWS::AuditManager::BatchImportEvidenceToAssessmentControlResponse, "POST", "/assessments/{assessmentId}/controlSets/{controlSetId}/controls/{controlId}/evidence", path_shape: "BatchImportEvidenceToAssessmentControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an assessment in Audit Manager.
    rest_operation create_assessment, "CreateAssessment", ::AWS::AuditManager::CreateAssessmentRequest, ::AWS::AuditManager::CreateAssessmentResponse, "POST", "/assessments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a custom framework in Audit Manager.
    rest_operation create_assessment_framework, "CreateAssessmentFramework", ::AWS::AuditManager::CreateAssessmentFrameworkRequest, ::AWS::AuditManager::CreateAssessmentFrameworkResponse, "POST", "/assessmentFrameworks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an assessment report for the specified assessment.
    rest_operation create_assessment_report, "CreateAssessmentReport", ::AWS::AuditManager::CreateAssessmentReportRequest, ::AWS::AuditManager::CreateAssessmentReportResponse, "POST", "/assessments/{assessmentId}/reports", path_shape: "CreateAssessmentReportRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new custom control in Audit Manager.
    rest_operation create_control, "CreateControl", ::AWS::AuditManager::CreateControlRequest, ::AWS::AuditManager::CreateControlResponse, "POST", "/controls",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes an assessment in Audit Manager.
    rest_operation delete_assessment, "DeleteAssessment", ::AWS::AuditManager::DeleteAssessmentRequest, ::AWS::AuditManager::DeleteAssessmentResponse, "DELETE", "/assessments/{assessmentId}", path_shape: "DeleteAssessmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a custom framework in Audit Manager.
    rest_operation delete_assessment_framework, "DeleteAssessmentFramework", ::AWS::AuditManager::DeleteAssessmentFrameworkRequest, ::AWS::AuditManager::DeleteAssessmentFrameworkResponse, "DELETE", "/assessmentFrameworks/{frameworkId}", path_shape: "DeleteAssessmentFrameworkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a share request for a custom framework in Audit Manager.
    rest_operation delete_assessment_framework_share, "DeleteAssessmentFrameworkShare", ::AWS::AuditManager::DeleteAssessmentFrameworkShareRequest, ::AWS::AuditManager::DeleteAssessmentFrameworkShareResponse, "DELETE", "/assessmentFrameworkShareRequests/{requestId}", path_shape: "DeleteAssessmentFrameworkShareRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an assessment report in Audit Manager.
    #
    # When you run the `DeleteAssessmentReport` operation, Audit Manager
    # attempts to delete the following data:
    #
    # - The specified assessment report that’s stored in your S3 bucket
    # - The associated metadata that’s stored in Audit Manager
    #
    # If Audit Manager can’t access the assessment report in your S3
    # bucket, the report isn’t deleted. In this event, the
    # `DeleteAssessmentReport` operation doesn’t fail. Instead, it
    # proceeds to delete the associated metadata only. You must then delete
    # the assessment report from the S3 bucket yourself.
    #
    # This scenario happens when Audit Manager receives a `403 (Forbidden)`
    # or `404 (Not Found)` error from Amazon S3. To avoid this, make sure
    # that your S3 bucket is available, and that you configured the correct
    # permissions for Audit Manager to delete resources in your S3 bucket.
    # For an example permissions policy that you can use, see [Assessment
    # report destination
    # permissions](https://docs.aws.amazon.com/audit-manager/latest/userguide/security_iam_id-based-policy-examples.html#full-administrator-access-assessment-report-destination)
    # in the *Audit Manager User Guide*. For information about the issues
    # that could cause a `403 (Forbidden)` or `404 (Not Found`) error from
    # Amazon S3, see [List of Error
    # Codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#ErrorCodeList)
    # in the *Amazon Simple Storage Service API Reference*.
    rest_operation delete_assessment_report, "DeleteAssessmentReport", ::AWS::AuditManager::DeleteAssessmentReportRequest, ::AWS::AuditManager::DeleteAssessmentReportResponse, "DELETE", "/assessments/{assessmentId}/reports/{assessmentReportId}", path_shape: "DeleteAssessmentReportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a custom control in Audit Manager.
    #
    # **Important:**
    #
    # When you invoke this operation, the custom control is deleted from any
    # frameworks or assessments that it’s currently part of. As a result,
    # Audit Manager will stop collecting evidence for that custom control in
    # all of your assessments. This includes assessments that you previously
    # created before you deleted the custom control.
    rest_operation delete_control, "DeleteControl", ::AWS::AuditManager::DeleteControlRequest, ::AWS::AuditManager::DeleteControlResponse, "DELETE", "/controls/{controlId}", path_shape: "DeleteControlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deregisters an account in Audit Manager.
    #
    # **Note:**
    #
    # Before you deregister, you can use the
    # [UpdateSettings](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_UpdateSettings.html)
    # API operation to set your preferred data retention policy. By default,
    # Audit Manager retains your data. If you want to delete your data, you
    # can use the `DeregistrationPolicy` attribute to request the deletion
    # of your data.
    #
    # For more information about data retention, see [Data
    # Protection](https://docs.aws.amazon.com/audit-manager/latest/userguide/data-protection.html)
    # in the *Audit Manager User Guide*.
    rest_operation deregister_account, "DeregisterAccount", ::AWS::AuditManager::DeregisterAccountRequest, ::AWS::AuditManager::DeregisterAccountResponse, "POST", "/account/deregisterAccount",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes the specified Amazon Web Services account as a delegated
    # administrator for Audit Manager.
    #
    # When you remove a delegated administrator from your Audit Manager
    # settings, you continue to have access to the evidence that you
    # previously collected under that account. This is also the case when
    # you deregister a delegated administrator from Organizations. However,
    # Audit Manager stops collecting and attaching evidence to that
    # delegated administrator account moving forward.
    #
    # **Important:**
    #
    # Keep in mind the following cleanup task if you use evidence finder:
    #
    # Before you use your management account to remove a delegated
    # administrator, make sure that the current delegated administrator
    # account signs in to Audit Manager and disables evidence finder first.
    # Disabling evidence finder automatically deletes the event data store
    # that was created in their account when they enabled evidence finder.
    # If this task isn’t completed, the event data store remains in their
    # account. In this case, we recommend that the original delegated
    # administrator goes to CloudTrail Lake and manually [deletes the event
    # data
    # store](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-eds-disable-termination.html).
    #
    # This cleanup task is necessary to ensure that you don't end up with
    # multiple event data stores. Audit Manager ignores an unused event data
    # store after you remove or change a delegated administrator account.
    # However, the unused event data store continues to incur storage costs
    # from CloudTrail Lake if you don't delete it.
    #
    # When you deregister a delegated administrator account for Audit
    # Manager, the data for that account isn’t deleted. If you want to
    # delete resource data for a delegated administrator account, you must
    # perform that task separately before you deregister the account.
    # Either, you can do this in the Audit Manager console. Or, you can use
    # one of the delete API operations that are provided by Audit Manager.
    #
    # To delete your Audit Manager resource data, see the following
    # instructions:
    #
    # - [DeleteAssessment](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeleteAssessment.html)
    #   (see also: [Deleting an
    #   assessment](https://docs.aws.amazon.com/audit-manager/latest/userguide/delete-assessment.html)
    #   in the *Audit Manager User Guide*)
    # - [DeleteAssessmentFramework](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeleteAssessmentFramework.html)
    #   (see also: [Deleting a custom
    #   framework](https://docs.aws.amazon.com/audit-manager/latest/userguide/delete-custom-framework.html)
    #   in the *Audit Manager User Guide*)
    # - [DeleteAssessmentFrameworkShare](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeleteAssessmentFrameworkShare.html)
    #   (see also: [Deleting a share
    #   request](https://docs.aws.amazon.com/audit-manager/latest/userguide/deleting-shared-framework-requests.html)
    #   in the *Audit Manager User Guide*)
    # - [DeleteAssessmentReport](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeleteAssessmentReport.html)
    #   (see also: [Deleting an assessment
    #   report](https://docs.aws.amazon.com/audit-manager/latest/userguide/generate-assessment-report.html#delete-assessment-report-steps)
    #   in the *Audit Manager User Guide*)
    # - [DeleteControl](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeleteControl.html)
    #   (see also: [Deleting a custom
    #   control](https://docs.aws.amazon.com/audit-manager/latest/userguide/delete-controls.html)
    #   in the *Audit Manager User Guide*)
    #
    # At this time, Audit Manager doesn't provide an option to delete
    # evidence for a specific delegated administrator. Instead, when your
    # management account deregisters Audit Manager, we perform a cleanup for
    # the current delegated administrator account at the time of
    # deregistration.
    rest_operation deregister_organization_admin_account, "DeregisterOrganizationAdminAccount", ::AWS::AuditManager::DeregisterOrganizationAdminAccountRequest, ::AWS::AuditManager::DeregisterOrganizationAdminAccountResponse, "POST", "/account/deregisterOrganizationAdminAccount",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Disassociates an evidence folder from the specified assessment report
    # in Audit Manager.
    rest_operation disassociate_assessment_report_evidence_folder, "DisassociateAssessmentReportEvidenceFolder", ::AWS::AuditManager::DisassociateAssessmentReportEvidenceFolderRequest, ::AWS::AuditManager::DisassociateAssessmentReportEvidenceFolderResponse, "PUT", "/assessments/{assessmentId}/disassociateFromAssessmentReport", path_shape: "DisassociateAssessmentReportEvidenceFolderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the registration status of an account in Audit Manager.
    rest_operation get_account_status, "GetAccountStatus", ::AWS::AuditManager::GetAccountStatusRequest, ::AWS::AuditManager::GetAccountStatusResponse, "GET", "/account/status",
      errors: [InternalServerException]

    # Gets information about a specified assessment.
    rest_operation get_assessment, "GetAssessment", ::AWS::AuditManager::GetAssessmentRequest, ::AWS::AuditManager::GetAssessmentResponse, "GET", "/assessments/{assessmentId}", path_shape: "GetAssessmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets information about a specified framework.
    rest_operation get_assessment_framework, "GetAssessmentFramework", ::AWS::AuditManager::GetAssessmentFrameworkRequest, ::AWS::AuditManager::GetAssessmentFrameworkResponse, "GET", "/assessmentFrameworks/{frameworkId}", path_shape: "GetAssessmentFrameworkRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the URL of an assessment report in Audit Manager.
    rest_operation get_assessment_report_url, "GetAssessmentReportUrl", ::AWS::AuditManager::GetAssessmentReportUrlRequest, ::AWS::AuditManager::GetAssessmentReportUrlResponse, "GET", "/assessments/{assessmentId}/reports/{assessmentReportId}/url", path_shape: "GetAssessmentReportUrlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets a list of changelogs from Audit Manager.
    rest_operation get_change_logs, "GetChangeLogs", ::AWS::AuditManager::GetChangeLogsRequest, ::AWS::AuditManager::GetChangeLogsResponse, "GET", "/assessments/{assessmentId}/changelogs", path_shape: "GetChangeLogsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information about a specified control.
    rest_operation get_control, "GetControl", ::AWS::AuditManager::GetControlRequest, ::AWS::AuditManager::GetControlResponse, "GET", "/controls/{controlId}", path_shape: "GetControlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets a list of delegations from an audit owner to a delegate.
    rest_operation get_delegations, "GetDelegations", ::AWS::AuditManager::GetDelegationsRequest, ::AWS::AuditManager::GetDelegationsResponse, "GET", "/delegations",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets information about a specified evidence item.
    rest_operation get_evidence, "GetEvidence", ::AWS::AuditManager::GetEvidenceRequest, ::AWS::AuditManager::GetEvidenceResponse, "GET", "/assessments/{assessmentId}/controlSets/{controlSetId}/evidenceFolders/{evidenceFolderId}/evidence/{evidenceId}", path_shape: "GetEvidenceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets all evidence from a specified evidence folder in Audit Manager.
    rest_operation get_evidence_by_evidence_folder, "GetEvidenceByEvidenceFolder", ::AWS::AuditManager::GetEvidenceByEvidenceFolderRequest, ::AWS::AuditManager::GetEvidenceByEvidenceFolderResponse, "GET", "/assessments/{assessmentId}/controlSets/{controlSetId}/evidenceFolders/{evidenceFolderId}/evidence", path_shape: "GetEvidenceByEvidenceFolderRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates a presigned Amazon S3 URL that can be used to upload a file as
    # manual evidence. For instructions on how to use this operation, see
    # [Upload a file from your
    # browser](https://docs.aws.amazon.com/audit-manager/latest/userguide/upload-evidence.html#how-to-upload-manual-evidence-files)
    # in the *Audit Manager User Guide*.
    #
    # The following restrictions apply to this operation:
    #
    # - Maximum size of an individual evidence file: 100 MB
    # - Number of daily manual evidence uploads per control: 100
    # - Supported file formats: See [Supported file types for manual
    #   evidence](https://docs.aws.amazon.com/audit-manager/latest/userguide/upload-evidence.html#supported-manual-evidence-files)
    #   in the *Audit Manager User Guide*
    #
    # For more information about Audit Manager service restrictions, see
    # [Quotas and restrictions for Audit
    # Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/service-quotas.html).
    rest_operation get_evidence_file_upload_url, "GetEvidenceFileUploadUrl", ::AWS::AuditManager::GetEvidenceFileUploadUrlRequest, ::AWS::AuditManager::GetEvidenceFileUploadUrlResponse, "GET", "/evidenceFileUploadUrl",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets an evidence folder from a specified assessment in Audit Manager.
    rest_operation get_evidence_folder, "GetEvidenceFolder", ::AWS::AuditManager::GetEvidenceFolderRequest, ::AWS::AuditManager::GetEvidenceFolderResponse, "GET", "/assessments/{assessmentId}/controlSets/{controlSetId}/evidenceFolders/{evidenceFolderId}", path_shape: "GetEvidenceFolderRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the evidence folders from a specified assessment in Audit
    # Manager.
    rest_operation get_evidence_folders_by_assessment, "GetEvidenceFoldersByAssessment", ::AWS::AuditManager::GetEvidenceFoldersByAssessmentRequest, ::AWS::AuditManager::GetEvidenceFoldersByAssessmentResponse, "GET", "/assessments/{assessmentId}/evidenceFolders", path_shape: "GetEvidenceFoldersByAssessmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets a list of evidence folders that are associated with a specified
    # control in an Audit Manager assessment.
    rest_operation get_evidence_folders_by_assessment_control, "GetEvidenceFoldersByAssessmentControl", ::AWS::AuditManager::GetEvidenceFoldersByAssessmentControlRequest, ::AWS::AuditManager::GetEvidenceFoldersByAssessmentControlResponse, "GET", "/assessments/{assessmentId}/evidenceFolders-by-assessment-control/{controlSetId}/{controlId}", path_shape: "GetEvidenceFoldersByAssessmentControlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the latest analytics data for all your current active
    # assessments.
    rest_operation get_insights, "GetInsights", ::AWS::AuditManager::GetInsightsRequest, ::AWS::AuditManager::GetInsightsResponse, "GET", "/insights",
      errors: [AccessDeniedException, InternalServerException]

    # Gets the latest analytics data for a specific active assessment.
    rest_operation get_insights_by_assessment, "GetInsightsByAssessment", ::AWS::AuditManager::GetInsightsByAssessmentRequest, ::AWS::AuditManager::GetInsightsByAssessmentResponse, "GET", "/insights/assessments/{assessmentId}", path_shape: "GetInsightsByAssessmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the name of the delegated Amazon Web Services administrator
    # account for a specified organization.
    rest_operation get_organization_admin_account, "GetOrganizationAdminAccount", ::AWS::AuditManager::GetOrganizationAdminAccountRequest, ::AWS::AuditManager::GetOrganizationAdminAccountResponse, "GET", "/account/organizationAdminAccount",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets a list of the Amazon Web Services services from which Audit
    # Manager can collect evidence.
    #
    # Audit Manager defines which Amazon Web Services services are in scope
    # for an assessment. Audit Manager infers this scope by examining the
    # assessment’s controls and their data sources, and then mapping this
    # information to one or more of the corresponding Amazon Web Services
    # services that are in this list.
    #
    # **Note:**
    #
    # For information about why it's no longer possible to specify services
    # in scope manually, see [I can't edit the services in scope for my
    # assessment](https://docs.aws.amazon.com/audit-manager/latest/userguide/evidence-collection-issues.html#unable-to-edit-services)
    # in the *Troubleshooting* section of the Audit Manager user guide.
    rest_operation get_services_in_scope, "GetServicesInScope", ::AWS::AuditManager::GetServicesInScopeRequest, ::AWS::AuditManager::GetServicesInScopeResponse, "GET", "/services",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Gets the settings for a specified Amazon Web Services account.
    rest_operation get_settings, "GetSettings", ::AWS::AuditManager::GetSettingsRequest, ::AWS::AuditManager::GetSettingsResponse, "GET", "/settings/{attribute}", path_shape: "GetSettingsRequest",
      errors: [AccessDeniedException, InternalServerException],
      traits: {response_contains_sensitive: true}

    # Lists the latest analytics data for controls within a specific control
    # domain and a specific active assessment.
    #
    # **Note:**
    #
    # Control insights are listed only if the control belongs to the control
    # domain and assessment that was specified. Moreover, the control must
    # have collected evidence on the `lastUpdated` date of
    # `controlInsightsByAssessment`. If neither of these conditions are met,
    # no data is listed for that control.
    rest_operation list_assessment_control_insights_by_control_domain, "ListAssessmentControlInsightsByControlDomain", ::AWS::AuditManager::ListAssessmentControlInsightsByControlDomainRequest, ::AWS::AuditManager::ListAssessmentControlInsightsByControlDomainResponse, "GET", "/insights/controls-by-assessment",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of the frameworks that are available in the Audit
    # Manager framework library.
    rest_operation list_assessment_frameworks, "ListAssessmentFrameworks", ::AWS::AuditManager::ListAssessmentFrameworksRequest, ::AWS::AuditManager::ListAssessmentFrameworksResponse, "GET", "/assessmentFrameworks",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of sent or received share requests for custom
    # frameworks in Audit Manager.
    rest_operation list_assessment_framework_share_requests, "ListAssessmentFrameworkShareRequests", ::AWS::AuditManager::ListAssessmentFrameworkShareRequestsRequest, ::AWS::AuditManager::ListAssessmentFrameworkShareRequestsResponse, "GET", "/assessmentFrameworkShareRequests",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of assessment reports created in Audit Manager.
    rest_operation list_assessment_reports, "ListAssessmentReports", ::AWS::AuditManager::ListAssessmentReportsRequest, ::AWS::AuditManager::ListAssessmentReportsResponse, "GET", "/assessmentReports",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of current and past assessments from Audit Manager.
    rest_operation list_assessments, "ListAssessments", ::AWS::AuditManager::ListAssessmentsRequest, ::AWS::AuditManager::ListAssessmentsResponse, "GET", "/assessments",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the latest analytics data for control domains across all of your
    # active assessments.
    #
    # Audit Manager supports the control domains that are provided by Amazon
    # Web Services Control Catalog. For information about how to find a list
    # of available control domains, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html)
    # in the Amazon Web Services Control Catalog API Reference.
    #
    # **Note:**
    #
    # A control domain is listed only if at least one of the controls within
    # that domain collected evidence on the `lastUpdated` date of
    # `controlDomainInsights`. If this condition isn’t met, no data is
    # listed for that control domain.
    rest_operation list_control_domain_insights, "ListControlDomainInsights", ::AWS::AuditManager::ListControlDomainInsightsRequest, ::AWS::AuditManager::ListControlDomainInsightsResponse, "GET", "/insights/control-domains",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists analytics data for control domains within a specified active
    # assessment.
    #
    # Audit Manager supports the control domains that are provided by Amazon
    # Web Services Control Catalog. For information about how to find a list
    # of available control domains, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html)
    # in the Amazon Web Services Control Catalog API Reference.
    #
    # **Note:**
    #
    # A control domain is listed only if at least one of the controls within
    # that domain collected evidence on the `lastUpdated` date of
    # `controlDomainInsights`. If this condition isn’t met, no data is
    # listed for that domain.
    rest_operation list_control_domain_insights_by_assessment, "ListControlDomainInsightsByAssessment", ::AWS::AuditManager::ListControlDomainInsightsByAssessmentRequest, ::AWS::AuditManager::ListControlDomainInsightsByAssessmentResponse, "GET", "/insights/control-domains-by-assessment",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the latest analytics data for controls within a specific control
    # domain across all active assessments.
    #
    # **Note:**
    #
    # Control insights are listed only if the control belongs to the control
    # domain that was specified and the control collected evidence on the
    # `lastUpdated` date of `controlInsightsMetadata`. If neither of these
    # conditions are met, no data is listed for that control.
    rest_operation list_control_insights_by_control_domain, "ListControlInsightsByControlDomain", ::AWS::AuditManager::ListControlInsightsByControlDomainRequest, ::AWS::AuditManager::ListControlInsightsByControlDomainResponse, "GET", "/insights/controls",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of controls from Audit Manager.
    rest_operation list_controls, "ListControls", ::AWS::AuditManager::ListControlsRequest, ::AWS::AuditManager::ListControlsResponse, "GET", "/controls",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Returns a list of keywords that are pre-mapped to the specified
    # control data source.
    rest_operation list_keywords_for_data_source, "ListKeywordsForDataSource", ::AWS::AuditManager::ListKeywordsForDataSourceRequest, ::AWS::AuditManager::ListKeywordsForDataSourceResponse, "GET", "/dataSourceKeywords",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Returns a list of all Audit Manager notifications.
    rest_operation list_notifications, "ListNotifications", ::AWS::AuditManager::ListNotificationsRequest, ::AWS::AuditManager::ListNotificationsResponse, "GET", "/notifications",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of tags for the specified resource in Audit Manager.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AuditManager::ListTagsForResourceRequest, ::AWS::AuditManager::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Enables Audit Manager for the specified Amazon Web Services account.
    rest_operation register_account, "RegisterAccount", ::AWS::AuditManager::RegisterAccountRequest, ::AWS::AuditManager::RegisterAccountResponse, "POST", "/account/registerAccount",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables an Amazon Web Services account within the organization as the
    # delegated administrator for Audit Manager.
    rest_operation register_organization_admin_account, "RegisterOrganizationAdminAccount", ::AWS::AuditManager::RegisterOrganizationAdminAccountRequest, ::AWS::AuditManager::RegisterOrganizationAdminAccountResponse, "POST", "/account/registerOrganizationAdminAccount",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a share request for a custom framework in Audit Manager.
    #
    # The share request specifies a recipient and notifies them that a
    # custom framework is available. Recipients have 120 days to accept or
    # decline the request. If no action is taken, the share request expires.
    #
    # When you create a share request, Audit Manager stores a snapshot of
    # your custom framework in the US East (N. Virginia) Amazon Web Services
    # Region. Audit Manager also stores a backup of the same snapshot in the
    # US West (Oregon) Amazon Web Services Region.
    #
    # Audit Manager deletes the snapshot and the backup snapshot when one of
    # the following events occurs:
    #
    # - The sender revokes the share request.
    # - The recipient declines the share request.
    # - The recipient encounters an error and doesn't successfully accept
    #   the share request.
    # - The share request expires before the recipient responds to the
    #   request.
    #
    # When a sender [resends a share
    # request](https://docs.aws.amazon.com/audit-manager/latest/userguide/framework-sharing.html#framework-sharing-resend),
    # the snapshot is replaced with an updated version that corresponds with
    # the latest version of the custom framework.
    #
    # When a recipient accepts a share request, the snapshot is replicated
    # into their Amazon Web Services account under the Amazon Web Services
    # Region that was specified in the share request.
    #
    # **Important:**
    #
    # When you invoke the `StartAssessmentFrameworkShare` API, you are about
    # to share a custom framework with another Amazon Web Services account.
    # You may not share a custom framework that is derived from a standard
    # framework if the standard framework is designated as not eligible for
    # sharing by Amazon Web Services, unless you have obtained permission to
    # do so from the owner of the standard framework. To learn more about
    # which standard frameworks are eligible for sharing, see [Framework
    # sharing
    # eligibility](https://docs.aws.amazon.com/audit-manager/latest/userguide/share-custom-framework-concepts-and-terminology.html#eligibility)
    # in the *Audit Manager User Guide*.
    rest_operation start_assessment_framework_share, "StartAssessmentFrameworkShare", ::AWS::AuditManager::StartAssessmentFrameworkShareRequest, ::AWS::AuditManager::StartAssessmentFrameworkShareResponse, "POST", "/assessmentFrameworks/{frameworkId}/shareRequests", path_shape: "StartAssessmentFrameworkShareRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Tags the specified resource in Audit Manager.
    rest_operation tag_resource, "TagResource", ::AWS::AuditManager::TagResourceRequest, ::AWS::AuditManager::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes a tag from a resource in Audit Manager.
    rest_operation untag_resource, "UntagResource", ::AWS::AuditManager::UntagResourceRequest, ::AWS::AuditManager::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Edits an Audit Manager assessment.
    rest_operation update_assessment, "UpdateAssessment", ::AWS::AuditManager::UpdateAssessmentRequest, ::AWS::AuditManager::UpdateAssessmentResponse, "PUT", "/assessments/{assessmentId}", path_shape: "UpdateAssessmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a control within an assessment in Audit Manager.
    rest_operation update_assessment_control, "UpdateAssessmentControl", ::AWS::AuditManager::UpdateAssessmentControlRequest, ::AWS::AuditManager::UpdateAssessmentControlResponse, "PUT", "/assessments/{assessmentId}/controlSets/{controlSetId}/controls/{controlId}", path_shape: "UpdateAssessmentControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the status of a control set in an Audit Manager assessment.
    rest_operation update_assessment_control_set_status, "UpdateAssessmentControlSetStatus", ::AWS::AuditManager::UpdateAssessmentControlSetStatusRequest, ::AWS::AuditManager::UpdateAssessmentControlSetStatusResponse, "PUT", "/assessments/{assessmentId}/controlSets/{controlSetId}/status", path_shape: "UpdateAssessmentControlSetStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a custom framework in Audit Manager.
    rest_operation update_assessment_framework, "UpdateAssessmentFramework", ::AWS::AuditManager::UpdateAssessmentFrameworkRequest, ::AWS::AuditManager::UpdateAssessmentFrameworkResponse, "PUT", "/assessmentFrameworks/{frameworkId}", path_shape: "UpdateAssessmentFrameworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a share request for a custom framework in Audit Manager.
    rest_operation update_assessment_framework_share, "UpdateAssessmentFrameworkShare", ::AWS::AuditManager::UpdateAssessmentFrameworkShareRequest, ::AWS::AuditManager::UpdateAssessmentFrameworkShareResponse, "PUT", "/assessmentFrameworkShareRequests/{requestId}", path_shape: "UpdateAssessmentFrameworkShareRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the status of an assessment in Audit Manager.
    rest_operation update_assessment_status, "UpdateAssessmentStatus", ::AWS::AuditManager::UpdateAssessmentStatusRequest, ::AWS::AuditManager::UpdateAssessmentStatusResponse, "PUT", "/assessments/{assessmentId}/status", path_shape: "UpdateAssessmentStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a custom control in Audit Manager.
    rest_operation update_control, "UpdateControl", ::AWS::AuditManager::UpdateControlRequest, ::AWS::AuditManager::UpdateControlResponse, "PUT", "/controls/{controlId}", path_shape: "UpdateControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates Audit Manager settings for the current account.
    rest_operation update_settings, "UpdateSettings", ::AWS::AuditManager::UpdateSettingsRequest, ::AWS::AuditManager::UpdateSettingsResponse, "PUT", "/settings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Validates the integrity of an assessment report in Audit Manager.
    rest_operation validate_assessment_report_integrity, "ValidateAssessmentReportIntegrity", ::AWS::AuditManager::ValidateAssessmentReportIntegrityRequest, ::AWS::AuditManager::ValidateAssessmentReportIntegrityResponse, "POST", "/assessmentReports/integrity",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    def get_change_logs_pages(input : GetChangeLogsRequest) : ::Iterator(GetChangeLogsResponse)
      Paginators::GetChangeLogs.new(self, input)
    end

    define_kwargs_overload(:get_change_logs_pages, GetChangeLogsRequest, ::Iterator(GetChangeLogsResponse))

    def get_change_logs_each_item(input : GetChangeLogsRequest) : ::Iterator(ChangeLog)
      get_change_logs_pages(input).flat_map do |page|
        page.change_logs || ::Array(ChangeLog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_change_logs_each_item, GetChangeLogsRequest, ::Iterator(ChangeLog))

    def get_delegations_pages(input : GetDelegationsRequest) : ::Iterator(GetDelegationsResponse)
      Paginators::GetDelegations.new(self, input)
    end

    define_kwargs_overload(:get_delegations_pages, GetDelegationsRequest, ::Iterator(GetDelegationsResponse))

    def get_delegations_each_item(input : GetDelegationsRequest) : ::Iterator(DelegationMetadata)
      get_delegations_pages(input).flat_map do |page|
        page.delegations || ::Array(DelegationMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_delegations_each_item, GetDelegationsRequest, ::Iterator(DelegationMetadata))

    def get_evidence_by_evidence_folder_pages(input : GetEvidenceByEvidenceFolderRequest) : ::Iterator(GetEvidenceByEvidenceFolderResponse)
      Paginators::GetEvidenceByEvidenceFolder.new(self, input)
    end

    define_kwargs_overload(:get_evidence_by_evidence_folder_pages, GetEvidenceByEvidenceFolderRequest, ::Iterator(GetEvidenceByEvidenceFolderResponse))

    def get_evidence_by_evidence_folder_each_item(input : GetEvidenceByEvidenceFolderRequest) : ::Iterator(Evidence)
      get_evidence_by_evidence_folder_pages(input).flat_map do |page|
        page.evidence || ::Array(Evidence?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_evidence_by_evidence_folder_each_item, GetEvidenceByEvidenceFolderRequest, ::Iterator(Evidence))

    def get_evidence_folders_by_assessment_pages(input : GetEvidenceFoldersByAssessmentRequest) : ::Iterator(GetEvidenceFoldersByAssessmentResponse)
      Paginators::GetEvidenceFoldersByAssessment.new(self, input)
    end

    define_kwargs_overload(:get_evidence_folders_by_assessment_pages, GetEvidenceFoldersByAssessmentRequest, ::Iterator(GetEvidenceFoldersByAssessmentResponse))

    def get_evidence_folders_by_assessment_each_item(input : GetEvidenceFoldersByAssessmentRequest) : ::Iterator(AssessmentEvidenceFolder)
      get_evidence_folders_by_assessment_pages(input).flat_map do |page|
        page.evidence_folders || ::Array(AssessmentEvidenceFolder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_evidence_folders_by_assessment_each_item, GetEvidenceFoldersByAssessmentRequest, ::Iterator(AssessmentEvidenceFolder))

    def get_evidence_folders_by_assessment_control_pages(input : GetEvidenceFoldersByAssessmentControlRequest) : ::Iterator(GetEvidenceFoldersByAssessmentControlResponse)
      Paginators::GetEvidenceFoldersByAssessmentControl.new(self, input)
    end

    define_kwargs_overload(:get_evidence_folders_by_assessment_control_pages, GetEvidenceFoldersByAssessmentControlRequest, ::Iterator(GetEvidenceFoldersByAssessmentControlResponse))

    def get_evidence_folders_by_assessment_control_each_item(input : GetEvidenceFoldersByAssessmentControlRequest) : ::Iterator(AssessmentEvidenceFolder)
      get_evidence_folders_by_assessment_control_pages(input).flat_map do |page|
        page.evidence_folders || ::Array(AssessmentEvidenceFolder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_evidence_folders_by_assessment_control_each_item, GetEvidenceFoldersByAssessmentControlRequest, ::Iterator(AssessmentEvidenceFolder))

    def list_assessment_control_insights_by_control_domain_pages(input : ListAssessmentControlInsightsByControlDomainRequest) : ::Iterator(ListAssessmentControlInsightsByControlDomainResponse)
      Paginators::ListAssessmentControlInsightsByControlDomain.new(self, input)
    end

    define_kwargs_overload(:list_assessment_control_insights_by_control_domain_pages, ListAssessmentControlInsightsByControlDomainRequest, ::Iterator(ListAssessmentControlInsightsByControlDomainResponse))

    def list_assessment_control_insights_by_control_domain_each_item(input : ListAssessmentControlInsightsByControlDomainRequest) : ::Iterator(ControlInsightsMetadataByAssessmentItem)
      list_assessment_control_insights_by_control_domain_pages(input).flat_map do |page|
        page.control_insights_by_assessment || ::Array(ControlInsightsMetadataByAssessmentItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_control_insights_by_control_domain_each_item, ListAssessmentControlInsightsByControlDomainRequest, ::Iterator(ControlInsightsMetadataByAssessmentItem))

    def list_assessment_frameworks_pages(input : ListAssessmentFrameworksRequest) : ::Iterator(ListAssessmentFrameworksResponse)
      Paginators::ListAssessmentFrameworks.new(self, input)
    end

    define_kwargs_overload(:list_assessment_frameworks_pages, ListAssessmentFrameworksRequest, ::Iterator(ListAssessmentFrameworksResponse))

    def list_assessment_frameworks_each_item(input : ListAssessmentFrameworksRequest) : ::Iterator(AssessmentFrameworkMetadata)
      list_assessment_frameworks_pages(input).flat_map do |page|
        page.framework_metadata_list || ::Array(AssessmentFrameworkMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_frameworks_each_item, ListAssessmentFrameworksRequest, ::Iterator(AssessmentFrameworkMetadata))

    def list_assessment_framework_share_requests_pages(input : ListAssessmentFrameworkShareRequestsRequest) : ::Iterator(ListAssessmentFrameworkShareRequestsResponse)
      Paginators::ListAssessmentFrameworkShareRequests.new(self, input)
    end

    define_kwargs_overload(:list_assessment_framework_share_requests_pages, ListAssessmentFrameworkShareRequestsRequest, ::Iterator(ListAssessmentFrameworkShareRequestsResponse))

    def list_assessment_framework_share_requests_each_item(input : ListAssessmentFrameworkShareRequestsRequest) : ::Iterator(AssessmentFrameworkShareRequest)
      list_assessment_framework_share_requests_pages(input).flat_map do |page|
        page.assessment_framework_share_requests || ::Array(AssessmentFrameworkShareRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_framework_share_requests_each_item, ListAssessmentFrameworkShareRequestsRequest, ::Iterator(AssessmentFrameworkShareRequest))

    def list_assessment_reports_pages(input : ListAssessmentReportsRequest) : ::Iterator(ListAssessmentReportsResponse)
      Paginators::ListAssessmentReports.new(self, input)
    end

    define_kwargs_overload(:list_assessment_reports_pages, ListAssessmentReportsRequest, ::Iterator(ListAssessmentReportsResponse))

    def list_assessment_reports_each_item(input : ListAssessmentReportsRequest) : ::Iterator(AssessmentReportMetadata)
      list_assessment_reports_pages(input).flat_map do |page|
        page.assessment_reports || ::Array(AssessmentReportMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessment_reports_each_item, ListAssessmentReportsRequest, ::Iterator(AssessmentReportMetadata))

    def list_assessments_pages(input : ListAssessmentsRequest) : ::Iterator(ListAssessmentsResponse)
      Paginators::ListAssessments.new(self, input)
    end

    define_kwargs_overload(:list_assessments_pages, ListAssessmentsRequest, ::Iterator(ListAssessmentsResponse))

    def list_assessments_each_item(input : ListAssessmentsRequest) : ::Iterator(AssessmentMetadataItem)
      list_assessments_pages(input).flat_map do |page|
        page.assessment_metadata || ::Array(AssessmentMetadataItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessments_each_item, ListAssessmentsRequest, ::Iterator(AssessmentMetadataItem))

    def list_control_domain_insights_pages(input : ListControlDomainInsightsRequest) : ::Iterator(ListControlDomainInsightsResponse)
      Paginators::ListControlDomainInsights.new(self, input)
    end

    define_kwargs_overload(:list_control_domain_insights_pages, ListControlDomainInsightsRequest, ::Iterator(ListControlDomainInsightsResponse))

    def list_control_domain_insights_each_item(input : ListControlDomainInsightsRequest) : ::Iterator(ControlDomainInsights)
      list_control_domain_insights_pages(input).flat_map do |page|
        page.control_domain_insights || ::Array(ControlDomainInsights?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_domain_insights_each_item, ListControlDomainInsightsRequest, ::Iterator(ControlDomainInsights))

    def list_control_domain_insights_by_assessment_pages(input : ListControlDomainInsightsByAssessmentRequest) : ::Iterator(ListControlDomainInsightsByAssessmentResponse)
      Paginators::ListControlDomainInsightsByAssessment.new(self, input)
    end

    define_kwargs_overload(:list_control_domain_insights_by_assessment_pages, ListControlDomainInsightsByAssessmentRequest, ::Iterator(ListControlDomainInsightsByAssessmentResponse))

    def list_control_domain_insights_by_assessment_each_item(input : ListControlDomainInsightsByAssessmentRequest) : ::Iterator(ControlDomainInsights)
      list_control_domain_insights_by_assessment_pages(input).flat_map do |page|
        page.control_domain_insights || ::Array(ControlDomainInsights?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_domain_insights_by_assessment_each_item, ListControlDomainInsightsByAssessmentRequest, ::Iterator(ControlDomainInsights))

    def list_control_insights_by_control_domain_pages(input : ListControlInsightsByControlDomainRequest) : ::Iterator(ListControlInsightsByControlDomainResponse)
      Paginators::ListControlInsightsByControlDomain.new(self, input)
    end

    define_kwargs_overload(:list_control_insights_by_control_domain_pages, ListControlInsightsByControlDomainRequest, ::Iterator(ListControlInsightsByControlDomainResponse))

    def list_control_insights_by_control_domain_each_item(input : ListControlInsightsByControlDomainRequest) : ::Iterator(ControlInsightsMetadataItem)
      list_control_insights_by_control_domain_pages(input).flat_map do |page|
        page.control_insights_metadata || ::Array(ControlInsightsMetadataItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_insights_by_control_domain_each_item, ListControlInsightsByControlDomainRequest, ::Iterator(ControlInsightsMetadataItem))

    def list_controls_pages(input : ListControlsRequest) : ::Iterator(ListControlsResponse)
      Paginators::ListControls.new(self, input)
    end

    define_kwargs_overload(:list_controls_pages, ListControlsRequest, ::Iterator(ListControlsResponse))

    def list_controls_each_item(input : ListControlsRequest) : ::Iterator(ControlMetadata)
      list_controls_pages(input).flat_map do |page|
        page.control_metadata_list || ::Array(ControlMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_controls_each_item, ListControlsRequest, ::Iterator(ControlMetadata))

    def list_keywords_for_data_source_pages(input : ListKeywordsForDataSourceRequest) : ::Iterator(ListKeywordsForDataSourceResponse)
      Paginators::ListKeywordsForDataSource.new(self, input)
    end

    define_kwargs_overload(:list_keywords_for_data_source_pages, ListKeywordsForDataSourceRequest, ::Iterator(ListKeywordsForDataSourceResponse))

    def list_keywords_for_data_source_each_item(input : ListKeywordsForDataSourceRequest) : ::Iterator(::String)
      list_keywords_for_data_source_pages(input).flat_map do |page|
        page.keywords || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_keywords_for_data_source_each_item, ListKeywordsForDataSourceRequest, ::Iterator(::String))

    def list_notifications_pages(input : ListNotificationsRequest) : ::Iterator(ListNotificationsResponse)
      Paginators::ListNotifications.new(self, input)
    end

    define_kwargs_overload(:list_notifications_pages, ListNotificationsRequest, ::Iterator(ListNotificationsResponse))

    def list_notifications_each_item(input : ListNotificationsRequest) : ::Iterator(Notification)
      list_notifications_pages(input).flat_map do |page|
        page.notifications || ::Array(Notification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notifications_each_item, ListNotificationsRequest, ::Iterator(Notification))
    OPERATIONS = {
      {name: :associate_assessment_report_evidence_folder, input: AssociateAssessmentReportEvidenceFolderRequest, output: AssociateAssessmentReportEvidenceFolderResponse, kind: :request},
      {name: :batch_associate_assessment_report_evidence, input: BatchAssociateAssessmentReportEvidenceRequest, output: BatchAssociateAssessmentReportEvidenceResponse, kind: :request},
      {name: :batch_create_delegation_by_assessment, input: BatchCreateDelegationByAssessmentRequest, output: BatchCreateDelegationByAssessmentResponse, kind: :request},
      {name: :batch_delete_delegation_by_assessment, input: BatchDeleteDelegationByAssessmentRequest, output: BatchDeleteDelegationByAssessmentResponse, kind: :request},
      {name: :batch_disassociate_assessment_report_evidence, input: BatchDisassociateAssessmentReportEvidenceRequest, output: BatchDisassociateAssessmentReportEvidenceResponse, kind: :request},
      {name: :batch_import_evidence_to_assessment_control, input: BatchImportEvidenceToAssessmentControlRequest, output: BatchImportEvidenceToAssessmentControlResponse, kind: :request},
      {name: :create_assessment, input: CreateAssessmentRequest, output: CreateAssessmentResponse, kind: :request},
      {name: :create_assessment_framework, input: CreateAssessmentFrameworkRequest, output: CreateAssessmentFrameworkResponse, kind: :request},
      {name: :create_assessment_report, input: CreateAssessmentReportRequest, output: CreateAssessmentReportResponse, kind: :request},
      {name: :create_control, input: CreateControlRequest, output: CreateControlResponse, kind: :request},
      {name: :delete_assessment, input: DeleteAssessmentRequest, output: DeleteAssessmentResponse, kind: :request},
      {name: :delete_assessment_framework, input: DeleteAssessmentFrameworkRequest, output: DeleteAssessmentFrameworkResponse, kind: :request},
      {name: :delete_assessment_framework_share, input: DeleteAssessmentFrameworkShareRequest, output: DeleteAssessmentFrameworkShareResponse, kind: :request},
      {name: :delete_assessment_report, input: DeleteAssessmentReportRequest, output: DeleteAssessmentReportResponse, kind: :request},
      {name: :delete_control, input: DeleteControlRequest, output: DeleteControlResponse, kind: :request},
      {name: :deregister_account, input: DeregisterAccountRequest, output: DeregisterAccountResponse, kind: :request},
      {name: :deregister_organization_admin_account, input: DeregisterOrganizationAdminAccountRequest, output: DeregisterOrganizationAdminAccountResponse, kind: :request},
      {name: :disassociate_assessment_report_evidence_folder, input: DisassociateAssessmentReportEvidenceFolderRequest, output: DisassociateAssessmentReportEvidenceFolderResponse, kind: :request},
      {name: :get_account_status, input: GetAccountStatusRequest, output: GetAccountStatusResponse, kind: :request},
      {name: :get_assessment, input: GetAssessmentRequest, output: GetAssessmentResponse, kind: :request},
      {name: :get_assessment_framework, input: GetAssessmentFrameworkRequest, output: GetAssessmentFrameworkResponse, kind: :request},
      {name: :get_assessment_report_url, input: GetAssessmentReportUrlRequest, output: GetAssessmentReportUrlResponse, kind: :request},
      {name: :get_change_logs, input: GetChangeLogsRequest, output: GetChangeLogsResponse, kind: :request},
      {name: :get_control, input: GetControlRequest, output: GetControlResponse, kind: :request},
      {name: :get_delegations, input: GetDelegationsRequest, output: GetDelegationsResponse, kind: :request},
      {name: :get_evidence, input: GetEvidenceRequest, output: GetEvidenceResponse, kind: :request},
      {name: :get_evidence_by_evidence_folder, input: GetEvidenceByEvidenceFolderRequest, output: GetEvidenceByEvidenceFolderResponse, kind: :request},
      {name: :get_evidence_file_upload_url, input: GetEvidenceFileUploadUrlRequest, output: GetEvidenceFileUploadUrlResponse, kind: :request},
      {name: :get_evidence_folder, input: GetEvidenceFolderRequest, output: GetEvidenceFolderResponse, kind: :request},
      {name: :get_evidence_folders_by_assessment, input: GetEvidenceFoldersByAssessmentRequest, output: GetEvidenceFoldersByAssessmentResponse, kind: :request},
      {name: :get_evidence_folders_by_assessment_control, input: GetEvidenceFoldersByAssessmentControlRequest, output: GetEvidenceFoldersByAssessmentControlResponse, kind: :request},
      {name: :get_insights, input: GetInsightsRequest, output: GetInsightsResponse, kind: :request},
      {name: :get_insights_by_assessment, input: GetInsightsByAssessmentRequest, output: GetInsightsByAssessmentResponse, kind: :request},
      {name: :get_organization_admin_account, input: GetOrganizationAdminAccountRequest, output: GetOrganizationAdminAccountResponse, kind: :request},
      {name: :get_services_in_scope, input: GetServicesInScopeRequest, output: GetServicesInScopeResponse, kind: :request},
      {name: :get_settings, input: GetSettingsRequest, output: GetSettingsResponse, kind: :request},
      {name: :list_assessment_control_insights_by_control_domain, input: ListAssessmentControlInsightsByControlDomainRequest, output: ListAssessmentControlInsightsByControlDomainResponse, kind: :request},
      {name: :list_assessment_frameworks, input: ListAssessmentFrameworksRequest, output: ListAssessmentFrameworksResponse, kind: :request},
      {name: :list_assessment_framework_share_requests, input: ListAssessmentFrameworkShareRequestsRequest, output: ListAssessmentFrameworkShareRequestsResponse, kind: :request},
      {name: :list_assessment_reports, input: ListAssessmentReportsRequest, output: ListAssessmentReportsResponse, kind: :request},
      {name: :list_assessments, input: ListAssessmentsRequest, output: ListAssessmentsResponse, kind: :request},
      {name: :list_control_domain_insights, input: ListControlDomainInsightsRequest, output: ListControlDomainInsightsResponse, kind: :request},
      {name: :list_control_domain_insights_by_assessment, input: ListControlDomainInsightsByAssessmentRequest, output: ListControlDomainInsightsByAssessmentResponse, kind: :request},
      {name: :list_control_insights_by_control_domain, input: ListControlInsightsByControlDomainRequest, output: ListControlInsightsByControlDomainResponse, kind: :request},
      {name: :list_controls, input: ListControlsRequest, output: ListControlsResponse, kind: :request},
      {name: :list_keywords_for_data_source, input: ListKeywordsForDataSourceRequest, output: ListKeywordsForDataSourceResponse, kind: :request},
      {name: :list_notifications, input: ListNotificationsRequest, output: ListNotificationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_account, input: RegisterAccountRequest, output: RegisterAccountResponse, kind: :request},
      {name: :register_organization_admin_account, input: RegisterOrganizationAdminAccountRequest, output: RegisterOrganizationAdminAccountResponse, kind: :request},
      {name: :start_assessment_framework_share, input: StartAssessmentFrameworkShareRequest, output: StartAssessmentFrameworkShareResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_assessment, input: UpdateAssessmentRequest, output: UpdateAssessmentResponse, kind: :request},
      {name: :update_assessment_control, input: UpdateAssessmentControlRequest, output: UpdateAssessmentControlResponse, kind: :request},
      {name: :update_assessment_control_set_status, input: UpdateAssessmentControlSetStatusRequest, output: UpdateAssessmentControlSetStatusResponse, kind: :request},
      {name: :update_assessment_framework, input: UpdateAssessmentFrameworkRequest, output: UpdateAssessmentFrameworkResponse, kind: :request},
      {name: :update_assessment_framework_share, input: UpdateAssessmentFrameworkShareRequest, output: UpdateAssessmentFrameworkShareResponse, kind: :request},
      {name: :update_assessment_status, input: UpdateAssessmentStatusRequest, output: UpdateAssessmentStatusResponse, kind: :request},
      {name: :update_control, input: UpdateControlRequest, output: UpdateControlResponse, kind: :request},
      {name: :update_settings, input: UpdateSettingsRequest, output: UpdateSettingsResponse, kind: :request},
      {name: :validate_assessment_report_integrity, input: ValidateAssessmentReportIntegrityRequest, output: ValidateAssessmentReportIntegrityResponse, kind: :request},
    }
  end
end
