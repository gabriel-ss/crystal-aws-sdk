require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SecurityIR
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource which lead to the access denial.
    member message : ::String, "message"

    define_shape_methods
  end

  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::ActionType, ActionType,
    {EvidenceCollection, "Evidence", ""},
    {InvestigationAnalysis, "Investigation", ""},
    {Summarization, "Summarization", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::AwsRegion, AwsRegion,
    {AfSouth1, "af-south-1", ""},
    {ApEast1, "ap-east-1", ""},
    {ApEast2, "ap-east-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApSouth2, "ap-south-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {ApSoutheast6, "ap-southeast-6", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {CaCentral1, "ca-central-1", ""},
    {CaWest1, "ca-west-1", ""},
    {CnNorth1, "cn-north-1", ""},
    {CnNorthwest1, "cn-northwest-1", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuCentral2, "eu-central-2", ""},
    {EuNorth1, "eu-north-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {IlCentral1, "il-central-1", ""},
    {MeCentral1, "me-central-1", ""},
    {MeSouth1, "me-south-1", ""},
    {MxCentral1, "mx-central-1", ""},
    {SaEast1, "sa-east-1", ""},
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
  )

  class BatchGetMemberAccountDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element used in combination with BatchGetMemberAccountDetails
    # to identify the membership ID to query.
    member membership_id : ::String, "membershipId", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipId"}

    # **Required.**
    # Optional element to query the membership relationship status to a
    # provided list of account IDs.
    #
    # **Note:**
    #
    # AWS account ID's may appear less than 12 characters and need to be
    # zero-prepended. An example would be `123123123` which is nine digits,
    # and with zero-prepend would be `000123123123`. Not zero-prepending to
    # 12 digits could result in errors.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class BatchGetMemberAccountDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response element providing responses for requests to
    # GetMembershipAccountDetails.
    member items : ::Array(AWS::SecurityIR::GetMembershipAccountDetailItem), "items"

    # The response element providing error messages for requests to
    # GetMembershipAccountDetails.
    member errors : ::Array(AWS::SecurityIR::GetMembershipAccountDetailError), "errors"

    define_shape_methods
  end

  class CancelMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership to cancel.
    member membership_id : ::String, "membershipId", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipId"}

    define_shape_methods
  end

  class CancelMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the membership that was canceled.
    member membership_id : ::String, "membershipId", required: true

    define_shape_methods
  end

  class CaseAttachmentAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member attachment_id : ::String, "attachmentId", required: true

    # **Required.**
    member file_name : ::String, "fileName", required: true

    # **Required.**
    member attachment_status : (AWS::SecurityIR::CaseAttachmentStatus | ::String), "attachmentStatus", converter: AWS::SecurityIR::Converters::CaseAttachmentStatus, required: true

    # **Required.**
    member creator : ::String, "creator", required: true

    # **Required.**
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attachment_id="
      @attachment_id.inspect(io)
      io << ", file_name="
      io << "[REDACTED]"
      io << ", attachment_status="
      @attachment_status.inspect(io)
      io << ", creator="
      @creator.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::CaseAttachmentStatus, CaseAttachmentStatus,
    {Verified, "Verified", ""},
    {Failed, "Failed", ""},
    {Pending, "Pending", ""},
  )

  class CaseEditItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter

    member principal : ::String, "principal"

    member action : ::String, "action"

    member message : ::String, "message"

    define_shape_methods
  end

  # Represents a single metadata entry associated with a case. Each entry
  # consists of a key-value pair that provides additional contextual
  # information about the case, such as classification tags, custom
  # attributes, or system-generated properties.
  class CaseMetadataEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the metadata field. This key uniquely identifies
    # the type of metadata being stored, such as "severity", "category", or
    # "assignee".
    member key : ::String, "key", required: true

    # **Required.**
    # The value associated with the metadata key. This contains the actual
    # data for the metadata field identified by the key.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::CaseStatus, CaseStatus,
    {Submitted, "Submitted", ""},
    {Acknowledged, "Acknowledged", ""},
    {DetectionAndAnalysis, "Detection and Analysis", ""},
    {ContainmentEradicationAndRecovery, "Containment, Eradication and Recovery", ""},
    {PostIncidentActivities, "Post-incident Activities", ""},
    {ReadyToClose, "Ready to Close", ""},
    {Closed, "Closed", ""},
  )

  class CloseCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element used in combination with CloseCase to identify the
    # case ID to close.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class CloseCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A response element providing responses for requests to CloseCase. This
    # element responds `Closed` if successful.
    member case_status : (AWS::SecurityIR::CaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::CaseStatus

    # A response element providing responses for requests to CloseCase. This
    # element responds with the ISO-8601 formatted timestamp of the moment
    # when the case was closed.
    member closed_date : ::Time, "closedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::ClosureCode, ClosureCode,
    {InvestigationCompleted, "Investigation Completed", ""},
    {NotResolved, "Not Resolved", ""},
    {FalsePositive, "False Positive", ""},
    {Duplicate, "Duplicate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::CommunicationType, CommunicationType,
    {CaseCreated, "Case Created", ""},
    {CaseUpdated, "Case Updated", ""},
    {CaseAcknowledged, "Case Acknowledged", ""},
    {CaseClosed, "Case Closed", ""},
    {CaseUpdatedToServiceManaged, "Case Updated To Service Managed", ""},
    {CaseUpdateCaseStatus, "Case Status Updated", ""},
    {CasePendingCustomerActionReminder, "Case Pending Customer Action Reminder", ""},
    {CaseAttachmentUrlUploaded, "Case Attachment Url Uploaded", ""},
    {CaseCommentAdded, "Case Comment Added", ""},
    {CaseCommentUpdated, "Case Comment Updated", ""},
    {MembershipCreated, "Membership Created", ""},
    {MembershipUpdated, "Membership Updated", ""},
    {MembershipCancelled, "Membership Cancelled", ""},
    {RegisterDelegatedAdministrator, "Register Delegated Administrator", ""},
    {DeregisterDelegatedAdministrator, "Deregister Delegated Administrator", ""},
    {DisableAwsServiceAccess, "Disable AWS Service Access", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # **Required.**
    # The ID of the conflicting resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the conflicting resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Returned when there is a conflict with the current state of the
  # resource.
  #
  # For UpdateResolverType, this error may occur when attempting to change
  # an AWS-supported case to Self-managed, which is not supported.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateCaseCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element used in combination with CreateCaseComment to specify
    # a case ID.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Note:**
    #
    # The `clientToken` field is an idempotency key used to ensure that
    # repeated attempts for a single action will be ignored by the server
    # during retries. A caller supplied unique ID (typically a UUID) should
    # be provided.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required element used in combination with CreateCaseComment to add
    # content for the new comment.
    member body : ::String, "body", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCaseCommentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element indicating the new comment ID.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class CreateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Note:**
    #
    # The `clientToken` field is an idempotency key used to ensure that
    # repeated attempts for a single action will be ignored by the server
    # during retries. A caller supplied unique ID (typically a UUID) should
    # be provided.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required element used in combination with CreateCase to identify the
    # resolver type.
    member resolver_type : (AWS::SecurityIR::ResolverType | ::String), "resolverType", converter: AWS::SecurityIR::Converters::ResolverType, required: true

    # **Required.**
    # Required element used in combination with CreateCase to provide a
    # title for the new case.
    member title : ::String, "title", required: true

    # **Required.**
    # Required element used in combination with CreateCase
    #
    # to provide a description for the new case.
    member description : ::String, "description", required: true

    # **Required.**
    # Required element used in combination with CreateCase to provide an
    # engagement type for the new cases. Available engagement types include
    # Security Incident | Investigation
    member engagement_type : (AWS::SecurityIR::EngagementType | ::String), "engagementType", converter: AWS::SecurityIR::Converters::EngagementType, required: true

    # **Required.**
    # Required element used in combination with CreateCase to provide an
    # initial start date for the unauthorized activity.
    member reported_incident_start_date : ::Time, "reportedIncidentStartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Required element used in combination with CreateCase to provide a list
    # of impacted accounts.
    #
    # **Note:**
    #
    # AWS account ID's may appear less than 12 characters and need to be
    # zero-prepended. An example would be `123123123` which is nine digits,
    # and with zero-prepend would be `000123123123`. Not zero-prepending to
    # 12 digits could result in errors.
    member impacted_accounts : ::Array(::String), "impactedAccounts", required: true

    # **Required.**
    # Required element used in combination with CreateCase to provide a list
    # of entities to receive notifications for case updates.
    member watchers : ::Array(AWS::SecurityIR::Watcher), "watchers", required: true

    # An optional element used in combination with CreateCase to provide a
    # list of suspicious internet protocol addresses associated with
    # unauthorized activity.
    member threat_actor_ip_addresses : ::Array(AWS::SecurityIR::ThreatActorIp), "threatActorIpAddresses"

    # An optional element used in combination with CreateCase to provide a
    # list of services impacted.
    member impacted_services : ::Array(::String), "impactedServices"

    # An optional element used in combination with CreateCase to provide a
    # list of impacted regions.
    member impacted_aws_regions : ::Array(AWS::SecurityIR::ImpactedAwsRegion), "impactedAwsRegions"

    # An optional element used in combination with CreateCase to add
    # customer specified tags to a case.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", resolver_type="
      @resolver_type.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", engagement_type="
      @engagement_type.inspect(io)
      io << ", reported_incident_start_date="
      @reported_incident_start_date.inspect(io)
      io << ", impacted_accounts="
      @impacted_accounts.inspect(io)
      io << ", watchers="
      io << "[REDACTED]"
      io << ", threat_actor_ip_addresses="
      io << "[REDACTED]"
      io << ", impacted_services="
      @impacted_services.inspect(io)
      io << ", impacted_aws_regions="
      @impacted_aws_regions.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A response element providing responses for requests to CreateCase.
    # This element responds with the case ID.
    member case_id : ::String, "caseId", required: true

    define_shape_methods
  end

  class CreateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Note:**
    #
    # The `clientToken` field is an idempotency key used to ensure that
    # repeated attempts for a single action will be ignored by the server
    # during retries. A caller supplied unique ID (typically a UUID) should
    # be provided.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required element used in combination with CreateMembership to create a
    # name for the membership.
    member membership_name : ::String, "membershipName", required: true

    # **Required.**
    # Required element used in combination with CreateMembership to add
    # customer incident response team members and trusted partners to the
    # membership.
    member incident_response_team : ::Array(AWS::SecurityIR::IncidentResponder), "incidentResponseTeam", required: true

    # A list of optional features to enable for the membership. These
    # features provide additional capabilities beyond the standard
    # membership functionality.
    member opt_in_features : ::Array(AWS::SecurityIR::OptInFeature), "optInFeatures"

    # Optional element for customer configured tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The `coverEntireOrganization` parameter is a boolean flag that
    # determines whether the membership should be applied to the entire
    # Amazon Web Services Organization. When set to true, the membership
    # will be created for all accounts within the organization. When set to
    # false, the membership will only be created for specified accounts.
    #
    # This parameter is optional. If not specified, the default value is
    # false.
    #
    # - If set to *true*: The membership will automatically include all
    #   existing and future accounts in the Amazon Web Services
    #   Organization.
    # - If set to *false*: The membership will only apply to explicitly
    #   specified accounts.
    member cover_entire_organization : ::Bool, "coverEntireOrganization"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", membership_name="
      io << "[REDACTED]"
      io << ", incident_response_team="
      io << "[REDACTED]"
      io << ", opt_in_features="
      @opt_in_features.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", cover_entire_organization="
      @cover_entire_organization.inspect(io)
      io << ">"
    end
  end

  class CreateMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element for CreateMembership providing the newly created
    # membership ID.
    member membership_id : ::String, "membershipId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::CustomerType, CustomerType,
    {Standalone, "Standalone", ""},
    {Organization, "Organization", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::EngagementType, EngagementType,
    {SecurityIncident, "Security Incident", ""},
    {Investigation, "Investigation", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::ExecutionStatus, ExecutionStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Waiting, "Waiting", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
  )

  class GetCaseAttachmentDownloadUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for GetCaseAttachmentDownloadUrl to identify the case
    # ID for downloading an attachment from.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Required element for GetCaseAttachmentDownloadUrl to identify the
    # attachment ID for downloading an attachment.
    member attachment_id : ::String, "attachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "attachmentId"}

    define_shape_methods
  end

  class GetCaseAttachmentDownloadUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element providing the Amazon S3 presigned URL to download an
    # attachment.
    member attachment_presigned_url : ::String, "attachmentPresignedUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attachment_presigned_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCaseAttachmentUploadUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for GetCaseAttachmentUploadUrl to identify the case
    # ID for uploading an attachment.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Required element for GetCaseAttachmentUploadUrl to identify the file
    # name of the attachment to upload.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # Required element for GetCaseAttachmentUploadUrl to identify the size
    # of the file attachment.
    member content_length : ::Int64, "contentLength", required: true

    # **Note:**
    #
    # The `clientToken` field is an idempotency key used to ensure that
    # repeated attempts for a single action will be ignored by the server
    # during retries. A caller supplied unique ID (typically a UUID) should
    # be provided.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", file_name="
      io << "[REDACTED]"
      io << ", content_length="
      @content_length.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class GetCaseAttachmentUploadUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element providing the Amazon S3 presigned URL to upload the
    # attachment.
    member attachment_presigned_url : ::String, "attachmentPresignedUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attachment_presigned_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for GetCase to identify the requested case ID.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class GetCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Response element for GetCase that provides the case title.
    member title : ::String, "title"

    # Response element for GetCase that provides the case ARN
    member case_arn : ::String, "caseArn"

    # Response element for GetCase that provides contents of the case
    # description.
    member description : ::String, "description"

    # Response element for GetCase that provides the case status. Options
    # for statuses include `Submitted | Detection and Analysis |
    # Eradication, Containment and Recovery | Post-Incident Activities |
    # Closed`
    member case_status : (AWS::SecurityIR::CaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::CaseStatus

    # Response element for GetCase that provides the engagement type.
    # Options for engagement type include `Active Security Event |
    # Investigations`
    member engagement_type : (AWS::SecurityIR::EngagementType | ::String), "engagementType", converter: AWS::SecurityIR::Converters::EngagementType

    # Response element for GetCase that provides the customer provided
    # incident start date.
    member reported_incident_start_date : ::Time, "reportedIncidentStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetCase that provides the actual incident start
    # date as identified by data analysis during the investigation.
    member actual_incident_start_date : ::Time, "actualIncidentStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetCase that provides the impacted regions.
    member impacted_aws_regions : ::Array(AWS::SecurityIR::ImpactedAwsRegion), "impactedAwsRegions"

    # Response element for GetCase that provides a list of suspicious IP
    # addresses associated with unauthorized activity.
    member threat_actor_ip_addresses : ::Array(AWS::SecurityIR::ThreatActorIp), "threatActorIpAddresses"

    # Response element for GetCase that identifies the case is waiting on
    # customer input.
    member pending_action : (AWS::SecurityIR::PendingAction | ::String), "pendingAction", converter: AWS::SecurityIR::Converters::PendingAction

    # Response element for GetCase that provides a list of impacted
    # accounts.
    member impacted_accounts : ::Array(::String), "impactedAccounts"

    # Response element for GetCase that provides a list of Watchers added to
    # the case.
    member watchers : ::Array(AWS::SecurityIR::Watcher), "watchers"

    # Response element for GetCase that provides the date the case was
    # created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetCase that provides the date a case was last
    # modified.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetCase that provides the summary code for why a
    # case was closed.
    member closure_code : (AWS::SecurityIR::ClosureCode | ::String), "closureCode", converter: AWS::SecurityIR::Converters::ClosureCode

    # Response element for GetCase that provides the current resolver types.
    member resolver_type : (AWS::SecurityIR::ResolverType | ::String), "resolverType", converter: AWS::SecurityIR::Converters::ResolverType

    # Response element for GetCase that provides a list of impacted
    # services.
    member impacted_services : ::Array(::String), "impactedServices"

    # Response element for GetCase that provides a list of current case
    # attachments.
    member case_attachments : ::Array(AWS::SecurityIR::CaseAttachmentAttributes), "caseAttachments"

    # Response element for GetCase that provides the date a specified case
    # was closed.
    member closed_date : ::Time, "closedDate", converter: AWS::JSON::EpochSecondsConverter

    # Case response metadata
    member case_metadata : ::Array(AWS::SecurityIR::CaseMetadataEntry), "caseMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", case_arn="
      @case_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", case_status="
      @case_status.inspect(io)
      io << ", engagement_type="
      @engagement_type.inspect(io)
      io << ", reported_incident_start_date="
      @reported_incident_start_date.inspect(io)
      io << ", actual_incident_start_date="
      @actual_incident_start_date.inspect(io)
      io << ", impacted_aws_regions="
      @impacted_aws_regions.inspect(io)
      io << ", threat_actor_ip_addresses="
      io << "[REDACTED]"
      io << ", pending_action="
      @pending_action.inspect(io)
      io << ", impacted_accounts="
      @impacted_accounts.inspect(io)
      io << ", watchers="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", closure_code="
      @closure_code.inspect(io)
      io << ", resolver_type="
      @resolver_type.inspect(io)
      io << ", impacted_services="
      @impacted_services.inspect(io)
      io << ", case_attachments="
      io << "[REDACTED]"
      io << ", closed_date="
      @closed_date.inspect(io)
      io << ", case_metadata="
      @case_metadata.inspect(io)
      io << ">"
    end
  end

  class GetFindingMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the membership to retrieve finding-lifecycle
    # metrics for.
    member membership_id : ::String, "membershipId", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipId"}

    # **Required.**
    # The start of the date range to retrieve metrics for. This value is the
    # beginning of a day-aligned UTC window and is inclusive.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startDate"}

    # **Required.**
    # The end of the date range to retrieve metrics for. This value is the
    # end of a day-aligned UTC window and is inclusive.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endDate"}

    define_shape_methods
  end

  # Finding-lifecycle metrics for a membership over the requested date
  # range.
  class GetFindingMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of findings ingested from AWS Security Hub during the
    # requested date range.
    member findings_ingested_security_hub : ::Int64, "findingsIngestedSecurityHub", required: true

    # **Required.**
    # The number of findings ingested from Amazon GuardDuty during the
    # requested date range.
    member findings_ingested_guard_duty : ::Int64, "findingsIngestedGuardDuty", required: true

    # **Required.**
    # The number of findings triaged during the requested date range.
    member findings_triaged : ::Int64, "findingsTriaged", required: true

    # **Required.**
    # The number of triaged findings that were closed as false positives
    # during the requested date range.
    member findings_triaged_false_positive : ::Int64, "findingsTriagedFalsePositive", required: true

    # **Required.**
    # The number of findings investigated during the requested date range.
    member findings_investigated : ::Int64, "findingsInvestigated", required: true

    # **Required.**
    # The number of investigated findings that were closed as false
    # positives during the requested date range.
    member findings_investigated_false_positive : ::Int64, "findingsInvestigatedFalsePositive", required: true

    # **Required.**
    # The number of findings escalated during the requested date range.
    member findings_escalated : ::Int64, "findingsEscalated", required: true

    # **Required.**
    # The number of escalated findings that were closed as false positives
    # during the requested date range.
    member findings_escalated_false_positive : ::Int64, "findingsEscalatedFalsePositive", required: true

    # **Required.**
    # The number of findings confirmed as true positives during the
    # requested date range.
    member findings_true_positive : ::Int64, "findingsTruePositive", required: true

    # **Required.**
    # The number of findings whose investigation was in progress during the
    # requested date range.
    member findings_investigated_in_progress : ::Int64, "findingsInvestigatedInProgress", required: true

    # **Required.**
    # The number of findings whose escalation was in progress during the
    # requested date range.
    member findings_escalated_in_progress : ::Int64, "findingsEscalatedInProgress", required: true

    # The total number of findings attached to an investigation during the
    # requested date range, before deduplicating to origin findings. This is
    # the wide end of the investigation flow; `findingsInvestigated` is the
    # deduplicated (origin-finding) subset. Optional (additive): older
    # producers deployed before the Clio service change will omit it.
    member total_findings_investigated : ::Int64, "totalFindingsInvestigated"

    # The number of findings whose triage was in progress during the
    # requested date range. These are findings that have been triaged but do
    # not yet have a triage outcome: they have not been sent to
    # investigation, classified as posture, or closed as a triage false
    # positive. Optional (additive): older producers deployed before the
    # Clio service change will omit it.
    member findings_triaged_in_progress : ::Int64, "findingsTriagedInProgress"

    # The number of findings triaged as posture or low-fidelity during the
    # requested date range. These are findings that were triaged out as
    # posture/low-fidelity (triage result "Other") rather than progressing
    # to an investigation. Optional (additive): older producers deployed
    # before the Clio service change will omit it.
    member posture_findings : ::Int64, "postureFindings"

    define_shape_methods
  end

  class GetMembershipAccountDetailError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member account_id : ::String, "accountId", required: true

    # **Required.**
    member error : ::String, "error", required: true

    # **Required.**
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class GetMembershipAccountDetailItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member account_id : ::String, "accountId"

    member relationship_status : (AWS::SecurityIR::MembershipAccountRelationshipStatus | ::String), "relationshipStatus", converter: AWS::SecurityIR::Converters::MembershipAccountRelationshipStatus

    member relationship_type : (AWS::SecurityIR::MembershipAccountRelationshipType | ::String), "relationshipType", converter: AWS::SecurityIR::Converters::MembershipAccountRelationshipType

    define_shape_methods
  end

  class GetMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for GetMembership to identify the membership ID to
    # query.
    member membership_id : ::String, "membershipId", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipId"}

    define_shape_methods
  end

  class GetMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element for GetMembership that provides the queried
    # membership ID.
    member membership_id : ::String, "membershipId", required: true

    # Response element for GetMembership that provides the account
    # configured to manage the membership.
    member account_id : ::String, "accountId"

    # Response element for GetMembership that provides the region configured
    # to manage the membership.
    member region : (AWS::SecurityIR::AwsRegion | ::String), "region", converter: AWS::SecurityIR::Converters::AwsRegion

    # Response element for GetMembership that provides the configured
    # membership name.
    member membership_name : ::String, "membershipName"

    # Response element for GetMembership that provides the membership ARN.
    member membership_arn : ::String, "membershipArn"

    # Response element for GetMembership that provides the current
    # membership status.
    member membership_status : (AWS::SecurityIR::MembershipStatus | ::String), "membershipStatus", converter: AWS::SecurityIR::Converters::MembershipStatus

    # Response element for GetMembership that provides the configured
    # membership activation timestamp.
    member membership_activation_timestamp : ::Time, "membershipActivationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetMembership that provides the configured
    # membership name deactivation timestamp.
    member membership_deactivation_timestamp : ::Time, "membershipDeactivationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Response element for GetMembership that provides the configured
    # membership type. Options include `Standalone | Organizations`.
    member customer_type : (AWS::SecurityIR::CustomerType | ::String), "customerType", converter: AWS::SecurityIR::Converters::CustomerType

    # Response element for GetMembership that provides the number of
    # accounts in the membership.
    member number_of_accounts_covered : ::Int64, "numberOfAccountsCovered"

    # Response element for GetMembership that provides the configured
    # membership incident response team members.
    member incident_response_team : ::Array(AWS::SecurityIR::IncidentResponder), "incidentResponseTeam"

    # Response element for GetMembership that provides the if opt-in
    # features have been enabled.
    member opt_in_features : ::Array(AWS::SecurityIR::OptInFeature), "optInFeatures"

    # The `membershipAccountsConfigurations` field contains the
    # configuration details for member accounts within the Amazon Web
    # Services Organizations membership structure.
    #
    # This field returns a structure containing information about:
    #
    # - Account configurations for member accounts
    # - Membership settings and preferences
    # - Account-level permissions and roles
    member membership_accounts_configurations : AWS::SecurityIR::MembershipAccountsConfigurations, "membershipAccountsConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_id="
      @membership_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", membership_name="
      io << "[REDACTED]"
      io << ", membership_arn="
      @membership_arn.inspect(io)
      io << ", membership_status="
      @membership_status.inspect(io)
      io << ", membership_activation_timestamp="
      @membership_activation_timestamp.inspect(io)
      io << ", membership_deactivation_timestamp="
      @membership_deactivation_timestamp.inspect(io)
      io << ", customer_type="
      @customer_type.inspect(io)
      io << ", number_of_accounts_covered="
      @number_of_accounts_covered.inspect(io)
      io << ", incident_response_team="
      io << "[REDACTED]"
      io << ", opt_in_features="
      @opt_in_features.inspect(io)
      io << ", membership_accounts_configurations="
      @membership_accounts_configurations.inspect(io)
      io << ">"
    end
  end

  class ImpactedAwsRegion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member region : (AWS::SecurityIR::AwsRegion | ::String), "region", converter: AWS::SecurityIR::Converters::AwsRegion, required: true

    define_shape_methods
  end

  class IncidentResponder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member job_title : ::String, "jobTitle", required: true

    # **Required.**
    member email : ::String, "email", required: true

    member communication_preferences : ::Array((AWS::SecurityIR::CommunicationType | ::String)), "communicationPreferences", converter: ::JSON::ArrayConverter(AWS::SecurityIR::Converters::CommunicationType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", job_title="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ", communication_preferences="
      @communication_preferences.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # The number of seconds after which to retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  class InvalidTokenException < ServiceError
    json_error InvalidTokenExceptionPayload, message: message, message_key: "message"
  end

  # Represents a specific action or recommendation generated during a
  # security investigation. Investigation actions provide guidance on steps
  # to take in response to security incidents.
  class InvestigationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the investigation to which this action
    # belongs.
    member investigation_id : ::String, "investigationId", required: true

    # **Required.**
    # The type or category of the investigation action, indicating the
    # nature of the recommended step (e.g., containment, remediation,
    # analysis).
    member action_type : (AWS::SecurityIR::ActionType | ::String), "actionType", converter: AWS::SecurityIR::Converters::ActionType, required: true

    # **Required.**
    # A brief, descriptive title summarizing the investigation action.
    member title : ::String, "title", required: true

    # **Required.**
    # Detailed information about the investigation action, including
    # specific steps, context, and guidance for implementation.
    member content : ::String, "content", required: true

    # **Required.**
    # The current status of the investigation action (e.g., pending, in
    # progress, completed, dismissed).
    member status : (AWS::SecurityIR::ExecutionStatus | ::String), "status", converter: AWS::SecurityIR::Converters::ExecutionStatus, required: true

    # **Required.**
    # The timestamp when the investigation action was last modified or
    # updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter, required: true

    # User feedback associated with this investigation action, including
    # usefulness ratings and comments.
    member feedback : AWS::SecurityIR::InvestigationFeedback, "feedback"

    define_shape_methods
  end

  # Contains user feedback about an investigation action, including ratings
  # and comments to help improve investigation quality.
  class InvestigationFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A rating indicating how useful the investigation action was to the
    # user.
    member usefulness : (AWS::SecurityIR::UsefulnessRating | ::String), "usefulness", converter: AWS::SecurityIR::Converters::UsefulnessRating

    # Optional text feedback providing additional details about the
    # usefulness rating or suggestions for improvement.
    member comment : ::String, "comment"

    # The timestamp when the feedback was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListCaseEditsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string that, if supplied, must be copied from the output
    # of a previous call to ListCaseEdits. When provided in this manner, the
    # API fetches the next page of results.
    member next_token : ::String, "nextToken"

    # Optional element to identify how many results to obtain. There is a
    # maximum value of 25.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # Required element used with ListCaseEdits to identify the case to
    # query.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class ListCaseEditsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional string that, if supplied on subsequent calls to
    # ListCaseEdits, allows the API to fetch the next page of results.
    member next_token : ::String, "nextToken"

    # Response element for ListCaseEdits that includes the action, event
    # timestamp, message, and principal for the response.
    member items : ::Array(AWS::SecurityIR::CaseEditItem), "items"

    # Response element for ListCaseEdits that identifies the total number of
    # edits.
    member total : ::Int32, "total"

    define_shape_methods
  end

  class ListCasesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member case_id : ::String, "caseId", required: true

    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    member title : ::String, "title"

    member case_arn : ::String, "caseArn"

    member engagement_type : (AWS::SecurityIR::EngagementType | ::String), "engagementType", converter: AWS::SecurityIR::Converters::EngagementType

    member case_status : (AWS::SecurityIR::CaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::CaseStatus

    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    member closed_date : ::Time, "closedDate", converter: AWS::JSON::EpochSecondsConverter

    member resolver_type : (AWS::SecurityIR::ResolverType | ::String), "resolverType", converter: AWS::SecurityIR::Converters::ResolverType

    member pending_action : (AWS::SecurityIR::PendingAction | ::String), "pendingAction", converter: AWS::SecurityIR::Converters::PendingAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", case_arn="
      @case_arn.inspect(io)
      io << ", engagement_type="
      @engagement_type.inspect(io)
      io << ", case_status="
      @case_status.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", closed_date="
      @closed_date.inspect(io)
      io << ", resolver_type="
      @resolver_type.inspect(io)
      io << ", pending_action="
      @pending_action.inspect(io)
      io << ">"
    end
  end

  class ListCasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string that, if supplied, must be copied from the output
    # of a previous call to ListCases. When provided in this manner, the API
    # fetches the next page of results.
    member next_token : ::String, "nextToken"

    # Optional element for ListCases to limit the number of responses.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional string that, if supplied on subsequent calls to ListCases,
    # allows the API to fetch the next page of results.
    member next_token : ::String, "nextToken"

    # Response element for ListCases that includes caseARN, caseID,
    # caseStatus, closedDate, createdDate, engagementType, lastUpdatedDate,
    # pendingAction, resolverType, and title for each response.
    member items : ::Array(AWS::SecurityIR::ListCasesItem), "items"

    # Response element for ListCases providing the total number of
    # responses.
    member total : ::Int64, "total"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ", total="
      @total.inspect(io)
      io << ">"
    end
  end

  class ListCommentsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member comment_id : ::String, "commentId", required: true

    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    member creator : ::String, "creator"

    member last_updated_by : ::String, "lastUpdatedBy"

    member body : ::String, "body"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment_id="
      @comment_id.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", creator="
      @creator.inspect(io)
      io << ", last_updated_by="
      @last_updated_by.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListCommentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string that, if supplied, must be copied from the output
    # of a previous call to ListComments. When provided in this manner, the
    # API fetches the next page of results.
    member next_token : ::String, "nextToken"

    # Optional element for ListComments to limit the number of responses.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # Required element for ListComments to designate the case to query.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class ListCommentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional string that, if supplied on subsequent calls to
    # ListComments, allows the API to fetch the next page of results.
    member next_token : ::String, "nextToken"

    # Response element for ListComments providing the body, commentID,
    # createDate, creator, lastUpdatedBy and lastUpdatedDate for each
    # response.
    member items : ::Array(AWS::SecurityIR::ListCommentsItem), "items"

    # Response element for ListComments identifying the number of responses.
    member total : ::Int32, "total"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ", total="
      @total.inspect(io)
      io << ">"
    end
  end

  class ListInvestigationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string that, if supplied, must be copied from the output
    # of a previous call to ListInvestigations. When provided in this
    # manner, the API fetches the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional element for ListInvestigations to limit the number of
    # responses.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # Required element that specifies the unique identifier of the case for
    # which to list investigations.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class ListInvestigationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of investigation actions associated with the returned
    # investigations. Each action represents a specific step or activity
    # performed during the investigation process.
    member investigation_actions : ::Array(AWS::SecurityIR::InvestigationAction), "investigationActions", required: true

    # An optional string that, if supplied on subsequent calls to
    # ListInvestigations, allows the API to fetch the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembershipItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member membership_id : ::String, "membershipId", required: true

    member account_id : ::String, "accountId"

    member region : (AWS::SecurityIR::AwsRegion | ::String), "region", converter: AWS::SecurityIR::Converters::AwsRegion

    member membership_arn : ::String, "membershipArn"

    member membership_status : (AWS::SecurityIR::MembershipStatus | ::String), "membershipStatus", converter: AWS::SecurityIR::Converters::MembershipStatus

    define_shape_methods
  end

  class ListMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string that, if supplied, must be copied from the output
    # of a previous call to ListMemberships. When provided in this manner,
    # the API fetches the next page of results.
    member next_token : ::String, "nextToken"

    # Request element for ListMemberships to limit the number of responses.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional string that, if supplied on subsequent calls to
    # ListMemberships, allows the API to fetch the next page of results.
    member next_token : ::String, "nextToken"

    # Request element for ListMemberships including the accountID,
    # membershipARN, membershipID, membershipStatus, and region for each
    # response.
    member items : ::Array(AWS::SecurityIR::ListMembershipItem), "items"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for ListTagsForResource to provide the ARN to
    # identify a specific resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element for ListTagsForResource providing content for each
    # configured tag.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::MembershipAccountRelationshipStatus, MembershipAccountRelationshipStatus,
    {Associated, "Associated", ""},
    {Disassociated, "Disassociated", ""},
    {Unassociated, "Unassociated", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::MembershipAccountRelationshipType, MembershipAccountRelationshipType,
    {Organization, "Organization", ""},
    {Unrelated, "Unrelated", ""},
  )

  # The `MembershipAccountsConfigurations` structure defines the
  # configuration settings for managing membership accounts withinAmazon Web
  # Services.
  #
  # This structure contains settings that determine how member accounts are
  # configured and managed within your organization, including:
  #
  # - Account configuration preferences
  # - Membership validation rules
  # - Account access settings
  #
  # You can use this structure to define and maintain standardized
  # configurations across multiple member accounts in your organization.
  class MembershipAccountsConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `coverEntireOrganization` field is a boolean value that determines
    # whether the membership configuration applies to all accounts within an
    # Amazon Web Services Organization.
    #
    # When set to `true`, the configuration will be applied across all
    # accounts in the organization. When set to `false`, the configuration
    # will only apply to specifically designated accounts under the AWS
    # Organizational Units specificied.
    member cover_entire_organization : ::Bool, "coverEntireOrganization"

    # A list of organizational unit IDs that follow the pattern
    # `ou-[0-9a-z]{4,32}-[a-z0-9]{8,32}`. These IDs represent the
    # organizational units within an Amazon Web Services Organizations
    # structure that are covered by the membership.
    #
    # Each organizational unit ID in the list must:
    #
    # - Begin with the prefix 'ou-'
    # - Contain between 4 and 32 alphanumeric characters in the first
    #   segment
    # - Contain between 8 and 32 alphanumeric characters in the second
    #   segment
    member organizational_units : ::Array(::String), "organizationalUnits"

    define_shape_methods
  end

  # The `MembershipAccountsConfigurationsUpdate`structure represents the
  # configuration updates for member accounts within an Amazon Web Services
  # organization.
  #
  # This structure is used to modify existing account configurations and
  # settings for members in the organization. When applying updates, ensure
  # all required fields are properly specified to maintain account
  # consistency.
  #
  # Key considerations when using this structure:
  #
  # - All configuration changes are validated before being applied
  # - Updates are processed asynchronously in the background
  # - Configuration changes may take several minutes to propagate across all
  #   affected accounts
  class MembershipAccountsConfigurationsUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `coverEntireOrganization` field is a boolean value that determines
    # whether the membership configuration should be applied across the
    # entire Amazon Web Services Organization.
    #
    # When set to `true`, the configuration will be applied to all accounts
    # within the organization. When set to `false`, the configuration will
    # only apply to specifically designated accounts.
    member cover_entire_organization : ::Bool, "coverEntireOrganization"

    # A list of organizational unit IDs to add to the membership
    # configuration. Each organizational unit ID must match the pattern
    # `ou-[0-9a-z]{4,32}-[a-z0-9]{8,32}`.
    #
    # The list must contain between 1 and 5 organizational unit IDs.
    member organizational_units_to_add : ::Array(::String), "organizationalUnitsToAdd"

    # A list of organizational unit IDs to remove from the membership
    # configuration. Each organizational unit ID must match the pattern
    # `ou-[0-9a-z]{4,32}-[a-z0-9]{8,32}`.
    #
    # The list must contain between 1 and 5 organizational unit IDs per
    # invocation of the API request.
    member organizational_units_to_remove : ::Array(::String), "organizationalUnitsToRemove"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::MembershipStatus, MembershipStatus,
    {Active, "Active", ""},
    {Cancelled, "Cancelled", ""},
    {Terminated, "Terminated", ""},
  )

  class OptInFeature
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member feature_name : (AWS::SecurityIR::OptInFeatureName | ::String), "featureName", converter: AWS::SecurityIR::Converters::OptInFeatureName, required: true

    # **Required.**
    member is_enabled : ::Bool, "isEnabled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::OptInFeatureName, OptInFeatureName,
    {Triage, "Triage", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::PendingAction, PendingAction,
    {Customer, "Customer", ""},
    {None, "None", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::ResolverType, ResolverType,
    {Aws, "AWS", ""},
    {Self, "Self", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct SecurityIncidentResponseNotActiveExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  class SecurityIncidentResponseNotActiveException < ServiceError
    json_error SecurityIncidentResponseNotActiveExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::SelfManagedCaseStatus, SelfManagedCaseStatus,
    {Submitted, "Submitted", ""},
    {DetectionAndAnalysis, "Detection and Analysis", ""},
    {ContainmentEradicationAndRecovery, "Containment, Eradication and Recovery", ""},
    {PostIncidentActivities, "Post-incident Activities", ""},
  )

  class SendFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element that specifies the unique identifier of the case for
    # which to submit feedback.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # The unique identifier of the investigation result or action for which
    # feedback is being provided.
    member result_id : ::String, "resultId", ignore_serialize: true, required: true, http: {location: :label, wire: "resultId"}

    # **Required.**
    # A rating indicating how useful the investigation result or action was.
    # This helps improve future recommendations and investigation quality.
    member usefulness : (AWS::SecurityIR::UsefulnessRating | ::String), "usefulness", converter: AWS::SecurityIR::Converters::UsefulnessRating, required: true

    # Optional text feedback providing additional context or details about
    # the usefulness rating. This can include specific suggestions for
    # improvement or explanations of the rating.
    member comment : ::String, "comment"

    define_shape_methods
  end

  # The response from the SendFeedback operation.
  class SendFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # **Required.**
    # The ID of the requested resource which lead to the service quota
    # exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the requested resource which lead to the service quota
    # exception.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The service code of the quota.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code of the quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for TagResource to identify the ARN for the resource
    # to add a tag to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Required element for ListTagsForResource to provide the content for a
    # tag.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ThreatActorIp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member ip_address : ::String, "ipAddress", required: true

    member user_agent : ::String, "userAgent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_address="
      io << "[REDACTED]"
      io << ", user_agent="
      @user_agent.inspect(io)
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # The service code of the exception.
    member service_code : ::String, "serviceCode"

    # The quota code of the exception.
    member quota_code : ::String, "quotaCode"

    # The number of seconds after which to retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UnTagResource to identify the ARN for the
    # resource to remove a tag from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Required element for UnTagResource to identify tag to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCaseCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UpdateCaseComment to identify the case ID
    # containing the comment to be updated.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Required element for UpdateCaseComment to identify the case ID to be
    # updated.
    member comment_id : ::String, "commentId", ignore_serialize: true, required: true, http: {location: :label, wire: "commentId"}

    # **Required.**
    # Required element for UpdateCaseComment to identify the content for the
    # comment to be updated.
    member body : ::String, "body", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", comment_id="
      @comment_id.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCaseCommentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element for UpdateCaseComment providing the updated comment
    # ID.
    member comment_id : ::String, "commentId", required: true

    # Response element for UpdateCaseComment providing the updated comment
    # content.
    member body : ::String, "body"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment_id="
      @comment_id.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UpdateCase to identify the case ID for updates.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # Optional element for UpdateCase to provide content for the title
    # field.
    member title : ::String, "title"

    # Optional element for UpdateCase to provide content for the description
    # field.
    member description : ::String, "description"

    # Optional element for UpdateCase to provide content for the customer
    # reported incident start date field.
    member reported_incident_start_date : ::Time, "reportedIncidentStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Optional element for UpdateCase to provide content for the incident
    # start date field.
    member actual_incident_start_date : ::Time, "actualIncidentStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Optional element for UpdateCase to provide content for the engagement
    # type field. `Available engagement types include Security Incident |
    # Investigation`.
    member engagement_type : (AWS::SecurityIR::EngagementType | ::String), "engagementType", converter: AWS::SecurityIR::Converters::EngagementType

    # Optional element for UpdateCase to provide content to add additional
    # watchers to a case.
    member watchers_to_add : ::Array(AWS::SecurityIR::Watcher), "watchersToAdd"

    # Optional element for UpdateCase to provide content to remove existing
    # watchers from a case.
    member watchers_to_delete : ::Array(AWS::SecurityIR::Watcher), "watchersToDelete"

    # Optional element for UpdateCase to provide content to add additional
    # suspicious IP addresses related to a case.
    member threat_actor_ip_addresses_to_add : ::Array(AWS::SecurityIR::ThreatActorIp), "threatActorIpAddressesToAdd"

    # Optional element for UpdateCase to provide content to remove
    # suspicious IP addresses from a case.
    member threat_actor_ip_addresses_to_delete : ::Array(AWS::SecurityIR::ThreatActorIp), "threatActorIpAddressesToDelete"

    # Optional element for UpdateCase to provide content to add services
    # impacted.
    member impacted_services_to_add : ::Array(::String), "impactedServicesToAdd"

    # Optional element for UpdateCase to provide content to remove services
    # impacted.
    member impacted_services_to_delete : ::Array(::String), "impactedServicesToDelete"

    # Optional element for UpdateCase to provide content to add regions
    # impacted.
    member impacted_aws_regions_to_add : ::Array(AWS::SecurityIR::ImpactedAwsRegion), "impactedAwsRegionsToAdd"

    # Optional element for UpdateCase to provide content to remove regions
    # impacted.
    member impacted_aws_regions_to_delete : ::Array(AWS::SecurityIR::ImpactedAwsRegion), "impactedAwsRegionsToDelete"

    # Optional element for UpdateCase to provide content to add accounts
    # impacted.
    #
    # **Note:**
    #
    # AWS account ID's may appear less than 12 characters and need to be
    # zero-prepended. An example would be `123123123` which is nine digits,
    # and with zero-prepend would be `000123123123`. Not zero-prepending to
    # 12 digits could result in errors.
    member impacted_accounts_to_add : ::Array(::String), "impactedAccountsToAdd"

    # Optional element for UpdateCase to provide content to add accounts
    # impacted.
    #
    # **Note:**
    #
    # AWS account ID's may appear less than 12 characters and need to be
    # zero-prepended. An example would be `123123123` which is nine digits,
    # and with zero-prepend would be `000123123123`. Not zero-prepending to
    # 12 digits could result in errors.
    member impacted_accounts_to_delete : ::Array(::String), "impactedAccountsToDelete"

    # Metadata entries to update for the case. This allows you to modify
    # custom key-value pairs associated with the case for organizational and
    # tracking purposes.
    member case_metadata : ::Array(AWS::SecurityIR::CaseMetadataEntry), "caseMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", reported_incident_start_date="
      @reported_incident_start_date.inspect(io)
      io << ", actual_incident_start_date="
      @actual_incident_start_date.inspect(io)
      io << ", engagement_type="
      @engagement_type.inspect(io)
      io << ", watchers_to_add="
      io << "[REDACTED]"
      io << ", watchers_to_delete="
      io << "[REDACTED]"
      io << ", threat_actor_ip_addresses_to_add="
      io << "[REDACTED]"
      io << ", threat_actor_ip_addresses_to_delete="
      io << "[REDACTED]"
      io << ", impacted_services_to_add="
      @impacted_services_to_add.inspect(io)
      io << ", impacted_services_to_delete="
      @impacted_services_to_delete.inspect(io)
      io << ", impacted_aws_regions_to_add="
      @impacted_aws_regions_to_add.inspect(io)
      io << ", impacted_aws_regions_to_delete="
      @impacted_aws_regions_to_delete.inspect(io)
      io << ", impacted_accounts_to_add="
      @impacted_accounts_to_add.inspect(io)
      io << ", impacted_accounts_to_delete="
      @impacted_accounts_to_delete.inspect(io)
      io << ", case_metadata="
      @case_metadata.inspect(io)
      io << ">"
    end
  end

  class UpdateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCaseStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UpdateCaseStatus to identify the case to update.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Required element for UpdateCaseStatus to identify the status for a
    # case. Options include `Submitted | Detection and Analysis |
    # Containment, Eradication and Recovery | Post-incident Activities`.
    member case_status : (AWS::SecurityIR::SelfManagedCaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::SelfManagedCaseStatus, required: true

    define_shape_methods
  end

  class UpdateCaseStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Response element for UpdateCaseStatus showing the newly configured
    # status.
    member case_status : (AWS::SecurityIR::SelfManagedCaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::SelfManagedCaseStatus

    define_shape_methods
  end

  class UpdateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UpdateMembership to identify the membership to
    # update.
    member membership_id : ::String, "membershipId", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipId"}

    # Optional element for UpdateMembership to update the membership name.
    member membership_name : ::String, "membershipName"

    # Optional element for UpdateMembership to update the membership name.
    member incident_response_team : ::Array(AWS::SecurityIR::IncidentResponder), "incidentResponseTeam"

    # Optional element for UpdateMembership to enable or disable opt-in
    # features for the service.
    member opt_in_features : ::Array(AWS::SecurityIR::OptInFeature), "optInFeatures"

    # The `membershipAccountsConfigurationsUpdate` field in the
    # `UpdateMembershipRequest` structure allows you to update the
    # configuration settings for accounts within a membership.
    #
    # This field is optional and contains a structure of type
    # `MembershipAccountsConfigurationsUpdate` that specifies the updated
    # account configurations for the membership.
    member membership_accounts_configurations_update : AWS::SecurityIR::MembershipAccountsConfigurationsUpdate, "membershipAccountsConfigurationsUpdate"

    # When set to true, reverses a previous membership cancellation and
    # restores the membership to active status.
    member undo_membership_cancellation : ::Bool, "undoMembershipCancellation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_id="
      @membership_id.inspect(io)
      io << ", membership_name="
      io << "[REDACTED]"
      io << ", incident_response_team="
      io << "[REDACTED]"
      io << ", opt_in_features="
      @opt_in_features.inspect(io)
      io << ", membership_accounts_configurations_update="
      @membership_accounts_configurations_update.inspect(io)
      io << ", undo_membership_cancellation="
      @undo_membership_cancellation.inspect(io)
      io << ">"
    end
  end

  class UpdateMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResolverTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required element for UpdateResolverType to identify the case to
    # update.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Required element for UpdateResolverType to identify the new resolver.
    #
    # Valid values are `AWS` (for AWS-supported) or `Self` (for
    # Self-managed). Note that you can only transition from Self-managed to
    # AWS-supported. Attempting to change an AWS-supported case to
    # Self-managed will result in an error.
    member resolver_type : (AWS::SecurityIR::ResolverType | ::String), "resolverType", converter: AWS::SecurityIR::Converters::ResolverType, required: true

    define_shape_methods
  end

  class UpdateResolverTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Response element for UpdateResolver identifying the case ID being
    # updated.
    member case_id : ::String, "caseId", required: true

    # Response element for UpdateResolver identifying the current status of
    # the case.
    member case_status : (AWS::SecurityIR::CaseStatus | ::String), "caseStatus", converter: AWS::SecurityIR::Converters::CaseStatus

    # Response element for UpdateResolver identifying the current resolver
    # of the case.
    #
    # This value will be `AWS` after a successful transition from
    # Self-managed to AWS-supported.
    member resolver_type : (AWS::SecurityIR::ResolverType | ::String), "resolverType", converter: AWS::SecurityIR::Converters::ResolverType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::UsefulnessRating, UsefulnessRating,
    {Useful, "USEFUL", ""},
    {NotUseful, "NOT_USEFUL", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "message"

    # **Required.**
    # The reason for the exception.
    member reason : (AWS::SecurityIR::ValidationExceptionReason | ::String), "reason", converter: AWS::SecurityIR::Converters::ValidationExceptionReason

    # The fields which lead to the exception.
    member field_list : ::Array(AWS::SecurityIR::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Returned when the request contains invalid parameters.
  #
  # For UpdateResolverType, this error may occur when attempting an
  # unsupported resolver type transition.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityIR::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  class Watcher
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email : ::String, "email", required: true

    member name : ::String, "name"

    member job_title : ::String, "jobTitle"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", job_title="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
