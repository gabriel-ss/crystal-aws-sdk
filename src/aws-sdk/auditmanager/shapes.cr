require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AuditManager
  # The wrapper of Amazon Web Services account details, such as account ID
  # or email address.
  class AWSAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Amazon Web Services account.
    member id : ::String, "id"

    # The email address that's associated with the Amazon Web Services
    # account.
    member email_address : ::String, "emailAddress"

    # The name of the Amazon Web Services account.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # An Amazon Web Services service such as Amazon S3 or CloudTrail.
  #
  # For an example of how to find an Amazon Web Services service name and
  # how to define it in your assessment scope, see the following:
  #
  # - [Finding an Amazon Web Services service name to use in your assessment
  #   scope](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_GetServicesInScope.html#API_GetServicesInScope_Example_2)
  # - [Defining an Amazon Web Services service name in your assessment
  #   scope](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_GetServicesInScope.html#API_GetServicesInScope_Example_3)
  class AWSService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon Web Services service.
    member service_name : ::String, "serviceName"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Your account isn't registered with Audit Manager. Check the delegated
  # administrator setup on the Audit Manager settings page, and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::AccountStatus, AccountStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {PendingActivation, "PENDING_ACTIVATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ActionEnum, ActionEnum,
    {Create, "CREATE", ""},
    {UpdateMetadata, "UPDATE_METADATA", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Delete, "DELETE", ""},
    {UnderReview, "UNDER_REVIEW", ""},
    {Reviewed, "REVIEWED", ""},
    {ImportEvidence, "IMPORT_EVIDENCE", ""},
  )

  # An entity that defines the scope of audit evidence collected by Audit
  # Manager. An Audit Manager assessment is an implementation of an Audit
  # Manager framework.
  class Assessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the assessment.
    member arn : ::String, "arn"

    # The Amazon Web Services account that's associated with the assessment.
    member aws_account : AWS::AuditManager::AWSAccount, "awsAccount"

    # The metadata for the assessment.
    member metadata : AWS::AuditManager::AssessmentMetadata, "metadata"

    # The framework that the assessment was created from.
    member framework : AWS::AuditManager::AssessmentFramework, "framework"

    # The tags that are associated with the assessment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", aws_account="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", framework="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The control entity that represents a standard control or a custom
  # control in an Audit Manager assessment.
  class AssessmentControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the control.
    member id : ::String, "id"

    # The name of the control.
    member name : ::String, "name"

    # **Deprecated since 2025-05-19.** This data type will be deprecated on
    # May 19, 2025. To view the assessment control description, use
    # GetControl.
    #
    # The description of the control.
    member description : ::String, "description"

    # The status of the control.
    member status : (AWS::AuditManager::ControlStatus | ::String), "status", converter: AWS::AuditManager::Converters::ControlStatus

    # The response of the control.
    member response : (AWS::AuditManager::ControlResponse | ::String), "response", converter: AWS::AuditManager::Converters::ControlResponse

    # The list of comments that's attached to the control.
    member comments : ::Array(AWS::AuditManager::ControlComment), "comments"

    # The list of data sources for the evidence.
    member evidence_sources : ::Array(::String), "evidenceSources"

    # The amount of evidence that's collected for the control.
    member evidence_count : ::Int32, "evidenceCount", default: 0

    # The amount of evidence in the assessment report.
    member assessment_report_evidence_count : ::Int32, "assessmentReportEvidenceCount", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", response="
      @response.inspect(io)
      io << ", comments="
      io << "[REDACTED]"
      io << ", evidence_sources="
      @evidence_sources.inspect(io)
      io << ", evidence_count="
      @evidence_count.inspect(io)
      io << ", assessment_report_evidence_count="
      @assessment_report_evidence_count.inspect(io)
      io << ">"
    end
  end

  # Represents a set of controls in an Audit Manager assessment.
  class AssessmentControlSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the control set in the assessment. This is the
    # control set name in a plain string format.
    member id : ::String, "id"

    # The description for the control set.
    member description : ::String, "description"

    # The current status of the control set.
    member status : (AWS::AuditManager::ControlSetStatus | ::String), "status", converter: AWS::AuditManager::Converters::ControlSetStatus

    # The roles that are associated with the control set.
    member roles : ::Array(AWS::AuditManager::Role), "roles"

    # The list of controls that's contained with the control set.
    member controls : ::Array(AWS::AuditManager::AssessmentControl), "controls"

    # The delegations that are associated with the control set.
    member delegations : ::Array(AWS::AuditManager::Delegation), "delegations"

    # The total number of evidence objects that are retrieved automatically
    # for the control set.
    member system_evidence_count : ::Int32, "systemEvidenceCount", default: 0

    # The total number of evidence objects that are uploaded manually to the
    # control set.
    member manual_evidence_count : ::Int32, "manualEvidenceCount", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", roles="
      io << "[REDACTED]"
      io << ", controls="
      io << "[REDACTED]"
      io << ", delegations="
      io << "[REDACTED]"
      io << ", system_evidence_count="
      @system_evidence_count.inspect(io)
      io << ", manual_evidence_count="
      @manual_evidence_count.inspect(io)
      io << ">"
    end
  end

  # The folder where Audit Manager stores evidence for an assessment.
  class AssessmentEvidenceFolder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the evidence folder.
    member name : ::String, "name"

    # The date when the first evidence was added to the evidence folder.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter

    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId"

    # The identifier for the control set.
    member control_set_id : ::String, "controlSetId"

    # The unique identifier for the control.
    member control_id : ::String, "controlId"

    # The identifier for the folder that the evidence is stored in.
    member id : ::String, "id"

    # The Amazon Web Services service that the evidence was collected from.
    member data_source : ::String, "dataSource"

    # The name of the user who created the evidence folder.
    member author : ::String, "author"

    # The total amount of evidence in the evidence folder.
    member total_evidence : ::Int32, "totalEvidence", default: 0

    # The total count of evidence that's included in the assessment report.
    member assessment_report_selection_count : ::Int32, "assessmentReportSelectionCount", default: 0

    # The name of the control.
    member control_name : ::String, "controlName"

    # The amount of evidence that's included in the evidence folder.
    member evidence_resources_included_count : ::Int32, "evidenceResourcesIncludedCount", default: 0

    # The number of evidence that falls under the configuration data
    # category. This evidence is collected from configuration snapshots of
    # other Amazon Web Services services such as Amazon EC2, Amazon S3, or
    # IAM.
    member evidence_by_type_configuration_data_count : ::Int32, "evidenceByTypeConfigurationDataCount", default: 0

    # The number of evidence that falls under the manual category. This
    # evidence is imported manually.
    member evidence_by_type_manual_count : ::Int32, "evidenceByTypeManualCount", default: 0

    # The number of evidence that falls under the compliance check category.
    # This evidence is collected from Config or Security Hub CSPM.
    member evidence_by_type_compliance_check_count : ::Int32, "evidenceByTypeComplianceCheckCount", default: 0

    # The total number of issues that were reported directly from Security
    # Hub CSPM, Config, or both.
    member evidence_by_type_compliance_check_issues_count : ::Int32, "evidenceByTypeComplianceCheckIssuesCount", default: 0

    # The number of evidence that falls under the user activity category.
    # This evidence is collected from CloudTrail logs.
    member evidence_by_type_user_activity_count : ::Int32, "evidenceByTypeUserActivityCount", default: 0

    # The total number of Amazon Web Services resources that were assessed
    # to generate the evidence.
    member evidence_aws_service_source_count : ::Int32, "evidenceAwsServiceSourceCount", default: 0

    define_shape_methods
  end

  # The file used to structure and automate Audit Manager assessments for a
  # given compliance standard.
  class AssessmentFramework
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the framework.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the framework.
    member arn : ::String, "arn"

    member metadata : AWS::AuditManager::FrameworkMetadata, "metadata"

    # The control sets that are associated with the framework.
    member control_sets : ::Array(AWS::AuditManager::AssessmentControlSet), "controlSets"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", arn="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", control_sets="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The metadata that's associated with a standard framework or a custom
  # framework.
  class AssessmentFrameworkMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the framework.
    member arn : ::String, "arn"

    # The unique identifier for the framework.
    member id : ::String, "id"

    # The framework type, such as a standard framework or a custom
    # framework.
    member type_ : (AWS::AuditManager::FrameworkType | ::String), "type", converter: AWS::AuditManager::Converters::FrameworkType

    # The name of the framework.
    member name : ::String, "name"

    # The description of the framework.
    member description : ::String, "description"

    # The logo that's associated with the framework.
    member logo : ::String, "logo"

    # The compliance type that the new custom framework supports, such as
    # CIS or HIPAA.
    member compliance_type : ::String, "complianceType"

    # The number of controls that are associated with the framework.
    member controls_count : ::Int32, "controlsCount", default: 0

    # The number of control sets that are associated with the framework.
    member control_sets_count : ::Int32, "controlSetsCount", default: 0

    # The time when the framework was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the framework was most recently updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", logo="
      @logo.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", controls_count="
      @controls_count.inspect(io)
      io << ", control_sets_count="
      @control_sets_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ">"
    end
  end

  # Represents a share request for a custom framework in Audit Manager.
  class AssessmentFrameworkShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the share request.
    member id : ::String, "id"

    # The unique identifier for the shared custom framework.
    member framework_id : ::String, "frameworkId"

    # The name of the custom framework that the share request is for.
    member framework_name : ::String, "frameworkName"

    # The description of the shared custom framework.
    member framework_description : ::String, "frameworkDescription"

    # The status of the share request.
    member status : (AWS::AuditManager::ShareRequestStatus | ::String), "status", converter: AWS::AuditManager::Converters::ShareRequestStatus

    # The Amazon Web Services account of the sender.
    member source_account : ::String, "sourceAccount"

    # The Amazon Web Services account of the recipient.
    member destination_account : ::String, "destinationAccount"

    # The Amazon Web Services Region of the recipient.
    member destination_region : ::String, "destinationRegion"

    # The time when the share request expires.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the share request was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies when the share request was last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # An optional comment from the sender about the share request.
    member comment : ::String, "comment"

    # The number of standard controls that are part of the shared custom
    # framework.
    member standard_controls_count : ::Int32, "standardControlsCount"

    # The number of custom controls that are part of the shared custom
    # framework.
    member custom_controls_count : ::Int32, "customControlsCount"

    # The compliance type that the shared custom framework supports, such as
    # CIS or HIPAA.
    member compliance_type : ::String, "complianceType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", framework_id="
      @framework_id.inspect(io)
      io << ", framework_name="
      @framework_name.inspect(io)
      io << ", framework_description="
      @framework_description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", source_account="
      @source_account.inspect(io)
      io << ", destination_account="
      @destination_account.inspect(io)
      io << ", destination_region="
      @destination_region.inspect(io)
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated="
      @last_updated.inspect(io)
      io << ", comment="
      @comment.inspect(io)
      io << ", standard_controls_count="
      @standard_controls_count.inspect(io)
      io << ", custom_controls_count="
      @custom_controls_count.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The metadata that's associated with the specified assessment.
  class AssessmentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the assessment.
    member name : ::String, "name"

    # The unique identifier for the assessment.
    member id : ::String, "id"

    # The description of the assessment.
    member description : ::String, "description"

    # The name of the compliance standard that's related to the assessment,
    # such as PCI-DSS.
    member compliance_type : ::String, "complianceType"

    # The overall status of the assessment.
    member status : (AWS::AuditManager::AssessmentStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentStatus

    # The destination that evidence reports are stored in for the
    # assessment.
    member assessment_reports_destination : AWS::AuditManager::AssessmentReportsDestination, "assessmentReportsDestination"

    # The wrapper of Amazon Web Services accounts and services that are in
    # scope for the assessment.
    member scope : AWS::AuditManager::Scope, "scope"

    # The roles that are associated with the assessment.
    member roles : ::Array(AWS::AuditManager::Role), "roles"

    # The delegations that are associated with the assessment.
    member delegations : ::Array(AWS::AuditManager::Delegation), "delegations"

    # Specifies when the assessment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent update.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", assessment_reports_destination="
      io << "[REDACTED]"
      io << ", scope="
      io << "[REDACTED]"
      io << ", roles="
      io << "[REDACTED]"
      io << ", delegations="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated="
      @last_updated.inspect(io)
      io << ">"
    end
  end

  # A metadata object that's associated with an assessment in Audit Manager.
  class AssessmentMetadataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the assessment.
    member name : ::String, "name"

    # The unique identifier for the assessment.
    member id : ::String, "id"

    # The name of the compliance standard that's related to the assessment,
    # such as PCI-DSS.
    member compliance_type : ::String, "complianceType"

    # The current status of the assessment.
    member status : (AWS::AuditManager::AssessmentStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentStatus

    # The roles that are associated with the assessment.
    member roles : ::Array(AWS::AuditManager::Role), "roles"

    # The delegations that are associated with the assessment.
    member delegations : ::Array(AWS::AuditManager::Delegation), "delegations"

    # Specifies when the assessment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent update.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", roles="
      io << "[REDACTED]"
      io << ", delegations="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_updated="
      @last_updated.inspect(io)
      io << ">"
    end
  end

  # A finalized document that's generated from an Audit Manager assessment.
  # These reports summarize the relevant evidence that was collected for
  # your audit, and link to the relevant evidence folders. These evidence
  # folders are named and organized according to the controls that are
  # specified in your assessment.
  class AssessmentReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the assessment report.
    member id : ::String, "id"

    # The name that's given to the assessment report.
    member name : ::String, "name"

    # The description of the specified assessment report.
    member description : ::String, "description"

    # The identifier for the specified Amazon Web Services account.
    member aws_account_id : ::String, "awsAccountId"

    # The identifier for the specified assessment.
    member assessment_id : ::String, "assessmentId"

    # The name of the associated assessment.
    member assessment_name : ::String, "assessmentName"

    # The name of the user who created the assessment report.
    member author : ::String, "author"

    # The current status of the specified assessment report.
    member status : (AWS::AuditManager::AssessmentReportStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentReportStatus

    # Specifies when the assessment report was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", aws_account_id="
      @aws_account_id.inspect(io)
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", author="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::AssessmentReportDestinationType, AssessmentReportDestinationType,
    {S3, "S3", ""},
  )

  # An error entity for assessment report evidence errors. This is used to
  # provide more meaningful errors than a simple string message.
  class AssessmentReportEvidenceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the evidence.
    member evidence_id : ::String, "evidenceId"

    # The error code that was returned.
    member error_code : ::String, "errorCode"

    # The error message that was returned.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The metadata objects that are associated with the specified assessment
  # report.
  class AssessmentReportMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the assessment report.
    member id : ::String, "id"

    # The name of the assessment report.
    member name : ::String, "name"

    # The description of the assessment report.
    member description : ::String, "description"

    # The unique identifier for the associated assessment.
    member assessment_id : ::String, "assessmentId"

    # The name of the associated assessment.
    member assessment_name : ::String, "assessmentName"

    # The name of the user who created the assessment report.
    member author : ::String, "author"

    # The current status of the assessment report.
    member status : (AWS::AuditManager::AssessmentReportStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentReportStatus

    # Specifies when the assessment report was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", author="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::AssessmentReportStatus, AssessmentReportStatus,
    {Complete, "COMPLETE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # The location where Audit Manager saves assessment reports for the given
  # assessment.
  class AssessmentReportsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination type, such as Amazon S3.
    member destination_type : (AWS::AuditManager::AssessmentReportDestinationType | ::String), "destinationType", converter: AWS::AuditManager::Converters::AssessmentReportDestinationType

    # The destination bucket where Audit Manager stores assessment reports.
    member destination : ::String, "destination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_type="
      io << "[REDACTED]"
      io << ", destination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::AssessmentStatus, AssessmentStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  class AssociateAssessmentReportEvidenceFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", required: true

    define_shape_methods
  end

  class AssociateAssessmentReportEvidenceFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class BatchAssociateAssessmentReportEvidenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", required: true

    # **Required.**
    # The list of evidence identifiers.
    member evidence_ids : ::Array(::String), "evidenceIds", required: true

    define_shape_methods
  end

  class BatchAssociateAssessmentReportEvidenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of evidence identifiers.
    member evidence_ids : ::Array(::String), "evidenceIds"

    # A list of errors that the `BatchAssociateAssessmentReportEvidence` API
    # returned.
    member errors : ::Array(AWS::AuditManager::AssessmentReportEvidenceError), "errors"

    define_shape_methods
  end

  # An error entity for the `BatchCreateDelegationByAssessment` API. This is
  # used to provide more meaningful errors than a simple string message.
  class BatchCreateDelegationByAssessmentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API request to batch create delegations in Audit Manager.
    member create_delegation_request : AWS::AuditManager::CreateDelegationRequest, "createDelegationRequest"

    # The error code that the `BatchCreateDelegationByAssessment` API
    # returned.
    member error_code : ::String, "errorCode"

    # The error message that the `BatchCreateDelegationByAssessment` API
    # returned.
    member error_message : ::String, "errorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_delegation_request="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  class BatchCreateDelegationByAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API request to batch create delegations in Audit Manager.
    member create_delegation_requests : ::Array(AWS::AuditManager::CreateDelegationRequest), "createDelegationRequests", required: true

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_delegation_requests="
      io << "[REDACTED]"
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ">"
    end
  end

  class BatchCreateDelegationByAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The delegations that are associated with the assessment.
    member delegations : ::Array(AWS::AuditManager::Delegation), "delegations"

    # A list of errors that the `BatchCreateDelegationByAssessment` API
    # returned.
    member errors : ::Array(AWS::AuditManager::BatchCreateDelegationByAssessmentError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegations="
      io << "[REDACTED]"
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An error entity for the `BatchDeleteDelegationByAssessment` API. This is
  # used to provide more meaningful errors than a simple string message.
  class BatchDeleteDelegationByAssessmentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the delegation.
    member delegation_id : ::String, "delegationId"

    # The error code that the `BatchDeleteDelegationByAssessment` API
    # returned.
    member error_code : ::String, "errorCode"

    # The error message that the `BatchDeleteDelegationByAssessment` API
    # returned.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class BatchDeleteDelegationByAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifiers for the delegations.
    member delegation_ids : ::Array(::String), "delegationIds", required: true

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods
  end

  class BatchDeleteDelegationByAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of errors that the `BatchDeleteDelegationByAssessment` API
    # returned.
    member errors : ::Array(AWS::AuditManager::BatchDeleteDelegationByAssessmentError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDisassociateAssessmentReportEvidenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", required: true

    # **Required.**
    # The list of evidence identifiers.
    member evidence_ids : ::Array(::String), "evidenceIds", required: true

    define_shape_methods
  end

  class BatchDisassociateAssessmentReportEvidenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the evidence.
    member evidence_ids : ::Array(::String), "evidenceIds"

    # A list of errors that the `BatchDisassociateAssessmentReportEvidence`
    # API returned.
    member errors : ::Array(AWS::AuditManager::AssessmentReportEvidenceError), "errors"

    define_shape_methods
  end

  # An error entity for the `BatchImportEvidenceToAssessmentControl` API.
  # This is used to provide more meaningful errors than a simple string
  # message.
  class BatchImportEvidenceToAssessmentControlError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Manual evidence that can't be collected automatically by Audit
    # Manager.
    member manual_evidence : AWS::AuditManager::ManualEvidence, "manualEvidence"

    # The error code that the `BatchImportEvidenceToAssessmentControl` API
    # returned.
    member error_code : ::String, "errorCode"

    # The error message that the `BatchImportEvidenceToAssessmentControl`
    # API returned.
    member error_message : ::String, "errorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " manual_evidence="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  class BatchImportEvidenceToAssessmentControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    # **Required.**
    # The list of manual evidence objects.
    member manual_evidence : ::Array(AWS::AuditManager::ManualEvidence), "manualEvidence", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_id="
      @assessment_id.inspect(io)
      io << ", control_set_id="
      @control_set_id.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", manual_evidence="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchImportEvidenceToAssessmentControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of errors that the `BatchImportEvidenceToAssessmentControl` API
    # returned.
    member errors : ::Array(AWS::AuditManager::BatchImportEvidenceToAssessmentControlError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The record of a change within Audit Manager. For example, this could be
  # the status change of an assessment or the delegation of a control set.
  class ChangeLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The object that was changed, such as an assessment, control, or
    # control set.
    member object_type : (AWS::AuditManager::ObjectTypeEnum | ::String), "objectType", converter: AWS::AuditManager::Converters::ObjectTypeEnum

    # The name of the object that changed. This could be the name of an
    # assessment, control, or control set.
    member object_name : ::String, "objectName"

    # The action that was performed.
    member action : (AWS::AuditManager::ActionEnum | ::String), "action", converter: AWS::AuditManager::Converters::ActionEnum

    # The time when the action was performed and the changelog record was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The user or role that performed the action.
    member created_by : ::String, "createdBy"

    define_shape_methods
  end

  # A control in Audit Manager.
  class Control
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the control.
    member arn : ::String, "arn"

    # The unique identifier for the control.
    member id : ::String, "id"

    # Specifies whether the control is a standard control or a custom
    # control.
    member type_ : (AWS::AuditManager::ControlType | ::String), "type", converter: AWS::AuditManager::Converters::ControlType

    # The name of the control.
    member name : ::String, "name"

    # The description of the control.
    member description : ::String, "description"

    # The steps that you should follow to determine if the control has been
    # satisfied.
    member testing_information : ::String, "testingInformation"

    # The title of the action plan for remediating the control.
    member action_plan_title : ::String, "actionPlanTitle"

    # The recommended actions to carry out if the control isn't fulfilled.
    member action_plan_instructions : ::String, "actionPlanInstructions"

    # The data source types that determine where Audit Manager collects
    # evidence from for the control.
    member control_sources : ::String, "controlSources"

    # The data mapping sources for the control.
    member control_mapping_sources : ::Array(AWS::AuditManager::ControlMappingSource), "controlMappingSources"

    # The time when the control was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the control was most recently updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The user or role that created the control.
    member created_by : ::String, "createdBy"

    # The user or role that most recently updated the control.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The tags associated with the control.
    member tags : ::Hash(::String, ::String), "tags"

    # The state of the control. The `END_OF_SUPPORT` state is applicable to
    # standard controls only. This state indicates that the standard control
    # can still be used to collect evidence, but Audit Manager is no longer
    # updating or maintaining that control.
    member state : (AWS::AuditManager::ControlState | ::String), "state", converter: AWS::AuditManager::Converters::ControlState

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", testing_information="
      io << "[REDACTED]"
      io << ", action_plan_title="
      io << "[REDACTED]"
      io << ", action_plan_instructions="
      io << "[REDACTED]"
      io << ", control_sources="
      @control_sources.inspect(io)
      io << ", control_mapping_sources="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", last_updated_by="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ">"
    end
  end

  # A comment that's posted by a user on a control. This includes the
  # author's name, the comment text, and a timestamp.
  class ControlComment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the user who authored the comment.
    member author_name : ::String, "authorName"

    # The body text of a control comment.
    member comment_body : ::String, "commentBody"

    # The time when the comment was posted.
    member posted_date : ::Time, "postedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " author_name="
      io << "[REDACTED]"
      io << ", comment_body="
      io << "[REDACTED]"
      io << ", posted_date="
      @posted_date.inspect(io)
      io << ">"
    end
  end

  # A summary of the latest analytics data for a specific control domain.
  #
  # Control domain insights are grouped by control domain, and ranked by the
  # highest total count of non-compliant evidence.
  class ControlDomainInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the control domain.
    member name : ::String, "name"

    # The unique identifier for the control domain. Audit Manager supports
    # the control domains that are provided by Amazon Web Services Control
    # Catalog. For information about how to find a list of available control
    # domains, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html)
    # in the Amazon Web Services Control Catalog API Reference.
    member id : ::String, "id"

    # The number of controls in the control domain that collected
    # non-compliant evidence on the `lastUpdated` date.
    member controls_count_by_noncompliant_evidence : ::Int32, "controlsCountByNoncompliantEvidence"

    # The total number of controls in the control domain.
    member total_controls_count : ::Int32, "totalControlsCount"

    # A breakdown of the compliance check status for the evidence that’s
    # associated with the control domain.
    member evidence_insights : AWS::AuditManager::EvidenceInsights, "evidenceInsights"

    # The time when the control domain insights were last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of the latest analytics data for a specific control in a
  # specific active assessment.
  #
  # Control insights are grouped by control domain, and ranked by the
  # highest total count of non-compliant evidence.
  class ControlInsightsMetadataByAssessmentItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the assessment control.
    member name : ::String, "name"

    # The unique identifier for the assessment control.
    member id : ::String, "id"

    # A breakdown of the compliance check status for the evidence that’s
    # associated with the assessment control.
    member evidence_insights : AWS::AuditManager::EvidenceInsights, "evidenceInsights"

    # The name of the control set that the assessment control belongs to.
    member control_set_name : ::String, "controlSetName"

    # The time when the assessment control insights were last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of the latest analytics data for a specific control.
  #
  # This data reflects the total counts for the specified control across all
  # active assessments. Control insights are grouped by control domain, and
  # ranked by the highest total count of non-compliant evidence.
  class ControlInsightsMetadataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the control.
    member name : ::String, "name"

    # The unique identifier for the control.
    member id : ::String, "id"

    # A breakdown of the compliance check status for the evidence that’s
    # associated with the control.
    member evidence_insights : AWS::AuditManager::EvidenceInsights, "evidenceInsights"

    # The time when the control insights were last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The data source that determines where Audit Manager collects evidence
  # from for the control.
  class ControlMappingSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the source.
    member source_id : ::String, "sourceId"

    # The name of the source.
    member source_name : ::String, "sourceName"

    # The description of the source.
    member source_description : ::String, "sourceDescription"

    # The setup option for the data source. This option reflects if the
    # evidence collection method is automated or manual. If you don’t
    # provide a value for `sourceSetUpOption`, Audit Manager automatically
    # infers and populates the correct value based on the `sourceType` that
    # you specify.
    member source_set_up_option : (AWS::AuditManager::SourceSetUpOption | ::String), "sourceSetUpOption", converter: AWS::AuditManager::Converters::SourceSetUpOption

    # Specifies which type of data source is used to collect evidence.
    #
    # - The source can be an individual data source type, such as
    #   `AWS_Cloudtrail`, `AWS_Config`, `AWS_Security_Hub`, `AWS_API_Call`,
    #   or `MANUAL`.
    # - The source can also be a managed grouping of data sources, such as a
    #   `Core_Control` or a `Common_Control`.
    member source_type : (AWS::AuditManager::SourceType | ::String), "sourceType", converter: AWS::AuditManager::Converters::SourceType

    member source_keyword : AWS::AuditManager::SourceKeyword, "sourceKeyword"

    # Specifies how often evidence is collected from the control mapping
    # source.
    member source_frequency : (AWS::AuditManager::SourceFrequency | ::String), "sourceFrequency", converter: AWS::AuditManager::Converters::SourceFrequency

    # The instructions for troubleshooting the control.
    member troubleshooting_text : ::String, "troubleshootingText"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_id="
      @source_id.inspect(io)
      io << ", source_name="
      @source_name.inspect(io)
      io << ", source_description="
      @source_description.inspect(io)
      io << ", source_set_up_option="
      @source_set_up_option.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_keyword="
      @source_keyword.inspect(io)
      io << ", source_frequency="
      @source_frequency.inspect(io)
      io << ", troubleshooting_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The metadata that's associated with the standard control or custom
  # control.
  class ControlMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the control.
    member arn : ::String, "arn"

    # The unique identifier for the control.
    member id : ::String, "id"

    # The name of the control.
    member name : ::String, "name"

    # The data source that determines where Audit Manager collects evidence
    # from for the control.
    member control_sources : ::String, "controlSources"

    # The time when the control was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the control was most recently updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ControlResponse, ControlResponse,
    {Manual, "MANUAL", ""},
    {Automate, "AUTOMATE", ""},
    {Defer, "DEFER", ""},
    {Ignore, "IGNORE", ""},
  )

  # A set of controls in Audit Manager.
  class ControlSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the control set in the assessment. This is the
    # control set name in a plain string format.
    member id : ::String, "id"

    # The name of the control set.
    member name : ::String, "name"

    # The list of controls within the control set.
    member controls : ::Array(AWS::AuditManager::Control), "controls"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", controls="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ControlSetStatus, ControlSetStatus,
    {Active, "ACTIVE", ""},
    {UnderReview, "UNDER_REVIEW", ""},
    {Reviewed, "REVIEWED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ControlState, ControlState,
    {Active, "ACTIVE", ""},
    {EndOfSupport, "END_OF_SUPPORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ControlStatus, ControlStatus,
    {UnderReview, "UNDER_REVIEW", ""},
    {Reviewed, "REVIEWED", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ControlType, ControlType,
    {Standard, "Standard", ""},
    {Custom, "Custom", ""},
    {Core, "Core", ""},
  )

  # The control entity attributes that uniquely identify an existing control
  # to be added to a framework in Audit Manager.
  class CreateAssessmentFrameworkControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the control.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # A `controlSet` entity that represents a collection of controls in Audit
  # Manager. This doesn't contain the control set ID.
  class CreateAssessmentFrameworkControlSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the control set.
    member name : ::String, "name", required: true

    # The list of controls within the control set. This doesn't contain the
    # control set ID.
    member controls : ::Array(AWS::AuditManager::CreateAssessmentFrameworkControl), "controls"

    define_shape_methods
  end

  class CreateAssessmentFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new custom framework.
    member name : ::String, "name", required: true

    # An optional description for the new custom framework.
    member description : ::String, "description"

    # The compliance type that the new custom framework supports, such as
    # CIS or HIPAA.
    member compliance_type : ::String, "complianceType"

    # **Required.**
    # The control sets that are associated with the framework.
    #
    # **Note:**
    #
    # The `Controls` object returns a partial response when called through
    # Framework APIs. For a complete `Controls` object, use `GetControl`.
    member control_sets : ::Array(AWS::AuditManager::CreateAssessmentFrameworkControlSet), "controlSets", required: true

    # The tags that are associated with the framework.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", control_sets="
      @control_sets.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAssessmentFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new framework object that the `CreateAssessmentFramework` API
    # returned.
    member framework : AWS::AuditManager::Framework, "framework"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " framework="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAssessmentReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new assessment report.
    member name : ::String, "name", required: true

    # The description of the assessment report.
    member description : ::String, "description"

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # A SQL statement that represents an evidence finder query.
    #
    # Provide this parameter when you want to generate an assessment report
    # from the results of an evidence finder search query. When you use this
    # parameter, Audit Manager generates a one-time report using only the
    # evidence from the query output. This report does not include any
    # assessment evidence that was manually [added to a report using the
    # console](https://docs.aws.amazon.com/audit-manager/latest/userguide/generate-assessment-report.html#generate-assessment-report-include-evidence),
    # or [associated with a report using the
    # API](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_BatchAssociateAssessmentReportEvidence.html).
    #
    # To use this parameter, the
    # [enablementStatus](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_EvidenceFinderEnablement.html#auditmanager-Type-EvidenceFinderEnablement-enablementStatus)
    # of evidence finder must be `ENABLED`.
    #
    # For examples and help resolving `queryStatement` validation
    # exceptions, see [Troubleshooting evidence finder
    # issues](https://docs.aws.amazon.com/audit-manager/latest/userguide/evidence-finder-issues.html#querystatement-exceptions)
    # in the *Audit Manager User Guide.*
    member query_statement : ::String, "queryStatement"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", query_statement="
      @query_statement.inspect(io)
      io << ">"
    end
  end

  class CreateAssessmentReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new assessment report that the `CreateAssessmentReport` API
    # returned.
    member assessment_report : AWS::AuditManager::AssessmentReport, "assessmentReport"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_report="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the assessment to be created.
    member name : ::String, "name", required: true

    # The optional description of the assessment to be created.
    member description : ::String, "description"

    # **Required.**
    # The assessment report storage destination for the assessment that's
    # being created.
    member assessment_reports_destination : AWS::AuditManager::AssessmentReportsDestination, "assessmentReportsDestination", required: true

    # **Required.**
    member scope : AWS::AuditManager::Scope, "scope", required: true

    # **Required.**
    # The list of roles for the assessment.
    member roles : ::Array(AWS::AuditManager::Role), "roles", required: true

    # **Required.**
    # The identifier for the framework that the assessment will be created
    # from.
    member framework_id : ::String, "frameworkId", required: true

    # The tags that are associated with the assessment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", assessment_reports_destination="
      io << "[REDACTED]"
      io << ", scope="
      io << "[REDACTED]"
      io << ", roles="
      io << "[REDACTED]"
      io << ", framework_id="
      @framework_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member assessment : AWS::AuditManager::Assessment, "assessment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The mapping attributes that determine the evidence source for a given
  # control, along with related parameters and metadata. This doesn't
  # contain `mappingID`.
  class CreateControlMappingSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the control mapping data source.
    member source_name : ::String, "sourceName"

    # The description of the data source that determines where Audit Manager
    # collects evidence from for the control.
    member source_description : ::String, "sourceDescription"

    # The setup option for the data source. This option reflects if the
    # evidence collection method is automated or manual. If you don’t
    # provide a value for `sourceSetUpOption`, Audit Manager automatically
    # infers and populates the correct value based on the `sourceType` that
    # you specify.
    member source_set_up_option : (AWS::AuditManager::SourceSetUpOption | ::String), "sourceSetUpOption", converter: AWS::AuditManager::Converters::SourceSetUpOption

    # Specifies which type of data source is used to collect evidence.
    #
    # - The source can be an individual data source type, such as
    #   `AWS_Cloudtrail`, `AWS_Config`, `AWS_Security_Hub`, `AWS_API_Call`,
    #   or `MANUAL`.
    # - The source can also be a managed grouping of data sources, such as a
    #   `Core_Control` or a `Common_Control`.
    member source_type : (AWS::AuditManager::SourceType | ::String), "sourceType", converter: AWS::AuditManager::Converters::SourceType

    member source_keyword : AWS::AuditManager::SourceKeyword, "sourceKeyword"

    # Specifies how often evidence is collected from the control mapping
    # source.
    member source_frequency : (AWS::AuditManager::SourceFrequency | ::String), "sourceFrequency", converter: AWS::AuditManager::Converters::SourceFrequency

    # The instructions for troubleshooting the control.
    member troubleshooting_text : ::String, "troubleshootingText"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_name="
      @source_name.inspect(io)
      io << ", source_description="
      @source_description.inspect(io)
      io << ", source_set_up_option="
      @source_set_up_option.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_keyword="
      @source_keyword.inspect(io)
      io << ", source_frequency="
      @source_frequency.inspect(io)
      io << ", troubleshooting_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the control.
    member name : ::String, "name", required: true

    # The description of the control.
    member description : ::String, "description"

    # The steps to follow to determine if the control is satisfied.
    member testing_information : ::String, "testingInformation"

    # The title of the action plan for remediating the control.
    member action_plan_title : ::String, "actionPlanTitle"

    # The recommended actions to carry out if the control isn't fulfilled.
    member action_plan_instructions : ::String, "actionPlanInstructions"

    # **Required.**
    # The data mapping sources for the control.
    member control_mapping_sources : ::Array(AWS::AuditManager::CreateControlMappingSource), "controlMappingSources", required: true

    # The tags that are associated with the control.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", testing_information="
      io << "[REDACTED]"
      io << ", action_plan_title="
      io << "[REDACTED]"
      io << ", action_plan_instructions="
      io << "[REDACTED]"
      io << ", control_mapping_sources="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new control that the `CreateControl` API returned.
    member control : AWS::AuditManager::Control, "control"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A collection of attributes that's used to create a delegation for an
  # assessment in Audit Manager.
  class CreateDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A comment that's related to the delegation request.
    member comment : ::String, "comment"

    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId"

    # The Amazon Resource Name (ARN) of the IAM role.
    member role_arn : ::String, "roleArn"

    # The type of customer persona.
    #
    # **Note:**
    #
    # In `CreateAssessment`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `UpdateSettings`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `BatchCreateDelegationByAssessment`, `roleType` can only be
    # `RESOURCE_OWNER`.
    member role_type : (AWS::AuditManager::RoleType | ::String), "roleType", converter: AWS::AuditManager::Converters::RoleType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment="
      io << "[REDACTED]"
      io << ", control_set_id="
      @control_set_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", role_type="
      @role_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::DataSourceType, DataSourceType,
    {AwsCloudtrail, "AWS_Cloudtrail", ""},
    {AwsConfig, "AWS_Config", ""},
    {AwsSecurityHub, "AWS_Security_Hub", ""},
    {AwsApiCall, "AWS_API_Call", ""},
    {Manual, "MANUAL", ""},
  )

  # The default s3 bucket where Audit Manager saves the files that you
  # export from evidence finder.
  class DefaultExportDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination type, such as Amazon S3.
    member destination_type : (AWS::AuditManager::ExportDestinationType | ::String), "destinationType", converter: AWS::AuditManager::Converters::ExportDestinationType

    # The destination bucket where Audit Manager stores exported files.
    member destination : ::String, "destination"

    define_shape_methods
  end

  # The assignment of a control set to a delegate for review.
  class Delegation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the delegation.
    member id : ::String, "id"

    # The name of the assessment that's associated with the delegation.
    member assessment_name : ::String, "assessmentName"

    # The identifier for the assessment that's associated with the
    # delegation.
    member assessment_id : ::String, "assessmentId"

    # The status of the delegation.
    member status : (AWS::AuditManager::DelegationStatus | ::String), "status", converter: AWS::AuditManager::Converters::DelegationStatus

    # The Amazon Resource Name (ARN) of the IAM role.
    member role_arn : ::String, "roleArn"

    # The type of customer persona.
    #
    # **Note:**
    #
    # In `CreateAssessment`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `UpdateSettings`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `BatchCreateDelegationByAssessment`, `roleType` can only be
    # `RESOURCE_OWNER`.
    member role_type : (AWS::AuditManager::RoleType | ::String), "roleType", converter: AWS::AuditManager::Converters::RoleType

    # Specifies when the delegation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies when the delegation was last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The identifier for the control set that's associated with the
    # delegation.
    member control_set_id : ::String, "controlSetId"

    # The comment that's related to the delegation.
    member comment : ::String, "comment"

    # The user or role that created the delegation.
    member created_by : ::String, "createdBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", assessment_id="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", role_arn="
      io << "[REDACTED]"
      io << ", role_type="
      io << "[REDACTED]"
      io << ", creation_time="
      io << "[REDACTED]"
      io << ", last_updated="
      io << "[REDACTED]"
      io << ", control_set_id="
      io << "[REDACTED]"
      io << ", comment="
      io << "[REDACTED]"
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The metadata that's associated with the delegation.
  class DelegationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the delegation.
    member id : ::String, "id"

    # The name of the associated assessment.
    member assessment_name : ::String, "assessmentName"

    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId"

    # The current status of the delegation.
    member status : (AWS::AuditManager::DelegationStatus | ::String), "status", converter: AWS::AuditManager::Converters::DelegationStatus

    # The Amazon Resource Name (ARN) of the IAM role.
    member role_arn : ::String, "roleArn"

    # Specifies when the delegation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the name of the control set that was delegated for review.
    member control_set_name : ::String, "controlSetName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", control_set_name="
      @control_set_name.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::DelegationStatus, DelegationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {UnderReview, "UNDER_REVIEW", ""},
    {Complete, "COMPLETE", ""},
  )

  class DeleteAssessmentFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the custom framework.
    member framework_id : ::String, "frameworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "frameworkId"}

    define_shape_methods
  end

  class DeleteAssessmentFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssessmentFrameworkShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the share request to be deleted.
    member request_id : ::String, "requestId", ignore_serialize: true, required: true, http: {location: :label, wire: "requestId"}

    # **Required.**
    # Specifies whether the share request is a sent request or a received
    # request.
    member request_type : (AWS::AuditManager::ShareRequestType | ::String), "requestType", converter: AWS::AuditManager::Converters::ShareRequestType, ignore_serialize: true, required: true, http: {location: :query, wire: "requestType"}

    define_shape_methods
  end

  class DeleteAssessmentFrameworkShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssessmentReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the assessment report.
    member assessment_report_id : ::String, "assessmentReportId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentReportId"}

    define_shape_methods
  end

  class DeleteAssessmentReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods
  end

  class DeleteAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    define_shape_methods
  end

  class DeleteControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::DeleteResources, DeleteResources,
    {All, "ALL", ""},
    {Default, "DEFAULT", ""},
  )

  class DeregisterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeregisterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registration status of the account.
    member status : (AWS::AuditManager::AccountStatus | ::String), "status", converter: AWS::AuditManager::Converters::AccountStatus

    define_shape_methods
  end

  class DeregisterOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the administrator account.
    member admin_account_id : ::String, "adminAccountId"

    define_shape_methods
  end

  class DeregisterOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The deregistration policy for the data that's stored in Audit Manager.
  # You can use this attribute to determine how your data is handled when
  # you [deregister Audit
  # Manager](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeregisterAccount.html).
  #
  # By default, Audit Manager retains evidence data for two years from the
  # time of its creation. Other Audit Manager resources (including
  # assessments, custom controls, and custom frameworks) remain in Audit
  # Manager indefinitely, and are available if you [re-register Audit
  # Manager](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_RegisterAccount.html)
  # in the future. For more information about data retention, see [Data
  # Protection](https://docs.aws.amazon.com/audit-manager/latest/userguide/data-protection.html)
  # in the *Audit Manager User Guide*.
  #
  # **Important:**
  #
  # If you choose to delete all data, this action permanently deletes all
  # evidence data in your account within seven days. It also deletes all of
  # the Audit Manager resources that you created, including assessments,
  # custom controls, and custom frameworks. Your data will not be available
  # if you re-register Audit Manager in the future.
  class DeregistrationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies which Audit Manager data will be deleted when you deregister
    # Audit Manager.
    #
    # - If you set the value to `ALL`, all of your data is deleted within
    #   seven days of deregistration.
    # - If you set the value to `DEFAULT`, none of your data is deleted at
    #   the time of deregistration. However, keep in mind that the Audit
    #   Manager data retention policy still applies. As a result, any
    #   evidence data will be deleted two years after its creation date.
    #   Your other Audit Manager resources will continue to exist
    #   indefinitely.
    member delete_resources : (AWS::AuditManager::DeleteResources | ::String), "deleteResources", converter: AWS::AuditManager::Converters::DeleteResources

    define_shape_methods
  end

  class DisassociateAssessmentReportEvidenceFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", required: true

    define_shape_methods
  end

  class DisassociateAssessmentReportEvidenceFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A record that contains the information needed to demonstrate compliance
  # with the requirements specified by a control. Examples of evidence
  # include change activity invoked by a user, or a system configuration
  # snapshot.
  class Evidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data source where the evidence was collected from.
    member data_source : ::String, "dataSource"

    # The identifier for the Amazon Web Services account.
    member evidence_aws_account_id : ::String, "evidenceAwsAccountId"

    # The timestamp that represents when the evidence was collected.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services service that the evidence is collected from.
    member event_source : ::String, "eventSource"

    # The name of the evidence event.
    member event_name : ::String, "eventName"

    # The type of automated evidence.
    member evidence_by_type : ::String, "evidenceByType"

    # The list of resources that are assessed to generate the evidence.
    member resources_included : ::Array(AWS::AuditManager::Resource), "resourcesIncluded"

    # The names and values that are used by the evidence event. This
    # includes an attribute name (such as `allowUsersToChangePassword`) and
    # value (such as `true` or `false`).
    member attributes : ::Hash(::String, ::String), "attributes"

    # The unique identifier for the user or role that's associated with the
    # evidence.
    member iam_id : ::String, "iamId"

    # The evaluation status for automated evidence that falls under the
    # compliance check category.
    #
    # - Audit Manager classes evidence as non-compliant if Security Hub CSPM
    #   reports a *Fail* result, or if Config reports a *Non-compliant*
    #   result.
    # - Audit Manager classes evidence as compliant if Security Hub CSPM
    #   reports a *Pass* result, or if Config reports a *Compliant* result.
    # - If a compliance check isn't available or applicable, then no
    #   compliance evaluation can be made for that evidence. This is the
    #   case if the evidence uses Config or Security Hub CSPM as the
    #   underlying data source type, but those services aren't enabled. This
    #   is also the case if the evidence uses an underlying data source type
    #   that doesn't support compliance checks (such as manual evidence,
    #   Amazon Web Services API calls, or CloudTrail).
    member compliance_check : ::String, "complianceCheck"

    # The Amazon Web Services account that the evidence is collected from,
    # and its organization path.
    member aws_organization : ::String, "awsOrganization"

    # The identifier for the Amazon Web Services account.
    member aws_account_id : ::String, "awsAccountId"

    # The identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId"

    # The identifier for the evidence.
    member id : ::String, "id"

    # Specifies whether the evidence is included in the assessment report.
    member assessment_report_selection : ::String, "assessmentReportSelection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::EvidenceFinderBackfillStatus, EvidenceFinderBackfillStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  # The settings object that specifies whether evidence finder is enabled.
  # This object also describes the related event data store, and the
  # backfill status for populating the event data store with evidence data.
  class EvidenceFinderEnablement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the CloudTrail Lake event data store
    # that’s used by evidence finder. The event data store is the lake of
    # evidence data that evidence finder runs queries against.
    member event_data_store_arn : ::String, "eventDataStoreArn"

    # The current status of the evidence finder feature and the related
    # event data store.
    #
    # - `ENABLE_IN_PROGRESS` means that you requested to enable evidence
    #   finder. An event data store is currently being created to support
    #   evidence finder queries.
    # - `ENABLED` means that an event data store was successfully created
    #   and evidence finder is enabled. We recommend that you wait 7 days
    #   until the event data store is backfilled with your past two years’
    #   worth of evidence data. You can use evidence finder in the meantime,
    #   but not all data might be available until the backfill is complete.
    # - `DISABLE_IN_PROGRESS` means that you requested to disable evidence
    #   finder, and your request is pending the deletion of the event data
    #   store.
    # - `DISABLED` means that you have permanently disabled evidence finder
    #   and the event data store has been deleted. You can't re-enable
    #   evidence finder after this point.
    member enablement_status : (AWS::AuditManager::EvidenceFinderEnablementStatus | ::String), "enablementStatus", converter: AWS::AuditManager::Converters::EvidenceFinderEnablementStatus

    # The current status of the evidence data backfill process.
    #
    # The backfill starts after you enable evidence finder. During this
    # task, Audit Manager populates an event data store with your past two
    # years’ worth of evidence data so that your evidence can be queried.
    #
    # - `NOT_STARTED` means that the backfill hasn’t started yet.
    # - `IN_PROGRESS` means that the backfill is in progress. This can take
    #   up to 7 days to complete, depending on the amount of evidence data.
    # - `COMPLETED` means that the backfill is complete. All of your past
    #   evidence is now queryable.
    member backfill_status : (AWS::AuditManager::EvidenceFinderBackfillStatus | ::String), "backfillStatus", converter: AWS::AuditManager::Converters::EvidenceFinderBackfillStatus

    # Represents any errors that occurred when enabling or disabling
    # evidence finder.
    member error : ::String, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::EvidenceFinderEnablementStatus, EvidenceFinderEnablementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {EnableInProgress, "ENABLE_IN_PROGRESS", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
  )

  # A breakdown of the latest compliance check status for the evidence in
  # your Audit Manager assessments.
  class EvidenceInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of compliance check evidence that Audit Manager classified
    # as non-compliant. This includes evidence that was collected from
    # Security Hub CSPM with a *Fail* ruling, or collected from Config with
    # a *Non-compliant* ruling.
    member noncompliant_evidence_count : ::Int32, "noncompliantEvidenceCount"

    # The number of compliance check evidence that Audit Manager classified
    # as compliant. This includes evidence that was collected from Security
    # Hub CSPM with a *Pass* ruling, or collected from Config with a
    # *Compliant* ruling.
    member compliant_evidence_count : ::Int32, "compliantEvidenceCount"

    # The number of evidence that a compliance check ruling isn't available
    # for. Evidence is inconclusive when the associated control uses
    # Security Hub CSPM or Config as a data source but you didn't enable
    # those services. This is also the case when a control uses a data
    # source that doesn’t support compliance checks (for example, manual
    # evidence, API calls, or CloudTrail).
    #
    # **Note:**
    #
    # If evidence has a compliance check status of *not applicable* in the
    # console, it's classified as *inconclusive* in `EvidenceInsights` data.
    member inconclusive_evidence_count : ::Int32, "inconclusiveEvidenceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ExportDestinationType, ExportDestinationType,
    {S3, "S3", ""},
  )

  # The file that's used to structure and automate Audit Manager assessments
  # for a given compliance standard.
  class Framework
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the framework.
    member arn : ::String, "arn"

    # The unique identifier for the framework.
    member id : ::String, "id"

    # The name of the framework.
    member name : ::String, "name"

    # Specifies whether the framework is a standard framework or a custom
    # framework.
    member type_ : (AWS::AuditManager::FrameworkType | ::String), "type", converter: AWS::AuditManager::Converters::FrameworkType

    # The compliance type that the framework supports, such as CIS or HIPAA.
    member compliance_type : ::String, "complianceType"

    # The description of the framework.
    member description : ::String, "description"

    # The logo that's associated with the framework.
    member logo : ::String, "logo"

    # **Deprecated since 2025-07-24.** Use controlSources from the Control
    #
    # The control data sources where Audit Manager collects evidence from.
    #
    # **Important:**
    #
    # This API parameter is no longer supported.
    member control_sources : ::String, "controlSources"

    # The control sets that are associated with the framework.
    #
    # **Note:**
    #
    # The `Controls` object returns a partial response when called through
    # Framework APIs. For a complete `Controls` object, use `GetControl`.
    member control_sets : ::Array(AWS::AuditManager::ControlSet), "controlSets"

    # The time when the framework was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the framework was most recently updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The user or role that created the framework.
    member created_by : ::String, "createdBy"

    # The user or role that most recently updated the framework.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The tags that are associated with the framework.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", logo="
      @logo.inspect(io)
      io << ", control_sources="
      @control_sources.inspect(io)
      io << ", control_sets="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", last_updated_by="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The metadata of a framework, such as the name, ID, or description.
  class FrameworkMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the framework.
    member name : ::String, "name"

    # The description of the framework.
    member description : ::String, "description"

    # The logo that's associated with the framework.
    member logo : ::String, "logo"

    # The compliance standard that's associated with the framework. For
    # example, this could be PCI DSS or HIPAA.
    member compliance_type : ::String, "complianceType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", logo="
      @logo.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::FrameworkType, FrameworkType,
    {Standard, "Standard", ""},
    {Custom, "Custom", ""},
  )

  class GetAccountStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Amazon Web Services account.
    member status : (AWS::AuditManager::AccountStatus | ::String), "status", converter: AWS::AuditManager::Converters::AccountStatus

    define_shape_methods
  end

  class GetAssessmentFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the framework.
    member framework_id : ::String, "frameworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "frameworkId"}

    define_shape_methods
  end

  class GetAssessmentFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The framework that the `GetAssessmentFramework` API returned.
    #
    # **Note:**
    #
    # The `Controls` object returns a partial response when called through
    # Framework APIs. For a complete `Controls` object, use `GetControl`.
    member framework : AWS::AuditManager::Framework, "framework"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " framework="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAssessmentReportUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment report.
    member assessment_report_id : ::String, "assessmentReportId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentReportId"}

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods
  end

  class GetAssessmentReportUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pre_signed_url : AWS::AuditManager::URL, "preSignedUrl"

    define_shape_methods
  end

  class GetAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods
  end

  class GetAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member assessment : AWS::AuditManager::Assessment, "assessment"

    member user_role : AWS::AuditManager::Role, "userRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ", user_role="
      @user_role.inspect(io)
      io << ">"
    end
  end

  class GetChangeLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, http: {location: :query, wire: "controlSetId"}

    # The unique identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, http: {location: :query, wire: "controlId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetChangeLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of user activity for the control.
    member change_logs : ::Array(AWS::AuditManager::ChangeLog), "changeLogs"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    define_shape_methods
  end

  class GetControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the control that the `GetControl` API returned.
    member control : AWS::AuditManager::Control, "control"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDelegationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetDelegationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of delegations that the `GetDelegations` API returned.
    member delegations : ::Array(AWS::AuditManager::DelegationMetadata), "delegations"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetEvidenceByEvidenceFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The unique identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "evidenceFolderId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetEvidenceByEvidenceFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of evidence that the `GetEvidenceByEvidenceFolder` API
    # returned.
    member evidence : ::Array(AWS::AuditManager::Evidence), "evidence"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetEvidenceFileUploadUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file that you want to upload. For a list of supported file
    # formats, see [Supported file types for manual
    # evidence](https://docs.aws.amazon.com/audit-manager/latest/userguide/upload-evidence.html#supported-manual-evidence-files)
    # in the *Audit Manager User Guide*.
    member file_name : ::String, "fileName", ignore_serialize: true, required: true, http: {location: :query, wire: "fileName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEvidenceFileUploadUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the uploaded manual evidence file that the presigned URL
    # was generated for.
    member evidence_file_name : ::String, "evidenceFileName"

    # The presigned URL that was generated.
    member upload_url : ::String, "uploadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evidence_file_name="
      io << "[REDACTED]"
      io << ", upload_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEvidenceFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The unique identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "evidenceFolderId"}

    define_shape_methods
  end

  class GetEvidenceFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The folder that the evidence is stored in.
    member evidence_folder : AWS::AuditManager::AssessmentEvidenceFolder, "evidenceFolder"

    define_shape_methods
  end

  class GetEvidenceFoldersByAssessmentControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetEvidenceFoldersByAssessmentControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of evidence folders that the
    # `GetEvidenceFoldersByAssessmentControl` API returned.
    member evidence_folders : ::Array(AWS::AuditManager::AssessmentEvidenceFolder), "evidenceFolders"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetEvidenceFoldersByAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetEvidenceFoldersByAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of evidence folders that the `GetEvidenceFoldersByAssessment`
    # API returned.
    member evidence_folders : ::Array(AWS::AuditManager::AssessmentEvidenceFolder), "evidenceFolders"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetEvidenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The unique identifier for the folder that the evidence is stored in.
    member evidence_folder_id : ::String, "evidenceFolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "evidenceFolderId"}

    # **Required.**
    # The unique identifier for the evidence.
    member evidence_id : ::String, "evidenceId", ignore_serialize: true, required: true, http: {location: :label, wire: "evidenceId"}

    define_shape_methods
  end

  class GetEvidenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The evidence that the `GetEvidence` API returned.
    member evidence : AWS::AuditManager::Evidence, "evidence"

    define_shape_methods
  end

  class GetInsightsByAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    define_shape_methods
  end

  class GetInsightsByAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessment analytics data that the `GetInsightsByAssessment` API
    # returned.
    member insights : AWS::AuditManager::InsightsByAssessment, "insights"

    define_shape_methods
  end

  class GetInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The analytics data that the `GetInsights` API returned.
    member insights : AWS::AuditManager::Insights, "insights"

    define_shape_methods
  end

  class GetOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the administrator account.
    member admin_account_id : ::String, "adminAccountId"

    # The identifier for the organization.
    member organization_id : ::String, "organizationId"

    define_shape_methods
  end

  class GetServicesInScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetServicesInScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata that's associated with the Amazon Web Services service.
    member service_metadata : ::Array(AWS::AuditManager::ServiceMetadata), "serviceMetadata"

    define_shape_methods
  end

  class GetSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of setting attribute enum values.
    member attribute : (AWS::AuditManager::SettingAttribute | ::String), "attribute", converter: AWS::AuditManager::Converters::SettingAttribute, ignore_serialize: true, required: true, http: {location: :label, wire: "attribute"}

    define_shape_methods
  end

  class GetSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The settings object that holds all supported Audit Manager settings.
    member settings : AWS::AuditManager::Settings, "settings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the latest analytics data for all your active assessments.
  #
  # This summary is a snapshot of the data that your active assessments
  # collected on the `lastUpdated` date. It’s important to understand that
  # the following totals are daily counts based on this date — they
  # aren’t a total sum to date.
  #
  # The `Insights` data is eventually consistent. This means that, when you
  # read data from `Insights`, the response might not instantly reflect the
  # results of a recently completed write or update operation. If you repeat
  # your read request after a few hours, the response should return the
  # latest data.
  #
  # **Note:**
  #
  # If you delete an assessment or change its status to inactive,
  # `InsightsByAssessment` includes data for that assessment as follows.
  #
  # - **Inactive assessments** - If Audit Manager collected evidence for
  #   your assessment before you changed it inactive, that evidence is
  #   included in the `InsightsByAssessment` counts for that day.
  # - **Deleted assessments** - If Audit Manager collected evidence for your
  #   assessment before you deleted it, that evidence isn't included in the
  #   `InsightsByAssessment` counts for that day.
  class Insights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of active assessments in Audit Manager.
    member active_assessments_count : ::Int32, "activeAssessmentsCount"

    # The number of compliance check evidence that Audit Manager classified
    # as non-compliant on the `lastUpdated` date. This includes evidence
    # that was collected from Security Hub CSPM with a *Fail* ruling, or
    # collected from Config with a *Non-compliant* ruling.
    member noncompliant_evidence_count : ::Int32, "noncompliantEvidenceCount"

    # The number of compliance check evidence that Audit Manager classified
    # as compliant on the `lastUpdated` date. This includes evidence that
    # was collected from Security Hub CSPM with a *Pass* ruling, or
    # collected from Config with a *Compliant* ruling.
    member compliant_evidence_count : ::Int32, "compliantEvidenceCount"

    # The number of evidence without a compliance check ruling. Evidence is
    # inconclusive when the associated control uses Security Hub CSPM or
    # Config as a data source but you didn't enable those services. This is
    # also the case when a control uses a data source that doesn’t support
    # compliance checks (for example: manual evidence, API calls, or
    # CloudTrail).
    #
    # **Note:**
    #
    # If evidence has a compliance check status of *not applicable*, it's
    # classed as *inconclusive* in `Insights` data.
    member inconclusive_evidence_count : ::Int32, "inconclusiveEvidenceCount"

    # The number of assessment controls that collected non-compliant
    # evidence on the `lastUpdated` date.
    member assessment_controls_count_by_noncompliant_evidence : ::Int32, "assessmentControlsCountByNoncompliantEvidence"

    # The total number of controls across all active assessments.
    member total_assessment_controls_count : ::Int32, "totalAssessmentControlsCount"

    # The time when the cross-assessment insights were last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of the latest analytics data for a specific active assessment.
  #
  # This summary is a snapshot of the data that was collected on the
  # `lastUpdated` date. It’s important to understand that the totals in
  # `InsightsByAssessment` are daily counts based on this date — they
  # aren’t a total sum to date.
  #
  # The `InsightsByAssessment` data is eventually consistent. This means
  # that when you read data from `InsightsByAssessment`, the response might
  # not instantly reflect the results of a recently completed write or
  # update operation. If you repeat your read request after a few hours, the
  # response returns the latest data.
  #
  # **Note:**
  #
  # If you delete an assessment or change its status to inactive,
  # `InsightsByAssessment` includes data for that assessment as follows.
  #
  # - **Inactive assessments** - If Audit Manager collected evidence for
  #   your assessment before you changed it inactive, that evidence is
  #   included in the `InsightsByAssessment` counts for that day.
  # - **Deleted assessments** - If Audit Manager collected evidence for your
  #   assessment before you deleted it, that evidence isn't included in the
  #   `InsightsByAssessment` counts for that day.
  class InsightsByAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of compliance check evidence that Audit Manager classified
    # as non-compliant. This includes evidence that was collected from
    # Security Hub CSPM with a *Fail* ruling, or collected from Config with
    # a *Non-compliant* ruling.
    member noncompliant_evidence_count : ::Int32, "noncompliantEvidenceCount"

    # The number of compliance check evidence that Audit Manager classified
    # as compliant. This includes evidence that was collected from Security
    # Hub CSPM with a *Pass* ruling, or collected from Config with a
    # *Compliant* ruling.
    member compliant_evidence_count : ::Int32, "compliantEvidenceCount"

    # The amount of evidence without a compliance check ruling. Evidence is
    # inconclusive if the associated control uses Security Hub CSPM or
    # Config as a data source and you didn't enable those services. This is
    # also the case if a control uses a data source that doesn’t support
    # compliance checks (for example, manual evidence, API calls, or
    # CloudTrail).
    #
    # **Note:**
    #
    # If evidence has a compliance check status of *not applicable*, it's
    # classified as *inconclusive* in `InsightsByAssessment` data.
    member inconclusive_evidence_count : ::Int32, "inconclusiveEvidenceCount"

    # The number of assessment controls that collected non-compliant
    # evidence on the `lastUpdated` date.
    member assessment_controls_count_by_noncompliant_evidence : ::Int32, "assessmentControlsCountByNoncompliantEvidence"

    # The total number of controls in the assessment.
    member total_assessment_controls_count : ::Int32, "totalAssessmentControlsCount"

    # The time when the assessment insights were last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred during the processing of your
  # request. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::KeywordInputType, KeywordInputType,
    {SelectFromList, "SELECT_FROM_LIST", ""},
    {UploadFile, "UPLOAD_FILE", ""},
    {InputText, "INPUT_TEXT", ""},
  )

  class ListAssessmentControlInsightsByControlDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the control domain.
    #
    # Audit Manager supports the control domains that are provided by Amazon
    # Web Services Control Catalog. For information about how to find a list
    # of available control domains, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html)
    # in the Amazon Web Services Control Catalog API Reference.
    member control_domain_id : ::String, "controlDomainId", ignore_serialize: true, required: true, http: {location: :query, wire: "controlDomainId"}

    # **Required.**
    # The unique identifier for the active assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "assessmentId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssessmentControlInsightsByControlDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessment control analytics data that the
    # `ListAssessmentControlInsightsByControlDomain` API returned.
    member control_insights_by_assessment : ::Array(AWS::AuditManager::ControlInsightsMetadataByAssessmentItem), "controlInsightsByAssessment"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentFrameworkShareRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the share request is a sent request or a received
    # request.
    member request_type : (AWS::AuditManager::ShareRequestType | ::String), "requestType", converter: AWS::AuditManager::Converters::ShareRequestType, ignore_serialize: true, required: true, http: {location: :query, wire: "requestType"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssessmentFrameworkShareRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of share requests that the
    # `ListAssessmentFrameworkShareRequests` API returned.
    member assessment_framework_share_requests : ::Array(AWS::AuditManager::AssessmentFrameworkShareRequest), "assessmentFrameworkShareRequests"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_framework_share_requests="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAssessmentFrameworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of framework, such as a standard framework or a custom
    # framework.
    member framework_type : (AWS::AuditManager::FrameworkType | ::String), "frameworkType", converter: AWS::AuditManager::Converters::FrameworkType, ignore_serialize: true, required: true, http: {location: :query, wire: "frameworkType"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssessmentFrameworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of metadata that the `ListAssessmentFrameworks` API returns for
    # each framework.
    member framework_metadata_list : ::Array(AWS::AuditManager::AssessmentFrameworkMetadata), "frameworkMetadataList"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " framework_metadata_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAssessmentReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssessmentReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of assessment reports that the `ListAssessmentReports` API
    # returned.
    member assessment_reports : ::Array(AWS::AuditManager::AssessmentReportMetadata), "assessmentReports"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_reports="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAssessmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current status of the assessment.
    member status : (AWS::AuditManager::AssessmentStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata that the `ListAssessments` API returns for each
    # assessment.
    member assessment_metadata : ::Array(AWS::AuditManager::AssessmentMetadataItem), "assessmentMetadata"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_metadata="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListControlDomainInsightsByAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the active assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "assessmentId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListControlDomainInsightsByAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The control domain analytics data that the
    # `ListControlDomainInsightsByAssessment` API returned.
    member control_domain_insights : ::Array(AWS::AuditManager::ControlDomainInsights), "controlDomainInsights"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlDomainInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListControlDomainInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The control domain analytics data that the `ListControlDomainInsights`
    # API returned.
    member control_domain_insights : ::Array(AWS::AuditManager::ControlDomainInsights), "controlDomainInsights"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlInsightsByControlDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the control domain.
    #
    # Audit Manager supports the control domains that are provided by Amazon
    # Web Services Control Catalog. For information about how to find a list
    # of available control domains, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html)
    # in the Amazon Web Services Control Catalog API Reference.
    member control_domain_id : ::String, "controlDomainId", ignore_serialize: true, required: true, http: {location: :query, wire: "controlDomainId"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListControlInsightsByControlDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The control analytics data that the
    # `ListControlInsightsByControlDomain` API returned.
    member control_insights_metadata : ::Array(AWS::AuditManager::ControlInsightsMetadataItem), "controlInsightsMetadata"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A filter that narrows the list of controls to a specific type.
    member control_type : (AWS::AuditManager::ControlType | ::String), "controlType", converter: AWS::AuditManager::Converters::ControlType, ignore_serialize: true, required: true, http: {location: :query, wire: "controlType"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A filter that narrows the list of controls to a specific resource from
    # the Amazon Web Services Control Catalog.
    #
    # To use this parameter, specify the ARN of the Control Catalog
    # resource. You can specify either a control domain, a control
    # objective, or a common control. For information about how to find the
    # ARNs for these resources, see
    # [`ListDomains`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListDomains.html),
    # [`ListObjectives`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListObjectives.html),
    # and
    # [`ListCommonControls`](https://docs.aws.amazon.com/controlcatalog/latest/APIReference/API_ListCommonControls.html).
    #
    # **Note:**
    #
    # You can only filter by one Control Catalog resource at a time.
    # Specifying multiple resource ARNs isn’t currently supported. If you
    # want to filter by more than one ARN, we recommend that you run the
    # `ListControls` operation separately for each ARN.
    #
    # Alternatively, specify `UNCATEGORIZED` to list controls that aren't
    # mapped to a Control Catalog resource. For example, this operation
    # might return a list of custom controls that don't belong to any
    # control domain or control objective.
    member control_catalog_id : ::String, "controlCatalogId", ignore_serialize: true, http: {location: :query, wire: "controlCatalogId"}

    define_shape_methods
  end

  class ListControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of metadata that the `ListControls` API returns for each
    # control.
    member control_metadata_list : ::Array(AWS::AuditManager::ControlMetadata), "controlMetadataList"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKeywordsForDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The control mapping data source that the keywords apply to.
    member source : (AWS::AuditManager::DataSourceType | ::String), "source", converter: AWS::AuditManager::Converters::DataSourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "source"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListKeywordsForDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of keywords for the control mapping source.
    member keywords : ::Array(::String), "keywords"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the maximum number of results on a page or for an API
    # request call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListNotificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned list of notifications.
    member notifications : ::Array(AWS::AuditManager::Notification), "notifications"

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notifications="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags that the `ListTagsForResource` API returned.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Evidence that's manually added to a control in Audit Manager.
  # `manualEvidence` can be one of the following: `evidenceFileName`,
  # `s3ResourcePath`, or `textResponse`.
  class ManualEvidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 URL of the object that's imported as manual evidence.
    member s3_resource_path : ::String, "s3ResourcePath"

    # The plain text response that's entered and saved as manual evidence.
    member text_response : ::String, "textResponse"

    # The name of the file that's uploaded as manual evidence. This name is
    # populated using the `evidenceFileName` value from the
    # [`GetEvidenceFileUploadUrl`](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_GetEvidenceFileUploadUrl.html)
    # API response.
    member evidence_file_name : ::String, "evidenceFileName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_resource_path="
      @s3_resource_path.inspect(io)
      io << ", text_response="
      io << "[REDACTED]"
      io << ", evidence_file_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The notification that informs a user of an update in Audit Manager. For
  # example, this includes the notification that's sent when a control set
  # is delegated for review.
  class Notification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the notification.
    member id : ::String, "id"

    # The identifier for the assessment.
    member assessment_id : ::String, "assessmentId"

    # The name of the related assessment.
    member assessment_name : ::String, "assessmentName"

    # The identifier for the control set.
    member control_set_id : ::String, "controlSetId"

    # Specifies the name of the control set that the notification is about.
    member control_set_name : ::String, "controlSetName"

    # The description of the notification.
    member description : ::String, "description"

    # The time when the notification was sent.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::EpochSecondsConverter

    # The sender of the notification.
    member source : ::String, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", control_set_id="
      @control_set_id.inspect(io)
      io << ", control_set_name="
      @control_set_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", event_time="
      @event_time.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ObjectTypeEnum, ObjectTypeEnum,
    {Assessment, "ASSESSMENT", ""},
    {ControlSet, "CONTROL_SET", ""},
    {Control, "CONTROL", ""},
    {Delegation, "DELEGATION", ""},
    {AssessmentReport, "ASSESSMENT_REPORT", ""},
  )

  class RegisterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The KMS key details.
    member kms_key : ::String, "kmsKey"

    # The delegated administrator account for Audit Manager.
    member delegated_admin_account : ::String, "delegatedAdminAccount"

    define_shape_methods
  end

  class RegisterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the account registration request.
    member status : (AWS::AuditManager::AccountStatus | ::String), "status", converter: AWS::AuditManager::Converters::AccountStatus

    define_shape_methods
  end

  class RegisterOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the delegated administrator account.
    member admin_account_id : ::String, "adminAccountId", required: true

    define_shape_methods
  end

  class RegisterOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the delegated administrator account.
    member admin_account_id : ::String, "adminAccountId"

    # The identifier for the organization.
    member organization_id : ::String, "organizationId"

    define_shape_methods
  end

  # A system asset that's evaluated in an Audit Manager assessment.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the resource.
    member arn : ::String, "arn"

    # The value of the resource.
    member value : ::String, "value"

    # The evaluation status for a resource that was assessed when collecting
    # compliance check evidence.
    #
    # - Audit Manager classes the resource as non-compliant if Security Hub
    #   CSPM reports a *Fail* result, or if Config reports a *Non-compliant*
    #   result.
    # - Audit Manager classes the resource as compliant if Security Hub CSPM
    #   reports a *Pass* result, or if Config reports a *Compliant* result.
    # - If a compliance check isn't available or applicable, then no
    #   compliance evaluation can be made for that resource. This is the
    #   case if a resource assessment uses Config or Security Hub CSPM as
    #   the underlying data source type, but those services aren't enabled.
    #   This is also the case if the resource assessment uses an underlying
    #   data source type that doesn't support compliance checks (such as
    #   manual evidence, Amazon Web Services API calls, or CloudTrail).
    member compliance_check : ::String, "complianceCheck"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier for the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that's affected by the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource that's specified in the request can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The wrapper that contains the Audit Manager role information of the
  # current user. This includes the role type and IAM Amazon Resource Name
  # (ARN).
  class Role
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of customer persona.
    #
    # **Note:**
    #
    # In `CreateAssessment`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `UpdateSettings`, `roleType` can only be `PROCESS_OWNER`.
    #
    # In `BatchCreateDelegationByAssessment`, `roleType` can only be
    # `RESOURCE_OWNER`.
    member role_type : (AWS::AuditManager::RoleType | ::String), "roleType", converter: AWS::AuditManager::Converters::RoleType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::RoleType, RoleType,
    {ProcessOwner, "PROCESS_OWNER", ""},
    {ResourceOwner, "RESOURCE_OWNER", ""},
  )

  # The wrapper that contains the Amazon Web Services accounts that are in
  # scope for the assessment.
  #
  # **Note:**
  #
  # You no longer need to specify which Amazon Web Services services are in
  # scope when you create or update an assessment. Audit Manager infers the
  # services in scope by examining your assessment controls and their data
  # sources, and then mapping this information to the relevant Amazon Web
  # Services services.
  #
  # If an underlying data source changes for your assessment, we
  # automatically update the services scope as needed to reflect the correct
  # Amazon Web Services services. This ensures that your assessment collects
  # accurate and comprehensive evidence about all of the relevant services
  # in your AWS environment.
  class Scope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services accounts that are included in the scope of the
    # assessment.
    member aws_accounts : ::Array(AWS::AuditManager::AWSAccount), "awsAccounts"

    # **Deprecated.** You can't specify services in scope when
    # creating/updating an assessment. If you use the parameter to specify
    # one or more AWS services, Audit Manager ignores the input. Instead the
    # value of the parameter will show as empty indicating that the services
    # are defined and managed by Audit Manager.
    #
    # The Amazon Web Services services that are included in the scope of the
    # assessment.
    #
    # **Important:**
    #
    # This API parameter is no longer supported. If you use this parameter
    # to specify one or more Amazon Web Services services, Audit Manager
    # ignores this input. Instead, the value for `awsServices` will show as
    # empty.
    member aws_services : ::Array(AWS::AuditManager::AWSService), "awsServices"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_accounts="
      io << "[REDACTED]"
      io << ", aws_services="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The metadata that's associated with the Amazon Web Services service.
  class ServiceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services service.
    member name : ::String, "name"

    # The display name of the Amazon Web Services service.
    member display_name : ::String, "displayName"

    # The description of the Amazon Web Services service.
    member description : ::String, "description"

    # The category that the Amazon Web Services service belongs to, such as
    # compute, storage, or database.
    member category : ::String, "category"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You've reached your account quota for this resource type. To perform the
  # requested action, delete some existing resources or [request a quota
  # increase](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html)
  # from the Service Quotas console. For a list of Audit Manager service
  # quotas, see [Quotas and restrictions for Audit
  # Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/service-quotas.html).
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::SettingAttribute, SettingAttribute,
    {All, "ALL", ""},
    {IsAwsOrgEnabled, "IS_AWS_ORG_ENABLED", ""},
    {SnsTopic, "SNS_TOPIC", ""},
    {DefaultAssessmentReportsDestination, "DEFAULT_ASSESSMENT_REPORTS_DESTINATION", ""},
    {DefaultProcessOwners, "DEFAULT_PROCESS_OWNERS", ""},
    {EvidenceFinderEnablement, "EVIDENCE_FINDER_ENABLEMENT", ""},
    {DeregistrationPolicy, "DEREGISTRATION_POLICY", ""},
    {DefaultExportDestination, "DEFAULT_EXPORT_DESTINATION", ""},
  )

  # The settings object that holds all supported Audit Manager settings.
  class Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Organizations is enabled.
    member is_aws_org_enabled : ::Bool, "isAwsOrgEnabled"

    # The designated Amazon Simple Notification Service (Amazon SNS) topic.
    member sns_topic : ::String, "snsTopic"

    # The default S3 destination bucket for storing assessment reports.
    member default_assessment_reports_destination : AWS::AuditManager::AssessmentReportsDestination, "defaultAssessmentReportsDestination"

    # The designated default audit owners.
    member default_process_owners : ::Array(AWS::AuditManager::Role), "defaultProcessOwners"

    # The KMS key details.
    member kms_key : ::String, "kmsKey"

    # The current evidence finder status and event data store details.
    member evidence_finder_enablement : AWS::AuditManager::EvidenceFinderEnablement, "evidenceFinderEnablement"

    # The deregistration policy for your Audit Manager data. You can use
    # this attribute to determine how your data is handled when you
    # deregister Audit Manager.
    member deregistration_policy : AWS::AuditManager::DeregistrationPolicy, "deregistrationPolicy"

    # The default S3 destination bucket for storing evidence finder exports.
    member default_export_destination : AWS::AuditManager::DefaultExportDestination, "defaultExportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " is_aws_org_enabled="
      @is_aws_org_enabled.inspect(io)
      io << ", sns_topic="
      io << "[REDACTED]"
      io << ", default_assessment_reports_destination="
      io << "[REDACTED]"
      io << ", default_process_owners="
      io << "[REDACTED]"
      io << ", kms_key="
      @kms_key.inspect(io)
      io << ", evidence_finder_enablement="
      @evidence_finder_enablement.inspect(io)
      io << ", deregistration_policy="
      @deregistration_policy.inspect(io)
      io << ", default_export_destination="
      @default_export_destination.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ShareRequestAction, ShareRequestAction,
    {Accept, "ACCEPT", ""},
    {Decline, "DECLINE", ""},
    {Revoke, "REVOKE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ShareRequestStatus, ShareRequestStatus,
    {Active, "ACTIVE", ""},
    {Replicating, "REPLICATING", ""},
    {Shared, "SHARED", ""},
    {Expiring, "EXPIRING", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
    {Declined, "DECLINED", ""},
    {Revoked, "REVOKED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ShareRequestType, ShareRequestType,
    {Sent, "SENT", ""},
    {Received, "RECEIVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::SourceFrequency, SourceFrequency,
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
  )

  # A keyword that relates to the control data source.
  #
  # For manual evidence, this keyword indicates if the manual evidence is a
  # file or text.
  #
  # For automated evidence, this keyword identifies a specific CloudTrail
  # event, Config rule, Security Hub CSPM control, or Amazon Web Services
  # API name.
  #
  # To learn more about the supported keywords that you can use when mapping
  # a control data source, see the following pages in the *Audit Manager
  # User Guide*:
  #
  # - [Config rules supported by Audit
  #   Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-config.html)
  # - [Security Hub CSPM controls supported by Audit
  #   Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-ash.html)
  # - [API calls supported by Audit
  #   Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-api.html)
  # - [CloudTrail event names supported by Audit
  #   Manager](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-cloudtrail.html)
  class SourceKeyword
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The input method for the keyword.
    #
    # - `SELECT_FROM_LIST` is used when mapping a data source for automated
    #   evidence. When `keywordInputType` is `SELECT_FROM_LIST`, a keyword
    #   must be selected to collect automated evidence. For example, this
    #   keyword can be a CloudTrail event name, a rule name for Config, a
    #   Security Hub CSPM control, or the name of an Amazon Web Services API
    #   call.
    #
    # `UPLOAD_FILE` and `INPUT_TEXT` are only used when mapping a data
    # source for manual evidence.
    #
    # - When `keywordInputType` is `UPLOAD_FILE`, a file must be uploaded as
    #   manual evidence.
    # - When `keywordInputType` is `INPUT_TEXT`, text must be entered as
    #   manual evidence.
    member keyword_input_type : (AWS::AuditManager::KeywordInputType | ::String), "keywordInputType", converter: AWS::AuditManager::Converters::KeywordInputType

    # The value of the keyword that's used when mapping a control data
    # source. For example, this can be a CloudTrail event name, a rule name
    # for Config, a Security Hub CSPM control, or the name of an Amazon Web
    # Services API call.
    #
    # If you’re mapping a data source to a rule in Config, the
    # `keywordValue` that you specify depends on the type of rule:
    #
    # - For [managed
    #   rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config_use-managed-rules.html),
    #   you can use the rule identifier as the `keywordValue`. You can find
    #   the rule identifier from the [list of Config managed
    #   rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html).
    #   For some rules, the rule identifier is different from the rule name.
    #   For example, the rule name `restricted-ssh` has the following rule
    #   identifier: `INCOMING_SSH_DISABLED`. Make sure to use the rule
    #   identifier, not the rule name. Keyword example for managed rules:
    #   Managed rule name:
    #   [s3-bucket-acl-prohibited](https://docs.aws.amazon.com/config/latest/developerguide/s3-bucket-acl-prohibited.html)
    #   `keywordValue`: `S3_BUCKET_ACL_PROHIBITED`
    #
    # For [custom
    # rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config_develop-rules.html),
    # you form the `keywordValue` by adding the `Custom_` prefix to the rule
    # name. This prefix distinguishes the custom rule from a managed rule.
    #
    # Keyword example for custom rules:
    #
    # - Custom rule name: my-custom-config-rule `keywordValue`:
    #   `Custom_my-custom-config-rule`
    #
    # For [service-linked
    # rules](https://docs.aws.amazon.com/config/latest/developerguide/service-linked-awsconfig-rules.html),
    # you form the `keywordValue` by adding the `Custom_` prefix to the rule
    # name. In addition, you remove the suffix ID that appears at the end of
    # the rule name.
    #
    # Keyword examples for service-linked rules:
    #
    # - Service-linked rule name:
    #   CustomRuleForAccount-conformance-pack-szsm1uv0w `keywordValue`:
    #   `Custom_CustomRuleForAccount-conformance-pack`
    # - Service-linked rule name:
    #   OrgConfigRule-s3-bucket-versioning-enabled-dbgzf8ba `keywordValue`:
    #   `Custom_OrgConfigRule-s3-bucket-versioning-enabled`
    #
    # **Important:**
    #
    # The `keywordValue` is case sensitive. If you enter a value
    # incorrectly, Audit Manager might not recognize the data source
    # mapping. As a result, you might not successfully collect evidence from
    # that data source as intended.
    #
    # Keep in mind the following requirements, depending on the data source
    # type that you're using.
    #
    # - For Config: - For managed rules, make sure that the `keywordValue`
    #   is the rule identifier in `ALL_CAPS_WITH_UNDERSCORES`. For example,
    #   `CLOUDWATCH_LOG_GROUP_ENCRYPTED`. For accuracy, we recommend that
    #   you reference the list of [supported Config managed
    #   rules](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-config.html).
    #   - For custom rules, make sure that the `keywordValue` has the
    #   `Custom_` prefix followed by the custom rule name. The format of the
    #   custom rule name itself may vary. For accuracy, we recommend that
    #   you visit the [Config
    #   console](https://console.aws.amazon.com/config/) to verify your
    #   custom rule name.
    # - For Security Hub CSPM: The format varies for Security Hub CSPM
    #   control names. For accuracy, we recommend that you reference the
    #   list of [supported Security Hub CSPM
    #   controls](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-ash.html).
    # - For Amazon Web Services API calls: Make sure that the `keywordValue`
    #   is written as `serviceprefix_ActionName`. For example,
    #   `iam_ListGroups`. For accuracy, we recommend that you reference the
    #   list of [supported API
    #   calls](https://docs.aws.amazon.com/audit-manager/latest/userguide/control-data-sources-api.html).
    # - For CloudTrail: Make sure that the `keywordValue` is written as
    #   `serviceprefix_ActionName`. For example, `cloudtrail_StartLogging`.
    #   For accuracy, we recommend that you review the Amazon Web Services
    #   service prefix and action names in the [Service Authorization
    #   Reference](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html).
    member keyword_value : ::String, "keywordValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::SourceSetUpOption, SourceSetUpOption,
    {SystemControlsMapping, "System_Controls_Mapping", ""},
    {ProceduralControlsMapping, "Procedural_Controls_Mapping", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::SourceType, SourceType,
    {AwsCloudtrail, "AWS_Cloudtrail", ""},
    {AwsConfig, "AWS_Config", ""},
    {AwsSecurityHub, "AWS_Security_Hub", ""},
    {AwsApiCall, "AWS_API_Call", ""},
    {Manual, "MANUAL", ""},
    {CommonControl, "Common_Control", ""},
    {CoreControl, "Core_Control", ""},
  )

  class StartAssessmentFrameworkShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom framework to be shared.
    member framework_id : ::String, "frameworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "frameworkId"}

    # **Required.**
    # The Amazon Web Services account of the recipient.
    member destination_account : ::String, "destinationAccount", required: true

    # **Required.**
    # The Amazon Web Services Region of the recipient.
    member destination_region : ::String, "destinationRegion", required: true

    # An optional comment from the sender about the share request.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class StartAssessmentFrameworkShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The share request that's created by the
    # `StartAssessmentFrameworkShare` API.
    member assessment_framework_share_request : AWS::AuditManager::AssessmentFrameworkShareRequest, "assessmentFrameworkShareRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_framework_share_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags that are associated with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Short for uniform resource locator. A URL is used as a unique identifier
  # to locate a resource on the internet.
  class URL
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or word that's used as a hyperlink to the URL.
    member hyperlink_name : ::String, "hyperlinkName"

    # The unique identifier for the internet resource.
    member link : ::String, "link"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The name or key of the tag.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAssessmentControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The unique identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    # The status of the control.
    member control_status : (AWS::AuditManager::ControlStatus | ::String), "controlStatus", converter: AWS::AuditManager::Converters::ControlStatus

    # The comment body text for the control.
    member comment_body : ::String, "commentBody"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_id="
      @assessment_id.inspect(io)
      io << ", control_set_id="
      @control_set_id.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", control_status="
      @control_status.inspect(io)
      io << ", comment_body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the updated control set that the `UpdateAssessmentControl`
    # API returned.
    member control : AWS::AuditManager::AssessmentControl, "control"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentControlSetStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The unique identifier for the control set.
    member control_set_id : ::String, "controlSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlSetId"}

    # **Required.**
    # The status of the control set that's being updated.
    member status : (AWS::AuditManager::ControlSetStatus | ::String), "status", converter: AWS::AuditManager::Converters::ControlSetStatus, required: true

    # **Required.**
    # The comment that's related to the status update.
    member comment : ::String, "comment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_id="
      @assessment_id.inspect(io)
      io << ", control_set_id="
      @control_set_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentControlSetStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the updated control set that the
    # `UpdateAssessmentControlSetStatus` API returned.
    member control_set : AWS::AuditManager::AssessmentControlSet, "controlSet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control_set="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A `controlSet` entity that represents a collection of controls in Audit
  # Manager. This doesn't contain the control set ID.
  class UpdateAssessmentFrameworkControlSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the control set.
    member name : ::String, "name", required: true

    # **Required.**
    # The list of controls that are contained within the control set.
    member controls : ::Array(AWS::AuditManager::CreateAssessmentFrameworkControl), "controls", required: true

    # The unique identifier for the control set.
    member id : ::String, "id"

    define_shape_methods
  end

  class UpdateAssessmentFrameworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the framework.
    member framework_id : ::String, "frameworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "frameworkId"}

    # **Required.**
    # The name of the framework to be updated.
    member name : ::String, "name", required: true

    # The description of the updated framework.
    member description : ::String, "description"

    # The compliance type that the new custom framework supports, such as
    # CIS or HIPAA.
    member compliance_type : ::String, "complianceType"

    # **Required.**
    # The control sets that are associated with the framework.
    #
    # **Note:**
    #
    # The `Controls` object returns a partial response when called through
    # Framework APIs. For a complete `Controls` object, use `GetControl`.
    member control_sets : ::Array(AWS::AuditManager::UpdateAssessmentFrameworkControlSet), "controlSets", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " framework_id="
      @framework_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", compliance_type="
      io << "[REDACTED]"
      io << ", control_sets="
      @control_sets.inspect(io)
      io << ">"
    end
  end

  class UpdateAssessmentFrameworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The framework object.
    member framework : AWS::AuditManager::Framework, "framework"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " framework="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentFrameworkShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the share request.
    member request_id : ::String, "requestId", ignore_serialize: true, required: true, http: {location: :label, wire: "requestId"}

    # **Required.**
    # Specifies whether the share request is a sent request or a received
    # request.
    member request_type : (AWS::AuditManager::ShareRequestType | ::String), "requestType", converter: AWS::AuditManager::Converters::ShareRequestType, required: true

    # **Required.**
    # Specifies the update action for the share request.
    member action : (AWS::AuditManager::ShareRequestAction | ::String), "action", converter: AWS::AuditManager::Converters::ShareRequestAction, required: true

    define_shape_methods
  end

  class UpdateAssessmentFrameworkShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated share request that's returned by the
    # `UpdateAssessmentFrameworkShare` operation.
    member assessment_framework_share_request : AWS::AuditManager::AssessmentFrameworkShareRequest, "assessmentFrameworkShareRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_framework_share_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # The name of the assessment to be updated.
    member assessment_name : ::String, "assessmentName"

    # The description of the assessment.
    member assessment_description : ::String, "assessmentDescription"

    # **Required.**
    # The scope of the assessment.
    member scope : AWS::AuditManager::Scope, "scope", required: true

    # The assessment report storage destination for the assessment that's
    # being updated.
    member assessment_reports_destination : AWS::AuditManager::AssessmentReportsDestination, "assessmentReportsDestination"

    # The list of roles for the assessment.
    member roles : ::Array(AWS::AuditManager::Role), "roles"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_id="
      @assessment_id.inspect(io)
      io << ", assessment_name="
      io << "[REDACTED]"
      io << ", assessment_description="
      io << "[REDACTED]"
      io << ", scope="
      io << "[REDACTED]"
      io << ", assessment_reports_destination="
      io << "[REDACTED]"
      io << ", roles="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object for the `UpdateAssessment` API. This is the name
    # of the updated assessment.
    member assessment : AWS::AuditManager::Assessment, "assessment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssessmentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the assessment.
    member assessment_id : ::String, "assessmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "assessmentId"}

    # **Required.**
    # The current status of the assessment.
    member status : (AWS::AuditManager::AssessmentStatus | ::String), "status", converter: AWS::AuditManager::Converters::AssessmentStatus, required: true

    define_shape_methods
  end

  class UpdateAssessmentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the updated assessment that the `UpdateAssessmentStatus`
    # API returned.
    member assessment : AWS::AuditManager::Assessment, "assessment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the control.
    member control_id : ::String, "controlId", ignore_serialize: true, required: true, http: {location: :label, wire: "controlId"}

    # **Required.**
    # The name of the updated control.
    member name : ::String, "name", required: true

    # The optional description of the control.
    member description : ::String, "description"

    # The steps that you should follow to determine if the control is met.
    member testing_information : ::String, "testingInformation"

    # The title of the action plan for remediating the control.
    member action_plan_title : ::String, "actionPlanTitle"

    # The recommended actions to carry out if the control isn't fulfilled.
    member action_plan_instructions : ::String, "actionPlanInstructions"

    # **Required.**
    # The data mapping sources for the control.
    member control_mapping_sources : ::Array(AWS::AuditManager::ControlMappingSource), "controlMappingSources", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control_id="
      @control_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", testing_information="
      io << "[REDACTED]"
      io << ", action_plan_title="
      io << "[REDACTED]"
      io << ", action_plan_instructions="
      io << "[REDACTED]"
      io << ", control_mapping_sources="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the updated control set that the `UpdateControl` API
    # returned.
    member control : AWS::AuditManager::Control, "control"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Simple Notification Service (Amazon SNS) topic that Audit
    # Manager sends notifications to.
    member sns_topic : ::String, "snsTopic"

    # The default S3 destination bucket for storing assessment reports.
    member default_assessment_reports_destination : AWS::AuditManager::AssessmentReportsDestination, "defaultAssessmentReportsDestination"

    # A list of the default audit owners.
    member default_process_owners : ::Array(AWS::AuditManager::Role), "defaultProcessOwners"

    # The KMS key details.
    member kms_key : ::String, "kmsKey"

    # Specifies whether the evidence finder feature is enabled. Change this
    # attribute to enable or disable evidence finder.
    #
    # **Important:**
    #
    # When you use this attribute to disable evidence finder, Audit Manager
    # deletes the event data store that’s used to query your evidence
    # data. As a result, you can’t re-enable evidence finder and use the
    # feature again. Your only alternative is to
    # [deregister](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_DeregisterAccount.html)
    # and then
    # [re-register](https://docs.aws.amazon.com/audit-manager/latest/APIReference/API_RegisterAccount.html)
    # Audit Manager.
    member evidence_finder_enabled : ::Bool, "evidenceFinderEnabled"

    # The deregistration policy for your Audit Manager data. You can use
    # this attribute to determine how your data is handled when you
    # deregister Audit Manager.
    member deregistration_policy : AWS::AuditManager::DeregistrationPolicy, "deregistrationPolicy"

    # The default S3 destination bucket for storing evidence finder exports.
    member default_export_destination : AWS::AuditManager::DefaultExportDestination, "defaultExportDestination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sns_topic="
      @sns_topic.inspect(io)
      io << ", default_assessment_reports_destination="
      io << "[REDACTED]"
      io << ", default_process_owners="
      io << "[REDACTED]"
      io << ", kms_key="
      @kms_key.inspect(io)
      io << ", evidence_finder_enabled="
      @evidence_finder_enabled.inspect(io)
      io << ", deregistration_policy="
      @deregistration_policy.inspect(io)
      io << ", default_export_destination="
      @default_export_destination.inspect(io)
      io << ">"
    end
  end

  class UpdateSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current list of settings.
    member settings : AWS::AuditManager::Settings, "settings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateAssessmentReportIntegrityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The relative path of the Amazon S3 bucket that the assessment report
    # is stored in.
    member s3_relative_path : ::String, "s3RelativePath", required: true

    define_shape_methods
  end

  class ValidateAssessmentReportIntegrityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the signature key is valid.
    member signature_valid : ::Bool, "signatureValid"

    # The signature algorithm that's used to code sign the assessment report
    # file.
    member signature_algorithm : ::String, "signatureAlgorithm"

    # The date and time signature that specifies when the assessment report
    # was created.
    member signature_date_time : ::String, "signatureDateTime"

    # The unique identifier for the validation signature key.
    member signature_key_id : ::String, "signatureKeyId"

    # Represents any errors that occurred when validating the assessment
    # report.
    member validation_errors : ::Array(::String), "validationErrors"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason the request failed validation.
    member reason : (AWS::AuditManager::ValidationExceptionReason | ::String), "reason", converter: AWS::AuditManager::Converters::ValidationExceptionReason

    # The fields that caused the error, if applicable.
    member fields : ::Array(AWS::AuditManager::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The request has invalid or missing parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Indicates that the request has invalid or missing parameters for the
  # field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the validation error.
    member name : ::String, "name", required: true

    # **Required.**
    # The body of the error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AuditManager::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
