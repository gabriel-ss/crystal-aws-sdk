require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GuardDuty
  class AcceptAdministratorInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The account ID of the GuardDuty administrator account whose invitation
    # you're accepting.
    member administrator_id : ::String, "administratorId", required: true

    # **Required.**
    # The value that is used to validate the administrator account to the
    # member account.
    member invitation_id : ::String, "invitationId", required: true

    define_shape_methods
  end

  class AcceptAdministratorInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Deprecated.** This input is deprecated, use
  # AcceptAdministratorInvitationRequest instead
  class AcceptInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The account ID of the GuardDuty administrator account whose invitation
    # you're accepting.
    member master_id : ::String, "masterId", required: true

    # **Required.**
    # The value that is used to validate the administrator account to the
    # member account.
    member invitation_id : ::String, "invitationId", required: true

    define_shape_methods
  end

  # **Deprecated.** This output is deprecated, use
  # AcceptAdministratorInvitationResponse instead
  class AcceptInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information on the current access control policies for the
  # bucket.
  class AccessControlList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates whether public read access for the bucket is
    # enabled through an Access Control List (ACL).
    member allows_public_read_access : ::Bool, "allowsPublicReadAccess"

    # A value that indicates whether public write access for the bucket is
    # enabled through an Access Control List (ACL).
    member allows_public_write_access : ::Bool, "allowsPublicWriteAccess"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # The error type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # An access denied exception object.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the access keys.
  class AccessKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Principal ID of the user.
    member principal_id : ::String, "principalId"

    # Name of the user.
    member user_name : ::String, "userName"

    # Type of the user.
    member user_type : ::String, "userType"

    define_shape_methods
  end

  # Contains information about the access keys.
  class AccessKeyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID of the user.
    member access_key_id : ::String, "accessKeyId"

    # The principal ID of the user.
    member principal_id : ::String, "principalId"

    # The name of the user.
    member user_name : ::String, "userName"

    # The type of the user.
    member user_type : ::String, "userType"

    define_shape_methods
  end

  # Contains information about the Amazon Web Services account within which
  # the activity took place.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID within which the activity took
    # place. This may differ from the account that owns the user identity.
    member uid : ::String, "uid", required: true

    # Name of the member's Amazon Web Services account.
    member name : ::String, "account"

    define_shape_methods
  end

  # Contains the number of findings associated with a resource.
  class AccountAffectedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the resource.
    member identifier : ::String, "identifier"

    # The type of the resource. Possible values are `EC2_INSTANCE`,
    # `EBS_VOLUME`, `S3_BUCKET`, `IAM_ROLE`, `IAM_USER`, `IAM_ACCESS_KEY`,
    # `LAMBDA_FUNCTION`, `EKS_CLUSTER`, `ECS_CLUSTER`,
    # `KUBERNETES_WORKLOAD`, `RDS_INSTANCE`, `RDS_DB_USER`, and
    # `EC2_SECURITY_GROUP`.
    member type_ : (AWS::GuardDuty::InvestigationResourceType | ::String), "type", converter: AWS::GuardDuty::Converters::InvestigationResourceType

    # The number of findings associated with the resource.
    member finding_count : ::Int32, "findingCount"

    define_shape_methods
  end

  # Contains an analysis of the findings in an Amazon Web Services account.
  class AccountAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the findings in the account.
    member findings_summary : AWS::GuardDuty::FindingsSummary, "findingsSummary"

    # The findings in the account, mapped to MITRE ATT&CK tactics and
    # techniques.
    member tactic_coverage : ::Array(AWS::GuardDuty::TacticCoverage), "tacticCoverage"

    # The resources in the account that are associated with findings.
    member affected_resources : ::Array(AWS::GuardDuty::AccountAffectedResource), "affectedResources"

    define_shape_methods
  end

  # Contains information about the account.
  class AccountDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The member account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The email address of the member account. The following list includes
    # the rules for a valid email address:
    #
    # - The email address must be a minimum of 6 and a maximum of 64
    #   characters long.
    # - All characters must be 7-bit ASCII characters.
    # - There must be one and only one @ symbol, which separates the local
    #   name from the domain name.
    # - The local name can't contain any of the following characters:
    #   whitespace, " ' ( ) [ ] : ' , \ | % &
    # - The local name can't begin with a dot (.).
    # - The domain name can consist of only the characters [a-z], [A-Z],
    #   [0-9], hyphen (-), or dot (.).
    # - The domain name can't begin or end with a dot (.) or hyphen (-).
    # - The domain name must contain at least one dot.
    member email : ::String, "email", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides details of the GuardDuty member account that uses a free trial
  # service.
  class AccountFreeTrialInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account identifier of the GuardDuty member account.
    member account_id : ::String, "accountId"

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes the data source enabled for the GuardDuty member account.
    member data_sources : AWS::GuardDuty::DataSourcesFreeTrial, "dataSources"

    # A list of features enabled for the GuardDuty account.
    member features : ::Array(AWS::GuardDuty::FreeTrialFeatureConfigurationResult), "features"

    define_shape_methods
  end

  # Contains information about the account level permissions on the S3
  # bucket.
  class AccountLevelPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the S3 Block Public Access settings of the bucket's parent
    # account.
    member block_public_access : AWS::GuardDuty::BlockPublicAccess, "blockPublicAccess"

    define_shape_methods
  end

  # Contains overview information about an account, including its findings
  # and, for an organization, its member accounts.
  class AccountOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId"

    # The status of the account.
    member account_status : ::String, "accountStatus"

    # The ID of the detector of the account.
    member detector_id : ::String, "detectorId"

    # The Amazon Web Services Region of the detector.
    member region : ::String, "region"

    # The account ID of the GuardDuty delegated administrator account.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId"

    # The total number of member accounts.
    member total_member_accounts : ::Int64, "totalMemberAccounts"

    # The total number of findings.
    member total_findings : ::Int64, "totalFindings"

    # The number of accounts that have findings.
    member affected_account_count : ::Int64, "affectedAccountCount"

    # A ranking of member accounts.
    member account_rankings : ::Array(AWS::GuardDuty::MemberAccountRanking), "accountRankings"

    define_shape_methods
  end

  # Represents a list of map of accounts with the number of findings
  # associated with each account.
  class AccountStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # The timestamp at which the finding for this account was last
    # generated.
    member last_generated_at : ::Time, "lastGeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total number of findings associated with an account.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  # Contains the number of findings in an Amazon Web Services account.
  class AccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # The number of findings in the account.
    member finding_count : ::Int32, "findingCount"

    define_shape_methods
  end

  # Contains information about actions.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The GuardDuty finding activity type.
    member action_type : ::String, "actionType"

    # Information about the AWS_API_CALL action described in this finding.
    member aws_api_call_action : AWS::GuardDuty::AwsApiCallAction, "awsApiCallAction"

    # Information about the DNS_REQUEST action described in this finding.
    member dns_request_action : AWS::GuardDuty::DnsRequestAction, "dnsRequestAction"

    # Information about the NETWORK_CONNECTION action described in this
    # finding.
    member network_connection_action : AWS::GuardDuty::NetworkConnectionAction, "networkConnectionAction"

    # Information about the PORT_PROBE action described in this finding.
    member port_probe_action : AWS::GuardDuty::PortProbeAction, "portProbeAction"

    # Information about the Kubernetes API call action described in this
    # finding.
    member kubernetes_api_call_action : AWS::GuardDuty::KubernetesApiCallAction, "kubernetesApiCallAction"

    # Information whether the user has the permission to use a specific
    # Kubernetes API.
    member kubernetes_permission_checked_details : AWS::GuardDuty::KubernetesPermissionCheckedDetails, "kubernetesPermissionCheckedDetails"

    # Information about the role binding that grants the permission defined
    # in a Kubernetes role.
    member kubernetes_role_binding_details : AWS::GuardDuty::KubernetesRoleBindingDetails, "kubernetesRoleBindingDetails"

    # Information about the Kubernetes role name and role type.
    member kubernetes_role_details : AWS::GuardDuty::KubernetesRoleDetails, "kubernetesRoleDetails"

    # Information about `RDS_LOGIN_ATTEMPT` action described in this
    # finding.
    member rds_login_attempt_action : AWS::GuardDuty::RdsLoginAttemptAction, "rdsLoginAttemptAction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_type="
      @action_type.inspect(io)
      io << ", aws_api_call_action="
      io << "[REDACTED]"
      io << ", dns_request_action="
      @dns_request_action.inspect(io)
      io << ", network_connection_action="
      io << "[REDACTED]"
      io << ", port_probe_action="
      io << "[REDACTED]"
      io << ", kubernetes_api_call_action="
      io << "[REDACTED]"
      io << ", kubernetes_permission_checked_details="
      @kubernetes_permission_checked_details.inspect(io)
      io << ", kubernetes_role_binding_details="
      @kubernetes_role_binding_details.inspect(io)
      io << ", kubernetes_role_details="
      @kubernetes_role_details.inspect(io)
      io << ", rds_login_attempt_action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ActionPriority, ActionPriority,
    {Immediate, "IMMEDIATE", ""},
    {ShortTerm, "SHORT_TERM", ""},
    {Strategic, "STRATEGIC", ""},
  )

  # Contains information about an activity, such as an API call, that was
  # observed for a signal.
  class Activity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the observed activity.
    member type_ : (AWS::GuardDuty::ActivityType | ::String), "type", converter: AWS::GuardDuty::Converters::ActivityType, required: true

    # Contains information about the API call that was observed, when the
    # activity type is `API_CALL`.
    member api : AWS::GuardDuty::ApiCall, "api"

    define_shape_methods
  end

  # The type of an observed activity.
  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ActivityType, ActivityType,
    {ApiCall, "API_CALL", "The observed activity is an API call."},
  )

  # Contains the time range during which activity was observed.
  class ActivityWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which the activity was first observed.
    member first_seen_at : ::Time, "firstSeenAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the activity was last observed.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the actors involved in an attack sequence.
  class Actor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the threat actor.
    member id : ::String, "id", required: true

    # Contains information about the user credentials used by the threat
    # actor.
    member user : AWS::GuardDuty::User, "user"

    # Contains information about the user session where the activity
    # initiated.
    member session : AWS::GuardDuty::Session, "session"

    # Contains information about the process associated with the threat
    # actor. This includes details such as process name, path, execution
    # time, and unique identifiers that help track the actor's activities
    # within the system.
    member process : AWS::GuardDuty::ActorProcess, "process"

    define_shape_methods
  end

  # Contains information about a process involved in a GuardDuty finding,
  # including process identification, execution details, and file
  # information.
  class ActorProcess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the process as it appears in the system.
    member name : ::String, "name", required: true

    # **Required.**
    # The full file path to the process executable on the system.
    member path : ::String, "path", required: true

    # The SHA256 hash of the process executable file, which can be used for
    # identification and verification purposes.
    member sha256 : ::String, "sha256"

    define_shape_methods
  end

  # Contains additional information about the detected threat.
  class AdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version ID of the S3 object, if applicable.
    member version_id : ::String, "versionId"

    # The device name of the EBS volume, if applicable.
    member device_name : ::String, "deviceName"

    define_shape_methods
  end

  # Information about the installed EKS add-on (GuardDuty security agent).
  class AddonDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version of the installed EKS add-on.
    member addon_version : ::String, "addonVersion"

    # Status of the installed EKS add-on.
    member addon_status : ::String, "addonStatus"

    define_shape_methods
  end

  # The account within the organization specified as the GuardDuty delegated
  # administrator.
  class AdminAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account.
    member admin_account_id : ::String, "adminAccountId"

    # Indicates whether the account is enabled as the delegated
    # administrator.
    member admin_status : (AWS::GuardDuty::AdminStatus | ::String), "adminStatus", converter: AWS::GuardDuty::Converters::AdminStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::AdminStatus, AdminStatus,
    {Enabled, "ENABLED", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
  )

  # Contains information about the administrator account and invitation.
  class Administrator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the account used as the administrator account.
    member account_id : ::String, "accountId"

    # The value that is used to validate the administrator account to the
    # member account.
    member invitation_id : ::String, "invitationId"

    # The status of the relationship between the administrator and member
    # accounts.
    member relationship_status : ::String, "relationshipStatus"

    # The timestamp when the invitation was sent.
    member invited_at : ::String, "invitedAt"

    define_shape_methods
  end

  # Contains information about a resource that an action applies to.
  class AffectedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the resource.
    member identifier : ::String, "identifier"

    # The type of the resource. Possible values are `EC2_INSTANCE`,
    # `EBS_VOLUME`, `S3_BUCKET`, `IAM_ROLE`, `IAM_USER`, `IAM_ACCESS_KEY`,
    # `LAMBDA_FUNCTION`, `EKS_CLUSTER`, `ECS_CLUSTER`,
    # `KUBERNETES_WORKLOAD`, `RDS_INSTANCE`, `RDS_DB_USER`, and
    # `EC2_SECURITY_GROUP`.
    member type_ : (AWS::GuardDuty::InvestigationResourceType | ::String), "type", converter: AWS::GuardDuty::Converters::InvestigationResourceType

    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Information about the installed GuardDuty security agent.
  class AgentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version of the installed GuardDuty security agent.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains an assessment that GuardDuty derived from the data during an
  # investigation, such as a threat assessment, a comparison against normal
  # behavior, or a process lineage. The record contains at most one of the
  # payload members, the one that corresponds to `AnalysisType`.
  # `Indicators` can accompany any analysis type.
  class AnalysisRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The kind of analysis. The value identifies the payload member that can
    # be set: `REPUTATION`, `THREAT_ASSESSMENT`, and `RDS_THREAT_ASSESSMENT`
    # (`ThreatAssessment`); `KUBERNETES_POLICY_VIOLATION`
    # (`KubernetesPolicyViolation`); `S3_EXPOSURE`, `S3_ACTOR_CONTEXT`, and
    # `S3_PEN_TEST` (`S3Analysis`); `PROCESS_LINEAGE` (`Processes`); and
    # `TREND` and `BASELINE` (`AccountAnalysis`).
    member analysis_type : (AWS::GuardDuty::AnalysisType | ::String), "analysisType", converter: AWS::GuardDuty::Converters::AnalysisType, required: true

    # A threat assessment. Set when `AnalysisType` is `REPUTATION`,
    # `THREAT_ASSESSMENT`, or `RDS_THREAT_ASSESSMENT`.
    member threat_assessment : AWS::GuardDuty::InvestigationThreatAssessment, "threatAssessment"

    # An assessment of a Kubernetes policy violation. Set when
    # `AnalysisType` is `KUBERNETES_POLICY_VIOLATION`.
    member kubernetes_policy_violation : AWS::GuardDuty::KubernetesPolicyViolation, "kubernetesPolicyViolation"

    # An analysis of Amazon S3 activity or exposure. Set when `AnalysisType`
    # is `S3_EXPOSURE`, `S3_ACTOR_CONTEXT`, or `S3_PEN_TEST`.
    member s3_analysis : AWS::GuardDuty::S3Analysis, "s3Analysis"

    # The processes in a process lineage. Set when `AnalysisType` is
    # `PROCESS_LINEAGE`.
    member processes : ::Array(AWS::GuardDuty::Process), "processes"

    # An analysis of the findings in an account over time. Set when
    # `AnalysisType` is `TREND` or `BASELINE`.
    member account_analysis : AWS::GuardDuty::InvestigationAccountAnalysis, "accountAnalysis"

    # The threat indicators associated with the analysis, such as an IP
    # address, a domain, or a file hash.
    member indicators : ::Array(AWS::GuardDuty::InvestigationIndicator), "indicators"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " analysis_type="
      @analysis_type.inspect(io)
      io << ", threat_assessment="
      @threat_assessment.inspect(io)
      io << ", kubernetes_policy_violation="
      @kubernetes_policy_violation.inspect(io)
      io << ", s3_analysis="
      @s3_analysis.inspect(io)
      io << ", processes="
      @processes.inspect(io)
      io << ", account_analysis="
      @account_analysis.inspect(io)
      io << ", indicators="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::AnalysisType, AnalysisType,
    {Reputation, "REPUTATION", ""},
    {ThreatAssessment, "THREAT_ASSESSMENT", ""},
    {RdsThreatAssessment, "RDS_THREAT_ASSESSMENT", ""},
    {KubernetesPolicyViolation, "KUBERNETES_POLICY_VIOLATION", ""},
    {S3Exposure, "S3_EXPOSURE", ""},
    {S3ActorContext, "S3_ACTOR_CONTEXT", ""},
    {S3PenTest, "S3_PEN_TEST", ""},
    {ProcessLineage, "PROCESS_LINEAGE", ""},
    {Trend, "TREND", ""},
    {Baseline, "BASELINE", ""},
  )

  # Contains information about the anomalies.
  class Anomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the types of profiles.
    member profiles : ::Hash(::String, ::Hash(::String, ::Array(AWS::GuardDuty::AnomalyObject))), "profiles"

    # Information about the behavior of the anomalies.
    member unusual : AWS::GuardDuty::AnomalyUnusual, "unusual"

    define_shape_methods
  end

  # Contains information about the unusual anomalies.
  class AnomalyObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of behavior of the profile.
    member profile_type : (AWS::GuardDuty::ProfileType | ::String), "profileType", converter: AWS::GuardDuty::Converters::ProfileType

    # The frequency of the anomaly.
    member profile_subtype : (AWS::GuardDuty::ProfileSubtype | ::String), "profileSubtype", converter: AWS::GuardDuty::Converters::ProfileSubtype

    # The recorded value.
    member observations : AWS::GuardDuty::Observations, "observations"

    define_shape_methods
  end

  # Contains information about the behavior of the anomaly that is new to
  # GuardDuty.
  class AnomalyUnusual
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The behavior of the anomalous activity that caused GuardDuty to
    # generate the finding.
    member behavior : ::Hash(::String, ::Hash(::String, AWS::GuardDuty::AnomalyObject)), "behavior"

    define_shape_methods
  end

  # Contains information about an API call that was observed as part of an
  # activity.
  class ApiCall
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the API operation that was invoked.
    member operation : ::String, "operation"

    # The service that the API operation was invoked against.
    member service : ::String, "service"

    # The error code that was returned, if the API call failed.
    member error : ::String, "error"

    # User agent in the request to the API operation
    member user_agent : ::String, "userAgent"

    define_shape_methods
  end

  # Contains the number and percentage of archived and unarchived findings.
  class ArchiveDistribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of archived findings.
    member archived_count : ::Int64, "archivedCount"

    # The number of unarchived findings.
    member unarchived_count : ::Int64, "unarchivedCount"

    # The percentage of findings that are archived, from 0 to 100.
    member archived_percentage : ::Float64, "archivedPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of findings that are unarchived, from 0 to 100.
    member unarchived_percentage : ::Float64, "unarchivedPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class ArchiveFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that specifies the GuardDuty service whose
    # findings you want to archive.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The IDs of the findings that you want to archive.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  class ArchiveFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the full details of a custom detection rule association.
  class AssociationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the association.
    member association_id : ::String, "associationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Web Services account ID associated with this rule
    # association.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The rule execution mode. Valid values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # **Required.**
    # The timestamp when the association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the association was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the association expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::AssociationMode, AssociationMode,
    {Live, "LIVE", ""},
    {DryRun, "DRY_RUN", ""},
  )

  # Contains summary information about a custom detection rule association.
  class AssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the association.
    member association_id : ::String, "associationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The rule execution mode. Valid values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # **Required.**
    # The timestamp when the association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the association was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the association expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a MITRE ATT&CK tactic and technique observed during an attack,
  # with the findings that are associated with them.
  class Attack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MITRE ATT&CK tactic.
    member tactic : AWS::GuardDuty::ThreatReference, "tactic"

    # The MITRE ATT&CK technique.
    member technique : AWS::GuardDuty::ThreatReference, "technique"

    # The findings associated with the tactic and technique.
    member findings : ::Array(AWS::GuardDuty::FindingReference), "findings"

    # The version of the attack framework that the tactic and technique
    # classification uses.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains information about one phase of an attack.
  class AttackPhase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MITRE ATT&CK tactic of the phase. Possible values are
    # `Reconnaissance`, `Resource Development`, `Initial Access`,
    # `Execution`, `Persistence`, `Privilege Escalation`, `Defense Evasion`,
    # `Credential Access`, `Discovery`, `Lateral Movement`, `Collection`,
    # `Command and Control`, `Exfiltration`, and `Impact`.
    member phase : (AWS::GuardDuty::AttackPhaseName | ::String), "phase", converter: AWS::GuardDuty::Converters::AttackPhaseName

    # A description of the activity in this phase.
    member description : ::String, "description"

    # The MITRE ATT&CK tactics and techniques observed in this phase, with
    # the findings that are associated with them.
    member attacks : ::Array(AWS::GuardDuty::Attack), "attacks"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::AttackPhaseName, AttackPhaseName,
    {Reconnaissance, "Reconnaissance", ""},
    {ResourceDevelopment, "Resource Development", ""},
    {InitialAccess, "Initial Access", ""},
    {Execution, "Execution", ""},
    {Persistence, "Persistence", ""},
    {PrivilegeEscalation, "Privilege Escalation", ""},
    {DefenseEvasion, "Defense Evasion", ""},
    {CredentialAccess, "Credential Access", ""},
    {Discovery, "Discovery", ""},
    {LateralMovement, "Lateral Movement", ""},
    {Collection, "Collection", ""},
    {CommandAndControl, "Command and Control", ""},
    {Exfiltration, "Exfiltration", ""},
    {Impact, "Impact", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::AutoEnableMembers, AutoEnableMembers,
    {New, "NEW", ""},
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  # Contains information about the Autonomous System (AS) associated with
  # the network endpoints involved in an attack sequence.
  class AutonomousSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name associated with the Autonomous System (AS).
    member name : ::String, "name", required: true

    # **Required.**
    # The unique number that identifies the Autonomous System (AS).
    member number : ::Int32, "number", required: true

    define_shape_methods
  end

  # Contains information about the Auto Scaling Group involved in a
  # GuardDuty finding, including unique identifiers of the Amazon EC2
  # instances.
  class AutoscalingAutoScalingGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that are part of the same Auto Scaling Group.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Contains information about the API action.
  class AwsApiCallAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services API name.
    member api : ::String, "api"

    # The Amazon Web Services API caller type.
    member caller_type : ::String, "callerType"

    # The domain information for the Amazon Web Services API call.
    member domain_details : AWS::GuardDuty::DomainDetails, "domainDetails"

    # The error code of the failed Amazon Web Services API action.
    member error_code : ::String, "errorCode"

    # The agent through which the API request was made.
    member user_agent : ::String, "userAgent"

    # The remote IP information of the connection that initiated the Amazon
    # Web Services API call.
    member remote_ip_details : AWS::GuardDuty::RemoteIpDetails, "remoteIpDetails"

    # The Amazon Web Services service name whose API was invoked.
    member service_name : ::String, "serviceName"

    # The details of the Amazon Web Services account that made the API call.
    # This field appears if the call was made from outside your account.
    member remote_account_details : AWS::GuardDuty::RemoteAccountDetails, "remoteAccountDetails"

    # The details of the Amazon Web Services account that made the API call.
    # This field identifies the resources that were affected by this API
    # call.
    member affected_resources : ::Hash(::String, ::String), "affectedResources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api="
      @api.inspect(io)
      io << ", caller_type="
      @caller_type.inspect(io)
      io << ", domain_details="
      @domain_details.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", user_agent="
      @user_agent.inspect(io)
      io << ", remote_ip_details="
      io << "[REDACTED]"
      io << ", service_name="
      @service_name.inspect(io)
      io << ", remote_account_details="
      @remote_account_details.inspect(io)
      io << ", affected_resources="
      @affected_resources.inspect(io)
      io << ">"
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # The error type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # A bad request exception object.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Contains a comparison of findings against the normal behavior of an
  # account.
  class Baseline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings.
    member total_findings : ::Int64, "totalFindings"

    # The finding types that are consistent with normal behavior.
    member baseline_findings : ::Array(AWS::GuardDuty::FindingTypeClassification), "baselineFindings"

    # The finding types that deviate from normal behavior.
    member anomalous_findings : ::Array(AWS::GuardDuty::FindingTypeClassification), "anomalousFindings"

    define_shape_methods
  end

  # Contains information about a Bedrock guardrail associated with a
  # finding.
  class BedrockGuardrail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Bedrock guardrail.
    member arn : ::String, "arn"

    # The version of the Bedrock guardrail.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains information about the Bedrock guardrail that was involved in a
  # finding.
  class BedrockGuardrailDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated since 2026-07-13.** Use guardrails list instead
    #
    # The ARN of the Bedrock guardrail. This field is deprecated. Use the
    # `guardrails` list instead.
    member guardrail_arn : ::String, "guardrailArn"

    # **Deprecated since 2026-07-13.** Use guardrails list instead
    #
    # The version of the Bedrock guardrail. This field is deprecated. Use
    # the `guardrails` list instead.
    member guardrail_version : ::String, "guardrailVersion"

    # The list of Bedrock guardrails associated with the finding.
    member guardrails : ::Array(AWS::GuardDuty::BedrockGuardrail), "guardrails"

    # Indicates whether the guardrail intervened or not.
    member guardrail_action : (AWS::GuardDuty::GuardrailAction | ::String), "guardrailAction", converter: AWS::GuardDuty::Converters::GuardrailAction

    # Indicates whether the guardrail was applied on the input or output of
    # the model invocation.
    member guardrail_source : (AWS::GuardDuty::GuardrailSource | ::String), "guardrailSource", converter: AWS::GuardDuty::Converters::GuardrailSource

    # The list of content policy filters that matched during the guardrail
    # evaluation.
    member content_policy_filters : ::Array(AWS::GuardDuty::ContentPolicyFilter), "contentPolicyFilters"

    define_shape_methods
  end

  # Contains details about an Amazon Bedrock guardrail evaluated during a
  # model invocation.
  class BedrockGuardrailResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the Amazon Bedrock guardrail. Valid values are a
    # numeric version, `DRAFT`, or `ENFORCED`.
    member version : ::String, "version"

    # Indicates whether the guardrail intervened during the model
    # invocation.
    member guardrail_action : (AWS::GuardDuty::GuardrailAction | ::String), "guardrailAction", converter: AWS::GuardDuty::Converters::GuardrailAction

    # Indicates whether the guardrail was applied on the input or output of
    # the model invocation.
    member guardrail_source : (AWS::GuardDuty::GuardrailSource | ::String), "guardrailSource", converter: AWS::GuardDuty::Converters::GuardrailSource

    define_shape_methods
  end

  # Contains information on how the bucker owner's S3 Block Public Access
  # settings are being applied to the S3 bucket. See [S3 Block Public
  # Access](https://docs.aws.amazon.com/AmazonS3/latest/dev/access-control-block-public-access.html)
  # for more information.
  class BlockPublicAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates if S3 Block Public Access is set to `IgnorePublicAcls`.
    member ignore_public_acls : ::Bool, "ignorePublicAcls"

    # Indicates if S3 Block Public Access is set to `RestrictPublicBuckets`.
    member restrict_public_buckets : ::Bool, "restrictPublicBuckets"

    # Indicates if S3 Block Public Access is set to `BlockPublicAcls`.
    member block_public_acls : ::Bool, "blockPublicAcls"

    # Indicates if S3 Block Public Access is set to `BlockPublicPolicy`.
    member block_public_policy : ::Bool, "blockPublicPolicy"

    define_shape_methods
  end

  # Contains information about the bucket level permissions for the S3
  # bucket.
  class BucketLevelPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information on how Access Control Policies are applied to the
    # bucket.
    member access_control_list : AWS::GuardDuty::AccessControlList, "accessControlList"

    # Contains information on the bucket policies for the S3 bucket.
    member bucket_policy : AWS::GuardDuty::BucketPolicy, "bucketPolicy"

    # Contains information on which account level S3 Block Public Access
    # settings are applied to the S3 bucket.
    member block_public_access : AWS::GuardDuty::BlockPublicAccess, "blockPublicAccess"

    define_shape_methods
  end

  # Contains information on the current bucket policies for the S3 bucket.
  class BucketPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates whether public read access for the bucket is
    # enabled through a bucket policy.
    member allows_public_read_access : ::Bool, "allowsPublicReadAccess"

    # A value that indicates whether public write access for the bucket is
    # enabled through a bucket policy.
    member allows_public_write_access : ::Bool, "allowsPublicWriteAccess"

    define_shape_methods
  end

  # Contains information about the city associated with the IP address.
  class City
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The city name of the remote IP address.
    member city_name : ::String, "cityName"

    define_shape_methods
  end

  # Contains details about the cloud environment associated with an
  # investigation.
  class CloudDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cloud provider. Currently, only `AWS` is supported.
    member provider : (AWS::GuardDuty::CloudProvider | ::String), "provider", converter: AWS::GuardDuty::Converters::CloudProvider, required: true

    # **Required.**
    # The Amazon Web Services Region in which the investigated resource
    # resides.
    member region : ::String, "region", required: true

    # **Required.**
    # The Amazon Web Services account ID of the investigated resource.
    member account : ::String, "account", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CloudProvider, CloudProvider,
    {Aws, "AWS", ""},
  )

  # Contains information on the status of CloudTrail as a data source for
  # the detector.
  class CloudTrailConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether CloudTrail is enabled as a data source for the
    # detector.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  # Contains information about the CloudFormation stack involved in a
  # GuardDuty finding, including unique identifiers of the Amazon EC2
  # instances.
  class CloudformationStack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that were created as part of the same CloudFormation stack.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ClusterStatus, ClusterStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Pending, "PENDING", ""},
  )

  # Contains information about the condition.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.**
    #
    # Represents the *equal* condition to be applied to a single field when
    # querying for findings.
    #
    # Max values: 50
    member eq : ::Array(::String), "eq"

    # **Deprecated.**
    #
    # Represents the *not equal* condition to be applied to a single field
    # when querying for findings.
    #
    # Max values: 50
    member neq : ::Array(::String), "neq"

    # **Deprecated.**
    #
    # Represents a *greater than* condition to be applied to a single field
    # when querying for findings.
    member gt : ::Int32, "gt"

    # **Deprecated.**
    #
    # Represents a *greater than or equal* condition to be applied to a
    # single field when querying for findings.
    member gte : ::Int32, "gte"

    # **Deprecated.**
    #
    # Represents a *less than* condition to be applied to a single field
    # when querying for findings.
    member lt : ::Int32, "lt"

    # **Deprecated.**
    #
    # Represents a *less than or equal* condition to be applied to a single
    # field when querying for findings.
    member lte : ::Int32, "lte"

    # Represents an *equal* condition to be applied to a single field when
    # querying for findings.
    #
    # Max values: 50
    member equals : ::Array(::String), "equals"

    # Represents a *not equal* condition to be applied to a single field
    # when querying for findings.
    #
    # Max values: 50
    member not_equals : ::Array(::String), "notEquals"

    # Represents a *greater than* condition to be applied to a single field
    # when querying for findings.
    member greater_than : ::Int64, "greaterThan"

    # Represents a *greater than or equal* condition to be applied to a
    # single field when querying for findings.
    member greater_than_or_equal : ::Int64, "greaterThanOrEqual"

    # Represents a *less than* condition to be applied to a single field
    # when querying for findings.
    member less_than : ::Int64, "lessThan"

    # Represents a *less than or equal* condition to be applied to a single
    # field when querying for findings.
    member less_than_or_equal : ::Int64, "lessThanOrEqual"

    # Represents the *match* condition to be applied to a single field when
    # querying for findings.
    #
    # **Note:**
    #
    # The *matches* condition is available only for create-filter and
    # update-filter APIs.
    member matches : ::Array(::String), "matches"

    # Represents the *not match* condition to be applied to a single field
    # when querying for findings.
    #
    # **Note:**
    #
    # The *not-matches* condition is available only for create-filter and
    # update-filter APIs.
    member not_matches : ::Array(::String), "notMatches"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::Confidence, Confidence,
    {Unknown, "Unknown", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ConfidenceLevel, ConfidenceLevel,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {None, "NONE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # The error type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # A request conflict exception object.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Details of a container.
  class Container
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container runtime (such as, Docker or containerd) used to run the
    # container.
    member container_runtime : ::String, "containerRuntime"

    # Container ID.
    member id : ::String, "id"

    # Container name.
    member name : ::String, "name"

    # Container image.
    member image : ::String, "image"

    # Part of the image name before the last slash. For example, imagePrefix
    # for public.ecr.aws/amazonlinux/amazonlinux:latest would be
    # public.ecr.aws/amazonlinux. If the image name is relative and does not
    # have a slash, this field is empty.
    member image_prefix : ::String, "imagePrefix"

    # Container volume mounts.
    member volume_mounts : ::Array(AWS::GuardDuty::VolumeMount), "volumeMounts"

    # Container security context.
    member security_context : AWS::GuardDuty::SecurityContext, "securityContext"

    define_shape_methods
  end

  # Contains information about container resources involved in a GuardDuty
  # finding. This structure provides details about containers that were
  # identified as part of suspicious or malicious activity.
  class ContainerFindingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container image information, including the image name and tag used
    # to run the container that was involved in the finding.
    member image : ::String, "image", required: true

    # The unique ID associated with the container image.
    member image_uid : ::String, "imageUid"

    define_shape_methods
  end

  # Contains information about the Amazon EC2 instance that is running the
  # Amazon ECS container.
  class ContainerInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the nodes in the Amazon ECS cluster that has a `HEALTHY`
    # coverage status.
    member covered_container_instances : ::Int64, "coveredContainerInstances"

    # Represents total number of nodes in the Amazon ECS cluster.
    member compatible_container_instances : ::Int64, "compatibleContainerInstances"

    define_shape_methods
  end

  # Contains information about a content policy filter that matched during a
  # guardrail evaluation.
  class ContentPolicyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of content that was filtered by the guardrail.
    member type_ : (AWS::GuardDuty::ContentPolicyFilterType | ::String), "type", converter: AWS::GuardDuty::Converters::ContentPolicyFilterType

    # The confidence level that the content matched the filter.
    member confidence : (AWS::GuardDuty::ConfidenceLevel | ::String), "confidence", converter: AWS::GuardDuty::Converters::ConfidenceLevel

    # The action taken by the guardrail filter.
    member action : (AWS::GuardDuty::ContentPolicyFilterAction | ::String), "action", converter: AWS::GuardDuty::Converters::ContentPolicyFilterAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ContentPolicyFilterAction, ContentPolicyFilterAction,
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ContentPolicyFilterType, ContentPolicyFilterType,
    {PromptAttack, "PROMPT_ATTACK", ""},
    {Jailbreak, "JAILBREAK", ""},
    {Hate, "HATE", ""},
    {Insults, "INSULTS", ""},
    {Sexual, "SEXUAL", ""},
    {Violence, "VIOLENCE", ""},
    {Misconduct, "MISCONDUCT", ""},
  )

  # Contains information about the time range within the continuous backup
  # in Amazon Web Services Backup to scan for a point-in-time recovery
  # resource.
  class ContinuousScanDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timestamp representing the end of the time range to scan.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp representing the start of the time range to scan.
    # Reserved for internal use.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about a group of correlated findings that have the
  # same finding type.
  class CorrelatedFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type of the group.
    member finding_type : ::String, "findingType"

    # The number of correlated findings of this type. This value can be
    # greater than the number of IDs in `FindingIds`.
    member count : ::Int64, "count"

    # The highest severity score among the findings in the group, from 0 to
    # 10.
    member severity_max : ::Float64, "severityMax", converter: AWS::JSON::Float64Converter

    # The reasons why GuardDuty correlated the findings. Possible values are
    # `HIGH_SEVERITY`, `SAME_RESOURCE`, and `SAME_BEHAVIOR`. A value can
    # appear more than once.
    member correlation_reasons : ::Array((AWS::GuardDuty::CorrelationReason | ::String)), "correlationReasons", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::CorrelationReason)

    # A sample of the IDs of the findings in the group.
    member finding_ids : ::Array(::String), "findingIds"

    # The resources that the findings in the group share with the
    # investigated activity.
    member shared_resources : ::Array(AWS::GuardDuty::SharedResource), "sharedResources"

    # The behaviors that the findings in the group share with the
    # investigated activity.
    member shared_behaviors : ::Array(AWS::GuardDuty::SharedBehavior), "sharedBehaviors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CorrelationReason, CorrelationReason,
    {HighSeverity, "HIGH_SEVERITY", ""},
    {SameResource, "SAME_RESOURCE", ""},
    {SameBehavior, "SAME_BEHAVIOR", ""},
  )

  # Contains the actions that you can take for one defensive tactic.
  class Countermeasure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The defensive tactic. Possible values are `Isolate`, `Evict`,
    # `Restore`, `Harden`, and `Detect`.
    member defense_tactic : (AWS::GuardDuty::DefenseTactic | ::String), "defenseTactic", converter: AWS::GuardDuty::Converters::DefenseTactic

    # The actions for the defensive tactic.
    member actions : ::Array(AWS::GuardDuty::CountermeasureAction), "actions"

    # A description of the countermeasure.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains an action that you can take to respond to a threat.
  class CountermeasureAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short title for the action.
    member title : ::String, "title"

    # A description of the action.
    member description : ::String, "description"

    # The priority of the action. Possible values are `IMMEDIATE`,
    # `SHORT_TERM`, and `STRATEGIC`.
    member priority : (AWS::GuardDuty::ActionPriority | ::String), "priority", converter: AWS::GuardDuty::Converters::ActionPriority

    # The defensive technique that the action applies.
    member defense_technique : ::String, "defenseTechnique"

    # The MITRE ATT&CK technique IDs that the action mitigates, such as
    # `T1059.004`.
    member mitigates : ::Array(::String), "mitigates"

    # CLI commands that you can run to carry out the action.
    member cli_commands : ::Array(::String), "cliCommands"

    # The numeric identifier of the action's disposition.
    member disposition_id : ::Int32, "dispositionId"

    # The outcome of the action. Possible values are `Isolated`, `Blocked`,
    # `Deleted`, `Access Revoked`, and `Logged`.
    member disposition : (AWS::GuardDuty::Disposition | ::String), "disposition", converter: AWS::GuardDuty::Converters::Disposition

    # The resources that the action applies to.
    member affected_resources : ::Array(AWS::GuardDuty::AffectedResource), "affectedResources"

    define_shape_methods
  end

  # Contains information about the country where the remote IP address is
  # located.
  class Country
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The country code of the remote IP address.
    member country_code : ::String, "countryCode"

    # The country name of the remote IP address.
    member country_name : ::String, "countryName"

    define_shape_methods
  end

  # Contains information about the Amazon EC2 instance runtime coverage
  # details.
  class CoverageEc2InstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 instance ID.
    member instance_id : ::String, "instanceId"

    # The instance type of the Amazon EC2 instance.
    member instance_type : ::String, "instanceType"

    # The cluster ARN of the Amazon ECS cluster running on the Amazon EC2
    # instance.
    member cluster_arn : ::String, "clusterArn"

    # Information about the installed security agent.
    member agent_details : AWS::GuardDuty::AgentDetails, "agentDetails"

    # Indicates how the GuardDuty security agent is managed for this
    # resource.
    #
    # - `AUTO_MANAGED` indicates that GuardDuty deploys and manages updates
    #   for this resource.
    # - `MANUAL` indicates that you are responsible to deploy, update, and
    #   manage the GuardDuty security agent updates for this resource.
    #
    # **Note:**
    #
    # The `DISABLED` status doesn't apply to Amazon EC2 instances and Amazon
    # EKS clusters.
    member management_type : (AWS::GuardDuty::ManagementType | ::String), "managementType", converter: AWS::GuardDuty::Converters::ManagementType

    define_shape_methods
  end

  # Contains information about Amazon ECS cluster runtime coverage details.
  class CoverageEcsClusterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon ECS cluster.
    member cluster_name : ::String, "clusterName"

    # Information about the Fargate details associated with the Amazon ECS
    # cluster.
    member fargate_details : AWS::GuardDuty::FargateDetails, "fargateDetails"

    # Information about the Amazon ECS container running on Amazon EC2
    # instance.
    member container_instance_details : AWS::GuardDuty::ContainerInstanceDetails, "containerInstanceDetails"

    define_shape_methods
  end

  # Information about the EKS cluster that has a coverage status.
  class CoverageEksClusterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the EKS cluster.
    member cluster_name : ::String, "clusterName"

    # Represents the nodes within the EKS cluster that have a `HEALTHY`
    # coverage status.
    member covered_nodes : ::Int64, "coveredNodes"

    # Represents all the nodes within the EKS cluster in your account.
    member compatible_nodes : ::Int64, "compatibleNodes"

    # Information about the installed EKS add-on.
    member addon_details : AWS::GuardDuty::AddonDetails, "addonDetails"

    # Indicates how the Amazon EKS add-on GuardDuty agent is managed for
    # this EKS cluster.
    #
    # `AUTO_MANAGED` indicates GuardDuty deploys and manages updates for
    # this resource.
    #
    # `MANUAL` indicates that you are responsible to deploy, update, and
    # manage the Amazon EKS add-on GuardDuty agent for this resource.
    member management_type : (AWS::GuardDuty::ManagementType | ::String), "managementType", converter: AWS::GuardDuty::Converters::ManagementType

    define_shape_methods
  end

  # Represents a condition that when matched will be added to the response
  # of the operation.
  class CoverageFilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents an equal condition that is applied to a single field while
    # retrieving the coverage details.
    member equals : ::Array(::String), "equals"

    # Represents a not equal condition that is applied to a single field
    # while retrieving the coverage details.
    member not_equals : ::Array(::String), "notEquals"

    define_shape_methods
  end

  # Represents the criteria used in the filter.
  class CoverageFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a condition that when matched will be added to the response
    # of the operation.
    member filter_criterion : ::Array(AWS::GuardDuty::CoverageFilterCriterion), "filterCriterion"

    define_shape_methods
  end

  # Represents a condition that when matched will be added to the response
  # of the operation.
  class CoverageFilterCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An enum value representing possible filter fields.
    #
    # **Note:**
    #
    # Replace the enum value `CLUSTER_NAME` with `EKS_CLUSTER_NAME`.
    # `CLUSTER_NAME` has been deprecated.
    member criterion_key : (AWS::GuardDuty::CoverageFilterCriterionKey | ::String), "criterionKey", converter: AWS::GuardDuty::Converters::CoverageFilterCriterionKey

    # Contains information about the condition.
    member filter_condition : AWS::GuardDuty::CoverageFilterCondition, "filterCondition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CoverageFilterCriterionKey, CoverageFilterCriterionKey,
    {AccountId, "ACCOUNT_ID", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
    {CoverageStatus, "COVERAGE_STATUS", ""},
    {AddonVersion, "ADDON_VERSION", ""},
    {ClusterName, "CLUSTER_NAME", ""},
    {EcsClusterName, "ECS_CLUSTER_NAME", ""},
    {ManagementType, "MANAGEMENT_TYPE", ""},
    {EksClusterName, "EKS_CLUSTER_NAME", ""},
    {AgentVersion, "AGENT_VERSION", ""},
    {InstanceId, "INSTANCE_ID", ""},
    {ClusterArn, "CLUSTER_ARN", ""},
  )

  # Information about the resource of the GuardDuty account.
  class CoverageResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the resource.
    member resource_id : ::String, "resourceId"

    # The unique ID of the GuardDuty detector associated with the resource.
    member detector_id : ::String, "detectorId"

    # The unique ID of the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # Information about the resource for which the coverage statistics are
    # retrieved.
    member resource_details : AWS::GuardDuty::CoverageResourceDetails, "resourceDetails"

    # Represents the status of the EKS cluster coverage.
    member coverage_status : (AWS::GuardDuty::CoverageStatus | ::String), "coverageStatus", converter: AWS::GuardDuty::Converters::CoverageStatus

    # Represents the reason why a coverage status was `UNHEALTHY` for the
    # EKS cluster.
    member issue : ::String, "issue"

    # The timestamp at which the coverage details for the resource were last
    # updated. This is in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the resource for each individual EKS cluster.
  class CoverageResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # EKS cluster details involved in the coverage statistics.
    member eks_cluster_details : AWS::GuardDuty::CoverageEksClusterDetails, "eksClusterDetails"

    # Information about the Amazon ECS cluster that is assessed for runtime
    # coverage.
    member ecs_cluster_details : AWS::GuardDuty::CoverageEcsClusterDetails, "ecsClusterDetails"

    # Information about the Amazon EC2 instance assessed for runtime
    # coverage.
    member ec2_instance_details : AWS::GuardDuty::CoverageEc2InstanceDetails, "ec2InstanceDetails"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::GuardDuty::ResourceType | ::String), "resourceType", converter: AWS::GuardDuty::Converters::ResourceType

    define_shape_methods
  end

  # Information about the sorting criteria used in the coverage statistics.
  class CoverageSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the field name used to sort the coverage details.
    #
    # **Note:**
    #
    # Replace the enum value `CLUSTER_NAME` with `EKS_CLUSTER_NAME`.
    # `CLUSTER_NAME` has been deprecated.
    member attribute_name : (AWS::GuardDuty::CoverageSortKey | ::String), "attributeName", converter: AWS::GuardDuty::Converters::CoverageSortKey

    # The order in which the sorted findings are to be displayed.
    member order_by : (AWS::GuardDuty::OrderBy | ::String), "orderBy", converter: AWS::GuardDuty::Converters::OrderBy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CoverageSortKey, CoverageSortKey,
    {AccountId, "ACCOUNT_ID", ""},
    {CoverageStatus, "COVERAGE_STATUS", ""},
    {Issue, "ISSUE", ""},
    {AddonVersion, "ADDON_VERSION", ""},
    {UpdatedAt, "UPDATED_AT", ""},
    {ClusterName, "CLUSTER_NAME", ""},
    {EksClusterName, "EKS_CLUSTER_NAME", ""},
    {EcsClusterName, "ECS_CLUSTER_NAME", ""},
    {InstanceId, "INSTANCE_ID", ""},
  )

  # Information about the coverage statistics for a resource.
  class CoverageStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents coverage statistics for EKS clusters aggregated by resource
    # type.
    member count_by_resource_type : ::Hash((AWS::GuardDuty::ResourceType | ::String), ::Int64), "countByResourceType", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::GuardDuty::ResourceType, AWS::JSON::IdentityConverter(::Int64))

    # Represents coverage statistics for EKS clusters aggregated by coverage
    # status.
    member count_by_coverage_status : ::Hash((AWS::GuardDuty::CoverageStatus | ::String), ::Int64), "countByCoverageStatus", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::GuardDuty::CoverageStatus, AWS::JSON::IdentityConverter(::Int64))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CoverageStatisticsType, CoverageStatisticsType,
    {CountByResourceType, "COUNT_BY_RESOURCE_TYPE", ""},
    {CountByCoverageStatus, "COUNT_BY_COVERAGE_STATUS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CoverageStatus, CoverageStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  class CreateCustomDetectionRuleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The rule execution mode. Valid values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. Maximum 64 characters.
    member client_token : ::String, "clientToken"

    # The tags to be added to the new custom detection rule association
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomDetectionRuleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the newly created custom detection rule association.
    member rule_association : AWS::GuardDuty::AssociationDetail, "ruleAssociation", required: true

    define_shape_methods
  end

  class CreateCustomDetectionRuleOrgConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The execution mode of the organization configuration. Valid values:
    # `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # The account IDs to include in the organization configuration. Mutually
    # exclusive with `ExcludeAccountIds`.
    member include_account_ids : ::Array(::String), "includeAccountIds"

    # The account IDs to exclude from the organization configuration.
    # Mutually exclusive with `IncludeAccountIds`.
    member exclude_account_ids : ::Array(::String), "excludeAccountIds"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomDetectionRuleOrgConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A Boolean value that specifies whether the detector is to be enabled.
    member enable : ::Bool, "enable", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # A value that specifies how frequently updated findings are exported.
    member finding_publishing_frequency : (AWS::GuardDuty::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::GuardDuty::Converters::FindingPublishingFrequency

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources will be enabled for the detector.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    member data_sources : AWS::GuardDuty::DataSourceConfigurations, "dataSources"

    # The tags to be added to a new detector resource.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of features that will be configured for the detector.
    member features : ::Array(AWS::GuardDuty::DetectorFeatureConfiguration), "features"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the created detector.
    member detector_id : ::String, "detectorId"

    # Specifies the data sources that couldn't be enabled when GuardDuty was
    # enabled for the first time.
    member unprocessed_data_sources : AWS::GuardDuty::UnprocessedDataSourcesResult, "unprocessedDataSources"

    define_shape_methods
  end

  class CreateFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detector ID associated with the GuardDuty account for which you
    # want to create a filter.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The name of the filter. Valid characters include period (.),
    # underscore (_), dash (-), and alphanumeric characters. A whitespace is
    # considered to be an invalid character.
    member name : ::String, "name", required: true

    # The description of the filter. Valid characters include alphanumeric
    # characters, and special characters such as hyphen, period, colon,
    # underscore, parentheses (`{ }`, `[ ]`, and `( )`), forward slash,
    # horizontal tab, vertical tab, newline, form feed, return, and
    # whitespace.
    member description : ::String, "description"

    # Specifies the action that is to be applied to the findings that match
    # the filter.
    #
    # Default: NOOP
    member action : (AWS::GuardDuty::FilterAction | ::String), "action", converter: AWS::GuardDuty::Converters::FilterAction

    # Specifies the position of the filter in the list of current filters.
    # Also specifies the order in which this filter is applied to the
    # findings.
    member rank : ::Int32, "rank"

    # **Required.**
    # Represents the criteria to be used in the filter for querying
    # findings. The following fields are available for filtering:
    #
    # - accountId
    # - arn
    # - associatedAttackSequenceArn
    # - confidence
    # - createdAt Type: Timestamp in Unix Epoch millisecond format. Ex:
    #   1486685375000
    # - id
    # - partition
    # - region
    # - resource.accessKeyDetails.accessKeyId
    # - resource.accessKeyDetails.principalId
    # - resource.accessKeyDetails.userIdentity.accessKeyId
    # - resource.accessKeyDetails.userIdentity.accountId
    # - resource.accessKeyDetails.userIdentity.arn
    # - resource.accessKeyDetails.userIdentity.principalId
    # - resource.accessKeyDetails.userIdentity.sessionContext.attributes.mfaAuthenticated
    # - resource.accessKeyDetails.userIdentity.sessionContext.ec2RoleDelivery
    # - resource.accessKeyDetails.userIdentity.sessionContext.invokedBy
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.accountId
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.arn
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.principalId
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.type
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.userName
    # - resource.accessKeyDetails.userIdentity.sessionContext.sourceIdentity
    # - resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.attributes
    # - resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.federatedProvider
    # - resource.accessKeyDetails.userIdentity.type
    # - resource.accessKeyDetails.userIdentity.userName
    # - resource.accessKeyDetails.userName
    # - resource.accessKeyDetails.userType
    # - resource.bedrockGuardrailDetails.guardrailArn
    # - resource.bedrockGuardrailDetails.guardrailVersion
    # - resource.containerDetails.containerRuntime
    # - resource.containerDetails.id
    # - resource.containerDetails.image
    # - resource.containerDetails.imagePrefix
    # - resource.containerDetails.name
    # - resource.containerDetails.securityContext.allowPrivilegeEscalation
    # - resource.containerDetails.securityContext.privileged
    # - resource.containerDetails.volumeMounts.mountPath
    # - resource.containerDetails.volumeMounts.name
    # - resource.ebsSnapshotDetails.snapshotArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.deviceName
    # - resource.ebsVolumeDetails.scannedVolumeDetails.encryptionType
    # - resource.ebsVolumeDetails.scannedVolumeDetails.kmsKeyArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.snapshotArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeSizeInGB
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeType
    # - resource.ebsVolumeDetails.skippedVolumeDetails.deviceName
    # - resource.ebsVolumeDetails.skippedVolumeDetails.encryptionType
    # - resource.ebsVolumeDetails.skippedVolumeDetails.kmsKeyArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.snapshotArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeSizeInGB
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeType
    # - resource.ec2ImageDetails.imageArn
    # - resource.ecsClusterDetails.activeServicesCount
    # - resource.ecsClusterDetails.arn
    # - resource.ecsClusterDetails.name
    # - resource.ecsClusterDetails.registeredContainerInstancesCount
    # - resource.ecsClusterDetails.runningTasksCount
    # - resource.ecsClusterDetails.status
    # - resource.ecsClusterDetails.tags.key
    # - resource.ecsClusterDetails.tags.value
    # - resource.ecsClusterDetails.taskDetails.arn
    # - resource.ecsClusterDetails.taskDetails.containers.containerRuntime
    # - resource.ecsClusterDetails.taskDetails.containers.id
    # - resource.ecsClusterDetails.taskDetails.containers.image
    # - resource.ecsClusterDetails.taskDetails.containers.imagePrefix
    # - resource.ecsClusterDetails.taskDetails.containers.name
    # - resource.ecsClusterDetails.taskDetails.containers.securityContext.allowPrivilegeEscalation
    # - resource.ecsClusterDetails.taskDetails.containers.securityContext.privileged
    # - resource.ecsClusterDetails.taskDetails.containers.volumeMounts.mountPath
    # - resource.ecsClusterDetails.taskDetails.containers.volumeMounts.name
    # - resource.ecsClusterDetails.taskDetails.createdAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - resource.ecsClusterDetails.taskDetails.definitionArn
    # - resource.ecsClusterDetails.taskDetails.group
    # - resource.ecsClusterDetails.taskDetails.launchType
    # - resource.ecsClusterDetails.taskDetails.startedAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - resource.ecsClusterDetails.taskDetails.startedBy
    # - resource.ecsClusterDetails.taskDetails.tags.key
    # - resource.ecsClusterDetails.taskDetails.tags.value
    # - resource.ecsClusterDetails.taskDetails.version
    # - resource.ecsClusterDetails.taskDetails.volumes.hostPath.path
    # - resource.ecsClusterDetails.taskDetails.volumes.name
    # - resource.eksClusterDetails.arn
    # - resource.eksClusterDetails.createdAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.eksClusterDetails.name
    # - resource.eksClusterDetails.status
    # - resource.eksClusterDetails.tags.key
    # - resource.eksClusterDetails.tags.value
    # - resource.eksClusterDetails.vpcId
    # - resource.instanceDetails.availabilityZone
    # - resource.instanceDetails.iamInstanceProfile.arn
    # - resource.instanceDetails.iamInstanceProfile.id
    # - resource.instanceDetails.imageDescription
    # - resource.instanceDetails.imageId
    # - resource.instanceDetails.instanceId
    # - resource.instanceDetails.instanceState
    # - resource.instanceDetails.instanceType
    # - resource.instanceDetails.launchTime Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.instanceDetails.networkInterfaces.ipv6Addresses
    # - resource.instanceDetails.networkInterfaces.networkInterfaceId
    # - resource.instanceDetails.networkInterfaces.privateDnsName
    # - resource.instanceDetails.networkInterfaces.privateIpAddress
    # - resource.instanceDetails.networkInterfaces.privateIpAddresses.privateDnsName
    # - resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
    # - resource.instanceDetails.networkInterfaces.publicDnsName
    # - resource.instanceDetails.networkInterfaces.publicIp
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupId
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupName
    # - resource.instanceDetails.networkInterfaces.subnetId
    # - resource.instanceDetails.networkInterfaces.vpcId
    # - resource.instanceDetails.outpostArn
    # - resource.instanceDetails.platform
    # - resource.instanceDetails.productCodes.productCodeId
    # - resource.instanceDetails.productCodes.productCodeType
    # - resource.instanceDetails.tags.key
    # - resource.instanceDetails.tags.value
    # - resource.kubernetesDetails.kubernetesUserDetails.groups
    # - resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.groups
    # - resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.username
    # - resource.kubernetesDetails.kubernetesUserDetails.sessionName
    # - resource.kubernetesDetails.kubernetesUserDetails.uid
    # - resource.kubernetesDetails.kubernetesUserDetails.username
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.containerRuntime
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.id
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.image
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.imagePrefix
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.allowPrivilegeEscalation
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.privileged
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.mountPath
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostIpc
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostNetwork
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostPid
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.namespace
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.serviceAccountName
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.type
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.uid
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.hostPath.path
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.name
    # - resource.lambdaDetails.description
    # - resource.lambdaDetails.functionArn
    # - resource.lambdaDetails.functionName
    # - resource.lambdaDetails.functionVersion
    # - resource.lambdaDetails.lastModifiedAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.lambdaDetails.revisionId
    # - resource.lambdaDetails.role
    # - resource.lambdaDetails.tags.key
    # - resource.lambdaDetails.tags.value
    # - resource.lambdaDetails.vpcConfig.securityGroups.groupId
    # - resource.lambdaDetails.vpcConfig.securityGroups.groupName
    # - resource.lambdaDetails.vpcConfig.subnetIds
    # - resource.lambdaDetails.vpcConfig.vpcId
    # - resource.rdsDbInstanceDetails.dbClusterIdentifier
    # - resource.rdsDbInstanceDetails.dbInstanceArn
    # - resource.rdsDbInstanceDetails.dbInstanceIdentifier
    # - resource.rdsDbInstanceDetails.dbSecurityGroups.name
    # - resource.rdsDbInstanceDetails.dbSecurityGroups.status
    # - resource.rdsDbInstanceDetails.dbiResourceId
    # - resource.rdsDbInstanceDetails.engine
    # - resource.rdsDbInstanceDetails.engineVersion
    # - resource.rdsDbInstanceDetails.iamDatabaseAuthenticationEnabled
    # - resource.rdsDbInstanceDetails.publiclyAccessible
    # - resource.rdsDbInstanceDetails.vpcId
    # - resource.rdsDbInstanceDetails.vpcSecurityGroups.status
    # - resource.rdsDbInstanceDetails.vpcSecurityGroups.vpcSecurityGroupId
    # - resource.rdsDbUserDetails.application
    # - resource.rdsDbUserDetails.authMethod
    # - resource.rdsDbUserDetails.database
    # - resource.rdsDbUserDetails.ssl
    # - resource.rdsDbUserDetails.user
    # - resource.rdsLimitlessDbDetails.dbClusterIdentifier
    # - resource.rdsLimitlessDbDetails.dbShardGroupArn
    # - resource.rdsLimitlessDbDetails.dbShardGroupIdentifier
    # - resource.rdsLimitlessDbDetails.dbShardGroupResourceId
    # - resource.rdsLimitlessDbDetails.engine
    # - resource.rdsLimitlessDbDetails.engineVersion
    # - resource.rdsLimitlessDbDetails.tags.key
    # - resource.rdsLimitlessDbDetails.tags.value
    # - resource.recoveryPointDetails.backupVaultName
    # - resource.recoveryPointDetails.recoveryPointArn
    # - resource.resourceType
    # - resource.s3BucketDetails.arn
    # - resource.s3BucketDetails.createdAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.s3BucketDetails.defaultServerSideEncryption.encryptionType
    # - resource.s3BucketDetails.defaultServerSideEncryption.kmsMasterKeyArn
    # - resource.s3BucketDetails.name
    # - resource.s3BucketDetails.owner.id
    # - resource.s3BucketDetails.publicAccess.effectivePermission
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicPolicy
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.ignorePublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.restrictPublicBuckets
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicReadAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicWriteAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicPolicy
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.ignorePublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.restrictPublicBuckets
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicReadAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicWriteAccess
    # - resource.s3BucketDetails.s3ObjectDetails.eTag
    # - resource.s3BucketDetails.s3ObjectDetails.hash
    # - resource.s3BucketDetails.s3ObjectDetails.key
    # - resource.s3BucketDetails.s3ObjectDetails.objectArn
    # - resource.s3BucketDetails.s3ObjectDetails.versionId
    # - resource.s3BucketDetails.tags.key
    # - resource.s3BucketDetails.tags.value
    # - resource.s3BucketDetails.type
    # - schemaVersion
    # - service.action.actionType
    # - service.action.awsApiCallAction.api
    # - service.action.awsApiCallAction.callerType
    # - service.action.awsApiCallAction.domainDetails.domain
    # - service.action.awsApiCallAction.errorCode
    # - service.action.awsApiCallAction.remoteAccountDetails.accountId
    # - service.action.awsApiCallAction.remoteAccountDetails.affiliated
    # - service.action.awsApiCallAction.remoteAccountDetails.awsServiceName
    # - service.action.awsApiCallAction.remoteIpDetails.city.cityName
    # - service.action.awsApiCallAction.remoteIpDetails.country.countryCode
    # - service.action.awsApiCallAction.remoteIpDetails.country.countryName
    # - service.action.awsApiCallAction.remoteIpDetails.geoLocation.lat
    # - service.action.awsApiCallAction.remoteIpDetails.geoLocation.lon
    # - service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
    # - service.action.awsApiCallAction.remoteIpDetails.ipAddressV6
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asn
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
    # - service.action.awsApiCallAction.remoteIpDetails.organization.isp
    # - service.action.awsApiCallAction.remoteIpDetails.organization.org
    # - service.action.awsApiCallAction.serviceName
    # - service.action.awsApiCallAction.userAgent
    # - service.action.dnsRequestAction.blocked
    # - service.action.dnsRequestAction.domain
    # - service.action.dnsRequestAction.domainWithSuffix
    # - service.action.dnsRequestAction.protocol
    # - service.action.dnsRequestAction.vpcOwnerAccountId
    # - service.action.kubernetesApiCallAction.namespace
    # - service.action.kubernetesApiCallAction.parameters
    # - service.action.kubernetesApiCallAction.remoteIpDetails.city.cityName
    # - service.action.kubernetesApiCallAction.remoteIpDetails.country.countryCode
    # - service.action.kubernetesApiCallAction.remoteIpDetails.country.countryName
    # - service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lat
    # - service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lon
    # - service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV4
    # - service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV6
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.asn
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.asnOrg
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.isp
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.org
    # - service.action.kubernetesApiCallAction.requestUri
    # - service.action.kubernetesApiCallAction.resource
    # - service.action.kubernetesApiCallAction.resourceName
    # - service.action.kubernetesApiCallAction.sourceIPs
    # - service.action.kubernetesApiCallAction.statusCode
    # - service.action.kubernetesApiCallAction.subresource
    # - service.action.kubernetesApiCallAction.userAgent
    # - service.action.kubernetesApiCallAction.verb
    # - service.action.kubernetesPermissionCheckedDetails.allowed
    # - service.action.kubernetesPermissionCheckedDetails.namespace
    # - service.action.kubernetesPermissionCheckedDetails.resource
    # - service.action.kubernetesPermissionCheckedDetails.verb
    # - service.action.kubernetesRoleBindingDetails.kind
    # - service.action.kubernetesRoleBindingDetails.name
    # - service.action.kubernetesRoleBindingDetails.roleRefKind
    # - service.action.kubernetesRoleBindingDetails.roleRefName
    # - service.action.kubernetesRoleBindingDetails.uid
    # - service.action.kubernetesRoleDetails.kind
    # - service.action.kubernetesRoleDetails.name
    # - service.action.kubernetesRoleDetails.uid
    # - service.action.networkConnectionAction.blocked
    # - service.action.networkConnectionAction.connectionDirection
    # - service.action.networkConnectionAction.localIpDetails.ipAddressV4
    # - service.action.networkConnectionAction.localIpDetails.ipAddressV6
    # - service.action.networkConnectionAction.localNetworkInterface
    # - service.action.networkConnectionAction.localPortDetails.port
    # - service.action.networkConnectionAction.localPortDetails.portName
    # - service.action.networkConnectionAction.protocol
    # - service.action.networkConnectionAction.remoteIpDetails.city.cityName
    # - service.action.networkConnectionAction.remoteIpDetails.country.countryCode
    # - service.action.networkConnectionAction.remoteIpDetails.country.countryName
    # - service.action.networkConnectionAction.remoteIpDetails.geoLocation.lat
    # - service.action.networkConnectionAction.remoteIpDetails.geoLocation.lon
    # - service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
    # - service.action.networkConnectionAction.remoteIpDetails.ipAddressV6
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asn
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
    # - service.action.networkConnectionAction.remoteIpDetails.organization.isp
    # - service.action.networkConnectionAction.remoteIpDetails.organization.org
    # - service.action.networkConnectionAction.remotePortDetails.port
    # - service.action.networkConnectionAction.remotePortDetails.portName
    # - service.action.portProbeAction.blocked
    # - service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV4
    # - service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV6
    # - service.action.portProbeAction.portProbeDetails.localPortDetails.port
    # - service.action.portProbeAction.portProbeDetails.localPortDetails.portName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.city.cityName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryCode
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lat
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lon
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV4
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV6
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asn
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asnOrg
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.isp
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.org
    # - service.action.rdsLoginAttemptAction.loginAttributes.application
    # - service.action.rdsLoginAttemptAction.loginAttributes.failedLoginAttempts
    # - service.action.rdsLoginAttemptAction.loginAttributes.successfulLoginAttempts
    # - service.action.rdsLoginAttemptAction.loginAttributes.user
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.city.cityName
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryCode
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryName
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lat
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lon
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV4
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV6
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asn
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asnOrg
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.isp
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.org
    # - service.additionalInfo.agentDetails.agentId
    # - service.additionalInfo.agentDetails.agentVersion
    # - service.additionalInfo.anomalies.anomalousAPIs
    # - service.additionalInfo.authenticationMethod
    # - service.additionalInfo.averagePacketSizeIn
    # - service.additionalInfo.averagePacketSizeOut
    # - service.additionalInfo.context
    # - service.additionalInfo.domain
    # - service.additionalInfo.inBytes
    # - service.additionalInfo.localNetworkInterfaceOwner
    # - service.additionalInfo.localPort
    # - service.additionalInfo.outBytes
    # - service.additionalInfo.packetsIn
    # - service.additionalInfo.packetsOut
    # - service.additionalInfo.policyArn
    # - service.additionalInfo.policyName
    # - service.additionalInfo.remotePort
    # - service.additionalInfo.sample
    # - service.additionalInfo.scannedPort
    # - service.additionalInfo.threatFileSha256
    # - service.additionalInfo.threatListName
    # - service.additionalInfo.threatName
    # - service.additionalInfo.totalBytesIn
    # - service.additionalInfo.totalBytesOut
    # - service.additionalInfo.type
    # - service.additionalInfo.unusual.asnOrg
    # - service.additionalInfo.unusual.port
    # - service.additionalInfo.unusualProtocol
    # - service.additionalInfo.userAgent.fullUserAgent
    # - service.additionalInfo.userAgent.userAgentCategory
    # - service.additionalInfo.value
    # - service.additionalInfo.vpcOwnerAccountId
    # - service.archived
    # - service.count
    # - service.detection.sequence.actors.id
    # - service.detection.sequence.actors.process.name
    # - service.detection.sequence.actors.process.path
    # - service.detection.sequence.actors.process.sha256
    # - service.detection.sequence.actors.session.createdTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.actors.session.issuer
    # - service.detection.sequence.actors.session.mfaStatus
    # - service.detection.sequence.actors.session.uid
    # - service.detection.sequence.actors.user.account.account
    # - service.detection.sequence.actors.user.account.uid
    # - service.detection.sequence.actors.user.credentialUid
    # - service.detection.sequence.actors.user.name
    # - service.detection.sequence.actors.user.type
    # - service.detection.sequence.actors.user.uid
    # - service.detection.sequence.additionalSequenceTypes
    # - service.detection.sequence.description
    # - service.detection.sequence.endpoints.autonomousSystem.name
    # - service.detection.sequence.endpoints.autonomousSystem.number
    # - service.detection.sequence.endpoints.connection.direction
    # - service.detection.sequence.endpoints.domain
    # - service.detection.sequence.endpoints.id
    # - service.detection.sequence.endpoints.ip
    # - service.detection.sequence.endpoints.location.city
    # - service.detection.sequence.endpoints.location.country
    # - service.detection.sequence.endpoints.location.lat
    # - service.detection.sequence.endpoints.location.lon
    # - service.detection.sequence.endpoints.port
    # - service.detection.sequence.resources.accountId
    # - service.detection.sequence.resources.cloudPartition
    # - service.detection.sequence.resources.data.accessKey.principalId
    # - service.detection.sequence.resources.data.accessKey.userName
    # - service.detection.sequence.resources.data.accessKey.userType
    # - service.detection.sequence.resources.data.autoscalingAutoScalingGroup.ec2InstanceUids
    # - service.detection.sequence.resources.data.cloudformationStack.ec2InstanceUids
    # - service.detection.sequence.resources.data.container.image
    # - service.detection.sequence.resources.data.container.imageUid
    # - service.detection.sequence.resources.data.ec2Image.ec2InstanceUids
    # - service.detection.sequence.resources.data.ec2Instance.availabilityZone
    # - service.detection.sequence.resources.data.ec2Instance.ec2NetworkInterfaceUids
    # - service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.arn
    # - service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.id
    # - service.detection.sequence.resources.data.ec2Instance.imageDescription
    # - service.detection.sequence.resources.data.ec2Instance.instanceState
    # - service.detection.sequence.resources.data.ec2Instance.instanceType
    # - service.detection.sequence.resources.data.ec2Instance.outpostArn
    # - service.detection.sequence.resources.data.ec2Instance.platform
    # - service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeId
    # - service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeType
    # - service.detection.sequence.resources.data.ec2LaunchTemplate.ec2InstanceUids
    # - service.detection.sequence.resources.data.ec2LaunchTemplate.version
    # - service.detection.sequence.resources.data.ec2NetworkInterface.ipv6Addresses
    # - service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateDnsName
    # - service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateIpAddress
    # - service.detection.sequence.resources.data.ec2NetworkInterface.publicIp
    # - service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupId
    # - service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupName
    # - service.detection.sequence.resources.data.ec2NetworkInterface.subNetId
    # - service.detection.sequence.resources.data.ec2NetworkInterface.vpcId
    # - service.detection.sequence.resources.data.ec2Vpc.ec2InstanceUids
    # - service.detection.sequence.resources.data.ecsCluster.ec2InstanceUids
    # - service.detection.sequence.resources.data.ecsCluster.status
    # - service.detection.sequence.resources.data.ecsTask.containerUids
    # - service.detection.sequence.resources.data.ecsTask.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.ecsTask.launchType
    # - service.detection.sequence.resources.data.ecsTask.taskDefinitionArn
    # - service.detection.sequence.resources.data.eksCluster.arn
    # - service.detection.sequence.resources.data.eksCluster.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.eksCluster.ec2InstanceUids
    # - service.detection.sequence.resources.data.eksCluster.status
    # - service.detection.sequence.resources.data.eksCluster.vpcId
    # - service.detection.sequence.resources.data.iamInstanceProfile.ec2InstanceUids
    # - service.detection.sequence.resources.data.iamInstanceProfile.id
    # - service.detection.sequence.resources.data.kubernetesWorkload.containerUids
    # - service.detection.sequence.resources.data.kubernetesWorkload.namespace
    # - service.detection.sequence.resources.data.kubernetesWorkload.type
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclAccess
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclIgnoreBehavior
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicBucketRestrictBehavior
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicPolicyAccess
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclAccess
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclIgnoreBehavior
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicBucketRestrictBehavior
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicPolicyAccess
    # - service.detection.sequence.resources.data.s3Bucket.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.s3Bucket.effectivePermission
    # - service.detection.sequence.resources.data.s3Bucket.encryptionKeyArn
    # - service.detection.sequence.resources.data.s3Bucket.encryptionType
    # - service.detection.sequence.resources.data.s3Bucket.ownerId
    # - service.detection.sequence.resources.data.s3Bucket.publicReadAccess
    # - service.detection.sequence.resources.data.s3Bucket.publicWriteAccess
    # - service.detection.sequence.resources.data.s3Bucket.s3ObjectUids
    # - service.detection.sequence.resources.data.s3Object.eTag
    # - service.detection.sequence.resources.data.s3Object.key
    # - service.detection.sequence.resources.data.s3Object.versionId
    # - service.detection.sequence.resources.name
    # - service.detection.sequence.resources.region
    # - service.detection.sequence.resources.resourceType
    # - service.detection.sequence.resources.service
    # - service.detection.sequence.resources.tags.key
    # - service.detection.sequence.resources.tags.value
    # - service.detection.sequence.resources.uid
    # - service.detection.sequence.sequenceIndicators.key
    # - service.detection.sequence.sequenceIndicators.title
    # - service.detection.sequence.sequenceIndicators.values
    # - service.detection.sequence.signals.actorIds
    # - service.detection.sequence.signals.count
    # - service.detection.sequence.signals.createdAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.description
    # - service.detection.sequence.signals.endpointIds
    # - service.detection.sequence.signals.firstSeenAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.lastSeenAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.name
    # - service.detection.sequence.signals.resourceUids
    # - service.detection.sequence.signals.severity
    # - service.detection.sequence.signals.signalIndicators.key
    # - service.detection.sequence.signals.signalIndicators.title
    # - service.detection.sequence.signals.signalIndicators.values
    # - service.detection.sequence.signals.type
    # - service.detection.sequence.signals.uid
    # - service.detection.sequence.signals.updatedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.uid
    # - service.detectorId
    # - service.ebsVolumeScanDetails.scanCompletedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.count
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.severity
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.threatName
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.files
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.totalGb
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.volumes
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.itemCount
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.shortened
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.fileName
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.filePath
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.hash
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.volumeArn
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.itemCount
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.name
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.severity
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.uniqueThreatNameCount
    # - service.ebsVolumeScanDetails.scanDetections.threatsDetectedItemCount.files
    # - service.ebsVolumeScanDetails.scanId
    # - service.ebsVolumeScanDetails.scanStartedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.ebsVolumeScanDetails.scanType
    # - service.ebsVolumeScanDetails.sources
    # - service.ebsVolumeScanDetails.triggerFindingId
    # - service.eventFirstSeen Type: Timestamp in Unix Epoch millisecond
    #   format. Ex: 1486685375000
    # - service.eventLastSeen Type: Timestamp in Unix Epoch millisecond
    #   format. Ex: 1486685375000
    # - service.evidence.threatIntelligenceDetails.threatFileSha256
    # - service.evidence.threatIntelligenceDetails.threatListName
    # - service.evidence.threatIntelligenceDetails.threatNames
    # - service.featureName
    # - service.malwareScanDetails.scanCategory
    # - service.malwareScanDetails.scanConfiguration.incrementalScanDetails.baselineResourceArn
    # - service.malwareScanDetails.scanConfiguration.triggerType
    # - service.malwareScanDetails.scanId
    # - service.malwareScanDetails.scanType
    # - service.malwareScanDetails.threats.count
    # - service.malwareScanDetails.threats.hash
    # - service.malwareScanDetails.threats.itemDetails.additionalInfo.deviceName
    # - service.malwareScanDetails.threats.itemDetails.additionalInfo.versionId
    # - service.malwareScanDetails.threats.itemDetails.hash
    # - service.malwareScanDetails.threats.itemDetails.itemPath
    # - service.malwareScanDetails.threats.itemDetails.resourceArn
    # - service.malwareScanDetails.threats.itemPaths.hash
    # - service.malwareScanDetails.threats.itemPaths.nestedItemPath
    # - service.malwareScanDetails.threats.name
    # - service.malwareScanDetails.threats.source
    # - service.malwareScanDetails.uniqueThreatCount
    # - service.resourceRole
    # - service.runtimeDetails.context.addressFamily
    # - service.runtimeDetails.context.commandLineExample
    # - service.runtimeDetails.context.fileOperation
    # - service.runtimeDetails.context.filePath
    # - service.runtimeDetails.context.fileSystemType
    # - service.runtimeDetails.context.flags
    # - service.runtimeDetails.context.ianaProtocolNumber
    # - service.runtimeDetails.context.ldPreloadValue
    # - service.runtimeDetails.context.libraryPath
    # - service.runtimeDetails.context.memoryRegions
    # - service.runtimeDetails.context.modifiedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.euid
    # - service.runtimeDetails.context.modifyingProcess.executablePath
    # - service.runtimeDetails.context.modifyingProcess.executableSha256
    # - service.runtimeDetails.context.modifyingProcess.lineage.euid
    # - service.runtimeDetails.context.modifyingProcess.lineage.executablePath
    # - service.runtimeDetails.context.modifyingProcess.lineage.name
    # - service.runtimeDetails.context.modifyingProcess.lineage.namespacePid
    # - service.runtimeDetails.context.modifyingProcess.lineage.parentUuid
    # - service.runtimeDetails.context.modifyingProcess.lineage.pid
    # - service.runtimeDetails.context.modifyingProcess.lineage.startTime
    #   Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.lineage.userId
    # - service.runtimeDetails.context.modifyingProcess.lineage.uuid
    # - service.runtimeDetails.context.modifyingProcess.name
    # - service.runtimeDetails.context.modifyingProcess.namespacePid
    # - service.runtimeDetails.context.modifyingProcess.parentUuid
    # - service.runtimeDetails.context.modifyingProcess.pid
    # - service.runtimeDetails.context.modifyingProcess.pwd
    # - service.runtimeDetails.context.modifyingProcess.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.user
    # - service.runtimeDetails.context.modifyingProcess.userId
    # - service.runtimeDetails.context.modifyingProcess.uuid
    # - service.runtimeDetails.context.moduleFilePath
    # - service.runtimeDetails.context.moduleName
    # - service.runtimeDetails.context.moduleSha256
    # - service.runtimeDetails.context.mountSource
    # - service.runtimeDetails.context.mountTarget
    # - service.runtimeDetails.context.relatedFilePaths
    # - service.runtimeDetails.context.releaseAgentPath
    # - service.runtimeDetails.context.runcBinaryPath
    # - service.runtimeDetails.context.scriptPath
    # - service.runtimeDetails.context.serviceName
    # - service.runtimeDetails.context.shellHistoryFilePath
    # - service.runtimeDetails.context.socketPath
    # - service.runtimeDetails.context.targetProcess.euid
    # - service.runtimeDetails.context.targetProcess.executablePath
    # - service.runtimeDetails.context.targetProcess.executableSha256
    # - service.runtimeDetails.context.targetProcess.lineage.euid
    # - service.runtimeDetails.context.targetProcess.lineage.executablePath
    # - service.runtimeDetails.context.targetProcess.lineage.name
    # - service.runtimeDetails.context.targetProcess.lineage.namespacePid
    # - service.runtimeDetails.context.targetProcess.lineage.parentUuid
    # - service.runtimeDetails.context.targetProcess.lineage.pid
    # - service.runtimeDetails.context.targetProcess.lineage.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.targetProcess.lineage.userId
    # - service.runtimeDetails.context.targetProcess.lineage.uuid
    # - service.runtimeDetails.context.targetProcess.name
    # - service.runtimeDetails.context.targetProcess.namespacePid
    # - service.runtimeDetails.context.targetProcess.parentUuid
    # - service.runtimeDetails.context.targetProcess.pid
    # - service.runtimeDetails.context.targetProcess.pwd
    # - service.runtimeDetails.context.targetProcess.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.targetProcess.user
    # - service.runtimeDetails.context.targetProcess.userId
    # - service.runtimeDetails.context.targetProcess.uuid
    # - service.runtimeDetails.context.threatFilePath
    # - service.runtimeDetails.context.toolCategory
    # - service.runtimeDetails.context.toolName
    # - service.runtimeDetails.process.euid
    # - service.runtimeDetails.process.executablePath
    # - service.runtimeDetails.process.executableSha256
    # - service.runtimeDetails.process.lineage.euid
    # - service.runtimeDetails.process.lineage.executablePath
    # - service.runtimeDetails.process.lineage.name
    # - service.runtimeDetails.process.lineage.namespacePid
    # - service.runtimeDetails.process.lineage.parentUuid
    # - service.runtimeDetails.process.lineage.pid
    # - service.runtimeDetails.process.lineage.startTime Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.process.lineage.userId
    # - service.runtimeDetails.process.lineage.uuid
    # - service.runtimeDetails.process.name
    # - service.runtimeDetails.process.namespacePid
    # - service.runtimeDetails.process.parentUuid
    # - service.runtimeDetails.process.pid
    # - service.runtimeDetails.process.pwd
    # - service.runtimeDetails.process.startTime Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.process.user
    # - service.runtimeDetails.process.userId
    # - service.runtimeDetails.process.uuid
    # - service.serviceName
    # - service.userFeedback
    # - severity To configure severity based filters, use the following for
    #   the
    #   [FindingCriteria](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_FindingCriteria.html)
    #   condition: **Low**: `["1", "2", "3"]`
    # - **Medium**: `["4", "5", "6"]`
    # - **High**: `["7", "8"]`
    # - **Critical**: `["9", "10"]`
    #
    # For more information, see [Findings severity
    # levels](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html)
    # in the *Amazon GuardDuty User Guide*.
    #
    # type
    #
    # updatedAt
    #
    # Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    member finding_criteria : AWS::GuardDuty::FindingCriteria, "findingCriteria", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new filter resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the successfully created filter.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class CreateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account for which you
    # want to create an IPSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The user-friendly name to identify the IPSet.
    #
    # Allowed characters are alphanumeric, whitespace, dash (-), and
    # underscores (_).
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the IPSet.
    member format : (AWS::GuardDuty::IpSetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::IpSetFormat, required: true

    # **Required.**
    # The URI of the file that contains the IPSet.
    member location : ::String, "location", required: true

    # **Required.**
    # A Boolean value that indicates whether GuardDuty is to start using the
    # uploaded IPSet.
    member activate : ::Bool, "activate", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new IP set resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the IPSet resource.
    member ip_set_id : ::String, "ipSetId", required: true

    define_shape_methods
  end

  class CreateInvestigationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector for the account in which the
    # investigation is created.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A natural-language description of what to investigate. For example:
    #
    # - `"Investigate finding 1ab2c3d4e5f6a7b8c9d0e1f2a3b4c5d6 in account
    #   123456789012"`
    # - `"Analyze findings in account with id 123456789012"`
    # - `"Analyze findings in my organization"`
    member trigger_prompt : ::String, "triggerPrompt", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInvestigationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the newly created investigation.
    member investigation_id : ::String, "investigationId", required: true

    define_shape_methods
  end

  class CreateMalwareProtectionPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Amazon Resource Name (ARN) of the IAM role that has the permissions to
    # scan and add tags to the associated protected resource.
    member role : ::String, "role", required: true

    # **Required.**
    # Information about the protected resource that is associated with the
    # created Malware Protection plan. Presently, `S3Bucket` is the only
    # supported protected resource.
    member protected_resource : AWS::GuardDuty::CreateProtectedResource, "protectedResource", required: true

    # Information about whether the tags will be added to the S3 object
    # after scanning.
    member actions : AWS::GuardDuty::MalwareProtectionPlanActions, "actions"

    # Tags added to the Malware Protection plan resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMalwareProtectionPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier associated with the Malware Protection plan
    # resource.
    member malware_protection_plan_id : ::String, "malwareProtectionPlanId"

    define_shape_methods
  end

  class CreateMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account for which you
    # want to associate member accounts.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account ID and email address pairs of the accounts that you
    # want to associate with the GuardDuty administrator account.
    member account_details : ::Array(AWS::GuardDuty::AccountDetail), "accountDetails", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " detector_id="
      @detector_id.inspect(io)
      io << ", account_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that include the `accountIds` of the unprocessed
    # accounts and a result string that explains why each was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  # Information about the protected resource that is associated with the
  # created Malware Protection plan. Presently, `S3Bucket` is the only
  # supported protected resource.
  class CreateProtectedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about the protected S3 bucket resource.
    member s3_bucket : AWS::GuardDuty::CreateS3BucketResource, "s3Bucket"

    define_shape_methods
  end

  class CreatePublishingDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the GuardDuty detector associated with the publishing
    # destination.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The type of resource for the publishing destination. Currently only
    # Amazon S3 buckets are supported.
    member destination_type : (AWS::GuardDuty::DestinationType | ::String), "destinationType", converter: AWS::GuardDuty::Converters::DestinationType, required: true

    # **Required.**
    # The properties of the publishing destination, including the ARNs for
    # the destination and the KMS key used for encryption.
    member destination_properties : AWS::GuardDuty::DestinationProperties, "destinationProperties", required: true

    # The idempotency token for the request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new publishing destination resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePublishingDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the publishing destination that is created.
    member destination_id : ::String, "destinationId", required: true

    define_shape_methods
  end

  # Information about the protected S3 bucket resource.
  class CreateS3BucketResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # Information about the specified object prefixes. The S3 object will be
    # scanned only if it belongs to any of the specified object prefixes.
    member object_prefixes : ::Array(::String), "objectPrefixes"

    define_shape_methods
  end

  class CreateSampleFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector for which you need to create sample findings.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # The types of sample findings to generate.
    member finding_types : ::Array(::String), "findingTypes"

    define_shape_methods
  end

  class CreateSampleFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateThreatEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account for which you
    # want to create a threat entity set.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A user-friendly name to identify the threat entity set.
    #
    # The name of your list can include lowercase letters, uppercase
    # letters, numbers, dash (-), and underscore (_).
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the threat entity set.
    member format : (AWS::GuardDuty::ThreatEntitySetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::ThreatEntitySetFormat, required: true

    # **Required.**
    # The URI of the file that contains the threat entity set. The format of
    # the `Location` URL must be a valid Amazon S3 URL format. Invalid URL
    # formats will result in an error, regardless of whether you activate
    # the entity set or not. For more information about format of the
    # location URLs, see [Format of location URL under Step 2: Adding
    # trusted or threat intelligence
    # data](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-lists-create-activate.html)
    # in the *Amazon GuardDuty User Guide*.
    member location : ::String, "location", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # **Required.**
    # A boolean value that indicates whether GuardDuty should start using
    # the uploaded threat entity set to generate findings.
    member activate : ::Bool, "activate", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new threat entity set resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateThreatEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID returned by GuardDuty after creation of the threat entity set
    # resource.
    member threat_entity_set_id : ::String, "threatEntitySetId", required: true

    define_shape_methods
  end

  class CreateThreatIntelSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account for which you
    # want to create a `threatIntelSet`.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A user-friendly ThreatIntelSet name displayed in all findings that are
    # generated by activity that involves IP addresses included in this
    # ThreatIntelSet.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the ThreatIntelSet.
    member format : (AWS::GuardDuty::ThreatIntelSetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::ThreatIntelSetFormat, required: true

    # **Required.**
    # The URI of the file that contains the ThreatIntelSet.
    member location : ::String, "location", required: true

    # **Required.**
    # A Boolean value that indicates whether GuardDuty is to start using the
    # uploaded ThreatIntelSet.
    member activate : ::Bool, "activate", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new threat list resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateThreatIntelSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the ThreatIntelSet resource.
    member threat_intel_set_id : ::String, "threatIntelSetId", required: true

    define_shape_methods
  end

  class CreateTrustedEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account for which you
    # want to create a trusted entity set.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A user-friendly name to identify the trusted entity set.
    #
    # The name of your list can include lowercase letters, uppercase
    # letters, numbers, dash (-), and underscore (_).
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the trusted entity set.
    member format : (AWS::GuardDuty::TrustedEntitySetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::TrustedEntitySetFormat, required: true

    # **Required.**
    # The URI of the file that contains the threat entity set. The format of
    # the `Location` URL must be a valid Amazon S3 URL format. Invalid URL
    # formats will result in an error, regardless of whether you activate
    # the entity set or not. For more information about format of the
    # location URLs, see [Format of location URL under Step 2: Adding
    # trusted or threat intelligence
    # data](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-lists-create-activate.html)
    # in the *Amazon GuardDuty User Guide*.
    member location : ::String, "location", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # **Required.**
    # A boolean value that indicates whether GuardDuty is to start using the
    # uploaded trusted entity set.
    member activate : ::Bool, "activate", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # The tags to be added to a new trusted entity set resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTrustedEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID returned by GuardDuty after creation of the trusted entity set
    # resource.
    member trusted_entity_set_id : ::String, "trustedEntitySetId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::CriterionKey, CriterionKey,
    {Ec2InstanceArn, "EC2_INSTANCE_ARN", ""},
    {ScanId, "SCAN_ID", ""},
    {AccountId, "ACCOUNT_ID", ""},
    {GuarddutyFindingId, "GUARDDUTY_FINDING_ID", ""},
    {ScanStartTime, "SCAN_START_TIME", ""},
    {ScanStatus, "SCAN_STATUS", ""},
    {ScanType, "SCAN_TYPE", ""},
  )

  # Contains information on the status of DNS logs as a data source.
  class DNSLogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Denotes whether DNS logs is enabled as a data source.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DataSource, DataSource,
    {FlowLogs, "FLOW_LOGS", ""},
    {CloudTrail, "CLOUD_TRAIL", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {S3Logs, "S3_LOGS", ""},
    {KubernetesAuditLogs, "KUBERNETES_AUDIT_LOGS", ""},
    {Ec2MalwareScan, "EC2_MALWARE_SCAN", ""},
  )

  # Contains information about which data sources are enabled.
  class DataSourceConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes whether S3 data event logs are enabled as a data source.
    member s3_logs : AWS::GuardDuty::S3LogsConfiguration, "s3Logs"

    # Describes whether any Kubernetes logs are enabled as data sources.
    member kubernetes : AWS::GuardDuty::KubernetesConfiguration, "kubernetes"

    # Describes whether Malware Protection is enabled as a data source.
    member malware_protection : AWS::GuardDuty::MalwareProtectionConfiguration, "malwareProtection"

    define_shape_methods
  end

  # Contains information on the status of data sources for the detector.
  class DataSourceConfigurationsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains information on the status of CloudTrail as a
    # data source.
    member cloud_trail : AWS::GuardDuty::CloudTrailConfigurationResult, "cloudTrail", required: true

    # **Required.**
    # An object that contains information on the status of DNS logs as a
    # data source.
    member dns_logs : AWS::GuardDuty::DNSLogsConfigurationResult, "dnsLogs", required: true

    # **Required.**
    # An object that contains information on the status of VPC flow logs as
    # a data source.
    member flow_logs : AWS::GuardDuty::FlowLogsConfigurationResult, "flowLogs", required: true

    # **Required.**
    # An object that contains information on the status of S3 Data event
    # logs as a data source.
    member s3_logs : AWS::GuardDuty::S3LogsConfigurationResult, "s3Logs", required: true

    # An object that contains information on the status of all Kubernetes
    # data sources.
    member kubernetes : AWS::GuardDuty::KubernetesConfigurationResult, "kubernetes"

    # Describes the configuration of Malware Protection data sources.
    member malware_protection : AWS::GuardDuty::MalwareProtectionConfigurationResult, "malwareProtection"

    define_shape_methods
  end

  # Contains information about which data sources are enabled for the
  # GuardDuty member account.
  class DataSourceFreeTrial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that specifies the number of days left to use each enabled
    # data source.
    member free_trial_days_remaining : ::Int32, "freeTrialDaysRemaining"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DataSourceStatus, DataSourceStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about which data sources are enabled for the
  # GuardDuty member account.
  class DataSourcesFreeTrial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether any Amazon Web Services CloudTrail management event
    # logs are enabled as data sources.
    member cloud_trail : AWS::GuardDuty::DataSourceFreeTrial, "cloudTrail"

    # Describes whether any DNS logs are enabled as data sources.
    member dns_logs : AWS::GuardDuty::DataSourceFreeTrial, "dnsLogs"

    # Describes whether any VPC Flow logs are enabled as data sources.
    member flow_logs : AWS::GuardDuty::DataSourceFreeTrial, "flowLogs"

    # Describes whether any S3 data event logs are enabled as data sources.
    member s3_logs : AWS::GuardDuty::DataSourceFreeTrial, "s3Logs"

    # Describes whether any Kubernetes logs are enabled as data sources.
    member kubernetes : AWS::GuardDuty::KubernetesDataSourceFreeTrial, "kubernetes"

    # Describes whether Malware Protection is enabled as a data source.
    member malware_protection : AWS::GuardDuty::MalwareProtectionDataSourceFreeTrial, "malwareProtection"

    define_shape_methods
  end

  # Represents list a map of dates with a count of total findings generated
  # on each date.
  class DateStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the total findings count is observed.
    #
    # For example, `Date` would look like `"2024-09-05T17:00:00-07:00"`
    # whereas `LastGeneratedAt` would look like 2024-09-05T17:12:29-07:00".
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the last finding in the findings count, was
    # generated.
    member last_generated_at : ::Time, "lastGeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # The severity of the findings generated on each date.
    member severity : ::Float64, "severity", converter: AWS::JSON::Float64Converter

    # The total number of findings that were generated per severity level on
    # each date.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  class DeclineInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of account IDs of the Amazon Web Services accounts that sent
    # invitations to the current member account that you want to decline
    # invitations from.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DeclineInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  # Contains information on the server side encryption method used in the S3
  # bucket. See [S3 Server-Side
  # Encryption](https://docs.aws.amazon.com/AmazonS3/latest/dev/serv-side-encryption.html)
  # for more information.
  class DefaultServerSideEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of encryption used for objects within the S3 bucket.
    member encryption_type : ::String, "encryptionType"

    # The Amazon Resource Name (ARN) of the KMS encryption key. Only
    # available if the bucket `EncryptionType` is `aws:kms`.
    member kms_master_key_arn : ::String, "kmsMasterKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DefenseTactic, DefenseTactic,
    {Isolate, "Isolate", ""},
    {Evict, "Evict", ""},
    {Restore, "Restore", ""},
    {Harden, "Harden", ""},
    {Detect, "Detect", ""},
  )

  class DeleteCustomDetectionRuleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The unique identifier for the association to delete.
    member association_id : ::String, "AssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssociationId"}

    define_shape_methods
  end

  class DeleteCustomDetectionRuleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCustomDetectionRuleOrgConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The execution mode of the organization configuration to delete. Valid
    # values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "Mode", converter: AWS::GuardDuty::Converters::AssociationMode, ignore_serialize: true, required: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class DeleteCustomDetectionRuleOrgConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that you want to delete.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  class DeleteDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the filter.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The name of the filter that you want to delete.
    member filter_name : ::String, "FilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "FilterName"}

    define_shape_methods
  end

  class DeleteFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the IPSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID of the IPSet to delete.
    member ip_set_id : ::String, "IpSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "IpSetId"}

    define_shape_methods
  end

  class DeleteIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of account IDs of the Amazon Web Services accounts that sent
    # invitations to the current member account that you want to delete
    # invitations from.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DeleteInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  class DeleteMalwareProtectionPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier associated with Malware Protection plan resource.
    member malware_protection_plan_id : ::String, "MalwareProtectionPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "MalwareProtectionPlanId"}

    define_shape_methods
  end

  class DeleteMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account whose members
    # you want to delete.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs of the GuardDuty member accounts that you want
    # to delete.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DeleteMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The accounts that could not be processed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  class DeletePublishingDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the publishing
    # destination to delete.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The ID of the publishing destination to delete.
    member destination_id : ::String, "DestinationId", ignore_serialize: true, required: true, http: {location: :label, wire: "DestinationId"}

    define_shape_methods
  end

  class DeletePublishingDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteThreatEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the threat entity set
    # resource.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that helps GuardDuty identify which threat entity set
    # needs to be deleted.
    member threat_entity_set_id : ::String, "ThreatEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatEntitySetId"}

    define_shape_methods
  end

  class DeleteThreatEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteThreatIntelSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the
    # threatIntelSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID of the threatIntelSet that you want to delete.
    member threat_intel_set_id : ::String, "ThreatIntelSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatIntelSetId"}

    define_shape_methods
  end

  class DeleteThreatIntelSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTrustedEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the trusted entity set
    # resource.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that helps GuardDuty identify which trusted entity set
    # needs to be deleted.
    member trusted_entity_set_id : ::String, "TrustedEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "TrustedEntitySetId"}

    define_shape_methods
  end

  class DeleteTrustedEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeMalwareScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that the request is associated with.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "maxResults"

    # Represents the criteria to be used in the filter for describing scan
    # entries.
    member filter_criteria : AWS::GuardDuty::FilterCriteria, "filterCriteria"

    # Represents the criteria used for sorting scan entries. The
    # [`attributeName`](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_SortCriteria.html#guardduty-Type-SortCriteria-attributeName)
    # is required and it must be `scanStartTime`.
    member sort_criteria : AWS::GuardDuty::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class DescribeMalwareScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about malware scans associated with GuardDuty
    # Malware Protection for EC2.
    member scans : ::Array(AWS::GuardDuty::Scan), "scans", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detector ID of the delegated administrator for which you need to
    # retrieve the information.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill `nextToken` in the request with
    # the value of `NextToken` from the previous response to continue
    # listing data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This field is deprecated, use
    # AutoEnableOrganizationMembers instead
    #
    # Indicates whether GuardDuty is automatically enabled for accounts
    # added to the organization.
    #
    # Even though this is still supported, we recommend using
    # `AutoEnableOrganizationMembers` to achieve the similar results.
    member auto_enable : ::Bool, "autoEnable"

    # **Required.**
    # Indicates whether the maximum number of allowed member accounts are
    # already associated with the delegated administrator account for your
    # organization.
    member member_account_limit_reached : ::Bool, "memberAccountLimitReached", required: true

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources are enabled automatically for member
    # accounts.
    member data_sources : AWS::GuardDuty::OrganizationDataSourceConfigurationsResult, "dataSources"

    # A list of features that are configured for this organization.
    member features : ::Array(AWS::GuardDuty::OrganizationFeatureConfigurationResult), "features"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    # Indicates the auto-enablement configuration of GuardDuty or any of the
    # corresponding protection plans for the member accounts in the
    # organization.
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have GuardDuty or any of the corresponding protection
    #   plans enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have
    #   GuardDuty and any of the corresponding protection plans enabled
    #   automatically. This includes `NEW` accounts that join the
    #   organization and accounts that may have been suspended or removed
    #   from the organization in GuardDuty.
    # - `NONE`: Indicates that GuardDuty or any of the corresponding
    #   protection plans will not be automatically enabled for any account
    #   in the organization. The administrator must manage GuardDuty for
    #   each account in the organization individually. When you update the
    #   auto-enable setting from `ALL` or `NEW` to `NONE`, this action
    #   doesn't disable the corresponding option for your existing accounts.
    #   This configuration will apply to the new accounts that join the
    #   organization. After you update the auto-enable settings, no new
    #   account will have the corresponding option as enabled.
    member auto_enable_organization_members : (AWS::GuardDuty::AutoEnableMembers | ::String), "autoEnableOrganizationMembers", converter: AWS::GuardDuty::Converters::AutoEnableMembers

    define_shape_methods
  end

  class DescribePublishingDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the publishing
    # destination to retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The ID of the publishing destination to retrieve.
    member destination_id : ::String, "DestinationId", ignore_serialize: true, required: true, http: {location: :label, wire: "DestinationId"}

    define_shape_methods
  end

  class DescribePublishingDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the publishing destination.
    member destination_id : ::String, "destinationId", required: true

    # **Required.**
    # The type of publishing destination. Currently, only Amazon S3 buckets
    # are supported.
    member destination_type : (AWS::GuardDuty::DestinationType | ::String), "destinationType", converter: AWS::GuardDuty::Converters::DestinationType, required: true

    # **Required.**
    # The status of the publishing destination.
    member status : (AWS::GuardDuty::PublishingStatus | ::String), "status", converter: AWS::GuardDuty::Converters::PublishingStatus, required: true

    # **Required.**
    # The time, in epoch millisecond format, at which GuardDuty was first
    # unable to publish findings to the destination.
    member publishing_failure_start_timestamp : ::Int64, "publishingFailureStartTimestamp", required: true

    # **Required.**
    # A `DestinationProperties` object that includes the `DestinationArn`
    # and `KmsKeyArn` of the publishing destination.
    member destination_properties : AWS::GuardDuty::DestinationProperties, "destinationProperties", required: true

    # The tags of the publishing destination resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains information about the publishing destination, including the ID,
  # type, and status.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the publishing destination.
    member destination_id : ::String, "destinationId", required: true

    # **Required.**
    # The type of resource used for the publishing destination. Currently,
    # only Amazon S3 buckets are supported.
    member destination_type : (AWS::GuardDuty::DestinationType | ::String), "destinationType", converter: AWS::GuardDuty::Converters::DestinationType, required: true

    # **Required.**
    # The status of the publishing destination.
    member status : (AWS::GuardDuty::PublishingStatus | ::String), "status", converter: AWS::GuardDuty::Converters::PublishingStatus, required: true

    define_shape_methods
  end

  # Contains the Amazon Resource Name (ARN) of the resource to publish to,
  # such as an S3 bucket, and the ARN of the KMS key to use to encrypt
  # published findings.
  class DestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the resource to publish to.
    #
    # To specify an S3 bucket folder use the following format:
    # `arn:aws:s3:::DOC-EXAMPLE-BUCKET/myFolder/`
    member destination_arn : ::String, "destinationArn"

    # The ARN of the KMS key to use for encryption.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The 12-digit Amazon Web Services account ID of the account that owns
    # the Amazon S3 bucket specified in the `DestinationArn` parameter.
    #
    # When you provide this value, GuardDuty verifies that the specified
    # account owns the bucket before it exports findings. If the account ID
    # doesn't match the actual owner of the bucket, GuardDuty doesn't export
    # findings to that bucket. This helps prevent GuardDuty from exporting
    # your findings to a bucket that a different Amazon Web Services account
    # owns (for example, if the original bucket was deleted and its name was
    # later claimed by another account). If you don't specify this value,
    # GuardDuty doesn't perform this verification. GuardDuty strongly
    # recommends that you provide the expected bucket owner when possible.
    #
    # When you update a publishing destination, omitting this field leaves
    # the currently stored value unchanged. This field appears in the
    # response only if it was provided when the publishing destination was
    # created or updated.
    #
    # For more information, see [Verifying the Amazon S3 bucket
    # owner](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_exportfindings.html#guardduty-exportfindings-expected-bucket-owner)
    # in the *Amazon GuardDuty User Guide*.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DestinationType, DestinationType,
    {S3, "S3", ""},
  )

  # Contains information about the detected behavior.
  class Detection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about the anomalous activity that caused GuardDuty to
    # generate the finding.
    member anomaly : AWS::GuardDuty::Anomaly, "anomaly"

    # The details about the attack sequence.
    member sequence : AWS::GuardDuty::Sequence, "sequence"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " anomaly="
      @anomaly.inspect(io)
      io << ", sequence="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about your detection coverage, such as the status
  # of protection plans and foundational data sources.
  class DetectionCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protection plans and their status.
    member protection_plans : ::Array(AWS::GuardDuty::ProtectionPlan), "protectionPlans"

    # The foundational data sources, such as `CLOUD_TRAIL`, `DNS_LOGS`, and
    # `FLOW_LOGS`.
    member foundational_data_sources : ::Array((AWS::GuardDuty::InvestigationDetectorFeature | ::String)), "foundationalDataSources", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::InvestigationDetectorFeature)

    # A description of the gaps in detection coverage. A record doesn't
    # include both `CoverageGaps` and `KeyObservation`.
    member coverage_gaps : ::String, "coverageGaps"

    # A key observation about detection coverage.
    member key_observation : ::String, "keyObservation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectionRuleConfigurationStatus, DetectionRuleConfigurationStatus,
    {Active, "ACTIVE", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectionRuleDataSource, DetectionRuleDataSource,
    {CloudtrailManagementEvent, "CloudTrailManagementEvent", ""},
    {RuntimeMonitoring, "RuntimeMonitoring", ""},
  )

  # The requirements for running a Runtime Monitoring custom detection rule
  # on Amazon EC2.
  class DetectionRuleEc2Requirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum GuardDuty agent version required to run the rule on Amazon
    # EC2.
    member min_agent_version : ::String, "minAgentVersion"

    define_shape_methods
  end

  # The requirements for running a Runtime Monitoring custom detection rule
  # on Amazon ECS with the Fargate launch type.
  class DetectionRuleEcsFargateRequirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum GuardDuty agent version required to run the rule on Amazon
    # ECS with the Fargate launch type.
    member min_agent_version : ::String, "minAgentVersion"

    define_shape_methods
  end

  # The requirements for running a Runtime Monitoring custom detection rule
  # on Amazon EKS.
  class DetectionRuleEksRequirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum GuardDuty agent version required to run the rule on Amazon
    # EKS.
    member min_agent_version : ::String, "minAgentVersion"

    define_shape_methods
  end

  # Contains filter criteria for listing custom detection rules or
  # associations.
  class DetectionRuleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to filter by.
    member name : (AWS::GuardDuty::FilterFieldName | ::String), "name", converter: AWS::GuardDuty::Converters::FilterFieldName, required: true

    # **Required.**
    # The values to match against the specified filter name.
    member values : ::Array(::String), "values", required: true

    # The condition to apply to the filter. For example, `EQUALS` or
    # `CONTAINS`.
    member condition : (AWS::GuardDuty::DetectionRuleFilterCondition | ::String), "condition", converter: AWS::GuardDuty::Converters::DetectionRuleFilterCondition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectionRuleFilterCondition, DetectionRuleFilterCondition,
    {Equals, "EQUALS", ""},
    {Contains, "CONTAINS", ""},
  )

  # Contains the organization-level configuration for a custom detection
  # rule.
  class DetectionRuleOrgConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The execution mode of the organization configuration. Valid values:
    # `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # **Required.**
    # The configuration status. Valid values: `ACTIVE` | `PROCESSING` |
    # `FAILED`.
    member status : (AWS::GuardDuty::DetectionRuleConfigurationStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DetectionRuleConfigurationStatus, required: true

    # The reason for the current configuration status.
    member status_reason : ::String, "statusReason"

    # **Required.**
    # A list of member account IDs included in the organization
    # configuration. Mutually exclusive with `ExcludeAccountIds`.
    member include_account_ids : ::Array(::String), "includeAccountIds", required: true

    # **Required.**
    # A list of member account IDs excluded from the organization
    # configuration. Mutually exclusive with `IncludeAccountIds`.
    member exclude_account_ids : ::Array(::String), "excludeAccountIds", required: true

    # **Required.**
    # The timestamp when the organization configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the organization configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the organization configuration expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains summary information about an organization-level configuration
  # for a custom detection rule.
  class DetectionRuleOrgConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The rule execution mode.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # **Required.**
    # The configuration status.
    member status : (AWS::GuardDuty::DetectionRuleConfigurationStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DetectionRuleConfigurationStatus, required: true

    # The reason for the current configuration status.
    member status_reason : ::String, "statusReason"

    # **Required.**
    # The timestamp when the organization configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the organization configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the organization configuration expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains Runtime Monitoring-specific details for a custom detection
  # rule.
  class DetectionRuleRuntimeMonitoringDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The platforms on which the rule can run. The presence of a platform
    # member indicates that the rule is supported on that platform; the
    # absence of a member indicates that the rule cannot run on that
    # platform at any agent version.
    member platforms : AWS::GuardDuty::DetectionRuleRuntimePlatforms, "platforms"

    define_shape_methods
  end

  # The platforms on which a Runtime Monitoring custom detection rule can
  # run. A member's presence is the support statement: when present, the
  # rule runs on that platform and `minAgentVersion` is the minimum
  # GuardDuty agent version required there. When absent, the rule cannot run
  # on that platform at any agent version.
  class DetectionRuleRuntimePlatforms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requirements for running the rule on Amazon EKS.
    member eks : AWS::GuardDuty::DetectionRuleEksRequirements, "eks"

    # The requirements for running the rule on Amazon EC2.
    member ec2 : AWS::GuardDuty::DetectionRuleEc2Requirements, "ec2"

    # The requirements for running the rule on Amazon ECS with the Fargate
    # launch type.
    member ecs_fargate : AWS::GuardDuty::DetectionRuleEcsFargateRequirements, "ecsFargate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectionRuleSeverity, DetectionRuleSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectionSource, DetectionSource,
    {Amazon, "AMAZON", ""},
    {Bitdefender, "BITDEFENDER", ""},
  )

  # Information about the additional configuration for a feature in your
  # GuardDuty account.
  class DetectorAdditionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the additional configuration.
    member name : (AWS::GuardDuty::FeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::FeatureAdditionalConfiguration

    # Status of the additional configuration.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    define_shape_methods
  end

  # Information about the additional configuration.
  class DetectorAdditionalConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the additional configuration.
    member name : (AWS::GuardDuty::FeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::FeatureAdditionalConfiguration

    # Status of the additional configuration.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # The timestamp at which the additional configuration was last updated.
    # This is in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates what manages the additional configuration. A value of
    # `GUARDDUTY_POLICY` means a GuardDuty policy manages the additional
    # configuration.
    member managed_by : (AWS::GuardDuty::ManagedBy | ::String), "managedBy", converter: AWS::GuardDuty::Converters::ManagedBy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectorFeature, DetectorFeature,
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {RuntimeMonitoring, "RUNTIME_MONITORING", ""},
    {AiProtection, "AI_PROTECTION", ""},
    {AiAnalyst, "AI_ANALYST", ""},
  )

  # Contains information about a GuardDuty feature.
  #
  # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
  # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
  # add only one of these two features because Runtime Monitoring already
  # includes the threat detection for Amazon EKS resources. For more
  # information, see [Runtime
  # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
  class DetectorFeatureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the feature.
    member name : (AWS::GuardDuty::DetectorFeature | ::String), "name", converter: AWS::GuardDuty::Converters::DetectorFeature

    # The status of the feature.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # Additional configuration for a resource.
    member additional_configuration : ::Array(AWS::GuardDuty::DetectorAdditionalConfiguration), "additionalConfiguration"

    define_shape_methods
  end

  # Contains information about a GuardDuty feature.
  #
  # Specifying both EKS Runtime Monitoring (`EKS_RUNTIME_MONITORING`) and
  # Runtime Monitoring (`RUNTIME_MONITORING`) will cause an error. You can
  # add only one of these two features because Runtime Monitoring already
  # includes the threat detection for Amazon EKS resources. For more
  # information, see [Runtime
  # Monitoring](https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html).
  class DetectorFeatureConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the name of the feature that can be enabled for the
    # detector.
    member name : (AWS::GuardDuty::DetectorFeatureResult | ::String), "name", converter: AWS::GuardDuty::Converters::DetectorFeatureResult

    # Indicates the status of the feature that is enabled for the detector.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # The timestamp at which the feature object was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Additional configuration for a resource.
    member additional_configuration : ::Array(AWS::GuardDuty::DetectorAdditionalConfigurationResult), "additionalConfiguration"

    # Indicates what manages the feature. A value of `GUARDDUTY_POLICY`
    # means a GuardDuty policy manages the feature.
    member managed_by : (AWS::GuardDuty::ManagedBy | ::String), "managedBy", converter: AWS::GuardDuty::Converters::ManagedBy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectorFeatureResult, DetectorFeatureResult,
    {FlowLogs, "FLOW_LOGS", ""},
    {CloudTrail, "CLOUD_TRAIL", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {RuntimeMonitoring, "RUNTIME_MONITORING", ""},
    {AiProtection, "AI_PROTECTION", ""},
    {AiAnalyst, "AI_ANALYST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DetectorStatus, DetectorStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class DisableOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Account ID for the organizations account to be
    # disabled as a GuardDuty delegated administrator.
    member admin_account_id : ::String, "adminAccountId", required: true

    define_shape_methods
  end

  class DisableOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateFromAdministratorAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  class DisassociateFromAdministratorAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Deprecated.** This input is deprecated, use
  # DisassociateFromAdministratorAccountRequest instead
  class DisassociateFromMasterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  # **Deprecated.** This output is deprecated, use
  # DisassociateFromAdministratorAccountResponse instead
  class DisassociateFromMasterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account whose members
    # you want to disassociate from the administrator account.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs of the GuardDuty member accounts that you want
    # to disassociate from the administrator account.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DisassociateMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::Disposition, Disposition,
    {Isolated, "Isolated", ""},
    {Blocked, "Blocked", ""},
    {Deleted, "Deleted", ""},
    {AccessRevoked, "Access Revoked", ""},
    {Logged, "Logged", ""},
  )

  # Contains a breakdown of findings along a dimension, such as severity or
  # finding type.
  class Distribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dimension of the breakdown. The value identifies the breakdown
    # that the record describes: `SEVERITY` (`SeverityBreakdown`), `TYPE`
    # (`FindingTypes` or `TopFindingTypes`), `RESOURCE` (`Resources`),
    # `ATTACK_VECTOR` (`AttackVectors`), and `ARCHIVE` (`Archive`).
    member dimension : (AWS::GuardDuty::DistributionDimension | ::String), "dimension", converter: AWS::GuardDuty::Converters::DistributionDimension, required: true

    # The total number of findings in the breakdown.
    member total_findings : ::Int64, "totalFindings"

    # The number of findings at each severity level.
    member severity_breakdown : AWS::GuardDuty::SeverityBreakdown, "severityBreakdown"

    # The findings broken down by finding type, with counts and percentages.
    member finding_types : ::Array(AWS::GuardDuty::TypeDistribution), "findingTypes"

    # The finding types that have the most findings, with counts.
    member top_finding_types : ::Array(AWS::GuardDuty::FindingTypeCount), "topFindingTypes"

    # The findings broken down by affected resource.
    member resources : ::Array(AWS::GuardDuty::ResourceDistribution), "resources"

    # The findings broken down by MITRE ATT&CK tactic.
    member attack_vectors : ::Array(AWS::GuardDuty::TacticCoverage), "attackVectors"

    # The number and percentage of archived and unarchived findings.
    member archive : AWS::GuardDuty::ArchiveDistribution, "archive"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::DistributionDimension, DistributionDimension,
    {Severity, "SEVERITY", ""},
    {Type, "TYPE", ""},
    {Resource, "RESOURCE", ""},
    {AttackVector, "ATTACK_VECTOR", ""},
    {Archive, "ARCHIVE", ""},
  )

  # Contains DNS details about network activity.
  class DnsContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The suffix of the domain that was queried.
    member domain_suffix : ::String, "domainSuffix"

    # Other domains that were queried.
    member other_domains : ::String, "otherDomains"

    # The DNS resolution history for the domain.
    member resolver_history : ::String, "resolverHistory"

    define_shape_methods
  end

  # Contains information about the DNS_REQUEST action described in this
  # finding.
  class DnsRequestAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain information for the DNS query.
    member domain : ::String, "domain"

    # The network connection protocol observed in the activity that prompted
    # GuardDuty to generate the finding.
    member protocol : ::String, "protocol"

    # Indicates whether the targeted port is blocked.
    member blocked : ::Bool, "blocked"

    # The second and top level domain involved in the activity that
    # potentially prompted GuardDuty to generate this finding. For a list of
    # top-level and second-level domains, see [public suffix
    # list](https://publicsuffix.org/).
    member domain_with_suffix : ::String, "domainWithSuffix"

    # The Amazon Web Services account ID that owns the VPC through which the
    # DNS request was made.
    member vpc_owner_account_id : ::String, "vpcOwnerAccountId"

    define_shape_methods
  end

  # Contains information about the domain.
  class DomainDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain information for the Amazon Web Services API call.
    member domain : ::String, "domain"

    define_shape_methods
  end

  # Contains information about an EBS snapshot that was scanned for malware.
  class EbsSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The device name of the EBS snapshot that was scanned.
    member device_name : ::String, "deviceName"

    define_shape_methods
  end

  # Contains details about the EBS snapshot that was scanned for malware.
  class EbsSnapshotDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the EBS snapshot.
    member snapshot_arn : ::String, "snapshotArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::EbsSnapshotPreservation, EbsSnapshotPreservation,
    {NoRetention, "NO_RETENTION", ""},
    {RetentionWithFinding, "RETENTION_WITH_FINDING", ""},
  )

  # Contains list of scanned and skipped EBS volumes with details.
  class EbsVolumeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of EBS volumes that were scanned.
    member scanned_volume_details : ::Array(AWS::GuardDuty::VolumeDetail), "scannedVolumeDetails"

    # List of EBS volumes that were skipped from the malware scan.
    member skipped_volume_details : ::Array(AWS::GuardDuty::VolumeDetail), "skippedVolumeDetails"

    define_shape_methods
  end

  # Contains details from the malware scan that created a finding.
  class EbsVolumeScanDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique Id of the malware scan that generated the finding.
    member scan_id : ::String, "scanId"

    # Returns the start date and time of the malware scan.
    member scan_started_at : ::Time, "scanStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # Returns the completion date and time of the malware scan.
    member scan_completed_at : ::Time, "scanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # GuardDuty finding ID that triggered a malware scan.
    member trigger_finding_id : ::String, "triggerFindingId"

    # Contains list of threat intelligence sources used to detect threats.
    member sources : ::Array(::String), "sources"

    # Contains a complete view providing malware scan result details.
    member scan_detections : AWS::GuardDuty::ScanDetections, "scanDetections"

    # Specifies the scan type that invoked the malware scan.
    member scan_type : (AWS::GuardDuty::ScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::ScanType

    define_shape_methods
  end

  # Describes the configuration of scanning EBS volumes as a data source.
  class EbsVolumesResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether scanning EBS volumes is enabled as a data source.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus

    # Specifies the reason why scanning EBS volumes (Malware Protection) was
    # not enabled as a data source.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Contains information about the Amazon EC2 Image involved in a GuardDuty
  # finding, including unique identifiers of the Amazon EC2 instances.
  class Ec2Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that were launched with the same Amazon Machine Image (AMI).
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Contains details about the EC2 AMI that was scanned.
  class Ec2ImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the EC2 AMI.
    member image_arn : ::String, "imageArn"

    define_shape_methods
  end

  # Details about the potentially impacted Amazon EC2 instance resource.
  class Ec2Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The availability zone of the Amazon EC2 instance. For more
    # information, see [Availability
    # zones](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html#concepts-availability-zones)
    # in the *Amazon EC2 User Guide*.
    member availability_zone : ::String, "availabilityZone"

    # The image description of the Amazon EC2 instance.
    member image_description : ::String, "imageDescription"

    # The state of the Amazon EC2 instance. For more information, see
    # [Amazon EC2 instance state
    # changes](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html)
    # in the *Amazon EC2 User Guide*.
    member instance_state : ::String, "instanceState"

    member iam_instance_profile : AWS::GuardDuty::IamInstanceProfile, "IamInstanceProfile"

    # Type of the Amazon EC2 instance.
    member instance_type : ::String, "instanceType"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Outpost.
    # This shows applicable Amazon Web Services Outposts instances.
    member outpost_arn : ::String, "outpostArn"

    # The platform of the Amazon EC2 instance.
    member platform : ::String, "platform"

    # The product code of the Amazon EC2 instance.
    member product_codes : ::Array(AWS::GuardDuty::ProductCode), "productCodes"

    # The ID of the network interface.
    member ec2_network_interface_uids : ::Array(::String), "ec2NetworkInterfaceUids"

    define_shape_methods
  end

  # Contains information about the Amazon EC2 launch template involved in a
  # GuardDuty finding, including unique identifiers of the Amazon EC2
  # instances.
  class Ec2LaunchTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that share the same Amazon EC2 launch template.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    # Version of the EC2 launch template.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains information about the elastic network interface of the Amazon
  # EC2 instance.
  class Ec2NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of IPv6 addresses for the Amazon EC2 instance.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # Other private IP address information of the Amazon EC2 instance.
    member private_ip_addresses : ::Array(AWS::GuardDuty::PrivateIpAddressDetails), "privateIpAddresses"

    # The public IP address of the Amazon EC2 instance.
    member public_ip : ::String, "publicIp"

    # The security groups associated with the Amazon EC2 instance.
    member security_groups : ::Array(AWS::GuardDuty::SecurityGroup), "securityGroups"

    # The subnet ID of the Amazon EC2 instance.
    member sub_net_id : ::String, "subNetId"

    # The VPC ID of the Amazon EC2 instance.
    member vpc_id : ::String, "vpcId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ipv6_addresses="
      @ipv6_addresses.inspect(io)
      io << ", private_ip_addresses="
      io << "[REDACTED]"
      io << ", public_ip="
      @public_ip.inspect(io)
      io << ", security_groups="
      @security_groups.inspect(io)
      io << ", sub_net_id="
      @sub_net_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ">"
    end
  end

  # Contains information about the Amazon EC2 VPC involved in a GuardDuty
  # finding, including unique identifiers of the Amazon EC2 instances.
  class Ec2Vpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that were launched within the same Virtual Private Cloud (VPC).
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Contains information about the Amazon ECS cluster involved in a
  # GuardDuty finding, including cluster identification and status.
  class EcsCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the Amazon ECS cluster.
    member status : (AWS::GuardDuty::EcsClusterStatus | ::String), "status", converter: AWS::GuardDuty::Converters::EcsClusterStatus

    # A list of unique identifiers for the Amazon EC2 instances that serve
    # as container instances in the Amazon ECS cluster.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Contains information about the details of the ECS Cluster.
  class EcsClusterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the ECS Cluster.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) that identifies the cluster.
    member arn : ::String, "arn"

    # The status of the ECS cluster.
    member status : ::String, "status"

    # The number of services that are running on the cluster in an ACTIVE
    # state.
    member active_services_count : ::Int32, "activeServicesCount"

    # The number of container instances registered into the cluster.
    member registered_container_instances_count : ::Int32, "registeredContainerInstancesCount"

    # The number of tasks in the cluster that are in the RUNNING state.
    member running_tasks_count : ::Int32, "runningTasksCount"

    # The tags of the ECS Cluster.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    # Contains information about the details of the ECS Task.
    member task_details : AWS::GuardDuty::EcsTaskDetails, "taskDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::EcsClusterStatus, EcsClusterStatus,
    {Active, "ACTIVE", ""},
    {Provisioning, "PROVISIONING", ""},
    {Deprovisioning, "DEPROVISIONING", ""},
    {Failed, "FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::EcsLaunchType, EcsLaunchType,
    {Fargate, "FARGATE", ""},
    {Ec2, "EC2", ""},
  )

  # Contains information about Amazon ECS task involved in a GuardDuty
  # finding, including task definition and container identifiers.
  class EcsTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp indicating when the Amazon ECS task was created, in UTC
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of task definition which describes the container and volume
    # definitions of the Amazon ECS task.
    member task_definition_arn : ::String, "taskDefinitionArn"

    # The infrastructure type on which the Amazon ECS task runs.
    member launch_type : (AWS::GuardDuty::EcsLaunchType | ::String), "launchType", converter: AWS::GuardDuty::Converters::EcsLaunchType

    # A list of unique identifiers for the containers associated with the
    # Amazon ECS task.
    member container_uids : ::Array(::String), "containerUids"

    define_shape_methods
  end

  # Contains information about the task in an ECS cluster.
  class EcsTaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the task.
    member arn : ::String, "arn"

    # The ARN of the task definition that creates the task.
    member definition_arn : ::String, "definitionArn"

    # The version counter for the task.
    member version : ::String, "version"

    # The Unix timestamp for the time when the task was created.
    member task_created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the time when the task started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # Contains the tag specified when a task is started.
    member started_by : ::String, "startedBy"

    # The tags of the ECS Task.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    # The list of data volume definitions for the task.
    member volumes : ::Array(AWS::GuardDuty::Volume), "volumes"

    # The containers that's associated with the task.
    member containers : ::Array(AWS::GuardDuty::Container), "containers"

    # The name of the task group that's associated with the task.
    member group : ::String, "group"

    # A capacity on which the task is running. For example, `Fargate` and
    # `EC2`.
    member launch_type : ::String, "launchType"

    define_shape_methods
  end

  # Contains information about the Amazon EKS cluster involved in a
  # GuardDuty finding, including cluster identification, status, and network
  # configuration.
  class EksCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies the Amazon EKS
    # cluster involved in the finding.
    member arn : ::String, "arn"

    # The timestamp indicating when the Amazon EKS cluster was created, in
    # UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the Amazon EKS cluster.
    member status : (AWS::GuardDuty::ClusterStatus | ::String), "status", converter: AWS::GuardDuty::Converters::ClusterStatus

    # The ID of the Amazon Virtual Private Cloud (Amazon VPC) associated
    # with the Amazon EKS cluster.
    member vpc_id : ::String, "vpcId"

    # A list of unique identifiers for the Amazon EC2 instances that serve
    # as worker nodes in the Amazon EKS cluster.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Details about the EKS cluster involved in a Kubernetes finding.
  class EksClusterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # EKS cluster name.
    member name : ::String, "name"

    # EKS cluster ARN.
    member arn : ::String, "arn"

    # The VPC ID to which the EKS cluster is attached.
    member vpc_id : ::String, "vpcId"

    # The EKS cluster status.
    member status : ::String, "status"

    # The EKS cluster tags.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    # The timestamp when the EKS cluster was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class EnableOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID for the organization account to be
    # enabled as a GuardDuty delegated administrator.
    member admin_account_id : ::String, "adminAccountId", required: true

    define_shape_methods
  end

  class EnableOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains additional context about activity, such as geolocation and
  # threat intelligence information. Not every member is set.
  class Enrichment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the country associated with the activity.
    member country_name : ::String, "countryName"

    # The name of the organization that owns the autonomous system number
    # (ASN).
    member asn_org : ::String, "asnOrg"

    # The name of the threat list that contains the indicator.
    member threat_list_name : ::String, "threatListName"

    # The name of the threat.
    member threat_name : ::String, "threatName"

    define_shape_methods
  end

  # Contains information about the reason that the finding was generated.
  class Evidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of threat intelligence details related to the evidence.
    member threat_intelligence_details : ::Array(AWS::GuardDuty::ThreatIntelligenceDetail), "threatIntelligenceDetails"

    define_shape_methods
  end

  # Contains information about Amazon Web Services Fargate details
  # associated with an Amazon ECS cluster.
  class FargateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Runtime coverage issues identified for the resource running on Amazon
    # Web Services Fargate.
    member issues : ::Array(::String), "issues"

    # Indicates how the GuardDuty security agent is managed for this
    # resource.
    #
    # - `AUTO_MANAGED` indicates that GuardDuty deploys and manages updates
    #   for this resource.
    # - `DISABLED` indicates that the deployment of the GuardDuty security
    #   agent is disabled for this resource.
    #
    # **Note:**
    #
    # The `MANUAL` status doesn't apply to the Amazon Web Services Fargate
    # (Amazon ECS only) woprkloads.
    member management_type : (AWS::GuardDuty::ManagementType | ::String), "managementType", converter: AWS::GuardDuty::Converters::ManagementType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FeatureAdditionalConfiguration, FeatureAdditionalConfiguration,
    {EksAddonManagement, "EKS_ADDON_MANAGEMENT", ""},
    {EcsFargateAgentManagement, "ECS_FARGATE_AGENT_MANAGEMENT", ""},
    {Ec2AgentManagement, "EC2_AGENT_MANAGEMENT", ""},
    {RdsDataRisk, "RDS_DATA_RISK", "RDS Data Activity Monitoring, which monitors data activity on supported\nAmazon RDS database engines to detect potentially unauthorized access to\nyour data."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FeatureStatus, FeatureStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::Feedback, Feedback,
    {Useful, "USEFUL", ""},
    {NotUseful, "NOT_USEFUL", ""},
  )

  # Contains a filter condition that GuardDuty applied when it retrieved
  # data.
  class FetchCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that the condition applies to.
    member field : ::String, "field", required: true

    # **Required.**
    # The comparison operator of the condition. Possible values are
    # `EQUALS`, `NOT_EQUALS`, `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`,
    # `LESS_THAN`, and `LESS_THAN_OR_EQUAL`.
    member condition : (AWS::GuardDuty::FetchCriterionCondition | ::String), "condition", converter: AWS::GuardDuty::Converters::FetchCriterionCondition, required: true

    # The values that the field is compared against. Numeric and Boolean
    # values are represented as strings.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FetchCriterionCondition, FetchCriterionCondition,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
  )

  # Contains the parameters of a request that GuardDuty made to retrieve
  # data during an investigation. The members that are set depend on the
  # `FetchType` of the record.
  class FetchQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filter criteria that GuardDuty applied to the request.
    member criteria : ::Array(AWS::GuardDuty::FetchCriterion), "criteria"

    # The time range of the data that GuardDuty requested.
    member time_window : AWS::GuardDuty::FetchTimeWindow, "timeWindow"

    # The maximum number of rows that GuardDuty requested. Valid values are
    # 1 to 1,000.
    member row_limit : ::Int32, "rowLimit"

    # The Amazon Web Services account ID that the request was made for.
    member account_id : ::String, "accountId"

    # The threat indicator that GuardDuty looked up, such as an IP address,
    # a domain, or a file hash.
    member indicator : ::String, "indicator"

    # The type of the threat indicator. Possible values are `IP`, `DOMAIN`,
    # and `FILE`.
    member indicator_type : (AWS::GuardDuty::InvestigationIndicatorType | ::String), "indicatorType", converter: AWS::GuardDuty::Converters::InvestigationIndicatorType

    # The finding type whose documentation GuardDuty retrieved.
    member finding_type : ::String, "findingType"

    # The ID of the finding that GuardDuty retrieved.
    member finding_id : ::String, "findingId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " criteria="
      @criteria.inspect(io)
      io << ", time_window="
      @time_window.inspect(io)
      io << ", row_limit="
      @row_limit.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", indicator="
      io << "[REDACTED]"
      io << ", indicator_type="
      @indicator_type.inspect(io)
      io << ", finding_type="
      @finding_type.inspect(io)
      io << ", finding_id="
      @finding_id.inspect(io)
      io << ">"
    end
  end

  # Contains information about data that GuardDuty retrieved during an
  # investigation, including what GuardDuty requested and what it received.
  class FetchRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The kind of data that GuardDuty retrieved. The value determines which
    # members of `Query` and `Result` can be set. Possible values:
    #
    # - `FINDINGS` – GuardDuty findings.
    # - `DETECTOR` – The configuration of a GuardDuty detector.
    # - `REPUTATION` – Reputation information about a threat indicator,
    #   such as an IP address, a domain, or a file hash.
    # - `FINDING_TYPE_DOCUMENTATION` – The documentation for a finding
    #   type.
    # - `CLOUD_TRAIL_RAW_EVENTS` – Amazon Web Services CloudTrail events.
    # - `RUNTIME_SIGNALS` – Runtime signals.
    # - `MEMBER_ACCOUNTS` – A list of member accounts.
    member fetch_type : (AWS::GuardDuty::FetchType | ::String), "fetchType", converter: AWS::GuardDuty::Converters::FetchType, required: true

    # The request that GuardDuty made. Not every record includes a query.
    member query : AWS::GuardDuty::FetchQuery, "query"

    # The data that GuardDuty received in response to the request. Not every
    # record includes a result.
    member result : AWS::GuardDuty::FetchResult, "result"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fetch_type="
      @fetch_type.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ", result="
      @result.inspect(io)
      io << ">"
    end
  end

  # Contains the data that GuardDuty received in response to a request
  # during an investigation. The members that are set depend on the
  # `FetchType` of the record.
  class FetchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of the items that were returned, such as finding IDs,
    # event IDs, signal IDs, or account IDs, depending on `FetchType`. The
    # list contains at most 50 identifiers; `TotalCount` can be larger.
    member item_ids : ::Array(::String), "itemIds"

    # The total number of items that were returned. This value can be
    # greater than the number of identifiers in `ItemIds`.
    member total_count : ::Int64, "totalCount"

    # The configuration of the detector features that GuardDuty retrieved.
    member features : ::Array(AWS::GuardDuty::InvestigationDetectorFeatureConfiguration), "features"

    # The reputation verdict for the threat indicator. Possible values are
    # `THREAT`, `BENIGN`, and `NEUTRAL`. If the lookup returned more than
    # one result, the verdict describes the first result.
    member verdict : (AWS::GuardDuty::FetchVerdict | ::String), "verdict", converter: AWS::GuardDuty::Converters::FetchVerdict

    # The documentation for the finding type that GuardDuty retrieved.
    member documentation : AWS::GuardDuty::FindingTypeDocumentation, "documentation"

    define_shape_methods
  end

  # Contains the time range of the data that GuardDuty requested. The range
  # is defined by a start time and a duration.
  class FetchTimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which the time range starts.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The length of the time range, in minutes. Valid values are 1 to 120.
    member duration_in_minutes : ::Int32, "durationInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FetchType, FetchType,
    {Findings, "FINDINGS", ""},
    {Detector, "DETECTOR", ""},
    {Reputation, "REPUTATION", ""},
    {FindingTypeDocumentation, "FINDING_TYPE_DOCUMENTATION", ""},
    {CloudTrailRawEvents, "CLOUD_TRAIL_RAW_EVENTS", ""},
    {RuntimeSignals, "RUNTIME_SIGNALS", ""},
    {MemberAccounts, "MEMBER_ACCOUNTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FetchVerdict, FetchVerdict,
    {Threat, "THREAT", ""},
    {Benign, "BENIGN", ""},
    {Neutral, "NEUTRAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FilterAction, FilterAction,
    {Noop, "NOOP", ""},
    {Archive, "ARCHIVE", ""},
  )

  # Contains information about the condition.
  class FilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents an *equal* condition to be applied to a single field when
    # querying for scan entries.
    member equals_value : ::String, "equalsValue"

    # Represents a *greater than* condition to be applied to a single field
    # when querying for scan entries.
    member greater_than : ::Int64, "greaterThan"

    # Represents a *less than* condition to be applied to a single field
    # when querying for scan entries.
    member less_than : ::Int64, "lessThan"

    define_shape_methods
  end

  # Represents the criteria to be used in the filter for describing scan
  # entries.
  class FilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a condition that when matched will be added to the response
    # of the operation.
    member filter_criterion : ::Array(AWS::GuardDuty::FilterCriterion), "filterCriterion"

    define_shape_methods
  end

  # Represents a condition that when matched will be added to the response
  # of the operation. Irrespective of using any filter criteria, an
  # administrator account can view the scan entries for all of its member
  # accounts. However, each member account can view the scan entries only
  # for their own account.
  class FilterCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An enum value representing possible scan properties to match with
    # given scan entries.
    member criterion_key : (AWS::GuardDuty::CriterionKey | ::String), "criterionKey", converter: AWS::GuardDuty::Converters::CriterionKey

    # Contains information about the condition.
    member filter_condition : AWS::GuardDuty::FilterCondition, "filterCondition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FilterFieldName, FilterFieldName,
    {Name, "name", ""},
    {Description, "description", ""},
    {DataSource, "dataSource", ""},
    {Severity, "severity", ""},
    {Tactic, "tactic", ""},
    {Technique, "technique", ""},
    {Service, "service", ""},
  )

  # Contains information about the finding that is generated when abnormal
  # or suspicious activity is detected.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the account in which the finding was generated.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ARN of the finding.
    member arn : ::String, "arn", required: true

    # The confidence score for the finding.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    # **Required.**
    # The time and date when the finding was created.
    member created_at : ::String, "createdAt", required: true

    # The description of the finding.
    member description : ::String, "description"

    # **Required.**
    # The ID of the finding.
    member id : ::String, "id", required: true

    # The partition associated with the finding.
    member partition : ::String, "partition"

    # **Required.**
    # The Region where the finding was generated. For findings generated
    # from [Global Service
    # Events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-concepts.html#cloudtrail-concepts-global-service-events),
    # the Region value in the finding might differ from the Region where
    # GuardDuty identifies the potential threat. For more information, see
    # [How GuardDuty handles Amazon Web Services CloudTrail global
    # events](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_data-sources.html#cloudtrail_global)
    # in the *Amazon GuardDuty User Guide*.
    member region : ::String, "region", required: true

    # **Required.**
    member resource : AWS::GuardDuty::Resource, "resource", required: true

    # **Required.**
    # The version of the schema used for the finding.
    member schema_version : ::String, "schemaVersion", required: true

    member service : AWS::GuardDuty::Service, "service"

    # **Required.**
    # The severity of the finding.
    member severity : ::Float64, "severity", converter: AWS::JSON::Float64Converter, required: true

    # The title of the finding.
    member title : ::String, "title"

    # **Required.**
    # The type of finding.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The time and date when the finding was last updated.
    member updated_at : ::String, "updatedAt", required: true

    # Amazon Resource Name (ARN) associated with the attack sequence
    # finding.
    member associated_attack_sequence_arn : ::String, "associatedAttackSequenceArn"

    # The name of the custom detection rule that generated this finding.
    member custom_detection_rule_name : ::String, "customDetectionRuleName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", confidence="
      @confidence.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", partition="
      @partition.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", resource="
      io << "[REDACTED]"
      io << ", schema_version="
      @schema_version.inspect(io)
      io << ", service="
      io << "[REDACTED]"
      io << ", severity="
      @severity.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", associated_attack_sequence_arn="
      @associated_attack_sequence_arn.inspect(io)
      io << ", custom_detection_rule_name="
      @custom_detection_rule_name.inspect(io)
      io << ">"
    end
  end

  # Contains information about the criteria used for querying findings.
  class FindingCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a map of finding properties that match specified conditions
    # and values when querying findings.
    member criterion : ::Hash(::String, AWS::GuardDuty::Condition), "criterion"

    define_shape_methods
  end

  # Contains details about a GuardDuty finding.
  class FindingDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the finding.
    member finding_id : ::String, "findingId"

    # The type of the finding.
    member finding_type : ::String, "findingType"

    # The severity of the finding.
    member severity : ::String, "severity"

    # The ID of the Amazon Web Services account in which the finding was
    # generated.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region in which the finding was generated.
    member region : ::String, "region"

    # The time range of the activity that the finding describes.
    member activity_window : AWS::GuardDuty::ActivityWindow, "activityWindow"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FindingPublishingFrequency, FindingPublishingFrequency,
    {FifteenMinutes, "FIFTEEN_MINUTES", ""},
    {OneHour, "ONE_HOUR", ""},
    {SixHours, "SIX_HOURS", ""},
  )

  # Contains a reference to a GuardDuty finding.
  class FindingReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the finding.
    member finding_type : ::String, "findingType"

    # The ID of the finding.
    member uid : ::String, "uid"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FindingResourceType, FindingResourceType,
    {Ec2Instance, "EC2_INSTANCE", ""},
    {Ec2NetworkInterface, "EC2_NETWORK_INTERFACE", ""},
    {S3Bucket, "S3_BUCKET", ""},
    {S3Object, "S3_OBJECT", ""},
    {AccessKey, "ACCESS_KEY", ""},
    {EksCluster, "EKS_CLUSTER", ""},
    {KubernetesWorkload, "KUBERNETES_WORKLOAD", ""},
    {Container, "CONTAINER", ""},
    {EcsCluster, "ECS_CLUSTER", ""},
    {EcsTask, "ECS_TASK", ""},
    {AutoscalingAutoScalingGroup, "AUTOSCALING_AUTO_SCALING_GROUP", ""},
    {IamInstanceProfile, "IAM_INSTANCE_PROFILE", ""},
    {CloudformationStack, "CLOUDFORMATION_STACK", ""},
    {Ec2LaunchTemplate, "EC2_LAUNCH_TEMPLATE", ""},
    {Ec2Vpc, "EC2_VPC", ""},
    {Ec2Image, "EC2_IMAGE", ""},
    {BedrockCustomModel, "BEDROCK_CUSTOM_MODEL", "An Amazon Bedrock custom model fine-tuned by the customer."},
    {BedrockImportedModel, "BEDROCK_IMPORTED_MODEL", "An Amazon Bedrock imported model brought in from an external source."},
    {BedrockProvisionedModel, "BEDROCK_PROVISIONED_MODEL", "An Amazon Bedrock model with provisioned throughput."},
    {BedrockCustomModelDeployment, "BEDROCK_CUSTOM_MODEL_DEPLOYMENT", "A deployment of an Amazon Bedrock custom model."},
    {BedrockInferenceProfile, "BEDROCK_INFERENCE_PROFILE", "An Amazon Bedrock inference profile that routes model invocations across\nRegions."},
    {BedrockApplicationInferenceProfile, "BEDROCK_APPLICATION_INFERENCE_PROFILE", "An application-scoped Amazon Bedrock inference profile used to track\ninvocation usage."},
    {BedrockPrompt, "BEDROCK_PROMPT", "A managed prompt stored in Amazon Bedrock Prompt Management."},
    {BedrockPromptRouter, "BEDROCK_PROMPT_ROUTER", "An Amazon Bedrock prompt router that selects a model per request."},
    {BedrockGuardrail, "BEDROCK_GUARDRAIL", "An Amazon Bedrock guardrail evaluated during a model invocation."},
    {SagemakerEndpoint, "SAGEMAKER_ENDPOINT", "An Amazon SageMaker inference endpoint."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FindingStatisticType, FindingStatisticType,
    {CountBySeverity, "COUNT_BY_SEVERITY", ""},
  )

  # Contains information about finding statistics.
  class FindingStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This parameter is deprecated. Please set GroupBy to
    # 'SEVERITY' to return GroupedBySeverity instead.
    #
    # Represents a list of map of severity to count statistics for a set of
    # findings.
    member count_by_severity : ::Hash(::String, ::Int32), "countBySeverity"

    # Represents a list of map of accounts with a findings count associated
    # with each account.
    member grouped_by_account : ::Array(AWS::GuardDuty::AccountStatistics), "groupedByAccount"

    # Represents a list of map of dates with a count of total findings
    # generated on each date per severity level.
    member grouped_by_date : ::Array(AWS::GuardDuty::DateStatistics), "groupedByDate"

    # Represents a list of map of finding types with a count of total
    # findings generated for each type.
    #
    # Based on the `orderBy` parameter, this request returns either the most
    # occurring finding types or the least occurring finding types. If the
    # `orderBy` parameter is `ASC`, this will represent the least occurring
    # finding types in your account; otherwise, this will represent the most
    # occurring finding types. The default value of `orderBy` is `DESC`.
    member grouped_by_finding_type : ::Array(AWS::GuardDuty::FindingTypeStatistics), "groupedByFindingType"

    # Represents a list of map of top resources with a count of total
    # findings.
    member grouped_by_resource : ::Array(AWS::GuardDuty::ResourceStatistics), "groupedByResource"

    # Represents a list of map of total findings for each severity level.
    member grouped_by_severity : ::Array(AWS::GuardDuty::SeverityStatistics), "groupedBySeverity"

    define_shape_methods
  end

  # Contains information about how a finding type compares with normal
  # behavior.
  class FindingTypeClassification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type.
    member finding_type : ::String, "findingType"

    # The classification of the finding type.
    member classification : ::String, "classification"

    # The number of findings of this type.
    member count : ::Int64, "count"

    # The percentage of findings that are of this type, from 0 to 100.
    member percentage : ::Float64, "percentage", converter: AWS::JSON::Float64Converter

    # A description of the classification.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains the number of findings of a finding type.
  class FindingTypeCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type.
    member finding_type : ::String, "findingType"

    # The number of findings of this type.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # Contains information about a finding type from the GuardDuty
  # documentation.
  class FindingTypeDocumentation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short description of the finding type.
    member description : ::String, "description"

    # The severity of the finding type, as stated in the documentation.
    member severity : ::String, "severity"

    # The label that the documentation uses for the GuardDuty capability
    # associated with the finding type. This value isn't a detector feature
    # name.
    member feature : ::String, "feature"

    # The full description of the finding type.
    member full_description : ::String, "fullDescription"

    # The recommended steps to remediate the finding type.
    member remediation : ::String, "remediation"

    # Links to more information about the finding type.
    member learn_more_links : ::Array(::String), "learnMoreLinks"

    define_shape_methods
  end

  # Information about each finding type associated with the
  # `groupedByFindingType` statistics.
  class FindingTypeStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the finding type.
    member finding_type : ::String, "findingType"

    # The timestamp at which this finding type was last generated in your
    # environment.
    member last_generated_at : ::Time, "lastGeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total number of findings associated with generated for each
    # distinct finding type.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  # Contains a summary of findings.
  class FindingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings.
    member total_findings : ::Int32, "totalFindings"

    # The number of findings at each severity level.
    member severity_breakdown : AWS::GuardDuty::SeverityBreakdown, "severityBreakdown"

    # The finding types that have the most findings, with counts.
    member top_finding_types : ::Array(AWS::GuardDuty::FindingTypeCount), "topFindingTypes"

    # The number of findings in each time window.
    member by_time_window : ::Array(AWS::GuardDuty::TimeWindowGroup), "byTimeWindow"

    define_shape_methods
  end

  # Contains information on the status of VPC flow logs as a data source.
  class FlowLogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Denotes whether VPC flow logs is enabled as a data source.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  # Contains information about the free trial period for a feature.
  class FreeTrialFeatureConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the feature for which the free trial is configured.
    member name : (AWS::GuardDuty::FreeTrialFeatureResult | ::String), "name", converter: AWS::GuardDuty::Converters::FreeTrialFeatureResult

    # The number of the remaining free trial days for the feature.
    member free_trial_days_remaining : ::Int32, "freeTrialDaysRemaining"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::FreeTrialFeatureResult, FreeTrialFeatureResult,
    {FlowLogs, "FLOW_LOGS", ""},
    {CloudTrail, "CLOUD_TRAIL", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {Ec2RuntimeMonitoring, "EC2_RUNTIME_MONITORING", ""},
    {FargateRuntimeMonitoring, "FARGATE_RUNTIME_MONITORING", ""},
    {AiProtection, "AI_PROTECTION", ""},
  )

  # Contains information about the location of the remote IP address. By
  # default, GuardDuty returns `Geolocation` with `Lat` and `Lon` as `0.0`.
  class GeoLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latitude information of the remote IP address.
    member lat : ::Float64, "lat", converter: AWS::JSON::Float64Converter

    # The longitude information of the remote IP address.
    member lon : ::Float64, "lon", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetAdministratorAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  class GetAdministratorAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The administrator account details.
    member administrator : AWS::GuardDuty::Administrator, "administrator", required: true

    define_shape_methods
  end

  class GetCoverageStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # Represents the criteria used to filter the coverage statistics.
    member filter_criteria : AWS::GuardDuty::CoverageFilterCriteria, "filterCriteria"

    # **Required.**
    # Represents the statistics type used to aggregate the coverage details.
    member statistics_type : ::Array((AWS::GuardDuty::CoverageStatisticsType | ::String)), "statisticsType", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::CoverageStatisticsType), required: true

    define_shape_methods
  end

  class GetCoverageStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the count aggregated by the `statusCode` and
    # `resourceType`.
    member coverage_statistics : AWS::GuardDuty::CoverageStatistics, "coverageStatistics"

    define_shape_methods
  end

  class GetCustomDetectionRuleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The unique identifier for the association.
    member association_id : ::String, "AssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssociationId"}

    define_shape_methods
  end

  class GetCustomDetectionRuleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the custom detection rule association.
    member rule_association : AWS::GuardDuty::AssociationDetail, "ruleAssociation", required: true

    # The tags associated with the custom detection rule association
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetCustomDetectionRuleOrgConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The execution mode of the organization configuration to retrieve.
    # Valid values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "Mode", converter: AWS::GuardDuty::Converters::AssociationMode, ignore_serialize: true, required: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class GetCustomDetectionRuleOrgConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the organization configuration.
    member configuration : AWS::GuardDuty::DetectionRuleOrgConfiguration, "configuration", required: true

    define_shape_methods
  end

  class GetCustomDetectionRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    define_shape_methods
  end

  class GetCustomDetectionRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the custom detection rule.
    member rule : AWS::GuardDuty::RuleDetail, "rule", required: true

    define_shape_methods
  end

  class GetDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that you want to get.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  class GetDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp of when the detector was created.
    member created_at : ::String, "createdAt"

    # The publishing frequency of the finding.
    member finding_publishing_frequency : (AWS::GuardDuty::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::GuardDuty::Converters::FindingPublishingFrequency

    # **Required.**
    # The GuardDuty service role.
    member service_role : ::String, "serviceRole", required: true

    # **Required.**
    # The detector status.
    member status : (AWS::GuardDuty::DetectorStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DetectorStatus, required: true

    # The last-updated timestamp for the detector.
    member updated_at : ::String, "updatedAt"

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources are enabled for the detector.
    member data_sources : AWS::GuardDuty::DataSourceConfigurationsResult, "dataSources"

    # The tags of the detector resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Describes the features that have been enabled for the detector.
    member features : ::Array(AWS::GuardDuty::DetectorFeatureConfigurationResult), "features"

    define_shape_methods
  end

  class GetFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with this filter.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The name of the filter you want to get.
    member filter_name : ::String, "FilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "FilterName"}

    define_shape_methods
  end

  class GetFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member name : ::String, "name", required: true

    # The description of the filter.
    member description : ::String, "description"

    # **Required.**
    # Specifies the action that is to be applied to the findings that match
    # the filter.
    member action : (AWS::GuardDuty::FilterAction | ::String), "action", converter: AWS::GuardDuty::Converters::FilterAction, required: true

    # Specifies the position of the filter in the list of current filters.
    # Also specifies the order in which this filter is applied to the
    # findings.
    member rank : ::Int32, "rank"

    # **Required.**
    # Represents the criteria to be used in the filter for querying
    # findings.
    member finding_criteria : AWS::GuardDuty::FindingCriteria, "findingCriteria", required: true

    # The tags of the filter resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the filter was created. This field is not available
    # for filters that were created before the lifecycle metadata feature
    # was enabled (legacy filters).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the filter was last updated. For legacy filters,
    # this field is present only after the filter has been updated at least
    # once since the lifecycle metadata feature was enabled.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version of the filter. Every time the filter is updated, the
    # version increments by 1. This field is not available for legacy
    # filters that were created before the lifecycle metadata feature was
    # enabled.
    member version : ::Int64, "version"

    define_shape_methods
  end

  class GetFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that specifies the GuardDuty service whose
    # findings you want to retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The IDs of the findings that you want to retrieve.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # Represents the criteria used for sorting findings.
    member sort_criteria : AWS::GuardDuty::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class GetFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of findings.
    member findings : ::Array(AWS::GuardDuty::Finding), "findings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " findings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFindingsStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector whose findings statistics you want to retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Deprecated.** This parameter is deprecated, please use GroupBy
    # instead
    #
    # The types of finding statistics to retrieve.
    member finding_statistic_types : ::Array((AWS::GuardDuty::FindingStatisticType | ::String)), "findingStatisticTypes", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::FindingStatisticType)

    # Represents the criteria that is used for querying findings.
    member finding_criteria : AWS::GuardDuty::FindingCriteria, "findingCriteria"

    # Displays the findings statistics grouped by one of the listed valid
    # values.
    member group_by : (AWS::GuardDuty::GroupByType | ::String), "groupBy", converter: AWS::GuardDuty::Converters::GroupByType

    # Displays the sorted findings in the requested order. The default value
    # of `orderBy` is `DESC`.
    #
    # You can use this parameter only with the `groupBy` parameter.
    member order_by : (AWS::GuardDuty::OrderBy | ::String), "orderBy", converter: AWS::GuardDuty::Converters::OrderBy

    # The maximum number of results to be returned in the response. The
    # default value is 25.
    #
    # You can use this parameter only with the `groupBy` parameter.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetFindingsStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The finding statistics object.
    member finding_statistics : AWS::GuardDuty::FindingStatistics, "findingStatistics", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    #
    # This parameter is currently not supported.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the IPSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID of the IPSet to retrieve.
    member ip_set_id : ::String, "IpSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "IpSetId"}

    define_shape_methods
  end

  class GetIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user-friendly name for the IPSet.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the IPSet.
    member format : (AWS::GuardDuty::IpSetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::IpSetFormat, required: true

    # **Required.**
    # The URI of the file that contains the IPSet.
    member location : ::String, "location", required: true

    # **Required.**
    # The status of IPSet file that was uploaded.
    member status : (AWS::GuardDuty::IpSetStatus | ::String), "status", converter: AWS::GuardDuty::Converters::IpSetStatus, required: true

    # The tags of the IPSet resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter. This field appears in the
    # response only if it was provided during IPSet creation or update.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class GetInvestigationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector associated with the
    # investigation.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique identifier of the investigation to retrieve.
    member investigation_id : ::String, "InvestigationId", ignore_serialize: true, required: true, http: {location: :label, wire: "InvestigationId"}

    # The format in which to return the investigation summary. Possible
    # values:
    #
    # - `STRING` – (Default) Returns the summary as text in `Summary`.
    # - `STRUCTURED` – Returns a typed summary in `SummaryData`.
    #
    # GuardDuty returns a summary only when the investigation status is
    # `COMPLETED`.
    member summary_format : (AWS::GuardDuty::SummaryFormat | ::String), "SummaryFormat", converter: AWS::GuardDuty::Converters::SummaryFormat, ignore_serialize: true, http: {location: :query, wire: "summaryFormat"}

    define_shape_methods
  end

  class GetInvestigationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details and results of the requested investigation.
    member investigation : AWS::GuardDuty::Investigation, "investigation", required: true

    define_shape_methods
  end

  class GetInvitationsCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetInvitationsCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of received invitations.
    member invitations_count : ::Int32, "invitationsCount"

    define_shape_methods
  end

  class GetMalwareProtectionPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier associated with Malware Protection plan resource.
    member malware_protection_plan_id : ::String, "MalwareProtectionPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "MalwareProtectionPlanId"}

    define_shape_methods
  end

  class GetMalwareProtectionPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the protected resource.
    member arn : ::String, "arn"

    # Amazon Resource Name (ARN) of the IAM role that includes the
    # permissions to scan and add tags to the associated protected resource.
    member role : ::String, "role"

    # Information about the protected resource that is associated with the
    # created Malware Protection plan. Presently, `S3Bucket` is the only
    # supported protected resource.
    member protected_resource : AWS::GuardDuty::CreateProtectedResource, "protectedResource"

    # Information about whether the tags will be added to the S3 object
    # after scanning.
    member actions : AWS::GuardDuty::MalwareProtectionPlanActions, "actions"

    # The timestamp when the Malware Protection plan resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Malware Protection plan status.
    member status : (AWS::GuardDuty::MalwareProtectionPlanStatus | ::String), "status", converter: AWS::GuardDuty::Converters::MalwareProtectionPlanStatus

    # Information about the issue code and message associated to the status
    # of your Malware Protection plan.
    member status_reasons : ::Array(AWS::GuardDuty::MalwareProtectionPlanStatusReason), "statusReasons"

    # Tags added to the Malware Protection plan resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetMalwareScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier that gets generated when you invoke the API
    # without any error. Each malware scan has a corresponding scan ID.
    # Using this scan ID, you can monitor the status of your malware scan.
    member scan_id : ::String, "ScanId", ignore_serialize: true, required: true, http: {location: :label, wire: "ScanId"}

    define_shape_methods
  end

  class GetMalwareScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier associated with the malware scan. Each malware
    # scan has a corresponding scan ID. Using this scan ID, you can monitor
    # the status of your malware scan.
    member scan_id : ::String, "scanId"

    # The unique ID of the detector that is associated with the request, if
    # it belongs to an account which is a GuardDuty customer.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "detectorId"

    # The unique detector ID of the administrator account that the request
    # is associated with. If the account is an administrator, the
    # `AdminDetectorId` will be the same as the one used for `DetectorId. If
    # the customer is not a GuardDuty customer, this field will not be
    # present.`.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member admin_detector_id : ::String, "adminDetectorId"

    # Amazon Resource Name (ARN) of the resource on which a malware scan was
    # invoked.
    member resource_arn : ::String, "resourceArn"

    # The type of resource that was scanned for malware.
    member resource_type : (AWS::GuardDuty::MalwareProtectionResourceType | ::String), "resourceType", converter: AWS::GuardDuty::Converters::MalwareProtectionResourceType

    # The total number of resources that were successfully scanned. This is
    # dependent on the resource type.
    member scanned_resources_count : ::Int32, "scannedResourcesCount"

    # The total number of resources that were skipped during the scan.
    member skipped_resources_count : ::Int32, "skippedResourcesCount"

    # The total number of resources that failed to be scanned.
    member failed_resources_count : ::Int32, "failedResourcesCount"

    # A list of resources along with their metadata that were scanned as
    # part of the malware scan operation.
    member scanned_resources : ::Array(AWS::GuardDuty::ScannedResource), "scannedResources"

    # Information about the scan configuration used for the malware scan.
    member scan_configuration : AWS::GuardDuty::ScanConfiguration, "scanConfiguration"

    # The category of the malware scan, indicating the type of scan
    # performed.
    member scan_category : (AWS::GuardDuty::ScanCategory | ::String), "scanCategory", converter: AWS::GuardDuty::Converters::ScanCategory

    # A value representing the current status of the malware scan.
    member scan_status : (AWS::GuardDuty::MalwareProtectionScanStatus | ::String), "scanStatus", converter: AWS::GuardDuty::Converters::MalwareProtectionScanStatus

    # Represents the reason for the current scan status, if applicable.
    member scan_status_reason : (AWS::GuardDuty::ScanStatusReason | ::String), "scanStatusReason", converter: AWS::GuardDuty::Converters::ScanStatusReason

    # A value representing the initiator of the scan.
    member scan_type : (AWS::GuardDuty::MalwareProtectionScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::MalwareProtectionScanType

    # The timestamp representing when the malware scan was started.
    member scan_started_at : ::Time, "scanStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp representing when the malware scan was completed.
    member scan_completed_at : ::Time, "scanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # Detailed information about the results of the malware scan, if the
    # scan completed.
    member scan_result_details : AWS::GuardDuty::GetMalwareScanResultDetails, "scanResultDetails"

    define_shape_methods
  end

  # Contains information about the results of the malware scan.
  class GetMalwareScanResultDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status indicating whether threats were found for a completed scan.
    member scan_result_status : (AWS::GuardDuty::ScanResultStatus | ::String), "scanResultStatus", converter: AWS::GuardDuty::Converters::ScanResultStatus

    # The total number of files that were skipped during the scan.
    member skipped_file_count : ::Int64, "skippedFileCount"

    # The total number of files that failed to be scanned.
    member failed_file_count : ::Int64, "failedFileCount"

    # The total number of files in which threats were detected.
    member threat_found_file_count : ::Int64, "threatFoundFileCount"

    # The total number of files that were processed during the scan.
    member total_file_count : ::Int64, "totalFileCount"

    # The total number of bytes that were scanned.
    member total_bytes : ::Int64, "totalBytes"

    # The total number of unique threats that were detected during the scan.
    member unique_threat_count : ::Int64, "uniqueThreatCount"

    # The threats that were detected during the malware scan.
    member threats : ::Array(AWS::GuardDuty::ScanResultThreat), "threats"

    define_shape_methods
  end

  class GetMalwareScanSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with this scan.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  class GetMalwareScanSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the criteria to be used in the filter for scanning
    # resources.
    member scan_resource_criteria : AWS::GuardDuty::ScanResourceCriteria, "scanResourceCriteria"

    # An enum value representing possible snapshot preservation settings.
    member ebs_snapshot_preservation : (AWS::GuardDuty::EbsSnapshotPreservation | ::String), "ebsSnapshotPreservation", converter: AWS::GuardDuty::Converters::EbsSnapshotPreservation

    define_shape_methods
  end

  # **Deprecated.** This input is deprecated, use
  # GetAdministratorAccountRequest instead
  class GetMasterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    define_shape_methods
  end

  # **Deprecated.** This output is deprecated, use
  # GetAdministratorAccountResponse instead
  class GetMasterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The administrator account details.
    member master : AWS::GuardDuty::Master, "master", required: true

    define_shape_methods
  end

  class GetMemberDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detector ID for the administrator account.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of member account IDs.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class GetMemberDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that describes which data sources are enabled for a member
    # account.
    member member_data_source_configurations : ::Array(AWS::GuardDuty::MemberDataSourceConfiguration), "members", required: true

    # **Required.**
    # A list of member account IDs that were unable to be processed along
    # with an explanation for why they were not processed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  class GetMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account whose members
    # you want to retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs of the GuardDuty member accounts that you want
    # to describe.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class GetMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of members.
    member members : ::Array(AWS::GuardDuty::Member), "members", required: true

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " members="
      io << "[REDACTED]"
      io << ", unprocessed_accounts="
      @unprocessed_accounts.inspect(io)
      io << ">"
    end
  end

  class GetOrganizationStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the statistics report for your organization.
    member organization_details : AWS::GuardDuty::OrganizationDetails, "organizationDetails"

    define_shape_methods
  end

  class GetRemainingFreeTrialDaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty member account.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account identifiers of the GuardDuty member account.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class GetRemainingFreeTrialDaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member accounts which were included in a request and were
    # processed successfully.
    member accounts : ::Array(AWS::GuardDuty::AccountFreeTrialInfo), "accounts"

    # The member account that was included in a request but for which the
    # request could not be processed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts"

    define_shape_methods
  end

  class GetThreatEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the threat entity set
    # resource.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that helps GuardDuty identify the threat entity set.
    member threat_entity_set_id : ::String, "ThreatEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatEntitySetId"}

    define_shape_methods
  end

  class GetThreatEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the threat entity set associated with the specified
    # `threatEntitySetId`.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the threat entity set.
    member format : (AWS::GuardDuty::ThreatEntitySetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::ThreatEntitySetFormat, required: true

    # **Required.**
    # The URI of the file that contains the threat entity set.
    member location : ::String, "location", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # **Required.**
    # The status of the associated threat entity set.
    member status : (AWS::GuardDuty::ThreatEntitySetStatus | ::String), "status", converter: AWS::GuardDuty::Converters::ThreatEntitySetStatus, required: true

    # The tags associated with the threat entity set resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the associated threat entity set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the associated threat entity set was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error details when the status is shown as `ERROR`.
    member error_details : ::String, "errorDetails"

    define_shape_methods
  end

  class GetThreatIntelSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the
    # threatIntelSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID of the threatIntelSet that you want to get.
    member threat_intel_set_id : ::String, "ThreatIntelSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatIntelSetId"}

    define_shape_methods
  end

  class GetThreatIntelSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-friendly ThreatIntelSet name displayed in all findings that are
    # generated by activity that involves IP addresses included in this
    # ThreatIntelSet.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the threatIntelSet.
    member format : (AWS::GuardDuty::ThreatIntelSetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::ThreatIntelSetFormat, required: true

    # **Required.**
    # The URI of the file that contains the ThreatIntelSet.
    member location : ::String, "location", required: true

    # **Required.**
    # The status of threatIntelSet file uploaded.
    member status : (AWS::GuardDuty::ThreatIntelSetStatus | ::String), "status", converter: AWS::GuardDuty::Converters::ThreatIntelSetStatus, required: true

    # The tags of the threat list resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter. This field appears in the
    # response only if it was provided during ThreatIntelSet creation or
    # update.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class GetTrustedEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector associated with this trusted
    # entity set.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that helps GuardDuty identify the trusted entity set.
    member trusted_entity_set_id : ::String, "TrustedEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "TrustedEntitySetId"}

    define_shape_methods
  end

  class GetTrustedEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the threat entity set associated with the specified
    # `trustedEntitySetId`.
    member name : ::String, "name", required: true

    # **Required.**
    # The format of the file that contains the trusted entity set.
    member format : (AWS::GuardDuty::TrustedEntitySetFormat | ::String), "format", converter: AWS::GuardDuty::Converters::TrustedEntitySetFormat, required: true

    # **Required.**
    # The URI of the file that contains the trusted entity set.
    member location : ::String, "location", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # **Required.**
    # The status of the associated trusted entity set.
    member status : (AWS::GuardDuty::TrustedEntitySetStatus | ::String), "status", converter: AWS::GuardDuty::Converters::TrustedEntitySetStatus, required: true

    # The tags associated with trusted entity set resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the associated trusted entity set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the associated trusted entity set was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error details when the status is shown as `ERROR`.
    member error_details : ::String, "errorDetails"

    define_shape_methods
  end

  class GetUsageStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that specifies the GuardDuty service whose
    # usage statistics you want to retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The type of usage statistics to retrieve.
    member usage_statistic_type : (AWS::GuardDuty::UsageStatisticType | ::String), "usageStatisticsType", converter: AWS::GuardDuty::Converters::UsageStatisticType, required: true

    # **Required.**
    # Represents the criteria used for querying usage.
    member usage_criteria : AWS::GuardDuty::UsageCriteria, "usageCriteria", required: true

    # The currency unit you would like to view your usage statistics in.
    # Current valid values are USD.
    member unit : ::String, "unit"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the NextToken
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetUsageStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The usage statistics object. If a UsageStatisticType was provided, the
    # objects representing other types will be null.
    member usage_statistics : AWS::GuardDuty::UsageStatistics, "usageStatistics"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::GroupByType, GroupByType,
    {Account, "ACCOUNT", ""},
    {Date, "DATE", ""},
    {FindingType, "FINDING_TYPE", ""},
    {Resource, "RESOURCE", ""},
    {Severity, "SEVERITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::GuardrailAction, GuardrailAction,
    {GuardrailIntervened, "GUARDRAIL_INTERVENED", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::GuardrailSource, GuardrailSource,
    {Input, "INPUT", ""},
    {Output, "OUTPUT", ""},
  )

  # Contains details of the highest severity threat detected during scan and
  # number of infected files.
  class HighestSeverityThreatDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Severity level of the highest severity threat detected.
    member severity : ::String, "severity"

    # Threat name of the highest severity threat detected as part of the
    # malware scan.
    member threat_name : ::String, "threatName"

    # Total number of infected files with the highest severity threat
    # detected.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # Represents a pre-existing file or directory on the host machine that the
  # volume maps to.
  class HostPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Path of the file or directory on the host that the volume maps to.
    member path : ::String, "path"

    define_shape_methods
  end

  # Contains information about the EC2 instance profile.
  class IamInstanceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile ARN of the EC2 instance.
    member arn : ::String, "arn"

    # The profile ID of the EC2 instance.
    member id : ::String, "id"

    define_shape_methods
  end

  # Contains information about the IAM instance profile involved in a
  # GuardDuty finding, including unique identifiers of the Amazon EC2
  # instances.
  class IamInstanceProfileV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the compromised Amazon EC2 instances
    # that share the same IAM instance profile.
    member ec2_instance_uids : ::Array(::String), "ec2InstanceUids"

    define_shape_methods
  end

  # Contains information about the impersonated user.
  class ImpersonatedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `username` that was being impersonated.
    member username : ::String, "username"

    # The `group` to which the user name belongs.
    member groups : ::Array(::String), "groups"

    define_shape_methods
  end

  # Contains information about the incremental scan configuration.
  class IncrementalScanDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the baseline resource used for
    # incremental scanning. The scan will only process changes since this
    # baseline resource was created.
    member baseline_resource_arn : ::String, "baselineResourceArn", required: true

    define_shape_methods
  end

  # Contains information about the indicators that include a set of signals
  # observed in an attack sequence.
  class Indicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specific indicator keys observed in the attack sequence. For
    # description of the valid values for key, see [Attack sequence finding
    # details](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-summary.html#guardduty-extended-threat-detection-attack-sequence-finding-details)
    # in the *Amazon GuardDuty User Guide*.
    member key : (AWS::GuardDuty::IndicatorType | ::String), "key", converter: AWS::GuardDuty::Converters::IndicatorType, required: true

    # Values associated with each indicator key. For example, if the
    # indicator key is `SUSPICIOUS_NETWORK`, then the value will be the name
    # of the network. If the indicator key is `ATTACK_TACTIC`, then the
    # value will be one of the MITRE tactics.
    member values : ::Array(::String), "values"

    # Title describing the indicator.
    member title : ::String, "title"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::IndicatorType, IndicatorType,
    {SuspiciousUserAgent, "SUSPICIOUS_USER_AGENT", ""},
    {SuspiciousNetwork, "SUSPICIOUS_NETWORK", ""},
    {MaliciousIp, "MALICIOUS_IP", ""},
    {TorIp, "TOR_IP", ""},
    {AttackTactic, "ATTACK_TACTIC", ""},
    {HighRiskApi, "HIGH_RISK_API", ""},
    {AttackTechnique, "ATTACK_TECHNIQUE", ""},
    {UnusualApiForAccount, "UNUSUAL_API_FOR_ACCOUNT", ""},
    {UnusualAsnForAccount, "UNUSUAL_ASN_FOR_ACCOUNT", ""},
    {UnusualAsnForUser, "UNUSUAL_ASN_FOR_USER", ""},
    {SuspiciousProcess, "SUSPICIOUS_PROCESS", ""},
    {MaliciousDomain, "MALICIOUS_DOMAIN", ""},
    {MaliciousProcess, "MALICIOUS_PROCESS", ""},
    {CryptominingIp, "CRYPTOMINING_IP", ""},
    {CryptominingDomain, "CRYPTOMINING_DOMAIN", ""},
    {CryptominingProcess, "CRYPTOMINING_PROCESS", ""},
    {MaliciousFile, "MALICIOUS_FILE", ""},
    {Vulnerability, "VULNERABILITY", ""},
    {MaliciousPackage, "MALICIOUS_PACKAGE", ""},
    {Misconfiguration, "MISCONFIGURATION", ""},
    {Reachability, "REACHABILITY", ""},
    {SensitiveData, "SENSITIVE_DATA", ""},
  )

  # Contains information about the details of an instance.
  class InstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zone of the EC2 instance.
    member availability_zone : ::String, "availabilityZone"

    # The profile information of the EC2 instance.
    member iam_instance_profile : AWS::GuardDuty::IamInstanceProfile, "iamInstanceProfile"

    # The image description of the EC2 instance.
    member image_description : ::String, "imageDescription"

    # The image ID of the EC2 instance.
    member image_id : ::String, "imageId"

    # The ID of the EC2 instance.
    member instance_id : ::String, "instanceId"

    # The state of the EC2 instance.
    member instance_state : ::String, "instanceState"

    # The type of the EC2 instance.
    member instance_type : ::String, "instanceType"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Outpost.
    # Only applicable to Amazon Web Services Outposts instances.
    member outpost_arn : ::String, "outpostArn"

    # The launch time of the EC2 instance.
    member launch_time : ::String, "launchTime"

    # The elastic network interface information of the EC2 instance.
    member network_interfaces : ::Array(AWS::GuardDuty::NetworkInterface), "networkInterfaces"

    # The platform of the EC2 instance.
    member platform : ::String, "platform"

    # The product code of the EC2 instance.
    member product_codes : ::Array(AWS::GuardDuty::ProductCode), "productCodes"

    # The tags of the EC2 instance.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " availability_zone="
      @availability_zone.inspect(io)
      io << ", iam_instance_profile="
      @iam_instance_profile.inspect(io)
      io << ", image_description="
      @image_description.inspect(io)
      io << ", image_id="
      @image_id.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", instance_state="
      @instance_state.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", outpost_arn="
      @outpost_arn.inspect(io)
      io << ", launch_time="
      @launch_time.inspect(io)
      io << ", network_interfaces="
      io << "[REDACTED]"
      io << ", platform="
      @platform.inspect(io)
      io << ", product_codes="
      @product_codes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # The error type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # An internal server error exception object.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # Contains the details and results of a GuardDuty investigation.
  class Investigation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the investigation.
    member investigation_id : ::String, "investigationId", required: true

    # **Required.**
    # The current status of the investigation. Possible values are
    # `RUNNING`, `COMPLETED`, and `FAILED`.
    member status : (AWS::GuardDuty::InvestigationStatus | ::String), "status", converter: AWS::GuardDuty::Converters::InvestigationStatus, required: true

    # **Required.**
    # The natural-language prompt that initiated this investigation.
    member trigger_prompt : ::String, "triggerPrompt", required: true

    # **Required.**
    # The account that initiated the investigation.
    member triggered_by : ::String, "triggeredBy", required: true

    # Metadata about the product and version that produced the
    # investigation.
    member metadata : AWS::GuardDuty::InvestigationMetadata, "metadata"

    # Details about the cloud environment in which the investigation was
    # performed, including the provider, region, and account.
    member cloud : AWS::GuardDuty::CloudDetails, "cloud"

    # The assessed risk level of the investigated threat. Possible values
    # are `Info`, `Low`, `Medium`, `High`, and `Critical`.
    member risk_level : (AWS::GuardDuty::RiskLevel | ::String), "riskLevel", converter: AWS::GuardDuty::Converters::RiskLevel

    # A human-readable description of the assessed risk.
    member risk : ::String, "risk"

    # The confidence level of the investigation's assessment. Possible
    # values are `Unknown`, `Low`, `Medium`, and `High`.
    member confidence : (AWS::GuardDuty::Confidence | ::String), "confidence", converter: AWS::GuardDuty::Converters::Confidence

    # A summary of the investigation results as text, up to 262,144
    # characters. Returned only when the investigation status is
    # `COMPLETED`. When you set `SummaryFormat` to `STRUCTURED`, the summary
    # is returned in `SummaryData` instead, unless it isn't available in a
    # structured form, in which case it's returned in this field.
    member summary : ::String, "summary"

    # A structured summary of the investigation results. GuardDuty returns
    # this field only when you set `SummaryFormat` to `STRUCTURED`, the
    # investigation status is `COMPLETED`, and the summary is available in a
    # structured form. When this field is returned, `Summary` isn't
    # returned.
    member summary_data : AWS::GuardDuty::InvestigationSummaryData, "summaryData"

    # Information about what the investigation analyzed, including the
    # investigation type, the finding, account, or organization that was
    # analyzed, and, for `ACCOUNT` and `ORGANIZATION` investigations, the
    # time window over which the investigation queried data. Returned only
    # when the investigation status is `COMPLETED`.
    member scope : AWS::GuardDuty::InvestigationScope, "scope"

    # The timestamp at which the investigation started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the investigation completed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Details about the error if the investigation status is `FAILED`.
    member error : ::String, "error"

    define_shape_methods
  end

  # Contains an analysis of the findings in an account. Either `Trend` or
  # `Baseline` is set, depending on the `AnalysisType` of the record.
  class InvestigationAccountAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trend of findings over time. Set when `AnalysisType` is `TREND`.
    member trend : AWS::GuardDuty::Trend, "trend"

    # A comparison of findings against normal behavior. Set when
    # `AnalysisType` is `BASELINE`.
    member baseline : AWS::GuardDuty::Baseline, "baseline"

    define_shape_methods
  end

  # Contains information about the identity that performed an activity.
  class InvestigationActor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID that the identity used.
    member access_key_id : ::String, "accessKeyId"

    # The ID of the principal.
    member principal_id : ::String, "principalId"

    # The name of the user.
    member user_name : ::String, "userName"

    # The type of the identity, such as `IAMUser`, `AssumedRole`, or `Root`.
    member user_type : ::String, "userType"

    # The user agent that the identity used.
    member user_agent : ::String, "userAgent"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationDetectorFeature, InvestigationDetectorFeature,
    {CloudTrail, "CLOUD_TRAIL", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {FlowLogs, "FLOW_LOGS", ""},
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {EksAddonManagement, "EKS_ADDON_MANAGEMENT", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {RuntimeMonitoring, "RUNTIME_MONITORING", ""},
    {EcsFargateAgentManagement, "ECS_FARGATE_AGENT_MANAGEMENT", ""},
    {Ec2AgentManagement, "EC2_AGENT_MANAGEMENT", ""},
  )

  # Contains information about the configuration of a detector feature. Each
  # member is optional.
  class InvestigationDetectorFeatureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the feature. Possible values are `CLOUD_TRAIL`,
    # `DNS_LOGS`, `FLOW_LOGS`, `S3_DATA_EVENTS`, `EKS_AUDIT_LOGS`,
    # `EBS_MALWARE_PROTECTION`, `RDS_LOGIN_EVENTS`,
    # `EKS_RUNTIME_MONITORING`, `EKS_ADDON_MANAGEMENT`,
    # `LAMBDA_NETWORK_LOGS`, `RUNTIME_MONITORING`,
    # `ECS_FARGATE_AGENT_MANAGEMENT`, and `EC2_AGENT_MANAGEMENT`.
    member name : (AWS::GuardDuty::InvestigationDetectorFeature | ::String), "name", converter: AWS::GuardDuty::Converters::InvestigationDetectorFeature

    # The status of the feature. Possible values are `ENABLED` and
    # `DISABLED`.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # The timestamp at which the feature configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains details about an Amazon EC2 instance.
  class InvestigationEc2Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the instance.
    member instance_id : ::String, "instanceId"

    # The instance type.
    member instance_type : ::String, "instanceType"

    # The state of the instance.
    member instance_state : ::String, "instanceState"

    # The Availability Zone of the instance.
    member availability_zone : ::String, "availabilityZone"

    # The private IP address of the instance.
    member private_ip_address : ::String, "privateIpAddress"

    # The public IP address of the instance.
    member public_ip : ::String, "publicIp"

    # The ID of the VPC in which the instance runs.
    member vpc_id : ::String, "vpcId"

    # The ID of the subnet in which the instance runs.
    member subnet_id : ::String, "subnetId"

    # The ID of the Amazon Machine Image (AMI) that was used to launch the
    # instance.
    member image_id : ::String, "imageId"

    # The timestamp at which the instance was launched.
    member launched_at : ::Time, "launchedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", instance_state="
      @instance_state.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ", public_ip="
      @public_ip.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ", image_id="
      @image_id.inspect(io)
      io << ", launched_at="
      @launched_at.inspect(io)
      io << ">"
    end
  end

  # Contains details about an Amazon ECS cluster.
  class InvestigationEcsCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "arn"

    # The status of the cluster.
    member status : ::String, "status"

    define_shape_methods
  end

  # Contains details about an Amazon EKS cluster.
  class InvestigationEksCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "arn"

    # The status of the cluster.
    member status : ::String, "status"

    # The ID of the VPC that is associated with the cluster.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  # Contains the values that an investigation attribute must match. Specify
  # `Equals`, `NotEquals`, or both, each with at least one value. If you
  # specify both, an investigation must match both conditions.
  class InvestigationFilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The values to match. An investigation matches if its attribute value
    # equals any of the specified values.
    member equals : ::Array(::String), "equals"

    # The values to exclude. An investigation matches only if its attribute
    # value doesn't equal any of the specified values. An investigation that
    # has no value for the attribute also matches.
    member not_equals : ::Array(::String), "notEquals"

    define_shape_methods
  end

  # Contains the criteria used to filter investigations.
  class InvestigationFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of investigation attributes to the conditions that they must
    # match. When you specify more than one attribute, an investigation must
    # match the conditions for every attribute. Valid attributes and values:
    #
    # - `STATUS` – `RUNNING`, `COMPLETED`, and `FAILED`.
    # - `RISK_LEVEL` – `Info`, `Low`, `Medium`, `High`, and `Critical`.
    # - `CONFIDENCE` – `Unknown`, `Low`, `Medium`, and `High`.
    # - `FINDING_ID` – A finding ID, which is 32 lowercase hexadecimal
    #   characters.
    # - `INVESTIGATION_TYPE` – `FINDING`, `ACCOUNT`, and `ORGANIZATION`.
    #
    # Values are case sensitive. GuardDuty sets the risk level, confidence,
    # and investigation type of an investigation only when the investigation
    # completes.
    member criterion : ::Hash((AWS::GuardDuty::InvestigationFilterCriterionKey | ::String), AWS::GuardDuty::InvestigationFilterCondition), "criterion", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::GuardDuty::InvestigationFilterCriterionKey, AWS::JSON::IdentityConverter(AWS::GuardDuty::InvestigationFilterCondition))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationFilterCriterionKey, InvestigationFilterCriterionKey,
    {Status, "STATUS", ""},
    {RiskLevel, "RISK_LEVEL", ""},
    {Confidence, "CONFIDENCE", ""},
    {FindingId, "FINDING_ID", ""},
    {InvestigationType, "INVESTIGATION_TYPE", ""},
  )

  # Contains a threat indicator, such as an IP address, a domain, or a file
  # hash.
  class InvestigationIndicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the indicator.
    member value : ::String, "value", required: true

    # The type of the indicator. Possible values are `IP`, `DOMAIN`, and
    # `FILE`.
    member type_ : (AWS::GuardDuty::InvestigationIndicatorType | ::String), "type", converter: AWS::GuardDuty::Converters::InvestigationIndicatorType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationIndicatorType, InvestigationIndicatorType,
    {Ip, "IP", ""},
    {Domain, "DOMAIN", ""},
    {File, "FILE", ""},
  )

  # Contains details about a Kubernetes workload.
  class InvestigationKubernetesWorkload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the workload.
    member workload_type : ::String, "workloadType"

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The containers in the workload.
    member containers : ::String, "containers"

    # The volumes of the workload.
    member volumes : ::String, "volumes"

    # The security context of the workload.
    member security_context : ::String, "securityContext"

    define_shape_methods
  end

  # Contains details about a malware scan.
  class InvestigationMalwareScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the scan.
    member scan_id : ::String, "scanId"

    # The type of the scan. Possible values are `BACKUP_INITIATED`,
    # `ON_DEMAND`, and `GUARDDUTY_INITIATED`.
    member scan_type : (AWS::GuardDuty::MalwareProtectionScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::MalwareProtectionScanType

    # The category of the scan. Possible values are `FULL_SCAN` and
    # `INCREMENTAL_SCAN`.
    member scan_category : (AWS::GuardDuty::ScanCategory | ::String), "scanCategory", converter: AWS::GuardDuty::Converters::ScanCategory

    # The ID of the finding that initiated the scan.
    member trigger_finding_id : ::String, "triggerFindingId"

    # The scan engines that the scan used.
    member engine_sources : ::String, "engineSources"

    # The timestamp at which the scan started.
    member scan_started_at : ::Time, "scanStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the scan completed.
    member scan_completed_at : ::Time, "scanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of files that the scan scanned.
    member files_scanned : ::Int64, "filesScanned"

    # The amount of data that the scan scanned, in GB.
    member gigabytes_scanned : ::Float64, "gigabytesScanned", converter: AWS::JSON::Float64Converter

    # The number of volumes that the scan scanned.
    member volumes_scanned : ::Int64, "volumesScanned"

    # The number of infected files.
    member infected_file_count : ::Int64, "infectedFileCount"

    # The type of the scanned resource.
    member resource_type : ::String, "resourceType"

    # The identifier of the scanned resource.
    member resource_identifier : ::String, "resourceIdentifier"

    # The highest severity among the threats that the scan detected.
    member highest_severity : ::String, "highestSeverity"

    # The name of the threat that has the highest severity.
    member highest_severity_threat_name : ::String, "highestSeverityThreatName"

    # The number of unique threats that the scan detected.
    member unique_threat_count : ::Int64, "uniqueThreatCount"

    # The total number of infected items.
    member total_infected_items : ::Int64, "totalInfectedItems"

    # The threats that the scan detected.
    member threats : ::Array(AWS::GuardDuty::MalwareThreat), "threats"

    define_shape_methods
  end

  # Contains metadata about the product and version that produced an
  # investigation.
  class InvestigationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the investigation engine that produced the results.
    member version : ::String, "version", required: true

    # **Required.**
    # Information about the product that produced the investigation.
    member product : AWS::GuardDuty::Product, "product", required: true

    define_shape_methods
  end

  # Contains information about one step in the reasoning that GuardDuty
  # followed during an investigation.
  class InvestigationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The type of the record. Possible values:
    #
    # - `UPDATE` – A progress milestone, such as the request that started
    #   the investigation or a response from GuardDuty.
    # - `FETCH` – Data that GuardDuty retrieved for the investigation,
    #   such as a finding, a detector configuration, or a list of your
    #   member accounts. The record includes what GuardDuty requested and
    #   what it received.
    # - `OBSERVATION` – A fact that GuardDuty noted about your
    #   environment, such as the affected resource, the activity on that
    #   resource, or your detection coverage.
    # - `ANALYSIS` – An assessment that GuardDuty derived from the data,
    #   such as a threat assessment, a comparison against normal behavior,
    #   or a process lineage.
    # - `METADATA` – Operational details about the investigation itself,
    #   such as how long the investigation took.
    member type_ : (AWS::GuardDuty::RecordType | ::String), "type", converter: AWS::GuardDuty::Converters::RecordType, required: true

    # **Required.**
    # A short title that describes the step.
    member title : ::String, "title", required: true

    # A plain-text explanation of the step. A narrative can span several
    # paragraphs. Not every record includes a narrative.
    member narrative : ::String, "narrative"

    # **Required.**
    # The timestamp at which GuardDuty created the record.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The structured details for the step. The member that is set matches
    # the record type. `UPDATE` records never include supporting data, and
    # records of other types don't always include it.
    member supporting_data : AWS::GuardDuty::SupportingData::Type, "supportingData", converter: AWS::GuardDuty::SupportingData

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " record_id="
      @record_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", narrative="
      @narrative.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", supporting_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an Amazon Web Services resource that is
  # relevant to an investigation.
  class InvestigationResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the resource. This is the Amazon Resource
    # Name (ARN) of the resource when it's available. Otherwise, it's the
    # name or ID of the resource.
    member uid : ::String, "uid", required: true

    # The name of the resource.
    member name : ::String, "name"

    # **Required.**
    # The type of the resource. Possible values are `EC2_INSTANCE`,
    # `EBS_VOLUME`, `S3_BUCKET`, `IAM_ROLE`, `IAM_USER`, `IAM_ACCESS_KEY`,
    # `LAMBDA_FUNCTION`, `EKS_CLUSTER`, `ECS_CLUSTER`,
    # `KUBERNETES_WORKLOAD`, `RDS_INSTANCE`, `RDS_DB_USER`, and
    # `EC2_SECURITY_GROUP`.
    member resource_type : (AWS::GuardDuty::InvestigationResourceType | ::String), "resourceType", converter: AWS::GuardDuty::Converters::InvestigationResourceType, required: true

    # Details that are specific to the type of the resource.
    member data : AWS::GuardDuty::InvestigationResourceData, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " uid="
      @uid.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details that are specific to the type of a resource. The member
  # that is set matches the `ResourceType` of the resource, except that
  # `RdsDbInstance` and `RdsDbUser` can be set together.
  class InvestigationResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about an Amazon EC2 instance.
    member ec2_instance : AWS::GuardDuty::InvestigationEc2Instance, "ec2Instance"

    # Details about an Lambda function.
    member lambda_function : AWS::GuardDuty::LambdaFunction, "lambdaFunction"

    # Details about an Amazon RDS database instance.
    member rds_db_instance : AWS::GuardDuty::RdsDbInstance, "rdsDbInstance"

    # Details about the user that logged in to an Amazon RDS database
    # instance.
    member rds_db_user : AWS::GuardDuty::RdsDbUser, "rdsDbUser"

    # Details about an Amazon EKS cluster.
    member eks_cluster : AWS::GuardDuty::InvestigationEksCluster, "eksCluster"

    # Details about an Amazon ECS cluster.
    member ecs_cluster : AWS::GuardDuty::InvestigationEcsCluster, "ecsCluster"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ec2_instance="
      io << "[REDACTED]"
      io << ", lambda_function="
      @lambda_function.inspect(io)
      io << ", rds_db_instance="
      @rds_db_instance.inspect(io)
      io << ", rds_db_user="
      @rds_db_user.inspect(io)
      io << ", eks_cluster="
      @eks_cluster.inspect(io)
      io << ", ecs_cluster="
      @ecs_cluster.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationResourceType, InvestigationResourceType,
    {Ec2Instance, "EC2_INSTANCE", ""},
    {EbsVolume, "EBS_VOLUME", ""},
    {S3Bucket, "S3_BUCKET", ""},
    {IamRole, "IAM_ROLE", ""},
    {IamUser, "IAM_USER", ""},
    {IamAccessKey, "IAM_ACCESS_KEY", ""},
    {LambdaFunction, "LAMBDA_FUNCTION", ""},
    {EksCluster, "EKS_CLUSTER", ""},
    {EcsCluster, "ECS_CLUSTER", ""},
    {KubernetesWorkload, "KUBERNETES_WORKLOAD", ""},
    {RdsInstance, "RDS_INSTANCE", ""},
    {RdsDbUser, "RDS_DB_USER", ""},
    {Ec2SecurityGroup, "EC2_SECURITY_GROUP", ""},
  )

  # Contains information about what an investigation analyzed. Only the
  # identifier that matches `InvestigationType` is set.
  class InvestigationScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of investigation. Possible values:
    #
    # - `FINDING` – An investigation of a specific GuardDuty finding.
    # - `ACCOUNT` – An investigation of the threat posture of an Amazon
    #   Web Services account.
    # - `ORGANIZATION` – An investigation of your organization's threat
    #   posture.
    member investigation_type : (AWS::GuardDuty::InvestigationType | ::String), "investigationType", converter: AWS::GuardDuty::Converters::InvestigationType

    # The ID of the finding that the investigation analyzed. Set only when
    # `InvestigationType` is `FINDING`.
    member finding_id : ::String, "findingId"

    # The ID of the Amazon Web Services account that the investigation
    # analyzed. Set only when `InvestigationType` is `ACCOUNT`.
    member account_id : ::String, "accountId"

    # The ID of the administrator account of the organization that the
    # investigation analyzed. Set only when `InvestigationType` is
    # `ORGANIZATION`.
    member admin_account_id : ::String, "adminAccountId"

    # The time window over which the investigation queried data, set only
    # when `InvestigationType` is `ACCOUNT` or `ORGANIZATION`.
    member query_time_window : AWS::GuardDuty::QueryTimeWindow, "queryTimeWindow"

    define_shape_methods
  end

  # Contains information about the criteria used for sorting investigations.
  class InvestigationSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attribute by which to sort investigations.
    member attribute_name : (AWS::GuardDuty::InvestigationSortField | ::String), "attributeName", converter: AWS::GuardDuty::Converters::InvestigationSortField

    # The order in which the sorted results are to be displayed.
    member order_by : (AWS::GuardDuty::OrderBy | ::String), "orderBy", converter: AWS::GuardDuty::Converters::OrderBy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationSortField, InvestigationSortField,
    {StartTime, "START_TIME", ""},
    {EndTime, "END_TIME", ""},
    {Status, "STATUS", ""},
    {RiskLevel, "RISK_LEVEL", ""},
    {Confidence, "CONFIDENCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationStatus, InvestigationStatus,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about a GuardDuty investigation.
  class InvestigationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the investigation.
    member investigation_id : ::String, "investigationId"

    # The current status of the investigation.
    member status : (AWS::GuardDuty::InvestigationStatus | ::String), "status", converter: AWS::GuardDuty::Converters::InvestigationStatus

    # The natural-language prompt that initiated this investigation.
    member trigger_prompt : ::String, "triggerPrompt"

    # The assessed risk level of the investigated threat.
    member risk_level : (AWS::GuardDuty::RiskLevel | ::String), "riskLevel", converter: AWS::GuardDuty::Converters::RiskLevel

    # The confidence level of the investigation's assessment.
    member confidence : (AWS::GuardDuty::Confidence | ::String), "confidence", converter: AWS::GuardDuty::Converters::Confidence

    # A short title summarizing the investigation.
    member title : ::String, "title"

    # The type of investigation. Possible values are `FINDING`, `ACCOUNT`,
    # and `ORGANIZATION`. GuardDuty sets this field when the investigation
    # completes.
    member investigation_type : (AWS::GuardDuty::InvestigationType | ::String), "investigationType", converter: AWS::GuardDuty::Converters::InvestigationType

    # For a `FINDING` investigation, the ID of the finding that the
    # investigation analyzed. GuardDuty sets this field when the
    # investigation completes.
    member finding_id : ::String, "findingId"

    # The Amazon Web Services account ID associated with the investigation.
    member account_id : ::String, "accountId"

    # For an `ORGANIZATION` investigation, the ID of the administrator
    # account of the organization that the investigation analyzed. GuardDuty
    # sets this field when the investigation completes.
    member admin_account_id : ::String, "adminAccountId"

    # The timestamp at which the investigation started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the investigation completed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the structured summary of a GuardDuty investigation. The fields
  # that are present depend on the investigation type.
  class InvestigationSummaryData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a `FINDING` investigation, the type of the finding that the
    # investigation analyzed.
    member finding_type : ::String, "findingType"

    # For a `FINDING` investigation, an assessment of the threat, including
    # how the attack progressed.
    member threat_assessment : AWS::GuardDuty::ThreatAssessment, "threatAssessment"

    # For a `FINDING` investigation, actions that you can take to respond to
    # the threat, grouped by defensive tactic.
    member countermeasures : ::Array(AWS::GuardDuty::Countermeasure), "countermeasures"

    # For an `ACCOUNT` investigation, an analysis of the findings in the
    # investigated account.
    member account_analysis : AWS::GuardDuty::AccountAnalysis, "accountAnalysis"

    # For an `ORGANIZATION` investigation, an analysis of the findings
    # across the organization.
    member organization_analysis : AWS::GuardDuty::OrganizationAnalysis, "organizationAnalysis"

    # The key observations of the investigation.
    member key_observations : AWS::GuardDuty::KeyObservations, "keyObservations"

    # For an `ACCOUNT` or `ORGANIZATION` investigation, the recommended
    # actions.
    member recommendations : ::Array(AWS::GuardDuty::Recommendation), "recommendations"

    define_shape_methods
  end

  # Contains a threat assessment. The members that are set depend on the
  # `AnalysisType` of the record.
  class InvestigationThreatAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Reputation information about a threat indicator. Set when
    # `AnalysisType` is `REPUTATION`.
    member reputation : AWS::GuardDuty::Reputation, "reputation"

    # The confidence in the threat assessment. Possible values are
    # `VERY_HIGH`, `HIGH`, `MEDIUM`, and `LOW`.
    member threat_confidence : (AWS::GuardDuty::ThreatConfidence | ::String), "threatConfidence", converter: AWS::GuardDuty::Converters::ThreatConfidence

    # The classification of the threat.
    member classification : ::String, "classification"

    # The assessment of the threat.
    member assessment : ::String, "assessment"

    # Context about how the identity involved in the activity authenticated.
    member authentication_context : ::String, "authenticationContext"

    # An assessment of Amazon RDS control plane activity that is related to
    # the threat.
    member rds_control_plane_activity : ::String, "rdsControlPlaneActivity"

    # An assessment of the activity from the IP address in the account.
    member ip_account_activity : ::String, "ipAccountActivity"

    # An assessment of whether credentials were compromised.
    member credential_compromise : ::String, "credentialCompromise"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::InvestigationType, InvestigationType,
    {Finding, "FINDING", ""},
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
  )

  # Contains information about the invitation to become a member account.
  class Invitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the account that the invitation was sent from.
    member account_id : ::String, "accountId"

    # The ID of the invitation. This value is used to validate the inviter
    # account to the member account.
    member invitation_id : ::String, "invitationId"

    # The status of the relationship between the inviter and invitee
    # accounts.
    member relationship_status : ::String, "relationshipStatus"

    # The timestamp when the invitation was sent.
    member invited_at : ::String, "invitedAt"

    define_shape_methods
  end

  class InviteMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty account with which you
    # want to invite members.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs of the accounts that you want to invite to
    # GuardDuty as members.
    member account_ids : ::Array(::String), "accountIds", required: true

    # A Boolean value that specifies whether you want to disable email
    # notification to the accounts that you are inviting to GuardDuty as
    # members.
    member disable_email_notification : ::Bool, "disableEmailNotification"

    # The invitation message that you want to send to the accounts that
    # you're inviting to GuardDuty as members.
    member message : ::String, "message"

    define_shape_methods
  end

  class InviteMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::IpSetFormat, IpSetFormat,
    {Txt, "TXT", ""},
    {Stix, "STIX", ""},
    {OtxCsv, "OTX_CSV", ""},
    {AlienVault, "ALIEN_VAULT", ""},
    {ProofPoint, "PROOF_POINT", ""},
    {FireEye, "FIRE_EYE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::IpSetStatus, IpSetStatus,
    {Inactive, "INACTIVE", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Error, "ERROR", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains detailed information about where a threat was detected.
  class ItemDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resource where the threat was
    # detected.
    member resource_arn : ::String, "resourceArn"

    # The path where the threat was detected.
    member item_path : ::String, "itemPath"

    # The hash value of the infected item.
    member hash : ::String, "hash", accessor: hash_v

    # Additional information about the detected threat item.
    member additional_info : AWS::GuardDuty::AdditionalInfo, "additionalInfo"

    define_shape_methods
  end

  # Information about the nested item path and hash of the protected
  # resource.
  class ItemPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The nested item path where the infected file was found.
    member nested_item_path : ::String, "nestedItemPath"

    # The hash value of the infected resource.
    member hash : ::String, "hash", accessor: hash_v

    define_shape_methods
  end

  # Contains the key observations of an investigation.
  class KeyObservations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short title for the key observations.
    member title : ::String, "title"

    # A narrative explanation of the key observations.
    member narrative : ::String, "narrative"

    # The individual key observations.
    member observations : ::Array(::String), "observations"

    define_shape_methods
  end

  # Contains details about Kubernetes activity. A record contains either
  # `ApiCall` and `Enrichment`, or `Anomaly` and `Workload`.
  class KubernetesActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a Kubernetes API call.
    member api_call : AWS::GuardDuty::KubernetesApiCall, "apiCall"

    # Details about anomalous Kubernetes behavior.
    member anomaly : AWS::GuardDuty::KubernetesAnomaly, "anomaly"

    # The Kubernetes workload that is associated with the anomaly.
    member workload : AWS::GuardDuty::InvestigationKubernetesWorkload, "workload"

    # Additional context about the API call, such as geolocation
    # information.
    member enrichment : AWS::GuardDuty::Enrichment, "enrichment"

    define_shape_methods
  end

  # Contains details about anomalous Kubernetes behavior.
  class KubernetesAnomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the unusual behavior.
    member unusual_behavior : ::String, "unusualBehavior"

    # A description of the normal behavior that the activity was compared
    # against.
    member baseline_context : ::String, "baselineContext"

    # The anomaly score of the behavior.
    member anomaly_score : ::String, "anomalyScore"

    # The period over which the normal behavior was established.
    member training_period : ::String, "trainingPeriod"

    define_shape_methods
  end

  # Contains details about a Kubernetes API call.
  class KubernetesApiCall
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the cluster.
    member cluster_name : ::String, "clusterName"

    # The Kubernetes user name of the caller.
    member username : ::String, "username"

    # The Kubernetes groups of the caller.
    member user_groups : ::String, "userGroups"

    # The ID of the caller.
    member user_id : ::String, "userId"

    # The Kubernetes API verb, such as `get` or `create`.
    member verb : ::String, "verb"

    # The type of the Kubernetes resource.
    member resource_type : ::String, "resourceType"

    # The name of the Kubernetes resource.
    member resource_name : ::String, "resourceName"

    # The Kubernetes namespace of the resource.
    member namespace : ::String, "namespace"

    # The URI of the request.
    member request_uri : ::String, "requestUri"

    # The status code of the API call.
    member status_code : ::Int32, "statusCode"

    # The source IP addresses of the API call.
    member source_ips : ::String, "sourceIPs"

    # The user agent of the caller.
    member user_agent : ::String, "userAgent"

    # The number of matching API calls.
    member event_count : ::Int64, "eventCount"

    define_shape_methods
  end

  # Information about the Kubernetes API call action described in this
  # finding.
  class KubernetesApiCallAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Kubernetes API request URI.
    member request_uri : ::String, "requestUri"

    # The Kubernetes API request HTTP verb.
    member verb : ::String, "verb"

    # The resource component in the Kubernetes API call action.
    member resource : ::String, "resource"

    # The name of the sub-resource in the Kubernetes API call action.
    member subresource : ::String, "subresource"

    # The name of the namespace where the Kubernetes API call action takes
    # place.
    member namespace : ::String, "namespace"

    # The name of the resource in the Kubernetes API call action.
    member resource_name : ::String, "resourceName"

    # The IP of the Kubernetes API caller and the IPs of any proxies or load
    # balancers between the caller and the API endpoint.
    member source_ips : ::Array(::String), "sourceIPs"

    # The user agent of the caller of the Kubernetes API.
    member user_agent : ::String, "userAgent"

    member remote_ip_details : AWS::GuardDuty::RemoteIpDetails, "remoteIpDetails"

    # The resulting HTTP response code of the Kubernetes API call action.
    member status_code : ::Int32, "statusCode"

    # Parameters related to the Kubernetes API call action.
    member parameters : ::String, "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " request_uri="
      @request_uri.inspect(io)
      io << ", verb="
      @verb.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", subresource="
      @subresource.inspect(io)
      io << ", namespace="
      @namespace.inspect(io)
      io << ", resource_name="
      @resource_name.inspect(io)
      io << ", source_ips="
      @source_ips.inspect(io)
      io << ", user_agent="
      @user_agent.inspect(io)
      io << ", remote_ip_details="
      io << "[REDACTED]"
      io << ", status_code="
      @status_code.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ">"
    end
  end

  # Describes whether Kubernetes audit logs are enabled as a data source.
  class KubernetesAuditLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of Kubernetes audit logs as a data source.
    member enable : ::Bool, "enable", required: true

    define_shape_methods
  end

  # Describes whether Kubernetes audit logs are enabled as a data source.
  class KubernetesAuditLogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that describes whether Kubernetes audit logs are enabled as a
    # data source.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  # Describes whether any Kubernetes data sources are enabled.
  class KubernetesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of Kubernetes audit logs as a data source.
    member audit_logs : AWS::GuardDuty::KubernetesAuditLogsConfiguration, "auditLogs", required: true

    define_shape_methods
  end

  # Describes whether any Kubernetes logs will be enabled as a data source.
  class KubernetesConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether Kubernetes audit logs are enabled as a data source.
    member audit_logs : AWS::GuardDuty::KubernetesAuditLogsConfigurationResult, "auditLogs", required: true

    define_shape_methods
  end

  # Provides details about the Kubernetes resources when it is enabled as a
  # data source.
  class KubernetesDataSourceFreeTrial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether Kubernetes audit logs are enabled as a data source.
    member audit_logs : AWS::GuardDuty::DataSourceFreeTrial, "auditLogs"

    define_shape_methods
  end

  # Details about Kubernetes resources such as a Kubernetes user or workload
  # resource involved in a Kubernetes finding.
  class KubernetesDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the Kubernetes user involved in a Kubernetes finding.
    member kubernetes_user_details : AWS::GuardDuty::KubernetesUserDetails, "kubernetesUserDetails"

    # Details about the Kubernetes workload involved in a Kubernetes
    # finding.
    member kubernetes_workload_details : AWS::GuardDuty::KubernetesWorkloadDetails, "kubernetesWorkloadDetails"

    define_shape_methods
  end

  # Information about the Kubernetes API for which you check if you have
  # permission to call.
  class KubernetesPermissionCheckedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verb component of the Kubernetes API call. For example, when you
    # check whether or not you have the permission to call the `CreatePod`
    # API, the verb component will be `Create`.
    member verb : ::String, "verb"

    # The Kubernetes resource with which your Kubernetes API call will
    # interact.
    member resource : ::String, "resource"

    # The namespace where the Kubernetes API action will take place.
    member namespace : ::String, "namespace"

    # Information whether the user has the permission to call the Kubernetes
    # API.
    member allowed : ::Bool, "allowed"

    define_shape_methods
  end

  # Contains an assessment of a Kubernetes policy violation.
  class KubernetesPolicyViolation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the violation.
    member violation_type : ::String, "violationType"

    # The Kubernetes resource that the violation affects.
    member affected_resource : ::String, "affectedResource"

    # The Kubernetes subject, such as a user, a group, or a service account,
    # that the violation involves.
    member subject : ::String, "subject"

    # The access that the violation grants.
    member granted_access : ::String, "grantedAccess"

    # How the misconfiguration exposes the resource.
    member exposure_vector : ::String, "exposureVector"

    # The potential impact of the misconfiguration.
    member misconfiguration_impact : ::String, "misconfigurationImpact"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::KubernetesResourcesTypes, KubernetesResourcesTypes,
    {Pods, "PODS", ""},
    {Jobs, "JOBS", ""},
    {Cronjobs, "CRONJOBS", ""},
    {Deployments, "DEPLOYMENTS", ""},
    {Daemonsets, "DAEMONSETS", ""},
    {Statefulsets, "STATEFULSETS", ""},
    {Replicasets, "REPLICASETS", ""},
    {Replicationcontrollers, "REPLICATIONCONTROLLERS", ""},
  )

  # Contains information about the role binding that grants the permission
  # defined in a Kubernetes role.
  class KubernetesRoleBindingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The kind of the role. For role binding, this value will be
    # `RoleBinding`.
    member kind : ::String, "kind"

    # The name of the `RoleBinding`.
    member name : ::String, "name"

    # The unique identifier of the role binding.
    member uid : ::String, "uid"

    # The name of the role being referenced. This must match the name of the
    # `Role` or `ClusterRole` that you want to bind to.
    member role_ref_name : ::String, "roleRefName"

    # The type of the role being referenced. This could be either `Role` or
    # `ClusterRole`.
    member role_ref_kind : ::String, "roleRefKind"

    define_shape_methods
  end

  # Information about the Kubernetes role name and role type.
  class KubernetesRoleDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The kind of role. For this API, the value of `kind` will be `Role`.
    member kind : ::String, "kind"

    # The name of the Kubernetes role.
    member name : ::String, "name"

    # The unique identifier of the Kubernetes role name.
    member uid : ::String, "uid"

    define_shape_methods
  end

  # Details about the Kubernetes user involved in a Kubernetes finding.
  class KubernetesUserDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The username of the user who called the Kubernetes API.
    member username : ::String, "username"

    # The user ID of the user who called the Kubernetes API.
    member uid : ::String, "uid"

    # The groups that include the user who called the Kubernetes API.
    member groups : ::Array(::String), "groups"

    # Entity that assumes the IAM role when Kubernetes RBAC permissions are
    # assigned to that role.
    member session_name : ::Array(::String), "sessionName"

    # Information about the impersonated user.
    member impersonated_user : AWS::GuardDuty::ImpersonatedUser, "impersonatedUser"

    define_shape_methods
  end

  # Contains information about Kubernetes workloads involved in a GuardDuty
  # finding, including pods, deployments, and other Kubernetes resources.
  class KubernetesWorkload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers for the containers that are part of the
    # Kubernetes workload.
    member container_uids : ::Array(::String), "containerUids"

    # The Kubernetes namespace in which the workload is running, providing
    # logical isolation within the cluster.
    member namespace : ::String, "namespace"

    # The types of Kubernetes resources involved in the workload.
    member kubernetes_resources_types : (AWS::GuardDuty::KubernetesResourcesTypes | ::String), "type", converter: AWS::GuardDuty::Converters::KubernetesResourcesTypes

    define_shape_methods
  end

  # Details about the Kubernetes workload involved in a Kubernetes finding.
  class KubernetesWorkloadDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Kubernetes workload name.
    member name : ::String, "name"

    # Kubernetes workload type (e.g. Pod, Deployment, etc.).
    member type_ : ::String, "type"

    # Kubernetes workload ID.
    member uid : ::String, "uid"

    # Kubernetes namespace that the workload is part of.
    member namespace : ::String, "namespace"

    # Whether the hostNetwork flag is enabled for the pods included in the
    # workload.
    member host_network : ::Bool, "hostNetwork"

    # The service account name that is associated with a Kubernetes
    # workload.
    member service_account_name : ::String, "serviceAccountName"

    # Containers running as part of the Kubernetes workload.
    member containers : ::Array(AWS::GuardDuty::Container), "containers"

    # Volumes used by the Kubernetes workload.
    member volumes : ::Array(AWS::GuardDuty::Volume), "volumes"

    # Whether the host IPC flag is enabled for the pods in the workload.
    member host_ipc : ::Bool, "hostIPC"

    # Whether the host PID flag is enabled for the pods in the workload.
    member host_pid : ::Bool, "hostPID"

    define_shape_methods
  end

  # Information about the Lambda function involved in the finding.
  class LambdaDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Lambda function.
    member function_arn : ::String, "functionArn"

    # Name of the Lambda function.
    member function_name : ::String, "functionName"

    # Description of the Lambda function.
    member description : ::String, "description"

    # The timestamp when the Lambda function was last modified. This field
    # is in the UTC date string format `(2023-03-22T19:37:20.168Z)`.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The revision ID of the Lambda function version.
    member revision_id : ::String, "revisionId"

    # The version of the Lambda function.
    member function_version : ::String, "functionVersion"

    # The execution role of the Lambda function.
    member role : ::String, "role"

    # Amazon Virtual Private Cloud configuration details associated with
    # your Lambda function.
    member vpc_config : AWS::GuardDuty::VpcConfig, "vpcConfig"

    # A list of tags attached to this resource, listed in the format of
    # `key`:`value` pair.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    define_shape_methods
  end

  # Contains details about an Lambda function.
  class LambdaFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the function.
    member function_name : ::String, "functionName"

    # The Amazon Resource Name (ARN) of the function.
    member function_arn : ::String, "functionArn"

    # The version of the function.
    member function_version : ::String, "functionVersion"

    # The execution role of the function.
    member role : ::String, "role"

    # The description of the function.
    member description : ::String, "description"

    # The revision ID of the function version.
    member revision_id : ::String, "revisionId"

    # The timestamp at which the function was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A summary of the VPC configuration of the function, as a single
    # string.
    member vpc_configuration_summary : ::String, "vpcConfigurationSummary"

    define_shape_methods
  end

  # Information about the runtime process details.
  class LineageObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the process started. This is in UTC format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The process ID of the child process.
    member namespace_pid : ::Int32, "namespacePid"

    # The user ID of the user that executed the process.
    member user_id : ::Int32, "userId"

    # The name of the process.
    member name : ::String, "name"

    # The ID of the process.
    member pid : ::Int32, "pid"

    # The unique ID assigned to the process by GuardDuty.
    member uuid : ::String, "uuid"

    # The absolute path of the process executable file.
    member executable_path : ::String, "executablePath"

    # The effective user ID that was used to execute the process.
    member euid : ::Int32, "euid"

    # The unique ID of the parent process. This ID is assigned to the parent
    # process by GuardDuty.
    member parent_uuid : ::String, "parentUuid"

    define_shape_methods
  end

  class ListCoverageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector whose coverage details you want to
    # retrieve.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the NextToken
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # Represents the criteria used to filter the coverage details.
    member filter_criteria : AWS::GuardDuty::CoverageFilterCriteria, "filterCriteria"

    # Represents the criteria used to sort the coverage details.
    member sort_criteria : AWS::GuardDuty::CoverageSortCriteria, "sortCriteria"

    define_shape_methods
  end

  class ListCoverageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of resources and their attributes providing cluster details.
    member resources : ::Array(AWS::GuardDuty::CoverageResource), "resources", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomDetectionRuleAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single page. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token from a previous response. Use this token to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The unique identifier for the custom detection rule to filter
    # associations by.
    member rule_id : ::String, "RuleId", ignore_serialize: true, http: {location: :query, wire: "ruleId"}

    # The rule execution mode to filter associations by.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "Mode", converter: AWS::GuardDuty::Converters::AssociationMode, ignore_serialize: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class ListCustomDetectionRuleAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of custom detection rule association summaries.
    member rule_associations : ::Array(AWS::GuardDuty::AssociationSummary), "ruleAssociations", required: true

    # A pagination token to retrieve the next page of results. If this field
    # is empty, there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomDetectionRuleOrgConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single page. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token from a previous response. Use this token to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The configuration status to filter by.
    member status : (AWS::GuardDuty::DetectionRuleConfigurationStatus | ::String), "Status", converter: AWS::GuardDuty::Converters::DetectionRuleConfigurationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListCustomDetectionRuleOrgConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of organization configurations for custom detection rules.
    member configurations : ::Array(AWS::GuardDuty::DetectionRuleOrgConfigurationSummary), "configurations", required: true

    # A pagination token to retrieve the next page of results. If this field
    # is empty, there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomDetectionRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single page. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous response. Use this token to
    # retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # A list of filter criteria to apply when listing custom detection
    # rules.
    member filters : ::Array(AWS::GuardDuty::DetectionRuleFilter), "filters"

    define_shape_methods
  end

  class ListCustomDetectionRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of custom detection rule summaries.
    member rules : ::Array(AWS::GuardDuty::RuleSummary), "rules", required: true

    # A pagination token to retrieve the next page of results. If this field
    # is empty, there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of detector IDs.
    member detector_ids : ::Array(::String), "detectorIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the filter.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of filter names.
    member filter_names : ::Array(::String), "filterNames", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that specifies the GuardDuty service whose
    # findings you want to list.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # Represents the criteria used for querying findings. Valid values
    # include:
    #
    # - JSON field name
    # - accountId
    # - region
    # - confidence
    # - id
    # - resource.accessKeyDetails.accessKeyId
    # - resource.accessKeyDetails.principalId
    # - resource.accessKeyDetails.userName
    # - resource.accessKeyDetails.userType
    # - resource.instanceDetails.iamInstanceProfile.id
    # - resource.instanceDetails.imageId
    # - resource.instanceDetails.instanceId
    # - resource.instanceDetails.networkInterfaces.ipv6Addresses
    # - resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
    # - resource.instanceDetails.networkInterfaces.publicDnsName
    # - resource.instanceDetails.networkInterfaces.publicIp
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupId
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupName
    # - resource.instanceDetails.networkInterfaces.subnetId
    # - resource.instanceDetails.networkInterfaces.vpcId
    # - resource.instanceDetails.tags.key
    # - resource.instanceDetails.tags.value
    # - resource.resourceType
    # - service.action.actionType
    # - service.action.awsApiCallAction.api
    # - service.action.awsApiCallAction.callerType
    # - service.action.awsApiCallAction.remoteIpDetails.city.cityName
    # - service.action.awsApiCallAction.remoteIpDetails.country.countryName
    # - service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asn
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
    # - service.action.awsApiCallAction.serviceName
    # - service.action.dnsRequestAction.domain
    # - service.action.dnsRequestAction.domainWithSuffix
    # - service.action.networkConnectionAction.blocked
    # - service.action.networkConnectionAction.connectionDirection
    # - service.action.networkConnectionAction.localPortDetails.port
    # - service.action.networkConnectionAction.protocol
    # - service.action.networkConnectionAction.remoteIpDetails.country.countryName
    # - service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asn
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
    # - service.action.networkConnectionAction.remotePortDetails.port
    # - service.additionalInfo.threatListName
    # - service.archived When this attribute is set to 'true', only archived
    #   findings are listed. When it's set to 'false', only unarchived
    #   findings are listed. When this attribute is not set, all existing
    #   findings are listed.
    # - service.ebsVolumeScanDetails.scanId
    # - service.resourceRole
    # - severity
    # - type
    # - updatedAt Type: Timestamp in Unix Epoch millisecond format:
    #   1486685375000
    member finding_criteria : AWS::GuardDuty::FindingCriteria, "findingCriteria"

    # Represents the criteria used for sorting findings.
    member sort_criteria : AWS::GuardDuty::SortCriteria, "sortCriteria"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50. The maximum value is
    # 50.
    member max_results : ::Int32, "maxResults"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the findings that you're listing.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIPSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with IPSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50. The maximum value is
    # 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIPSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the IPSet resources.
    member ip_set_ids : ::Array(::String), "ipSetIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvestigationRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector associated with the
    # investigation.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique identifier of the investigation whose records you want to
    # list.
    member investigation_id : ::String, "investigationId", required: true

    # The types of records to return. Possible values are `UPDATE`, `FETCH`,
    # `OBSERVATION`, `ANALYSIS`, and `METADATA`. If you don't specify this
    # parameter, GuardDuty returns records of all types.
    member record_types : ::Array((AWS::GuardDuty::RecordType | ::String)), "recordTypes", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::RecordType)

    # The maximum number of records to return in a single response. Valid
    # values are 1 to 50. The default value is 20. A response can contain
    # fewer records than this value, or no records, and still include a
    # `NextToken`.
    member max_results : ::Int32, "maxResults"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data. Use the same `InvestigationId` and `RecordTypes` values that you
    # used in the previous request.
    #
    # If you specify this parameter for an investigation whose status isn't
    # `COMPLETED`, the operation returns a `BadRequestException`. A
    # `NextToken` expires 24 hours after it's returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvestigationRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the investigation.
    member investigation_id : ::String, "investigationId", required: true

    # **Required.**
    # The current status of the investigation. Possible values are
    # `RUNNING`, `COMPLETED`, and `FAILED`. Records are returned only when
    # the status is `COMPLETED`. If the status is `RUNNING` or `FAILED`, the
    # response contains an empty list of records and no `NextToken`.
    member status : (AWS::GuardDuty::InvestigationStatus | ::String), "status", converter: AWS::GuardDuty::Converters::InvestigationStatus, required: true

    # **Required.**
    # The records for the investigation, in the order that GuardDuty created
    # them, oldest first. This list can contain fewer records than
    # `MaxResults`, or no records, even when more records are available. To
    # check for more records, use `NextToken`.
    member records : ::Array(AWS::GuardDuty::InvestigationRecord), "records", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items. If this value is absent, there are no more
    # records to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " investigation_id="
      @investigation_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", records="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListInvestigationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector whose investigations you want
    # to list.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # The criteria used to filter investigations. GuardDuty returns only the
    # investigations that match all of the specified criteria.
    member filter_criteria : AWS::GuardDuty::InvestigationFilterCriteria, "filterCriteria"

    # Represents the criteria used for sorting investigations.
    member sort_criteria : AWS::GuardDuty::InvestigationSortCriteria, "sortCriteria"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50.
    member max_results : ::Int32, "maxResults"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvestigationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of investigation summaries associated with the specified
    # detector.
    member investigations : ::Array(AWS::GuardDuty::InvestigationSummary), "investigations", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of invitation descriptions.
    member invitations : ::Array(AWS::GuardDuty::Invitation), "invitations"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMalwareProtectionPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of `NextToken` from the previous response to continue listing
    # data. The default page size is 100 plans.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMalwareProtectionPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique identifiers associated with each Malware Protection
    # plan.
    member malware_protection_plans : ::Array(AWS::GuardDuty::MalwareProtectionPlanSummary), "malwareProtectionPlans"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of `NextToken` from the previous response to continue listing
    # data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ListMalwareScansCriterionKey, ListMalwareScansCriterionKey,
    {ResourceArn, "RESOURCE_ARN", ""},
    {ScanId, "SCAN_ID", ""},
    {AccountId, "ACCOUNT_ID", ""},
    {GuarddutyFindingId, "GUARDDUTY_FINDING_ID", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
    {ScanStartTime, "SCAN_START_TIME", ""},
    {ScanStatus, "SCAN_STATUS", ""},
    {ScanType, "SCAN_TYPE", ""},
  )

  # Represents the criteria used to filter the malware scan entries.
  class ListMalwareScansFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a condition that when matched will be added to the response
    # of the operation.
    member list_malware_scans_filter_criterion : ::Array(AWS::GuardDuty::ListMalwareScansFilterCriterion), "filterCriterion"

    define_shape_methods
  end

  # Represents a condition that when matched will be added to the response
  # of the operation. Irrespective of using any filter criteria, an
  # administrator account can view the scan entries for all of its member
  # accounts. However, each member account can view the scan entries only
  # for their own account.
  class ListMalwareScansFilterCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An enum value representing possible scan properties to match with
    # given scan entries.
    member list_malware_scans_criterion_key : (AWS::GuardDuty::ListMalwareScansCriterionKey | ::String), "criterionKey", converter: AWS::GuardDuty::Converters::ListMalwareScansCriterionKey

    # Contains information about the condition.
    member filter_condition : AWS::GuardDuty::FilterCondition, "filterCondition"

    define_shape_methods
  end

  class ListMalwareScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Represents the criteria used to filter the malware scan entries.
    member filter_criteria : AWS::GuardDuty::ListMalwareScansFilterCriteria, "filterCriteria"

    # Represents the criteria used for sorting malware scan entries.
    member sort_criteria : AWS::GuardDuty::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class ListMalwareScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of malware scans associated with the provided input
    # parameters.
    member scans : ::Array(AWS::GuardDuty::MalwareScan), "scans", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more scans.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the member.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50. The maximum value is
    # 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies whether to only return associated members or to return all
    # members (including members who haven't been invited yet or have been
    # disassociated). Member accounts must have been previously associated
    # with the GuardDuty administrator account using [`Create
    # Members`](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html).
    member only_associated : ::String, "OnlyAssociated", ignore_serialize: true, http: {location: :query, wire: "onlyAssociated"}

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of members.
    #
    # **Note:**
    #
    # The values for `email` and `invitedAt` are available only if the
    # member accounts are added by invitation.
    member members : ::Array(AWS::GuardDuty::Member), "members"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " members="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListOrganizationAdminAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOrganizationAdminAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of accounts configured as GuardDuty delegated administrators.
    member admin_accounts : ::Array(AWS::GuardDuty::AdminAccount), "adminAccounts"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPublishingDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detector ID for which you want to retrieve the publishing
    # destination.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPublishingDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `Destinations` object that includes information about each
    # publishing destination returned.
    member destinations : ::Array(AWS::GuardDuty::Destination), "destinations", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the given GuardDuty resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListThreatEntitySetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector that is associated with this
    # threat entity set.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListThreatEntitySetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the threat entity set resources.
    member threat_entity_set_ids : ::Array(::String), "threatEntitySetIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThreatIntelSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that is associated with the
    # threatIntelSet.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 50. The maximum
    # value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter to paginate results in the response. Set
    # the value of this parameter to null on your first call to the list
    # action. For subsequent calls to the action, fill nextToken in the
    # request with the value of NextToken from the previous response to
    # continue listing data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListThreatIntelSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the ThreatIntelSet resources.
    member threat_intel_set_ids : ::Array(::String), "threatIntelSetIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTrustedEntitySetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector that is associated with this
    # threat entity set.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the list action. For
    # subsequent calls to the action, fill nextToken in the request with the
    # value of NextToken from the previous response to continue listing
    # data.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTrustedEntitySetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the trusted entity set resources.
    member trusted_entity_set_ids : ::Array(::String), "trustedEntitySetIds", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information about the local IP address of the connection.
  class LocalIpDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IPv4 local address of the connection.
    member ip_address_v4 : ::String, "ipAddressV4"

    # The IPv6 local address of the connection.
    member ip_address_v6 : ::String, "ipAddressV6"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_address_v4="
      io << "[REDACTED]"
      io << ", ip_address_v6="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the port for the local connection.
  class LocalPortDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port number of the local connection.
    member port : ::Int32, "port"

    # The port name of the local connection.
    member port_name : ::String, "portName"

    define_shape_methods
  end

  # Information about the login attempts.
  class LoginAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the user name which attempted to log in.
    member user : ::String, "user"

    # Indicates the application name used to attempt log in.
    member application : ::String, "application"

    # Represents the sum of failed (unsuccessful) login attempts made to
    # establish a connection to the database instance.
    member failed_login_attempts : ::Int32, "failedLoginAttempts"

    # Represents the sum of successful connections (a correct combination of
    # login attributes) made to the database instance by the actor.
    member successful_login_attempts : ::Int32, "successfulLoginAttempts"

    define_shape_methods
  end

  # Describes whether Malware Protection will be enabled as a data source.
  class MalwareProtectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of Malware Protection for EC2 instances
    # with findings.
    member scan_ec2_instance_with_findings : AWS::GuardDuty::ScanEc2InstanceWithFindings, "scanEc2InstanceWithFindings"

    define_shape_methods
  end

  # An object that contains information on the status of all Malware
  # Protection data sources.
  class MalwareProtectionConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration of Malware Protection for EC2 instances
    # with findings.
    member scan_ec2_instance_with_findings : AWS::GuardDuty::ScanEc2InstanceWithFindingsResult, "scanEc2InstanceWithFindings"

    # The GuardDuty Malware Protection service role.
    member service_role : ::String, "serviceRole"

    define_shape_methods
  end

  # Provides details about Malware Protection when it is enabled as a data
  # source.
  class MalwareProtectionDataSourceFreeTrial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes whether Malware Protection for EC2 instances with findings
    # is enabled as a data source.
    member scan_ec2_instance_with_findings : AWS::GuardDuty::DataSourceFreeTrial, "scanEc2InstanceWithFindings"

    define_shape_methods
  end

  # Contains finding configuration details about the malware scan.
  class MalwareProtectionFindingsScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event that triggered the malware scan.
    member trigger_type : (AWS::GuardDuty::TriggerType | ::String), "triggerType", converter: AWS::GuardDuty::Converters::TriggerType

    member incremental_scan_details : AWS::GuardDuty::IncrementalScanDetails, "incrementalScanDetails"

    define_shape_methods
  end

  # Information about whether the tags will be added to the S3 object after
  # scanning.
  class MalwareProtectionPlanActions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the scanned S3 object will have tags about the scan
    # result.
    member tagging : AWS::GuardDuty::MalwareProtectionPlanTaggingAction, "tagging"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MalwareProtectionPlanStatus, MalwareProtectionPlanStatus,
    {Active, "ACTIVE", ""},
    {Warning, "WARNING", ""},
    {Error, "ERROR", ""},
  )

  # Information about the issue code and message associated to the status of
  # your Malware Protection plan.
  class MalwareProtectionPlanStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Issue code.
    member code : ::String, "code"

    # Issue message that specifies the reason. For information about
    # potential troubleshooting steps, see [Troubleshooting Malware
    # Protection for S3 status
    # issues](https://docs.aws.amazon.com/guardduty/latest/ug/troubleshoot-s3-malware-protection-status-errors.html)
    # in the *Amazon GuardDuty User Guide*.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about the Malware Protection plan resource.
  class MalwareProtectionPlanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier associated with Malware Protection plan.
    member malware_protection_plan_id : ::String, "malwareProtectionPlanId"

    define_shape_methods
  end

  # Information about adding tags to the scanned S3 object after the scan
  # result.
  class MalwareProtectionPlanTaggingAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether or not the tags will added.
    member status : (AWS::GuardDuty::MalwareProtectionPlanTaggingActionStatus | ::String), "status", converter: AWS::GuardDuty::Converters::MalwareProtectionPlanTaggingActionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MalwareProtectionPlanTaggingActionStatus, MalwareProtectionPlanTaggingActionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MalwareProtectionResourceType, MalwareProtectionResourceType,
    {EbsRecoveryPoint, "EBS_RECOVERY_POINT", ""},
    {EbsSnapshot, "EBS_SNAPSHOT", ""},
    {EbsVolume, "EBS_VOLUME", ""},
    {Ec2Ami, "EC2_AMI", ""},
    {Ec2Instance, "EC2_INSTANCE", ""},
    {Ec2RecoveryPoint, "EC2_RECOVERY_POINT", ""},
    {S3RecoveryPoint, "S3_RECOVERY_POINT", ""},
    {S3Bucket, "S3_BUCKET", ""},
    {S3PointInTimeRecovery, "S3_POINT_IN_TIME_RECOVERY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MalwareProtectionScanStatus, MalwareProtectionScanStatus,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithIssues, "COMPLETED_WITH_ISSUES", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MalwareProtectionScanType, MalwareProtectionScanType,
    {BackupInitiated, "BACKUP_INITIATED", ""},
    {OnDemand, "ON_DEMAND", ""},
    {GuarddutyInitiated, "GUARDDUTY_INITIATED", ""},
  )

  # Contains information about a particular malware scan.
  class MalwareScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resource for the given malware scan.
    member resource_arn : ::String, "resourceArn"

    # The type of resource that was scanned for malware.
    member resource_type : (AWS::GuardDuty::MalwareProtectionResourceType | ::String), "resourceType", converter: AWS::GuardDuty::Converters::MalwareProtectionResourceType

    # A unique identifier that gets generated when you invoke the API
    # without any error. Each malware scan has a corresponding scan ID.
    # Using this scan ID, you can monitor the status of your malware scan.
    member scan_id : ::String, "scanId"

    # An enum value representing the current status of the malware scan.
    member scan_status : (AWS::GuardDuty::MalwareProtectionScanStatus | ::String), "scanStatus", converter: AWS::GuardDuty::Converters::MalwareProtectionScanStatus

    # An enum value representing the result of the malware scan.
    member scan_result_status : (AWS::GuardDuty::ScanResultStatus | ::String), "scanResultStatus", converter: AWS::GuardDuty::Converters::ScanResultStatus

    # An enum value representing the type of scan that was initiated.
    member scan_type : (AWS::GuardDuty::MalwareProtectionScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::MalwareProtectionScanType

    # The timestamp representing when the malware scan was started.
    member scan_started_at : ::Time, "scanStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp representing when the malware scan was completed.
    member scan_completed_at : ::Time, "scanCompletedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the malware scan that generated a GuardDuty finding.
  class MalwareScanDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the detected threats associated with the generated
    # GuardDuty finding.
    member threats : ::Array(AWS::GuardDuty::Threat), "threats"

    # The unique identifier for the malware scan.
    member scan_id : ::String, "scanId"

    # The type of malware scan performed.
    member scan_type : (AWS::GuardDuty::MalwareProtectionScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::MalwareProtectionScanType

    # The category of the malware scan.
    member scan_category : (AWS::GuardDuty::ScanCategory | ::String), "scanCategory", converter: AWS::GuardDuty::Converters::ScanCategory

    # The configuration settings used for the malware scan.
    member scan_configuration : AWS::GuardDuty::MalwareProtectionFindingsScanConfiguration, "scanConfiguration"

    # The number of unique malware threats detected during the scan.
    member unique_threat_count : ::Int32, "uniqueThreatCount"

    define_shape_methods
  end

  # Contains information about a threat that a malware scan detected.
  class MalwareThreat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the threat.
    member name : ::String, "name"

    # The severity of the threat.
    member severity : ::String, "severity"

    # The number of files that the threat infected.
    member infected_file_count : ::Int64, "infectedFileCount"

    # Examples of files that the threat infected.
    member sample_files : ::String, "sampleFiles"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ManagedBy, ManagedBy,
    {GuarddutyPolicy, "GUARDDUTY_POLICY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ManagementType, ManagementType,
    {AutoManaged, "AUTO_MANAGED", ""},
    {Manual, "MANUAL", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about the administrator account and invitation.
  class Master
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the account used as the administrator account.
    member account_id : ::String, "accountId"

    # The value used to validate the administrator account to the member
    # account.
    member invitation_id : ::String, "invitationId"

    # The status of the relationship between the administrator and member
    # accounts.
    member relationship_status : ::String, "relationshipStatus"

    # The timestamp when the invitation was sent.
    member invited_at : ::String, "invitedAt"

    define_shape_methods
  end

  # Contains information about the member account.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the member account.
    member account_id : ::String, "accountId", required: true

    # The detector ID of the member account.
    member detector_id : ::String, "detectorId"

    # **Required.**
    # The administrator account ID.
    member master_id : ::String, "masterId", required: true

    # **Required.**
    # The email address of the member account.
    member email : ::String, "email", required: true

    # **Required.**
    # The status of the relationship between the member and the
    # administrator.
    member relationship_status : ::String, "relationshipStatus", required: true

    # The timestamp when the invitation was sent.
    member invited_at : ::String, "invitedAt"

    # **Required.**
    # The last-updated timestamp of the member.
    member updated_at : ::String, "updatedAt", required: true

    # The administrator account ID.
    member administrator_id : ::String, "administratorId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", detector_id="
      @detector_id.inspect(io)
      io << ", master_id="
      @master_id.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", relationship_status="
      @relationship_status.inspect(io)
      io << ", invited_at="
      @invited_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", administrator_id="
      @administrator_id.inspect(io)
      io << ">"
    end
  end

  # Contains information about the position of a member account in a
  # ranking.
  class MemberAccountRanking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position of the account in the ranking.
    member rank : ::Int32, "rank"

    # The Amazon Web Services account ID of the member account.
    member account_id : ::String, "accountId"

    # The number of findings in the account.
    member finding_count : ::Int64, "findingCount"

    # The assessed risk level of the account. Possible values are `Info`,
    # `Low`, `Medium`, `High`, and `Critical`.
    member risk_level : (AWS::GuardDuty::RiskLevel | ::String), "riskLevel", converter: AWS::GuardDuty::Converters::RiskLevel

    # The reason for the assessed risk level.
    member risk_rationale : ::String, "riskRationale"

    define_shape_methods
  end

  # Information about the additional configuration for the member account.
  class MemberAdditionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the additional configuration.
    member name : (AWS::GuardDuty::OrgFeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeatureAdditionalConfiguration

    # Status of the additional configuration.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    define_shape_methods
  end

  # Information about the additional configuration for the member account.
  class MemberAdditionalConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the name of the additional configuration that is set for the
    # member account.
    member name : (AWS::GuardDuty::OrgFeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeatureAdditionalConfiguration

    # Indicates the status of the additional configuration that is set for
    # the member account.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # The timestamp at which the additional configuration was set for the
    # member account. This is in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates what manages the additional configuration. A value of
    # `GUARDDUTY_POLICY` means a GuardDuty policy manages the additional
    # configuration.
    member managed_by : (AWS::GuardDuty::ManagedBy | ::String), "managedBy", converter: AWS::GuardDuty::Converters::ManagedBy

    define_shape_methods
  end

  # Contains information on which data sources are enabled for a member
  # account.
  class MemberDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID for the member account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Contains information on the status of data sources for the account.
    member data_sources : AWS::GuardDuty::DataSourceConfigurationsResult, "dataSources", required: true

    # Contains information about the status of the features for the member
    # account.
    member features : ::Array(AWS::GuardDuty::MemberFeaturesConfigurationResult), "features"

    define_shape_methods
  end

  # Contains information about the features for the member account.
  class MemberFeaturesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the feature.
    member name : (AWS::GuardDuty::OrgFeature | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeature

    # The status of the feature.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # Additional configuration of the feature for the member account.
    member additional_configuration : ::Array(AWS::GuardDuty::MemberAdditionalConfiguration), "additionalConfiguration"

    define_shape_methods
  end

  # Contains information about the features for the member account.
  class MemberFeaturesConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the name of the feature that is enabled for the detector.
    member name : (AWS::GuardDuty::OrgFeature | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeature

    # Indicates the status of the feature that is enabled for the detector.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    # The timestamp at which the feature object was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the additional configuration of the feature that is
    # configured for the member account.
    member additional_configuration : ::Array(AWS::GuardDuty::MemberAdditionalConfigurationResult), "additionalConfiguration"

    # Indicates what manages the feature. A value of `GUARDDUTY_POLICY`
    # means a GuardDuty policy manages the feature.
    member managed_by : (AWS::GuardDuty::ManagedBy | ::String), "managedBy", converter: AWS::GuardDuty::Converters::ManagedBy

    define_shape_methods
  end

  # Contains operational details about an investigation, such as how long it
  # took.
  class MetadataRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total time that the investigation took, in milliseconds.
    member total_time_milliseconds : ::Int64, "totalTimeMilliseconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::MfaStatus, MfaStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about the AI model involved in a finding.
  class ModelDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the AI model.
    member model_id : ::String, "modelId"

    define_shape_methods
  end

  # Contains details about network activity.
  class NetworkActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network protocol of the activity.
    member protocol : ::String, "protocol"

    # The direction of the network connection, such as inbound or outbound.
    member direction : ::String, "direction"

    # The method that the network activity used.
    member method : ::String, "method"

    # Indicates whether the network connection was blocked.
    member blocked : ::String, "blocked"

    # The platform on which the network activity was observed.
    member platform : ::String, "platform"

    # The ports that the network activity involved.
    member ports : AWS::GuardDuty::NetworkPorts, "ports"

    # The amount of data that the network activity transferred.
    member traffic : AWS::GuardDuty::NetworkTraffic, "traffic"

    # Details about how the network activity deviates from normal behavior.
    member anomaly : AWS::GuardDuty::NetworkAnomaly, "anomaly"

    # DNS details about the network activity.
    member dns : AWS::GuardDuty::DnsContext, "dns"

    # Counts that describe the network activity, such as the number of
    # requests or connection attempts.
    member counts : AWS::GuardDuty::NetworkCounts, "counts"

    # Additional context about the network activity, such as geolocation and
    # threat intelligence information.
    member enrichment : AWS::GuardDuty::Enrichment, "enrichment"

    define_shape_methods
  end

  # Contains information about how network activity deviates from normal
  # behavior.
  class NetworkAnomaly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of data that is typical for the normal behavior.
    member baseline_bytes : ::String, "baselineBytes"

    # How much the activity deviates from normal behavior.
    member deviation : ::String, "deviation"

    # The number of days of activity that the normal behavior is based on.
    member profile_age_days : ::Int32, "profileAgeDays"

    # The remote service that the activity involved.
    member remote_service : ::String, "remoteService"

    # The Region of the remote endpoint.
    member remote_region : ::String, "remoteRegion"

    # The duration of the activity.
    member duration : ::String, "duration"

    # The ratio of connection attempts that were reset.
    member reset_ratio : ::String, "resetRatio"

    # The number of target hosts.
    member target_host_count : ::Int64, "targetHostCount"

    define_shape_methods
  end

  # Contains information about the network connection.
  class NetworkConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The direction in which the network traffic is flowing.
    member direction : (AWS::GuardDuty::NetworkDirection | ::String), "direction", converter: AWS::GuardDuty::Converters::NetworkDirection, required: true

    define_shape_methods
  end

  # Contains information about the NETWORK_CONNECTION action described in
  # the finding.
  class NetworkConnectionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether EC2 blocked the network connection to your instance.
    member blocked : ::Bool, "blocked"

    # The network connection direction.
    member connection_direction : ::String, "connectionDirection"

    # The local port information of the connection.
    member local_port_details : AWS::GuardDuty::LocalPortDetails, "localPortDetails"

    # The network connection protocol.
    member protocol : ::String, "protocol"

    # The local IP information of the connection.
    member local_ip_details : AWS::GuardDuty::LocalIpDetails, "localIpDetails"

    # The EC2 instance's local elastic network interface utilized for the
    # connection.
    member local_network_interface : ::String, "localNetworkInterface"

    # The remote IP information of the connection.
    member remote_ip_details : AWS::GuardDuty::RemoteIpDetails, "remoteIpDetails"

    # The remote port information of the connection.
    member remote_port_details : AWS::GuardDuty::RemotePortDetails, "remotePortDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blocked="
      @blocked.inspect(io)
      io << ", connection_direction="
      @connection_direction.inspect(io)
      io << ", local_port_details="
      @local_port_details.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", local_ip_details="
      io << "[REDACTED]"
      io << ", local_network_interface="
      @local_network_interface.inspect(io)
      io << ", remote_ip_details="
      io << "[REDACTED]"
      io << ", remote_port_details="
      @remote_port_details.inspect(io)
      io << ">"
    end
  end

  # Contains counts that describe network activity, such as the number of
  # requests or connection attempts.
  class NetworkCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of requests.
    member request_count : ::Int64, "requestCount"

    # The total number of connection attempts.
    member total_attempts : ::Int64, "totalAttempts"

    # The number of connection attempts that were suspicious.
    member suspicious_attempts : ::Int64, "suspiciousAttempts"

    # The number of connection attempts that were reset.
    member reset_attempts : ::Int64, "resetAttempts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::NetworkDirection, NetworkDirection,
    {Inbound, "INBOUND", ""},
    {Outbound, "OUTBOUND", ""},
  )

  # Contains information about network endpoints that were observed in the
  # attack sequence.
  class NetworkEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network endpoint.
    member id : ::String, "id", required: true

    # The IP address associated with the network endpoint.
    member ip : ::String, "ip"

    # The domain information for the network endpoint.
    member domain : ::String, "domain"

    # The port number associated with the network endpoint.
    member port : ::Int32, "port"

    # Information about the location of the network endpoint.
    member location : AWS::GuardDuty::NetworkGeoLocation, "location"

    # The Autonomous System (AS) of the network endpoint.
    member autonomous_system : AWS::GuardDuty::AutonomousSystem, "autonomousSystem"

    # Information about the network connection.
    member connection : AWS::GuardDuty::NetworkConnection, "connection"

    define_shape_methods
  end

  # Contains information about network endpoint location.
  class NetworkGeoLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the city.
    member city : ::String, "city", required: true

    # **Required.**
    # The name of the country.
    member country : ::String, "country", required: true

    # **Required.**
    # The latitude information of the endpoint location.
    member latitude : ::Float64, "lat", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The longitude information of the endpoint location.
    member longitude : ::Float64, "lon", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Contains information about the elastic network interface of the EC2
  # instance.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of IPv6 addresses for the EC2 instance.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The ID of the network interface.
    member network_interface_id : ::String, "networkInterfaceId"

    # The private DNS name of the EC2 instance.
    member private_dns_name : ::String, "privateDnsName"

    # The private IP address of the EC2 instance.
    member private_ip_address : ::String, "privateIpAddress"

    # Other private IP address information of the EC2 instance.
    member private_ip_addresses : ::Array(AWS::GuardDuty::PrivateIpAddressDetails), "privateIpAddresses"

    # The public DNS name of the EC2 instance.
    member public_dns_name : ::String, "publicDnsName"

    # The public IP address of the EC2 instance.
    member public_ip : ::String, "publicIp"

    # The security groups associated with the EC2 instance.
    member security_groups : ::Array(AWS::GuardDuty::SecurityGroup), "securityGroups"

    # The subnet ID of the EC2 instance.
    member subnet_id : ::String, "subnetId"

    # The VPC ID of the EC2 instance.
    member vpc_id : ::String, "vpcId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ipv6_addresses="
      @ipv6_addresses.inspect(io)
      io << ", network_interface_id="
      @network_interface_id.inspect(io)
      io << ", private_dns_name="
      @private_dns_name.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ", private_ip_addresses="
      io << "[REDACTED]"
      io << ", public_dns_name="
      @public_dns_name.inspect(io)
      io << ", public_ip="
      @public_ip.inspect(io)
      io << ", security_groups="
      @security_groups.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ", vpc_id="
      @vpc_id.inspect(io)
      io << ">"
    end
  end

  # Contains information about the ports that network activity involved. A
  # port value can be a single port, a range such as `51000-51010`, or a
  # comma-separated list such as `443,8080`.
  class NetworkPorts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port on the target of the activity.
    member target_port : ::String, "targetPort"

    # The port on the remote host.
    member remote_port : ::String, "remotePort"

    # The port of the DNS resolver.
    member resolver_port : ::String, "resolverPort"

    # The ports that the activity involved.
    member ports : ::String, "ports"

    # The ports that the activity used.
    member ports_used : ::String, "portsUsed"

    # The number of ports that the activity involved.
    member port_count : ::Int64, "portCount"

    define_shape_methods
  end

  # Contains the amount of data that network activity transferred.
  class NetworkTraffic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of bytes sent.
    member bytes_sent : ::Int64, "bytesSent"

    # The number of bytes received.
    member bytes_received : ::Int64, "bytesReceived"

    define_shape_methods
  end

  # Contains a fact that GuardDuty noted about your environment during an
  # investigation, such as the affected resource, the activity on that
  # resource, or your detection coverage. The record contains at most one of
  # the payload members, the one that matches `ObservationType`.
  # `Indicators` can accompany any observation type.
  class ObservationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The kind of observation. The value identifies the payload member that
    # can be set: `FINDING_DETAIL` (`FindingDetail`), `RESOURCE`
    # (`Resource`), `NETWORK_ACTIVITY` (`NetworkActivity`),
    # `RDS_LOGIN_ACTIVITY` (`RdsLoginActivity`), `S3_ACTIVITY`
    # (`S3Activity`), `KUBERNETES_ACTIVITY` (`KubernetesActivity`),
    # `MALWARE_SCAN` (`MalwareScan`), `RELATED_FINDINGS`
    # (`RelatedFindings`), `DETECTION_COVERAGE` (`DetectionCoverage`),
    # `ACCOUNT_OVERVIEW` (`AccountOverview`), `RECOMMENDATION`
    # (`Recommendations`), `RUNTIME_SIGNALS` (`RuntimeSignals`),
    # `DISTRIBUTION` (`Distribution`), and `REPRESENTATIVE_RESOURCE`
    # (`RepresentativeResources`).
    member observation_type : (AWS::GuardDuty::ObservationType | ::String), "observationType", converter: AWS::GuardDuty::Converters::ObservationType, required: true

    # Details about a GuardDuty finding. Set when `ObservationType` is
    # `FINDING_DETAIL`.
    member finding_detail : AWS::GuardDuty::FindingDetail, "findingDetail"

    # Details about an affected resource. Set when `ObservationType` is
    # `RESOURCE`.
    member resource : AWS::GuardDuty::InvestigationResource, "resource"

    # Details about network activity. Set when `ObservationType` is
    # `NETWORK_ACTIVITY`.
    member network_activity : AWS::GuardDuty::NetworkActivity, "networkActivity"

    # Details about login activity on an Amazon RDS database. Set when
    # `ObservationType` is `RDS_LOGIN_ACTIVITY`.
    member rds_login_activity : AWS::GuardDuty::RdsLoginActivity, "rdsLoginActivity"

    # Details about Amazon S3 activity. Set when `ObservationType` is
    # `S3_ACTIVITY`.
    member s3_activity : AWS::GuardDuty::S3Activity, "s3Activity"

    # Details about Kubernetes activity. Set when `ObservationType` is
    # `KUBERNETES_ACTIVITY`.
    member kubernetes_activity : AWS::GuardDuty::KubernetesActivity, "kubernetesActivity"

    # Details about a malware scan. Set when `ObservationType` is
    # `MALWARE_SCAN`.
    member malware_scan : AWS::GuardDuty::InvestigationMalwareScan, "malwareScan"

    # Details about findings that are related to the investigated activity.
    # Set when `ObservationType` is `RELATED_FINDINGS`.
    member related_findings : AWS::GuardDuty::RelatedFindings, "relatedFindings"

    # Details about your detection coverage. Set when `ObservationType` is
    # `DETECTION_COVERAGE`.
    member detection_coverage : AWS::GuardDuty::DetectionCoverage, "detectionCoverage"

    # Overview information about an account. Set when `ObservationType` is
    # `ACCOUNT_OVERVIEW`.
    member account_overview : AWS::GuardDuty::AccountOverview, "accountOverview"

    # Recommended actions. Set when `ObservationType` is `RECOMMENDATION`.
    member recommendations : ::Array(AWS::GuardDuty::Recommendation), "recommendations"

    # A summary of runtime signals. Set when `ObservationType` is
    # `RUNTIME_SIGNALS`.
    member runtime_signals : AWS::GuardDuty::RuntimeSignals, "runtimeSignals"

    # A breakdown of findings along one dimension. Set when
    # `ObservationType` is `DISTRIBUTION`.
    member distribution : AWS::GuardDuty::Distribution, "distribution"

    # Representative findings for the affected resources, one finding for
    # each resource. Set when `ObservationType` is
    # `REPRESENTATIVE_RESOURCE`.
    member representative_resources : ::Array(AWS::GuardDuty::RepresentativeFinding), "representativeResources"

    # The threat indicators associated with the observation, such as an IP
    # address, a domain, or a file hash.
    member indicators : ::Array(AWS::GuardDuty::InvestigationIndicator), "indicators"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " observation_type="
      @observation_type.inspect(io)
      io << ", finding_detail="
      @finding_detail.inspect(io)
      io << ", resource="
      io << "[REDACTED]"
      io << ", network_activity="
      @network_activity.inspect(io)
      io << ", rds_login_activity="
      @rds_login_activity.inspect(io)
      io << ", s3_activity="
      @s3_activity.inspect(io)
      io << ", kubernetes_activity="
      @kubernetes_activity.inspect(io)
      io << ", malware_scan="
      @malware_scan.inspect(io)
      io << ", related_findings="
      @related_findings.inspect(io)
      io << ", detection_coverage="
      @detection_coverage.inspect(io)
      io << ", account_overview="
      @account_overview.inspect(io)
      io << ", recommendations="
      @recommendations.inspect(io)
      io << ", runtime_signals="
      @runtime_signals.inspect(io)
      io << ", distribution="
      @distribution.inspect(io)
      io << ", representative_resources="
      @representative_resources.inspect(io)
      io << ", indicators="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ObservationType, ObservationType,
    {FindingDetail, "FINDING_DETAIL", ""},
    {Resource, "RESOURCE", ""},
    {NetworkActivity, "NETWORK_ACTIVITY", ""},
    {RdsLoginActivity, "RDS_LOGIN_ACTIVITY", ""},
    {S3Activity, "S3_ACTIVITY", ""},
    {KubernetesActivity, "KUBERNETES_ACTIVITY", ""},
    {MalwareScan, "MALWARE_SCAN", ""},
    {RelatedFindings, "RELATED_FINDINGS", ""},
    {DetectionCoverage, "DETECTION_COVERAGE", ""},
    {AccountOverview, "ACCOUNT_OVERVIEW", ""},
    {Recommendation, "RECOMMENDATION", ""},
    {RuntimeSignals, "RUNTIME_SIGNALS", ""},
    {Distribution, "DISTRIBUTION", ""},
    {RepresentativeResource, "REPRESENTATIVE_RESOURCE", ""},
  )

  # Contains information about the observed behavior.
  class Observations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text that was unusual.
    member text : ::Array(::String), "text"

    # The numeric values that were unusual.
    member number : ::Array(::Int64), "number"

    define_shape_methods
  end

  # Contains information about a finding type that GuardDuty observed.
  class ObservedFindingType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type.
    member finding_type : ::String, "findingType"

    # The number of findings of this type.
    member count : ::Int64, "count"

    # The highest severity score among the findings of this type, from 0 to
    # 10.
    member severity_max : ::Float64, "severityMax", converter: AWS::JSON::Float64Converter

    # The resources that the findings of this type share with the
    # investigated activity.
    member shared_resources : ::Array(AWS::GuardDuty::SharedResource), "sharedResources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::OrderBy, OrderBy,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::OrgFeature, OrgFeature,
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {RuntimeMonitoring, "RUNTIME_MONITORING", ""},
    {AiProtection, "AI_PROTECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::OrgFeatureAdditionalConfiguration, OrgFeatureAdditionalConfiguration,
    {EksAddonManagement, "EKS_ADDON_MANAGEMENT", ""},
    {EcsFargateAgentManagement, "ECS_FARGATE_AGENT_MANAGEMENT", ""},
    {Ec2AgentManagement, "EC2_AGENT_MANAGEMENT", ""},
    {RdsDataRisk, "RDS_DATA_RISK", "RDS Data Activity Monitoring, which monitors data activity on supported\nAmazon RDS database engines to detect potentially unauthorized access to\nyour data."},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::OrgFeatureStatus, OrgFeatureStatus,
    {New, "NEW", ""},
    {None, "NONE", ""},
    {All, "ALL", ""},
  )

  # Contains information about the ISP organization of the remote IP
  # address.
  class Organization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Autonomous System Number (ASN) of the internet provider of the
    # remote IP address.
    member asn : ::String, "asn"

    # The organization that registered this ASN.
    member asn_org : ::String, "asnOrg"

    # The ISP information for the internet provider.
    member isp : ::String, "isp"

    # The name of the internet provider.
    member org : ::String, "org"

    define_shape_methods
  end

  # A list of additional configurations which will be configured for the
  # organization.
  #
  # Additional configuration applies to only GuardDuty Runtime Monitoring
  # protection plan.
  class OrganizationAdditionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the additional configuration that will be configured for
    # the organization. These values are applicable to only Runtime
    # Monitoring protection plan.
    member name : (AWS::GuardDuty::OrgFeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeatureAdditionalConfiguration

    # The status of the additional configuration that will be configured for
    # the organization. Use one of the following values to configure the
    # feature status for the entire organization:
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have the additional configuration enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have the
    #   additional configuration enabled automatically. This includes `NEW`
    #   accounts that join the organization and accounts that may have been
    #   suspended or removed from the organization in GuardDuty. It may take
    #   up to 24 hours to update the configuration for all the member
    #   accounts.
    # - `NONE`: Indicates that the additional configuration will not be
    #   automatically enabled for any account in the organization. The
    #   administrator must manage the additional configuration for each
    #   account individually.
    member auto_enable : (AWS::GuardDuty::OrgFeatureStatus | ::String), "autoEnable", converter: AWS::GuardDuty::Converters::OrgFeatureStatus

    define_shape_methods
  end

  # A list of additional configuration which will be configured for the
  # organization.
  class OrganizationAdditionalConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the additional configuration that is configured for the
    # member accounts within the organization. These values are applicable
    # to only Runtime Monitoring protection plan.
    member name : (AWS::GuardDuty::OrgFeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeatureAdditionalConfiguration

    # Describes the status of the additional configuration that is
    # configured for the member accounts within the organization. One of the
    # following values is the status for the entire organization:
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have the additional configuration enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have the
    #   additional configuration enabled automatically. This includes `NEW`
    #   accounts that join the organization and accounts that may have been
    #   suspended or removed from the organization in GuardDuty. It may take
    #   up to 24 hours to update the configuration for all the member
    #   accounts.
    # - `NONE`: Indicates that the additional configuration will not be
    #   automatically enabled for any account in the organization. The
    #   administrator must manage the additional configuration for each
    #   account individually.
    member auto_enable : (AWS::GuardDuty::OrgFeatureStatus | ::String), "autoEnable", converter: AWS::GuardDuty::Converters::OrgFeatureStatus

    define_shape_methods
  end

  # Contains an analysis of the findings across an organization.
  class OrganizationAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the findings across the organization.
    member findings_summary : AWS::GuardDuty::OrganizationFindingsSummary, "findingsSummary"

    # The accounts in the organization that have findings, with the number
    # of findings in each.
    member account_breakdown : ::Array(AWS::GuardDuty::AccountSummary), "accountBreakdown"

    define_shape_methods
  end

  # An object that contains information on which data sources will be
  # configured to be automatically enabled for new members within the
  # organization.
  class OrganizationDataSourceConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes whether S3 data event logs are enabled for new members of
    # the organization.
    member s3_logs : AWS::GuardDuty::OrganizationS3LogsConfiguration, "s3Logs"

    # Describes the configuration of Kubernetes data sources for new members
    # of the organization.
    member kubernetes : AWS::GuardDuty::OrganizationKubernetesConfiguration, "kubernetes"

    # Describes the configuration of Malware Protection for new members of
    # the organization.
    member malware_protection : AWS::GuardDuty::OrganizationMalwareProtectionConfiguration, "malwareProtection"

    define_shape_methods
  end

  # An object that contains information on which data sources are
  # automatically enabled for new members within the organization.
  class OrganizationDataSourceConfigurationsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes whether S3 data event logs are enabled as a data source.
    member s3_logs : AWS::GuardDuty::OrganizationS3LogsConfigurationResult, "s3Logs", required: true

    # Describes the configuration of Kubernetes data sources.
    member kubernetes : AWS::GuardDuty::OrganizationKubernetesConfigurationResult, "kubernetes"

    # Describes the configuration of Malware Protection data source for an
    # organization.
    member malware_protection : AWS::GuardDuty::OrganizationMalwareProtectionConfigurationResult, "malwareProtection"

    define_shape_methods
  end

  # Information about GuardDuty coverage statistics for members in your
  # Amazon Web Services organization.
  class OrganizationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which the organization statistics was last updated.
    # This is in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Information about the GuardDuty coverage statistics for members in
    # your Amazon Web Services organization.
    member organization_statistics : AWS::GuardDuty::OrganizationStatistics, "organizationStatistics"

    define_shape_methods
  end

  # Organization-wide EBS volumes scan configuration.
  class OrganizationEbsVolumes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether scanning EBS volumes should be auto-enabled for new members
    # joining the organization.
    member auto_enable : ::Bool, "autoEnable"

    define_shape_methods
  end

  # An object that contains information on the status of whether EBS volumes
  # scanning will be enabled as a data source for an organization.
  class OrganizationEbsVolumesResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains the status of whether scanning EBS volumes
    # should be auto-enabled for new members joining the organization.
    member auto_enable : ::Bool, "autoEnable"

    define_shape_methods
  end

  # A list of features which will be configured for the organization.
  class OrganizationFeatureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the feature that will be configured for the organization.
    member name : (AWS::GuardDuty::OrgFeature | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeature

    # Describes the status of the feature that is configured for the member
    # accounts within the organization. One of the following values is the
    # status for the entire organization:
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have the feature enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have the
    #   feature enabled automatically. This includes `NEW` accounts that
    #   join the organization and accounts that may have been suspended or
    #   removed from the organization in GuardDuty. It may take up to 24
    #   hours to update the configuration for all the member accounts.
    # - `NONE`: Indicates that the feature will not be automatically enabled
    #   for any account in the organization. The administrator must manage
    #   the feature for each account individually.
    member auto_enable : (AWS::GuardDuty::OrgFeatureStatus | ::String), "autoEnable", converter: AWS::GuardDuty::Converters::OrgFeatureStatus

    # The additional information that will be configured for the
    # organization.
    member additional_configuration : ::Array(AWS::GuardDuty::OrganizationAdditionalConfiguration), "additionalConfiguration"

    define_shape_methods
  end

  # A list of features which will be configured for the organization.
  class OrganizationFeatureConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the feature that is configured for the member accounts
    # within the organization.
    member name : (AWS::GuardDuty::OrgFeature | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeature

    # Describes the status of the feature that is configured for the member
    # accounts within the organization.
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have the feature enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have the
    #   feature enabled automatically. This includes `NEW` accounts that
    #   join the organization and accounts that may have been suspended or
    #   removed from the organization in GuardDuty.
    # - `NONE`: Indicates that the feature will not be automatically enabled
    #   for any account in the organization. In this case, each account will
    #   be managed individually by the administrator.
    member auto_enable : (AWS::GuardDuty::OrgFeatureStatus | ::String), "autoEnable", converter: AWS::GuardDuty::Converters::OrgFeatureStatus

    # The additional configuration that is configured for the member
    # accounts within the organization.
    member additional_configuration : ::Array(AWS::GuardDuty::OrganizationAdditionalConfigurationResult), "additionalConfiguration"

    define_shape_methods
  end

  # Information about the number of accounts that have enabled a specific
  # feature.
  class OrganizationFeatureStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the feature.
    member name : (AWS::GuardDuty::OrgFeature | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeature

    # Total number of accounts that have enabled a specific feature.
    member enabled_accounts_count : ::Int32, "enabledAccountsCount"

    # Name of the additional configuration.
    member additional_configuration : ::Array(AWS::GuardDuty::OrganizationFeatureStatisticsAdditionalConfiguration), "additionalConfiguration"

    define_shape_methods
  end

  # Information about the coverage statistic for the additional
  # configuration of the feature.
  class OrganizationFeatureStatisticsAdditionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the additional configuration within a feature.
    member name : (AWS::GuardDuty::OrgFeatureAdditionalConfiguration | ::String), "name", converter: AWS::GuardDuty::Converters::OrgFeatureAdditionalConfiguration

    # Total number of accounts that have enabled the additional
    # configuration.
    member enabled_accounts_count : ::Int32, "enabledAccountsCount"

    define_shape_methods
  end

  # Contains a summary of findings across an organization.
  class OrganizationFindingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings across the organization.
    member total_findings : ::Int32, "totalFindings"

    # The number of findings at each severity level across the organization.
    member severity_breakdown : AWS::GuardDuty::SeverityBreakdown, "severityBreakdown"

    # The finding types that have the most findings, with counts.
    member top_finding_types : ::Array(AWS::GuardDuty::FindingTypeCount), "topFindingTypes"

    # The number of findings in each time window.
    member by_time_window : ::Array(AWS::GuardDuty::TimeWindowGroup), "byTimeWindow"

    # The total number of accounts in the organization.
    member total_account_count : ::Int32, "totalAccountCount"

    # The number of accounts that have findings.
    member affected_account_count : ::Int32, "affectedAccountCount"

    define_shape_methods
  end

  # Organization-wide Kubernetes audit logs configuration.
  class OrganizationKubernetesAuditLogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value that contains information on whether Kubernetes audit logs
    # should be enabled automatically as a data source for the organization.
    member auto_enable : ::Bool, "autoEnable", required: true

    define_shape_methods
  end

  # The current configuration of Kubernetes audit logs as a data source for
  # the organization.
  class OrganizationKubernetesAuditLogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether Kubernetes audit logs data source should be auto-enabled for
    # new members joining the organization.
    member auto_enable : ::Bool, "autoEnable", required: true

    define_shape_methods
  end

  # Organization-wide Kubernetes data sources configurations.
  class OrganizationKubernetesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether Kubernetes audit logs data source should be auto-enabled for
    # new members joining the organization.
    member audit_logs : AWS::GuardDuty::OrganizationKubernetesAuditLogsConfiguration, "auditLogs", required: true

    define_shape_methods
  end

  # The current configuration of all Kubernetes data sources for the
  # organization.
  class OrganizationKubernetesConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current configuration of Kubernetes audit logs as a data source
    # for the organization.
    member audit_logs : AWS::GuardDuty::OrganizationKubernetesAuditLogsConfigurationResult, "auditLogs", required: true

    define_shape_methods
  end

  # Organization-wide Malware Protection configurations.
  class OrganizationMalwareProtectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether Malware Protection for EC2 instances with findings should be
    # auto-enabled for new members joining the organization.
    member scan_ec2_instance_with_findings : AWS::GuardDuty::OrganizationScanEc2InstanceWithFindings, "scanEc2InstanceWithFindings"

    define_shape_methods
  end

  # An object that contains information on the status of all Malware
  # Protection data source for an organization.
  class OrganizationMalwareProtectionConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration for scanning EC2 instances with findings
    # for an organization.
    member scan_ec2_instance_with_findings : AWS::GuardDuty::OrganizationScanEc2InstanceWithFindingsResult, "scanEc2InstanceWithFindings"

    define_shape_methods
  end

  # Describes whether S3 data event logs will be automatically enabled for
  # new members of the organization.
  class OrganizationS3LogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value that contains information on whether S3 data event logs will
    # be enabled automatically as a data source for the organization.
    member auto_enable : ::Bool, "autoEnable", required: true

    define_shape_methods
  end

  # The current configuration of S3 data event logs as a data source for the
  # organization.
  class OrganizationS3LogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that describes whether S3 data event logs are automatically
    # enabled for new members of the organization.
    member auto_enable : ::Bool, "autoEnable", required: true

    define_shape_methods
  end

  # Organization-wide EC2 instances with findings scan configuration.
  class OrganizationScanEc2InstanceWithFindings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether scanning EBS volumes should be auto-enabled for new members
    # joining the organization.
    member ebs_volumes : AWS::GuardDuty::OrganizationEbsVolumes, "ebsVolumes"

    define_shape_methods
  end

  # An object that contains information on the status of scanning EC2
  # instances with findings for an organization.
  class OrganizationScanEc2InstanceWithFindingsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration for scanning EBS volumes for an
    # organization.
    member ebs_volumes : AWS::GuardDuty::OrganizationEbsVolumesResult, "ebsVolumes"

    define_shape_methods
  end

  # Information about the coverage statistics of the features for the entire
  # Amazon Web Services organization.
  #
  # When you create a new Amazon Web Services organization, it might take up
  # to 24 hours to generate the statistics summary for this organization.
  class OrganizationStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total number of accounts in your Amazon Web Services organization.
    member total_accounts_count : ::Int32, "totalAccountsCount"

    # Total number of accounts in your Amazon Web Services organization that
    # are associated with GuardDuty.
    member member_accounts_count : ::Int32, "memberAccountsCount"

    # Total number of active accounts in your Amazon Web Services
    # organization that are associated with GuardDuty.
    member active_accounts_count : ::Int32, "activeAccountsCount"

    # Total number of accounts that have enabled GuardDuty.
    member enabled_accounts_count : ::Int32, "enabledAccountsCount"

    # Retrieves the coverage statistics for each feature.
    member count_by_feature : ::Array(AWS::GuardDuty::OrganizationFeatureStatistics), "countByFeature"

    define_shape_methods
  end

  # Contains information on the owner of the bucket.
  class Owner
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The canonical user ID of the bucket owner. For information about
    # locating your canonical user ID see [Finding Your Account Canonical
    # User
    # ID.](https://docs.aws.amazon.com/general/latest/gr/acct-identifiers.html#FindingCanonicalId)
    member id : ::String, "id"

    define_shape_methods
  end

  # Contains information about how permissions are configured for the S3
  # bucket.
  class PermissionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the bucket level permissions for the S3
    # bucket.
    member bucket_level_permissions : AWS::GuardDuty::BucketLevelPermissions, "bucketLevelPermissions"

    # Contains information about the account level permissions on the S3
    # bucket.
    member account_level_permissions : AWS::GuardDuty::AccountLevelPermissions, "accountLevelPermissions"

    define_shape_methods
  end

  # Contains information about the PORT_PROBE action described in the
  # finding.
  class PortProbeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether EC2 blocked the port probe to the instance, such as
    # with an ACL.
    member blocked : ::Bool, "blocked"

    # A list of objects related to port probe details.
    member port_probe_details : ::Array(AWS::GuardDuty::PortProbeDetail), "portProbeDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blocked="
      @blocked.inspect(io)
      io << ", port_probe_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the port probe details.
  class PortProbeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The local port information of the connection.
    member local_port_details : AWS::GuardDuty::LocalPortDetails, "localPortDetails"

    # The local IP information of the connection.
    member local_ip_details : AWS::GuardDuty::LocalIpDetails, "localIpDetails"

    # The remote IP information of the connection.
    member remote_ip_details : AWS::GuardDuty::RemoteIpDetails, "remoteIpDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " local_port_details="
      @local_port_details.inspect(io)
      io << ", local_ip_details="
      io << "[REDACTED]"
      io << ", remote_ip_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains other private IP address information of the EC2 instance.
  class PrivateIpAddressDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The private DNS name of the EC2 instance.
    member private_dns_name : ::String, "privateDnsName"

    # The private IP address of the EC2 instance.
    member private_ip_address : ::String, "privateIpAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_dns_name="
      @private_dns_name.inspect(io)
      io << ", private_ip_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a process in a process lineage. `ParentUuid`
  # links each process to its parent process.
  class Process
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the process.
    member uuid : ::String, "uuid", required: true

    # The name of the process.
    member name : ::String, "name"

    # The path of the process executable.
    member path : ::String, "path"

    # The unique identifier of the parent process. Not set for the root
    # process.
    member parent_uuid : ::String, "parentUuid"

    # The findings associated with this process.
    member findings : ::Array(AWS::GuardDuty::FindingReference), "findings"

    define_shape_methods
  end

  # Information about the observed process.
  class ProcessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the process.
    member name : ::String, "name"

    # The absolute path of the process executable file.
    member executable_path : ::String, "executablePath"

    # The `SHA256` hash of the process executable.
    member executable_sha256 : ::String, "executableSha256"

    # The ID of the child process.
    member namespace_pid : ::Int32, "namespacePid"

    # The present working directory of the process.
    member pwd : ::String, "pwd"

    # The ID of the process.
    member pid : ::Int32, "pid"

    # The time when the process started. This is in UTC format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique ID assigned to the process by GuardDuty.
    member uuid : ::String, "uuid"

    # The unique ID of the parent process. This ID is assigned to the parent
    # process by GuardDuty.
    member parent_uuid : ::String, "parentUuid"

    # The user that executed the process.
    member user : ::String, "user"

    # The unique ID of the user that executed the process.
    member user_id : ::Int32, "userId"

    # The effective user ID of the user that executed the process.
    member euid : ::Int32, "euid"

    # Information about the process's lineage.
    member lineage : ::Array(AWS::GuardDuty::LineageObject), "lineage"

    define_shape_methods
  end

  # Contains information about the product that produced an investigation.
  class Product
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the product.
    member name : ::String, "name", required: true

    # The specific feature within the product that produced the
    # investigation.
    member feature : ::String, "feature"

    define_shape_methods
  end

  # Contains information about the product code for the EC2 instance.
  class ProductCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The product code information.
    member code : ::String, "productCodeId"

    # The product code type.
    member product_type : ::String, "productCodeType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ProfileSubtype, ProfileSubtype,
    {Frequent, "FREQUENT", ""},
    {Infrequent, "INFREQUENT", ""},
    {Unseen, "UNSEEN", ""},
    {Rare, "RARE", ""},
    {Count, "COUNT", ""},
    {Average, "AVERAGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ProfileType, ProfileType,
    {Frequency, "FREQUENCY", ""},
    {Volume, "VOLUME", ""},
  )

  # Contains information about the status of a protection plan.
  class ProtectionPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the protection plan. Possible values are `CLOUD_TRAIL`,
    # `DNS_LOGS`, `FLOW_LOGS`, `S3_DATA_EVENTS`, `EKS_AUDIT_LOGS`,
    # `EBS_MALWARE_PROTECTION`, `RDS_LOGIN_EVENTS`,
    # `EKS_RUNTIME_MONITORING`, `EKS_ADDON_MANAGEMENT`,
    # `LAMBDA_NETWORK_LOGS`, `RUNTIME_MONITORING`,
    # `ECS_FARGATE_AGENT_MANAGEMENT`, and `EC2_AGENT_MANAGEMENT`.
    member name : (AWS::GuardDuty::InvestigationDetectorFeature | ::String), "name", converter: AWS::GuardDuty::Converters::InvestigationDetectorFeature

    # The status of the protection plan. Possible values are `ENABLED` and
    # `DISABLED`.
    member status : (AWS::GuardDuty::FeatureStatus | ::String), "status", converter: AWS::GuardDuty::Converters::FeatureStatus

    define_shape_methods
  end

  # Describes the public access policies that apply to the S3 bucket.
  class PublicAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about how permissions are configured for the S3
    # bucket.
    member permission_configuration : AWS::GuardDuty::PermissionConfiguration, "permissionConfiguration"

    # Describes the effective permission on this bucket after factoring all
    # attached policies.
    member effective_permission : ::String, "effectivePermission"

    define_shape_methods
  end

  # Describes public access policies that apply to the Amazon S3 bucket.
  #
  # For information about each of the following settings, see [Blocking
  # public access to your Amazon S3
  # storage](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)
  # in the *Amazon S3 User Guide*.
  class PublicAccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether or not there is a setting that allows public access
    # to the Amazon S3 buckets through access control lists (ACLs).
    member public_acl_access : (AWS::GuardDuty::PublicAccessStatus | ::String), "publicAclAccess", converter: AWS::GuardDuty::Converters::PublicAccessStatus

    # Indicates whether or not there is a setting that allows public access
    # to the Amazon S3 bucket policy.
    member public_policy_access : (AWS::GuardDuty::PublicAccessStatus | ::String), "publicPolicyAccess", converter: AWS::GuardDuty::Converters::PublicAccessStatus

    # Indicates whether or not there is a setting that ignores all public
    # access control lists (ACLs) on the Amazon S3 bucket and the objects
    # that it contains.
    member public_acl_ignore_behavior : (AWS::GuardDuty::PublicAclIgnoreBehavior | ::String), "publicAclIgnoreBehavior", converter: AWS::GuardDuty::Converters::PublicAclIgnoreBehavior

    # Indicates whether or not there is a setting that restricts access to
    # the bucket with specified policies.
    member public_bucket_restrict_behavior : (AWS::GuardDuty::PublicBucketRestrictBehavior | ::String), "publicBucketRestrictBehavior", converter: AWS::GuardDuty::Converters::PublicBucketRestrictBehavior

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::PublicAccessStatus, PublicAccessStatus,
    {Blocked, "BLOCKED", ""},
    {Allowed, "ALLOWED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::PublicAclIgnoreBehavior, PublicAclIgnoreBehavior,
    {Ignored, "IGNORED", ""},
    {NotIgnored, "NOT_IGNORED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::PublicBucketRestrictBehavior, PublicBucketRestrictBehavior,
    {Restricted, "RESTRICTED", ""},
    {NotRestricted, "NOT_RESTRICTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::PublishingStatus, PublishingStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {Publishing, "PUBLISHING", ""},
    {UnableToPublishFixDestinationProperty, "UNABLE_TO_PUBLISH_FIX_DESTINATION_PROPERTY", ""},
    {Stopped, "STOPPED", ""},
  )

  # Contains the start and end of a time window.
  class QueryTimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which the time window starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the time window ends.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains details about an Amazon RDS database instance.
  class RdsDbInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the database instance.
    member db_instance_identifier : ::String, "dbInstanceIdentifier"

    # The identifier of the database cluster that contains the instance.
    member db_cluster_identifier : ::String, "dbClusterIdentifier"

    # The Amazon Resource Name (ARN) of the database instance.
    member db_instance_arn : ::String, "dbInstanceArn"

    # The unique resource ID of the database instance.
    member dbi_resource_id : ::String, "dbiResourceId"

    # The database engine of the instance.
    member engine : ::String, "engine"

    # The version of the database engine.
    member engine_version : ::String, "engineVersion"

    define_shape_methods
  end

  # Contains information about the resource type `RDSDBInstance` involved in
  # a GuardDuty finding.
  class RdsDbInstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier associated to the database instance that was involved
    # in the finding.
    member db_instance_identifier : ::String, "dbInstanceIdentifier"

    # The database engine of the database instance involved in the finding.
    member engine : ::String, "engine"

    # The version of the database engine that was involved in the finding.
    member engine_version : ::String, "engineVersion"

    # The identifier of the database cluster that contains the database
    # instance ID involved in the finding.
    member db_cluster_identifier : ::String, "dbClusterIdentifier"

    # The Amazon Resource Name (ARN) that identifies the database instance
    # involved in the finding.
    member db_instance_arn : ::String, "dbInstanceArn"

    # The unique ID of the database resource involved in the activity that
    # prompted GuardDuty to generate the finding.
    member dbi_resource_id : ::String, "dbiResourceId"

    # Information about the tag key-value pairs.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    define_shape_methods
  end

  # Contains details about the user that logged in to an Amazon RDS database
  # instance.
  class RdsDbUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name that was used to log in.
    member user : ::String, "user"

    # The name of the application that was used to log in.
    member application : ::String, "application"

    # The name of the database that the user logged in to.
    member database : ::String, "database"

    # The authentication method that the user used.
    member auth_method : ::String, "authMethod"

    # The version of Secure Sockets Layer (SSL) that the connection used.
    member ssl : ::String, "ssl"

    define_shape_methods
  end

  # Contains information about the user and authentication details for a
  # database instance involved in the finding.
  class RdsDbUserDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name used in the anomalous login attempt.
    member user : ::String, "user"

    # The application name used in the anomalous login attempt.
    member application : ::String, "application"

    # The name of the database instance involved in the anomalous login
    # attempt.
    member database : ::String, "database"

    # The version of the Secure Socket Layer (SSL) used for the network.
    member ssl : ::String, "ssl"

    # The authentication method used by the user involved in the finding.
    member auth_method : ::String, "authMethod"

    define_shape_methods
  end

  # Contains information about the resource type `RDSLimitlessDB` that is
  # involved in a GuardDuty finding.
  class RdsLimitlessDbDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name associated with the Limitless DB shard group.
    member db_shard_group_identifier : ::String, "dbShardGroupIdentifier"

    # The resource identifier of the DB shard group within the Limitless
    # Database.
    member db_shard_group_resource_id : ::String, "dbShardGroupResourceId"

    # The Amazon Resource Name (ARN) that identifies the DB shard group.
    member db_shard_group_arn : ::String, "dbShardGroupArn"

    # The database engine of the database instance involved in the finding.
    member engine : ::String, "engine"

    # The version of the database engine.
    member engine_version : ::String, "engineVersion"

    # The name of the database cluster that is a part of the Limitless
    # Database.
    member db_cluster_identifier : ::String, "dbClusterIdentifier"

    # Information about the tag key-value pair.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    define_shape_methods
  end

  # Contains details about login activity on an Amazon RDS database.
  class RdsLoginActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The outcome of the login attempts.
    member outcome : ::String, "outcome"

    # The rate of the login attempts.
    member rate : ::String, "rate"

    # An explanation of how the login activity deviates from normal
    # behavior.
    member anomaly_context : ::String, "anomalyContext"

    # The number of login attempts.
    member login_count : ::Int64, "loginCount"

    # The time range of the login activity.
    member activity_window : AWS::GuardDuty::ActivityWindow, "activityWindow"

    # Additional context about the login activity, such as geolocation
    # information.
    member enrichment : AWS::GuardDuty::Enrichment, "enrichment"

    define_shape_methods
  end

  # Indicates that a login attempt was made to the potentially compromised
  # database from a remote IP address.
  class RdsLoginAttemptAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member remote_ip_details : AWS::GuardDuty::RemoteIpDetails, "remoteIpDetails"

    # Indicates the login attributes used in the login attempt.
    member login_attributes : ::Array(AWS::GuardDuty::LoginAttribute), "LoginAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " remote_ip_details="
      io << "[REDACTED]"
      io << ", login_attributes="
      @login_attributes.inspect(io)
      io << ">"
    end
  end

  # Contains a recommended action.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short title for the recommendation.
    member title : ::String, "title"

    # The reason for the recommendation.
    member rationale : ::String, "rationale"

    # The category of the recommendation. Possible values are
    # `ENABLE_PROTECTION`, `FURTHER_INVESTIGATION`, `SUPPRESSION_RULE`,
    # `HARDENING`, and `MONITORING`.
    member category : (AWS::GuardDuty::RecommendationCategory | ::String), "category", converter: AWS::GuardDuty::Converters::RecommendationCategory

    # The priority of the recommendation. Possible values are `IMMEDIATE`,
    # `SHORT_TERM`, and `STRATEGIC`.
    member priority : (AWS::GuardDuty::ActionPriority | ::String), "priority", converter: AWS::GuardDuty::Converters::ActionPriority

    # CLI commands that you can run to carry out the recommendation.
    member cli_commands : ::Array(::String), "cliCommands"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::RecommendationCategory, RecommendationCategory,
    {EnableProtection, "ENABLE_PROTECTION", ""},
    {FurtherInvestigation, "FURTHER_INVESTIGATION", ""},
    {SuppressionRule, "SUPPRESSION_RULE", ""},
    {Hardening, "HARDENING", ""},
    {Monitoring, "MONITORING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::RecordType, RecordType,
    {Observation, "OBSERVATION", ""},
    {Analysis, "ANALYSIS", ""},
    {Update, "UPDATE", ""},
    {Fetch, "FETCH", ""},
    {Metadata, "METADATA", ""},
  )

  # Contains information about the recovery point configuration for scanning
  # backup data from Amazon Web Services Backup.
  class RecoveryPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Web Services Backup vault that contains the
    # name of the recovery point to be scanned.
    member backup_vault_name : ::String, "backupVaultName", required: true

    # Contains information about the time range within the continuous backup
    # in Amazon Web Services Backup to scan.
    member continuous_scan_details : AWS::GuardDuty::ContinuousScanDetails, "continuousScanDetails"

    define_shape_methods
  end

  # Contains details about the backup recovery point.
  class RecoveryPointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the recovery point.
    member recovery_point_arn : ::String, "recoveryPointArn"

    # The name of the backup vault containing the recovery point.
    member backup_vault_name : ::String, "backupVaultName"

    member continuous_scan_details : AWS::GuardDuty::ScanConfigurationContinuousScanDetails, "continuousScanDetails"

    define_shape_methods
  end

  # Contains information about findings that are related to the investigated
  # activity.
  class RelatedFindings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The findings that GuardDuty correlated with the investigated activity,
    # grouped by finding type.
    member correlated : ::Array(AWS::GuardDuty::CorrelatedFinding), "correlated"

    # Other finding types that GuardDuty observed, with counts. These
    # entries don't include finding IDs.
    member observed : ::Array(AWS::GuardDuty::ObservedFindingType), "observed"

    define_shape_methods
  end

  # Contains details about the remote Amazon Web Services account that made
  # the API call.
  class RemoteAccountDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID of the remote API caller.
    member account_id : ::String, "accountId"

    # Details on whether the Amazon Web Services account of the remote API
    # caller is related to your GuardDuty environment. If this value is
    # `True` the API caller is affiliated to your account in some way. If it
    # is `False` the API caller is from outside your environment.
    member affiliated : ::Bool, "affiliated"

    # If the remote account belongs to an Amazon Web Services service, this
    # field indicates which service the remote account belongs to.
    member aws_service_name : ::String, "awsServiceName"

    define_shape_methods
  end

  # Contains information about the remote IP address of the connection.
  class RemoteIpDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The city information of the remote IP address.
    member city : AWS::GuardDuty::City, "city"

    # The country code of the remote IP address.
    member country : AWS::GuardDuty::Country, "country"

    # The location information of the remote IP address.
    member geo_location : AWS::GuardDuty::GeoLocation, "geoLocation"

    # The IPv4 remote address of the connection.
    member ip_address_v4 : ::String, "ipAddressV4"

    # The IPv6 remote address of the connection.
    member ip_address_v6 : ::String, "ipAddressV6"

    # The ISP organization information of the remote IP address.
    member organization : AWS::GuardDuty::Organization, "organization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " city="
      @city.inspect(io)
      io << ", country="
      @country.inspect(io)
      io << ", geo_location="
      @geo_location.inspect(io)
      io << ", ip_address_v4="
      io << "[REDACTED]"
      io << ", ip_address_v6="
      io << "[REDACTED]"
      io << ", organization="
      @organization.inspect(io)
      io << ">"
    end
  end

  # Contains information about the remote port.
  class RemotePortDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The port number of the remote connection.
    member port : ::Int32, "port"

    # The port name of the remote connection.
    member port_name : ::String, "portName"

    define_shape_methods
  end

  # Contains a representative finding for an affected resource. GuardDuty
  # selects one finding for each affected resource, based on severity.
  class RepresentativeFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the affected resource.
    member resource_type : ::String, "resourceType"

    # The identifier of the affected resource.
    member identifier : ::String, "identifier"

    # The ID of the representative finding.
    member finding_id : ::String, "findingId"

    # The number of findings for the resource.
    member finding_count : ::Int64, "findingCount"

    # The assessed risk level of the resource. Possible values are `Info`,
    # `Low`, `Medium`, `High`, and `Critical`.
    member risk_level : (AWS::GuardDuty::RiskLevel | ::String), "riskLevel", converter: AWS::GuardDuty::Converters::RiskLevel

    # The reason for the assessed risk level.
    member risk_rationale : ::String, "riskRationale"

    define_shape_methods
  end

  # Contains reputation information about a threat indicator.
  class Reputation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reputation of the indicator at the time of the finding.
    member finding_time_disposition : ::String, "findingTimeDisposition"

    # The current reputation of the indicator.
    member current_disposition : ::String, "currentDisposition"

    # A comparison of the reputation at the time of the finding with the
    # current reputation.
    member reputation_comparison : ::String, "reputationComparison"

    define_shape_methods
  end

  # Contains information about the Amazon Web Services resource associated
  # with the activity that prompted GuardDuty to generate a finding.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM access key details (user information) of a user that engaged
    # in the activity that prompted GuardDuty to generate a finding.
    member access_key_details : AWS::GuardDuty::AccessKeyDetails, "accessKeyDetails"

    # Contains information on the S3 bucket.
    member s3_bucket_details : ::Array(AWS::GuardDuty::S3BucketDetail), "s3BucketDetails"

    # The information about the EC2 instance associated with the activity
    # that prompted GuardDuty to generate a finding.
    member instance_details : AWS::GuardDuty::InstanceDetails, "instanceDetails"

    # Details about the EKS cluster involved in a Kubernetes finding.
    member eks_cluster_details : AWS::GuardDuty::EksClusterDetails, "eksClusterDetails"

    # Details about the Kubernetes user and workload involved in a
    # Kubernetes finding.
    member kubernetes_details : AWS::GuardDuty::KubernetesDetails, "kubernetesDetails"

    # The type of Amazon Web Services resource.
    member resource_type : ::String, "resourceType"

    # Contains list of scanned and skipped EBS volumes with details.
    member ebs_volume_details : AWS::GuardDuty::EbsVolumeDetails, "ebsVolumeDetails"

    # Contains information about the details of the ECS Cluster.
    member ecs_cluster_details : AWS::GuardDuty::EcsClusterDetails, "ecsClusterDetails"

    member container_details : AWS::GuardDuty::Container, "containerDetails"

    # Contains information about the Lambda function that was involved in a
    # finding.
    member lambda_details : AWS::GuardDuty::LambdaDetails, "lambdaDetails"

    # Contains information about the database instance to which an anomalous
    # login attempt was made.
    member rds_db_instance_details : AWS::GuardDuty::RdsDbInstanceDetails, "rdsDbInstanceDetails"

    # Contains information about the RDS Limitless database that was
    # involved in a GuardDuty finding.
    member rds_limitless_db_details : AWS::GuardDuty::RdsLimitlessDbDetails, "rdsLimitlessDbDetails"

    # Contains information about the user details through which anomalous
    # login attempt was made.
    member rds_db_user_details : AWS::GuardDuty::RdsDbUserDetails, "rdsDbUserDetails"

    # Contains details about the EBS snapshot that was scanned.
    member ebs_snapshot_details : AWS::GuardDuty::EbsSnapshotDetails, "ebsSnapshotDetails"

    # Contains details about the EC2 image that was scanned.
    member ec2_image_details : AWS::GuardDuty::Ec2ImageDetails, "ec2ImageDetails"

    # Contains details about the backup recovery point that was scanned.
    member recovery_point_details : AWS::GuardDuty::RecoveryPointDetails, "recoveryPointDetails"

    # Contains information about the Bedrock guardrail that was involved in
    # a finding.
    member bedrock_guardrail_details : AWS::GuardDuty::BedrockGuardrailDetails, "bedrockGuardrailDetails"

    # Contains information about the AI models involved in a finding.
    member model_details : ::Array(AWS::GuardDuty::ModelDetail), "modelDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_details="
      @access_key_details.inspect(io)
      io << ", s3_bucket_details="
      @s3_bucket_details.inspect(io)
      io << ", instance_details="
      io << "[REDACTED]"
      io << ", eks_cluster_details="
      @eks_cluster_details.inspect(io)
      io << ", kubernetes_details="
      @kubernetes_details.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", ebs_volume_details="
      @ebs_volume_details.inspect(io)
      io << ", ecs_cluster_details="
      @ecs_cluster_details.inspect(io)
      io << ", container_details="
      @container_details.inspect(io)
      io << ", lambda_details="
      @lambda_details.inspect(io)
      io << ", rds_db_instance_details="
      @rds_db_instance_details.inspect(io)
      io << ", rds_limitless_db_details="
      @rds_limitless_db_details.inspect(io)
      io << ", rds_db_user_details="
      @rds_db_user_details.inspect(io)
      io << ", ebs_snapshot_details="
      @ebs_snapshot_details.inspect(io)
      io << ", ec2_image_details="
      @ec2_image_details.inspect(io)
      io << ", recovery_point_details="
      @recovery_point_details.inspect(io)
      io << ", bedrock_guardrail_details="
      @bedrock_guardrail_details.inspect(io)
      io << ", model_details="
      @model_details.inspect(io)
      io << ">"
    end
  end

  # Contains information about the Amazon Web Services resource that is
  # associated with the activity that prompted GuardDuty to generate a
  # finding.
  class ResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the Amazon S3 bucket.
    member s3_bucket : AWS::GuardDuty::S3Bucket, "s3Bucket"

    # Contains information about the Amazon EC2 instance.
    member ec2_instance : AWS::GuardDuty::Ec2Instance, "ec2Instance"

    # Contains information about the IAM access key details of a user that
    # involved in the GuardDuty finding.
    member access_key : AWS::GuardDuty::AccessKey, "accessKey"

    # Contains information about the elastic network interface of the Amazon
    # EC2 instance.
    member ec2_network_interface : AWS::GuardDuty::Ec2NetworkInterface, "ec2NetworkInterface"

    # Contains information about the Amazon S3 object.
    member s3_object : AWS::GuardDuty::S3Object, "s3Object"

    # Contains detailed information about the Amazon EKS cluster associated
    # with the activity that prompted GuardDuty to generate a finding.
    member eks_cluster : AWS::GuardDuty::EksCluster, "eksCluster"

    # Contains detailed information about the Kubernetes workload associated
    # with the activity that prompted GuardDuty to generate a finding.
    member kubernetes_workload : AWS::GuardDuty::KubernetesWorkload, "kubernetesWorkload"

    # Contains detailed information about the container associated with the
    # activity that prompted GuardDuty to generate a finding.
    member container : AWS::GuardDuty::ContainerFindingResource, "container"

    # Contains detailed information about the Amazon ECS cluster associated
    # with the activity that prompted GuardDuty to generate a finding.
    member ecs_cluster : AWS::GuardDuty::EcsCluster, "ecsCluster"

    # Contains detailed information about the Amazon ECS task associated
    # with the activity that prompted GuardDuty to generate a finding.
    member ecs_task : AWS::GuardDuty::EcsTask, "ecsTask"

    # Contains detailed information about the IAM instance profile
    # associated with the activity that prompted GuardDuty to generate a
    # finding.
    member iam_instance_profile : AWS::GuardDuty::IamInstanceProfileV2, "iamInstanceProfile"

    # Contains detailed information about the Auto Scaling Group associated
    # with the activity that prompted GuardDuty to generate a finding.
    member autoscaling_auto_scaling_group : AWS::GuardDuty::AutoscalingAutoScalingGroup, "autoscalingAutoScalingGroup"

    # Contains detailed information about the EC2 launch template associated
    # with the activity that prompted GuardDuty to generate a finding.
    member ec2_launch_template : AWS::GuardDuty::Ec2LaunchTemplate, "ec2LaunchTemplate"

    # Contains detailed information about the EC2 VPC associated with the
    # activity that prompted GuardDuty to generate a finding.
    member ec2_vpc : AWS::GuardDuty::Ec2Vpc, "ec2Vpc"

    # Contains detailed information about the EC2 Image associated with the
    # activity that prompted GuardDuty to generate a finding.
    member ec2_image : AWS::GuardDuty::Ec2Image, "ec2Image"

    # Contains detailed information about the CloudFormation stack
    # associated with the activity that prompted GuardDuty to generate a
    # finding.
    member cloudformation_stack : AWS::GuardDuty::CloudformationStack, "cloudformationStack"

    # Contains detailed information about the Amazon Bedrock guardrail
    # associated with the activity that prompted GuardDuty to generate a
    # finding.
    member bedrock_guardrail : AWS::GuardDuty::BedrockGuardrailResource, "bedrockGuardrail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_bucket="
      @s3_bucket.inspect(io)
      io << ", ec2_instance="
      @ec2_instance.inspect(io)
      io << ", access_key="
      @access_key.inspect(io)
      io << ", ec2_network_interface="
      io << "[REDACTED]"
      io << ", s3_object="
      @s3_object.inspect(io)
      io << ", eks_cluster="
      @eks_cluster.inspect(io)
      io << ", kubernetes_workload="
      @kubernetes_workload.inspect(io)
      io << ", container="
      @container.inspect(io)
      io << ", ecs_cluster="
      @ecs_cluster.inspect(io)
      io << ", ecs_task="
      @ecs_task.inspect(io)
      io << ", iam_instance_profile="
      @iam_instance_profile.inspect(io)
      io << ", autoscaling_auto_scaling_group="
      @autoscaling_auto_scaling_group.inspect(io)
      io << ", ec2_launch_template="
      @ec2_launch_template.inspect(io)
      io << ", ec2_vpc="
      @ec2_vpc.inspect(io)
      io << ", ec2_image="
      @ec2_image.inspect(io)
      io << ", cloudformation_stack="
      @cloudformation_stack.inspect(io)
      io << ", bedrock_guardrail="
      @bedrock_guardrail.inspect(io)
      io << ">"
    end
  end

  # Represents the resources that were scanned in the scan entry.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Instance ARN that was scanned in the scan entry.
    member instance_arn : ::String, "instanceArn"

    define_shape_methods
  end

  # Contains the number of findings for a resource.
  class ResourceDistribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name of the resource type, such as `Instance`.
    member resource_type : ::String, "resourceType"

    # The identifier of the resource.
    member identifier : ::String, "identifier"

    # The number of findings for the resource.
    member count : ::Int64, "count"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "message"

    # The error type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # The requested resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about each resource type associated with the
  # `groupedByResource` statistics.
  class ResourceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # The timestamp at which the statistics for this resource was last
    # generated.
    member last_generated_at : ::Time, "lastGeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # ID associated with each resource. The following list provides the
    # mapping of the resource type and resource ID.
    #
    # **Mapping of resource and resource ID**
    #
    # - AccessKey - `resource.accessKeyDetails.accessKeyId`
    # - Container - `resource.containerDetails.id`
    # - ECSCluster - `resource.ecsClusterDetails.name`
    # - EKSCluster - `resource.eksClusterDetails.name`
    # - Instance - `resource.instanceDetails.instanceId`
    # - KubernetesCluster -
    #   `resource.kubernetesDetails.kubernetesWorkloadDetails.name`
    # - Lambda - `resource.lambdaDetails.functionName`
    # - RDSDBInstance - `resource.rdsDbInstanceDetails.dbInstanceIdentifier`
    # - S3Bucket - `resource.s3BucketDetails.name`
    # - S3Object - `resource.s3BucketDetails.name`
    member resource_id : ::String, "resourceId"

    # The type of resource.
    member resource_type : ::String, "resourceType"

    # The total number of findings associated with this resource.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ResourceType, ResourceType,
    {Eks, "EKS", ""},
    {Ecs, "ECS", ""},
    {Ec2, "EC2", ""},
  )

  # Contains information about the Amazon Web Services resource that is
  # associated with the GuardDuty finding.
  class ResourceV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the resource.
    member uid : ::String, "uid", required: true

    # The name of the resource.
    member name : ::String, "name"

    # The Amazon Web Services account ID to which the resource belongs.
    member account_id : ::String, "accountId"

    # **Required.**
    # The type of the Amazon Web Services resource.
    member resource_type : (AWS::GuardDuty::FindingResourceType | ::String), "resourceType", converter: AWS::GuardDuty::Converters::FindingResourceType, required: true

    # The Amazon Web Services Region where the resource belongs.
    member region : ::String, "region"

    # The Amazon Web Services service of the resource.
    member service : ::String, "service"

    # The cloud partition within the Amazon Web Services Region to which the
    # resource belongs.
    member cloud_partition : ::String, "cloudPartition"

    # Contains information about the tags associated with the resource.
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    # Contains information about the Amazon Web Services resource associated
    # with the activity that prompted GuardDuty to generate a finding.
    member data : AWS::GuardDuty::ResourceData, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " uid="
      @uid.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", cloud_partition="
      @cloud_partition.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::RiskLevel, RiskLevel,
    {Info, "Info", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
    {Critical, "Critical", ""},
  )

  # Contains the detection logic for a custom detection rule.
  class RuleDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detection logic expression for the rule.
    member expression : ::String, "expression", required: true

    define_shape_methods
  end

  # Contains the full details of a custom detection rule, including its
  # detection logic.
  class RuleDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The display name of the rule.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the rule detects.
    member description : ::String, "description", required: true

    # **Required.**
    # The severity level assigned to findings generated by this rule.
    member severity : (AWS::GuardDuty::DetectionRuleSeverity | ::String), "severity", converter: AWS::GuardDuty::Converters::DetectionRuleSeverity, required: true

    # **Required.**
    # The data source that the rule analyzes.
    member data_source : (AWS::GuardDuty::DetectionRuleDataSource | ::String), "dataSource", converter: AWS::GuardDuty::Converters::DetectionRuleDataSource, required: true

    # **Required.**
    # The MITRE ATT&CK tactic associated with the rule.
    member tactic : ::String, "tactic", required: true

    # **Required.**
    # The MITRE ATT&CK technique associated with the rule.
    member technique : ::String, "technique", required: true

    # **Required.**
    # The Amazon Web Services service associated with the rule.
    member service : ::String, "service", required: true

    # **Required.**
    # The detection logic definition for the rule.
    member definition : AWS::GuardDuty::RuleDefinition, "definition", required: true

    # The language used for the detection logic expression.
    member language : (AWS::GuardDuty::RuleLanguage | ::String), "language", converter: AWS::GuardDuty::Converters::RuleLanguage

    # The schema version used by the rule definition.
    member schema : (AWS::GuardDuty::RuleSchema | ::String), "schema", converter: AWS::GuardDuty::Converters::RuleSchema

    # Runtime Monitoring-specific details for the rule, including the
    # platforms on which the rule can run and the minimum GuardDuty agent
    # version required on each.
    member runtime_monitoring_details : AWS::GuardDuty::DetectionRuleRuntimeMonitoringDetails, "runtimeMonitoringDetails"

    # **Required.**
    # The timestamp when the rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::RuleLanguage, RuleLanguage,
    {Sql, "SQL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::RuleSchema, RuleSchema,
    {CloudTrail, "CloudTrail", ""},
  )

  # Contains summary information about a custom detection rule.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The display name of the rule.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the rule detects.
    member description : ::String, "description", required: true

    # **Required.**
    # The severity level assigned to findings generated by this rule.
    member severity : (AWS::GuardDuty::DetectionRuleSeverity | ::String), "severity", converter: AWS::GuardDuty::Converters::DetectionRuleSeverity, required: true

    # **Required.**
    # The data source that the rule analyzes.
    member data_source : (AWS::GuardDuty::DetectionRuleDataSource | ::String), "dataSource", converter: AWS::GuardDuty::Converters::DetectionRuleDataSource, required: true

    # **Required.**
    # The MITRE ATT&CK tactic associated with the rule.
    member tactic : ::String, "tactic", required: true

    # **Required.**
    # The MITRE ATT&CK technique associated with the rule.
    member technique : ::String, "technique", required: true

    # **Required.**
    # The Amazon Web Services service associated with the rule.
    member service : ::String, "service", required: true

    # The language used for the detection logic expression.
    member language : (AWS::GuardDuty::RuleLanguage | ::String), "language", converter: AWS::GuardDuty::Converters::RuleLanguage

    # The schema version used by the rule definition.
    member schema : (AWS::GuardDuty::RuleSchema | ::String), "schema", converter: AWS::GuardDuty::Converters::RuleSchema

    # **Required.**
    # The timestamp when the rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp when the rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Additional information about the suspicious activity.
  class RuntimeContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the process that modified the current process. This
    # is available for multiple finding types.
    member modifying_process : AWS::GuardDuty::ProcessDetails, "modifyingProcess"

    # The timestamp at which the process modified the current process. The
    # timestamp is in UTC date string format.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The path to the script that was executed.
    member script_path : ::String, "scriptPath"

    # The path to the new library that was loaded.
    member library_path : ::String, "libraryPath"

    # The value of the LD_PRELOAD environment variable.
    member ld_preload_value : ::String, "ldPreloadValue"

    # The path to the docket socket that was accessed.
    member socket_path : ::String, "socketPath"

    # The path to the leveraged `runc` implementation.
    member runc_binary_path : ::String, "runcBinaryPath"

    # The path in the container that modified the release agent file.
    member release_agent_path : ::String, "releaseAgentPath"

    # The path on the host that is mounted by the container.
    member mount_source : ::String, "mountSource"

    # The path in the container that is mapped to the host directory.
    member mount_target : ::String, "mountTarget"

    # Represents the type of mounted fileSystem.
    member file_system_type : ::String, "fileSystemType"

    # Represents options that control the behavior of a runtime operation or
    # action. For example, a filesystem mount operation may contain a
    # read-only flag.
    member flags : ::Array(::String), "flags"

    # The name of the module loaded into the kernel.
    member module_name : ::String, "moduleName"

    # The path to the module loaded into the kernel.
    member module_file_path : ::String, "moduleFilePath"

    # The `SHA256` hash of the module.
    member module_sha256 : ::String, "moduleSha256"

    # The path to the modified shell history file.
    member shell_history_file_path : ::String, "shellHistoryFilePath"

    # Information about the process that had its memory overwritten by the
    # current process.
    member target_process : AWS::GuardDuty::ProcessDetails, "targetProcess"

    # Represents the communication protocol associated with the address. For
    # example, the address family `AF_INET` is used for IP version of 4
    # protocol.
    member address_family : ::String, "addressFamily"

    # Specifies a particular protocol within the address family. Usually
    # there is a single protocol in address families. For example, the
    # address family `AF_INET` only has the IP protocol.
    member iana_protocol_number : ::Int32, "ianaProtocolNumber"

    # Specifies the Region of a process's address space such as stack and
    # heap.
    member memory_regions : ::Array(::String), "memoryRegions"

    # Name of the potentially suspicious tool.
    member tool_name : ::String, "toolName"

    # Category that the tool belongs to. Some of the examples are Backdoor
    # Tool, Pentest Tool, Network Scanner, and Network Sniffer.
    member tool_category : ::String, "toolCategory"

    # Name of the security service that has been potentially disabled.
    member service_name : ::String, "serviceName"

    # Example of the command line involved in the suspicious activity.
    member command_line_example : ::String, "commandLineExample"

    # The suspicious file path for which the threat intelligence details
    # were found.
    member threat_file_path : ::String, "threatFilePath"

    # Represents the type of file operation that triggered the finding, such
    # as Write, Delete, Rename, Link, or Symlink.
    member file_operation : ::String, "fileOperation"

    # The path of the sensitive file that was modified. Modification
    # includes write, delete, rename, link, or symlink operations. This
    # field is indexed for filtering.
    member file_path : ::String, "filePath"

    # All file paths modified by the same process that triggered the
    # finding, up to a maximum of 25 paths.
    member related_file_paths : ::Array(::String), "relatedFilePaths"

    define_shape_methods
  end

  # Information about the process and any required context values for a
  # specific finding.
  class RuntimeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the observed process.
    member process : AWS::GuardDuty::ProcessDetails, "process"

    # Additional information about the suspicious activity.
    member context : AWS::GuardDuty::RuntimeContext, "context"

    define_shape_methods
  end

  # Contains a summary of runtime signals.
  class RuntimeSignals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The runtime signals, grouped by finding type.
    member signal_groups : ::Array(AWS::GuardDuty::SignalGroup), "signalGroups"

    # A key observation about the runtime signals.
    member key_observation : ::String, "keyObservation"

    define_shape_methods
  end

  # Contains details about Amazon S3 activity.
  class S3Activity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 API operation that was called.
    member api : ::String, "api"

    # The name of the affected bucket, or `account-wide` if the activity
    # isn't limited to one bucket.
    member affected_bucket : ::String, "affectedBucket"

    # Other Amazon S3 activity that is related to the observation.
    member other_s3_activity : ::String, "otherS3Activity"

    # Related activity on Amazon Web Services services other than Amazon S3.
    member non_s3_activity : ::String, "nonS3Activity"

    # An assessment of the session in which the activity occurred.
    member session_assessment : ::String, "sessionAssessment"

    # The number of events.
    member event_count : ::Int64, "eventCount"

    # The identity that performed the activity.
    member actor : AWS::GuardDuty::InvestigationActor, "actor"

    # The source address of the activity, or a description of the source.
    member source_ip : ::String, "sourceIp"

    # Additional context about the activity, such as geolocation
    # information.
    member enrichment : AWS::GuardDuty::Enrichment, "enrichment"

    # The time range of the activity.
    member activity_window : AWS::GuardDuty::ActivityWindow, "activityWindow"

    define_shape_methods
  end

  # Contains an analysis of Amazon S3 activity or exposure. The members that
  # can be set depend on `AnalysisType`: `S3_EXPOSURE` (`FindingSubtype`,
  # `EffectivePermission`, `BlockPublicAccessSettings`, and `Exposure`),
  # `S3_ACTOR_CONTEXT` (`UserAgent`, `UserAgentClassification`, `SourceIp`,
  # `IpReputation`, and `ActorAssessment`), and `S3_PEN_TEST` (`UserAgent`,
  # `S3ApiActivity`, `SourceContext`, and `AuthorizationAssessment`).
  class S3Analysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subtype of the finding.
    member finding_subtype : ::String, "findingSubtype"

    # The effective permission of the Amazon S3 resource.
    member effective_permission : ::String, "effectivePermission"

    # A description of the Amazon S3 Block Public Access settings.
    member block_public_access_settings : ::String, "blockPublicAccessSettings"

    # An assessment of the exposure of the Amazon S3 resource.
    member exposure : ::String, "exposure"

    # The user agent of the caller.
    member user_agent : ::String, "userAgent"

    # The classification of the user agent.
    member user_agent_classification : ::String, "userAgentClassification"

    # The source address of the activity, or a description of the source.
    member source_ip : ::String, "sourceIp"

    # The reputation of the source IP address.
    member ip_reputation : ::String, "ipReputation"

    # An assessment of the identity that performed the activity.
    member actor_assessment : ::String, "actorAssessment"

    # A description of the Amazon S3 API activity.
    member s3_api_activity : ::String, "s3ApiActivity"

    # Context about the source of the activity.
    member source_context : ::String, "sourceContext"

    # An assessment of whether the activity was authorized.
    member authorization_assessment : ::String, "authorizationAssessment"

    define_shape_methods
  end

  # Contains information about the Amazon S3 bucket policies and encryption.
  class S3Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The owner ID of the associated S3Amazon S3bucket.
    member owner_id : ::String, "ownerId"

    # The timestamp at which the Amazon S3 bucket was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of encryption used for the Amazon S3 buckets and its objects.
    # For more information, see [Protecting data with server-side
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encryption.html)
    # in the *Amazon S3 User Guide*.
    member encryption_type : ::String, "encryptionType"

    # The Amazon Resource Name (ARN) of the encryption key that is used to
    # encrypt the Amazon S3 bucket and its objects.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # Describes the effective permissions on this S3 bucket, after factoring
    # all the attached policies.
    member effective_permission : ::String, "effectivePermission"

    # Indicates whether or not the public read access is allowed for an
    # Amazon S3 bucket.
    member public_read_access : (AWS::GuardDuty::PublicAccessStatus | ::String), "publicReadAccess", converter: AWS::GuardDuty::Converters::PublicAccessStatus

    # Indicates whether or not the public write access is allowed for an
    # Amazon S3 bucket.
    member public_write_access : (AWS::GuardDuty::PublicAccessStatus | ::String), "publicWriteAccess", converter: AWS::GuardDuty::Converters::PublicAccessStatus

    # Contains information about the public access policies that apply to
    # the Amazon S3 bucket at the account level.
    member account_public_access : AWS::GuardDuty::PublicAccessConfiguration, "accountPublicAccess"

    # Contains information about public access policies that apply to the
    # Amazon S3 bucket.
    member bucket_public_access : AWS::GuardDuty::PublicAccessConfiguration, "bucketPublicAccess"

    # Represents a list of Amazon S3 object identifiers.
    member s3_object_uids : ::Array(::String), "s3ObjectUids"

    define_shape_methods
  end

  # Contains information on the S3 bucket.
  class S3BucketDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the S3 bucket.
    member arn : ::String, "arn"

    # The name of the S3 bucket.
    member name : ::String, "name"

    # Describes whether the bucket is a source or destination bucket.
    member type_ : ::String, "type"

    # The date and time the bucket was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The owner of the S3 bucket.
    member owner : AWS::GuardDuty::Owner, "owner"

    # All tags attached to the S3 bucket
    member tags : ::Array(AWS::GuardDuty::Tag), "tags"

    # Describes the server side encryption method used in the S3 bucket.
    member default_server_side_encryption : AWS::GuardDuty::DefaultServerSideEncryption, "defaultServerSideEncryption"

    # Describes the public access policies that apply to the S3 bucket.
    member public_access : AWS::GuardDuty::PublicAccess, "publicAccess"

    # Information about the S3 object that was scanned.
    member s3_object_details : ::Array(AWS::GuardDuty::S3ObjectDetail), "s3ObjectDetails"

    define_shape_methods
  end

  # Describes whether S3 data event logs will be enabled as a data source.
  class S3LogsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of S3 data event logs as a data source.
    member enable : ::Bool, "enable", required: true

    define_shape_methods
  end

  # Describes whether S3 data event logs will be enabled as a data source.
  class S3LogsConfigurationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value that describes whether S3 data event logs are automatically
    # enabled for new members of the organization.
    member status : (AWS::GuardDuty::DataSourceStatus | ::String), "status", converter: AWS::GuardDuty::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  # Contains information about the Amazon S3 object.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity tag is a hash of the Amazon S3 object. The ETag reflects
    # changes only to the contents of an object, and not its metadata.
    member e_tag : ::String, "eTag"

    # The key of the Amazon S3 object.
    member key : ::String, "key"

    # The version Id of the Amazon S3 object.
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # Information about the S3 object that was scanned
  class S3ObjectDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the S3 object.
    member object_arn : ::String, "objectArn"

    # Key of the S3 object.
    member key : ::String, "key"

    # The entity tag is a hash of the S3 object. The ETag reflects changes
    # only to the contents of an object, and not its metadata.
    member e_tag : ::String, "eTag"

    # Hash of the threat detected in this finding.
    member hash : ::String, "hash", accessor: hash_v

    # Version ID of the object.
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # The S3 object path to initiate a scan, including bucket name, object
  # key, and optional version ID.
  class S3ObjectForSendObjectMalwareScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket containing the object to scan. The bucket
    # must have GuardDuty Malware Protection enabled.
    member bucket : ::String, "bucket"

    # The key (name) of the S3 object to scan for malware. This must be the
    # full key path of the object within the bucket.
    member key : ::String, "key"

    # The version ID of the S3 object to scan. If not specified, the latest
    # version of the object is scanned.
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # Contains information about malware scans associated with GuardDuty
  # Malware Protection for EC2.
  class Scan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the detector that is associated with the request.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "detectorId"

    # The unique detector ID of the administrator account that the request
    # is associated with. If the account is an administrator, the
    # `AdminDetectorId` will be the same as the one used for `DetectorId`.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member admin_detector_id : ::String, "adminDetectorId"

    # The unique scan ID associated with a scan entry.
    member scan_id : ::String, "scanId"

    # An enum value representing possible scan statuses.
    member scan_status : (AWS::GuardDuty::ScanStatus | ::String), "scanStatus", converter: AWS::GuardDuty::Converters::ScanStatus

    # Represents the reason for `FAILED` scan status.
    member failure_reason : ::String, "failureReason"

    # The timestamp of when the scan was triggered.
    member scan_start_time : ::Time, "scanStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the scan was finished.
    member scan_end_time : ::Time, "scanEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the reason why the scan was initiated.
    member trigger_details : AWS::GuardDuty::TriggerDetails, "triggerDetails"

    # Represents the resources that were scanned in the scan entry.
    member resource_details : AWS::GuardDuty::ResourceDetails, "resourceDetails"

    # Represents the result of the scan.
    member scan_result_details : AWS::GuardDuty::ScanResultDetails, "scanResultDetails"

    # The ID for the account that belongs to the scan.
    member account_id : ::String, "accountId"

    # Represents total bytes that were scanned.
    member total_bytes : ::Int64, "totalBytes"

    # Represents the number of files that were scanned.
    member file_count : ::Int64, "fileCount"

    # List of volumes that were attached to the original instance to be
    # scanned.
    member attached_volumes : ::Array(AWS::GuardDuty::VolumeDetail), "attachedVolumes"

    # Specifies the scan type that invoked the malware scan.
    member scan_type : (AWS::GuardDuty::ScanType | ::String), "scanType", converter: AWS::GuardDuty::Converters::ScanType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanCategory, ScanCategory,
    {FullScan, "FULL_SCAN", ""},
    {IncrementalScan, "INCREMENTAL_SCAN", ""},
  )

  # Contains information about the condition.
  class ScanCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents an *mapEqual* condition to be applied to a single field
    # when triggering for malware scan.
    member map_equals : ::Array(AWS::GuardDuty::ScanConditionPair), "mapEquals", required: true

    define_shape_methods
  end

  # Represents the `key:value` pair to be matched against given resource
  # property.
  class ScanConditionPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the **key** in the map condition.
    member key : ::String, "key", required: true

    # Represents optional **value** in the map condition. If not specified,
    # only the **key** will be matched.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains information about the configuration used for the malware scan.
  class ScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the IAM role that should contain the
    # required permissions for the scan.
    member role : ::String, "role"

    # Information about the entity that triggered the malware scan.
    member trigger_details : AWS::GuardDuty::TriggerDetails, "triggerDetails"

    # Information about the incremental scan configuration, if applicable.
    member incremental_scan_details : AWS::GuardDuty::IncrementalScanDetails, "incrementalScanDetails"

    # Information about the recovery point configuration used for the scan,
    # if applicable.
    member recovery_point : AWS::GuardDuty::ScanConfigurationRecoveryPoint, "recoveryPoint"

    define_shape_methods
  end

  # Contains information about the time range within the continuous backup
  # in Amazon Web Services Backup that was scanned for a point-in-time
  # recovery resource.
  class ScanConfigurationContinuousScanDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp representing the end of the time range that was scanned.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp representing the start of the time range that was
    # scanned.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about the recovery point configuration used in the
  # scan.
  class ScanConfigurationRecoveryPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services Backup vault that contains the
    # recovery point for the scanned.
    member backup_vault_name : ::String, "backupVaultName"

    # The time range within the continuous backup in Amazon Web Services
    # Backup that was scanned for a point-in-time recovery resource.
    member continuous_scan_details : AWS::GuardDuty::ScanConfigurationContinuousScanDetails, "continuousScanDetails"

    define_shape_methods
  end

  # An enum value representing possible resource properties to match with
  # given scan condition.
  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanCriterionKey, ScanCriterionKey,
    {Ec2InstanceTag, "EC2_INSTANCE_TAG", ""},
  )

  # Contains a complete view providing malware scan result details.
  class ScanDetections
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total number of scanned files.
    member scanned_item_count : AWS::GuardDuty::ScannedItemCount, "scannedItemCount"

    # Total number of infected files.
    member threats_detected_item_count : AWS::GuardDuty::ThreatsDetectedItemCount, "threatsDetectedItemCount"

    # Details of the highest severity threat detected during malware scan
    # and number of infected files.
    member highest_severity_threat_details : AWS::GuardDuty::HighestSeverityThreatDetails, "highestSeverityThreatDetails"

    # Contains details about identified threats organized by threat name.
    member threat_detected_by_name : AWS::GuardDuty::ThreatDetectedByName, "threatDetectedByName"

    define_shape_methods
  end

  # Describes whether Malware Protection for EC2 instances with findings
  # will be enabled as a data source.
  class ScanEc2InstanceWithFindings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration for scanning EBS volumes as data source.
    member ebs_volumes : ::Bool, "ebsVolumes"

    define_shape_methods
  end

  # An object that contains information on the status of whether Malware
  # Protection for EC2 instances with findings will be enabled as a data
  # source.
  class ScanEc2InstanceWithFindingsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the configuration of scanning EBS volumes as a data source.
    member ebs_volumes : AWS::GuardDuty::EbsVolumesResult, "ebsVolumes"

    define_shape_methods
  end

  # Contains details of infected file including name, file path and hash.
  class ScanFilePath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file path of the infected file.
    member file_path : ::String, "filePath"

    # EBS volume ARN details of the infected file.
    member volume_arn : ::String, "volumeArn"

    # The hash value of the infected file.
    member hash : ::String, "hash", accessor: hash_v

    # File name of the infected file.
    member file_name : ::String, "fileName"

    define_shape_methods
  end

  # Contains information about criteria used to filter resources before
  # triggering malware scan.
  class ScanResourceCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents condition that when matched will allow a malware scan for a
    # certain resource.
    member include_ : ::Hash((AWS::GuardDuty::ScanCriterionKey | ::String), AWS::GuardDuty::ScanCondition), "include", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::GuardDuty::ScanCriterionKey, AWS::JSON::IdentityConverter(AWS::GuardDuty::ScanCondition))

    # Represents condition that when matched will prevent a malware scan for
    # a certain resource.
    member exclude : ::Hash((AWS::GuardDuty::ScanCriterionKey | ::String), AWS::GuardDuty::ScanCondition), "exclude", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::GuardDuty::ScanCriterionKey, AWS::JSON::IdentityConverter(AWS::GuardDuty::ScanCondition))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanResult, ScanResult,
    {Clean, "CLEAN", ""},
    {Infected, "INFECTED", ""},
  )

  # Represents the result of the scan.
  class ScanResultDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An enum value representing possible scan results.
    member scan_result : (AWS::GuardDuty::ScanResult | ::String), "scanResult", converter: AWS::GuardDuty::Converters::ScanResult

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanResultStatus, ScanResultStatus,
    {NoThreatsFound, "NO_THREATS_FOUND", ""},
    {ThreatsFound, "THREATS_FOUND", ""},
  )

  # Contains information about a specific threat that was detected during
  # the malware scan.
  class ScanResultThreat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the detected threat.
    member name : ::String, "name"

    # The source that detected this threat.
    member source : (AWS::GuardDuty::DetectionSource | ::String), "source", converter: AWS::GuardDuty::Converters::DetectionSource

    # The number of instances of this threat that were detected.
    member count : ::Int64, "count"

    # The hash value associated with the detected threat.
    member hash : ::String, "hash", accessor: hash_v

    # Additional information about where this threat was detected.
    member item_details : ::Array(AWS::GuardDuty::ItemDetails), "itemDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanStatus, ScanStatus,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanStatusReason, ScanStatusReason,
    {AccessDenied, "ACCESS_DENIED", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {SnapshotSizeLimitExceeded, "SNAPSHOT_SIZE_LIMIT_EXCEEDED", ""},
    {ResourceUnavailable, "RESOURCE_UNAVAILABLE", ""},
    {InconsistentSource, "INCONSISTENT_SOURCE", ""},
    {IncrementalNoDifference, "INCREMENTAL_NO_DIFFERENCE", ""},
    {NoEbsVolumesFound, "NO_EBS_VOLUMES_FOUND", ""},
    {UnsupportedProductCodeType, "UNSUPPORTED_PRODUCT_CODE_TYPE", ""},
    {AmiSnapshotLimitExceeded, "AMI_SNAPSHOT_LIMIT_EXCEEDED", ""},
    {UnrelatedResources, "UNRELATED_RESOURCES", ""},
    {BaseResourceNotScanned, "BASE_RESOURCE_NOT_SCANNED", ""},
    {BaseCreatedAfterTarget, "BASE_CREATED_AFTER_TARGET", ""},
    {UnsupportedForIncremental, "UNSUPPORTED_FOR_INCREMENTAL", ""},
    {UnsupportedAmi, "UNSUPPORTED_AMI", ""},
    {UnsupportedSnapshot, "UNSUPPORTED_SNAPSHOT", ""},
    {UnsupportedCompositeRecoveryPoint, "UNSUPPORTED_COMPOSITE_RECOVERY_POINT", ""},
    {AllFilesSkippedOrFailed, "ALL_FILES_SKIPPED_OR_FAILED", ""},
  )

  # Contains files infected with the given threat providing details of
  # malware name and severity.
  class ScanThreatName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the identified threat.
    member name : ::String, "name"

    # Severity of threat identified as part of the malware scan.
    member severity : ::String, "severity"

    # Total number of files infected with given threat.
    member item_count : ::Int32, "itemCount"

    # List of infected files in EBS volume with details.
    member file_paths : ::Array(AWS::GuardDuty::ScanFilePath), "filePaths"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ScanType, ScanType,
    {GuarddutyInitiated, "GUARDDUTY_INITIATED", ""},
    {OnDemand, "ON_DEMAND", ""},
  )

  # Total number of scanned files.
  class ScannedItemCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total GB of files scanned for malware.
    member total_gb : ::Int32, "totalGb"

    # Number of files scanned.
    member files : ::Int32, "files"

    # Total number of scanned volumes.
    member volumes : ::Int32, "volumes"

    define_shape_methods
  end

  # Contains information about a resource that was scanned as part of the
  # malware scan operation.
  class ScannedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the scanned resource.
    member scanned_resource_arn : ::String, "scannedResourceArn"

    # The resource type of the scanned resource.
    member scanned_resource_type : (AWS::GuardDuty::MalwareProtectionResourceType | ::String), "scannedResourceType", converter: AWS::GuardDuty::Converters::MalwareProtectionResourceType

    # The status of the scanned resource.
    member scanned_resource_status : (AWS::GuardDuty::MalwareProtectionScanStatus | ::String), "scannedResourceStatus", converter: AWS::GuardDuty::Converters::MalwareProtectionScanStatus

    # The reason for the scan status of this particular resource, if
    # applicable.
    member scan_status_reason : (AWS::GuardDuty::ScanStatusReason | ::String), "scanStatusReason", converter: AWS::GuardDuty::Converters::ScanStatusReason

    # Information about the scanned resource.
    member resource_details : AWS::GuardDuty::ScannedResourceDetails, "resourceDetails"

    define_shape_methods
  end

  # Contains additional information about a resource that was scanned.
  class ScannedResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the EBS volume that was scanned.
    member ebs_volume : AWS::GuardDuty::VolumeDetail, "ebsVolume"

    # Contains information about the EBS snapshot that was scanned.
    member ebs_snapshot : AWS::GuardDuty::EbsSnapshot, "ebsSnapshot"

    define_shape_methods
  end

  # Container security context.
  class SecurityContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the container is privileged.
    member privileged : ::Bool, "privileged"

    # Whether or not a container or a Kubernetes pod is allowed to gain more
    # privileges than its parent process.
    member allow_privilege_escalation : ::Bool, "allowPrivilegeEscalation"

    define_shape_methods
  end

  # Contains information about the security groups associated with the EC2
  # instance.
  class SecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The security group ID of the EC2 instance.
    member group_id : ::String, "groupId"

    # The security group name of the EC2 instance.
    member group_name : ::String, "groupName"

    define_shape_methods
  end

  class SendObjectMalwareScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 object information for the object you want to scan. The bucket
    # must have a Malware Protection plan configured to use this API.
    member s3_object : AWS::GuardDuty::S3ObjectForSendObjectMalwareScan, "s3Object"

    define_shape_methods
  end

  class SendObjectMalwareScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about the GuardDuty attack sequence finding.
  class Sequence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the attack sequence.
    member uid : ::String, "uid", required: true

    # **Required.**
    # Description of the attack sequence.
    member description : ::String, "description", required: true

    # Contains information about the actors involved in the attack sequence.
    member actors : ::Array(AWS::GuardDuty::Actor), "actors"

    # Contains information about the resources involved in the attack
    # sequence.
    member resources : ::Array(AWS::GuardDuty::ResourceV2), "resources"

    # Contains information about the network endpoints that were used in the
    # attack sequence.
    member endpoints : ::Array(AWS::GuardDuty::NetworkEndpoint), "endpoints"

    # **Required.**
    # Contains information about the signals involved in the attack
    # sequence.
    member signals : ::Array(AWS::GuardDuty::Signal), "signals", required: true

    # Contains information about the indicators observed in the attack
    # sequence.
    member sequence_indicators : ::Array(AWS::GuardDuty::Indicator), "sequenceIndicators"

    # Additional types of sequences that may be associated with the attack
    # sequence finding, providing further context about the nature of the
    # detected threat.
    member additional_sequence_types : ::Array(::String), "additionalSequenceTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " uid="
      @uid.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", actors="
      @actors.inspect(io)
      io << ", resources="
      io << "[REDACTED]"
      io << ", endpoints="
      @endpoints.inspect(io)
      io << ", signals="
      @signals.inspect(io)
      io << ", sequence_indicators="
      @sequence_indicators.inspect(io)
      io << ", additional_sequence_types="
      @additional_sequence_types.inspect(io)
      io << ">"
    end
  end

  # Contains additional information about the generated finding.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the activity that is described in a finding.
    member action : AWS::GuardDuty::Action, "action"

    # An evidence object associated with the service.
    member evidence : AWS::GuardDuty::Evidence, "evidence"

    # Indicates whether this finding is archived.
    member archived : ::Bool, "archived"

    # The total count of the occurrences of this finding type.
    member count : ::Int32, "count"

    # The detector ID for the GuardDuty service.
    member detector_id : ::String, "detectorId"

    # The first-seen timestamp of the activity that prompted GuardDuty to
    # generate this finding.
    member event_first_seen : ::String, "eventFirstSeen"

    # The last-seen timestamp of the activity that prompted GuardDuty to
    # generate this finding.
    member event_last_seen : ::String, "eventLastSeen"

    # The resource role information for this finding.
    member resource_role : ::String, "resourceRole"

    # The name of the Amazon Web Services service (GuardDuty) that generated
    # a finding.
    member service_name : ::String, "serviceName"

    # Feedback that was submitted about the finding.
    member user_feedback : ::String, "userFeedback"

    # Contains additional information about the generated finding.
    member additional_info : AWS::GuardDuty::ServiceAdditionalInfo, "additionalInfo"

    # The name of the feature that generated a finding.
    member feature_name : ::String, "featureName"

    # Returns details from the malware scan that created a finding.
    member ebs_volume_scan_details : AWS::GuardDuty::EbsVolumeScanDetails, "ebsVolumeScanDetails"

    # Information about the process and any required context values for a
    # specific finding
    member runtime_details : AWS::GuardDuty::RuntimeDetails, "runtimeDetails"

    # Contains information about the detected unusual behavior.
    member detection : AWS::GuardDuty::Detection, "detection"

    # Returns details from the malware scan that generated a GuardDuty
    # finding.
    member malware_scan_details : AWS::GuardDuty::MalwareScanDetails, "malwareScanDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      io << "[REDACTED]"
      io << ", evidence="
      @evidence.inspect(io)
      io << ", archived="
      @archived.inspect(io)
      io << ", count="
      @count.inspect(io)
      io << ", detector_id="
      @detector_id.inspect(io)
      io << ", event_first_seen="
      @event_first_seen.inspect(io)
      io << ", event_last_seen="
      @event_last_seen.inspect(io)
      io << ", resource_role="
      @resource_role.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", user_feedback="
      @user_feedback.inspect(io)
      io << ", additional_info="
      @additional_info.inspect(io)
      io << ", feature_name="
      @feature_name.inspect(io)
      io << ", ebs_volume_scan_details="
      @ebs_volume_scan_details.inspect(io)
      io << ", runtime_details="
      @runtime_details.inspect(io)
      io << ", detection="
      io << "[REDACTED]"
      io << ", malware_scan_details="
      @malware_scan_details.inspect(io)
      io << ">"
    end
  end

  # Additional information about the generated finding.
  class ServiceAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This field specifies the value of the additional information.
    member value : ::String, "value"

    # Describes the type of the additional information.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Contains information about the authenticated session.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the session.
    member uid : ::String, "uid"

    # Indicates whether or not multi-factor authencation (MFA) was used
    # during authentication.
    #
    # In Amazon Web Services CloudTrail, you can find this value as
    # `userIdentity.sessionContext.attributes.mfaAuthenticated`.
    member mfa_status : (AWS::GuardDuty::MfaStatus | ::String), "mfaStatus", converter: AWS::GuardDuty::Converters::MfaStatus

    # The timestamp for when the session was created.
    #
    # In Amazon Web Services CloudTrail, you can find this value as
    # `userIdentity.sessionContext.attributes.creationDate`.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # Identifier of the session issuer.
    #
    # In Amazon Web Services CloudTrail, you can find this value as
    # `userIdentity.sessionContext.sessionIssuer.arn`.
    member issuer : ::String, "issuer"

    define_shape_methods
  end

  # Contains the number of findings at each severity level.
  class SeverityBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of findings that have Critical severity.
    member critical : ::Int32, "critical"

    # The number of findings that have High severity.
    member high : ::Int32, "high"

    # The number of findings that have Medium severity.
    member medium : ::Int32, "medium"

    # The number of findings that have Low severity.
    member low : ::Int32, "low"

    # The number of findings that have Info severity.
    member info : ::Int32, "info"

    define_shape_methods
  end

  # Information about severity level for each finding type.
  class SeverityStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which a finding type for a specific severity was last
    # generated.
    member last_generated_at : ::Time, "lastGeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # The severity level associated with each finding type.
    member severity : ::Float64, "severity", converter: AWS::JSON::Float64Converter

    # The total number of findings associated with this severity.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  # Contains information about a behavior that related findings share.
  class SharedBehavior
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON path of the finding attribute that matched.
    member path : ::String, "path"

    # The value that matched.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains information about a resource that related findings share.
  class SharedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the resource. This value isn't limited to the resource
    # types of `InvestigationResource`.
    member resource_type : ::String, "resourceType"

    # The identifier of the resource.
    member identifier : ::String, "identifier"

    define_shape_methods
  end

  # Contains information about the signals involved in the attack sequence.
  class Signal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the signal.
    member uid : ::String, "uid", required: true

    # **Required.**
    # The type of the signal used to identify an attack sequence.
    #
    # Signals can be GuardDuty findings or activities observed in data
    # sources that GuardDuty monitors. For more information, see
    # [Foundational data
    # sources](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_data-sources.html)
    # in the *Amazon GuardDuty User Guide*.
    #
    # A signal type can be one of the valid values listed in this API. Here
    # are the related descriptions:
    #
    # - `FINDING` - Individually generated GuardDuty finding.
    # - `CLOUD_TRAIL` - Activity observed from CloudTrail logs
    # - `S3_DATA_EVENTS` - Activity observed from CloudTrail data events for
    #   S3. Activities associated with this type will show up only when you
    #   have enabled GuardDuty S3 Protection feature in your account. For
    #   more information about S3 Protection and steps to enable it, see [S3
    #   Protection](https://docs.aws.amazon.com/guardduty/latest/ug/s3-protection.html)
    #   in the *Amazon GuardDuty User Guide*.
    member type_ : (AWS::GuardDuty::SignalType | ::String), "type", converter: AWS::GuardDuty::Converters::SignalType, required: true

    # The description of the signal.
    member description : ::String, "description"

    # **Required.**
    # The name of the signal. For example, when signal type is `FINDING`,
    # the signal name is the name of the finding.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the first finding or activity related to this
    # signal was observed.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when this signal was last observed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the first finding or activity related to this
    # signal was observed.
    member first_seen_at : ::Time, "firstSeenAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the last finding or activity related to this signal
    # was observed.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The severity associated with the signal. For more information about
    # severity, see [Findings severity
    # levels](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html)
    # in the *Amazon GuardDuty User Guide*.
    member severity : ::Float64, "severity", converter: AWS::JSON::Float64Converter

    # **Required.**
    # The number of times this signal was observed.
    member count : ::Int32, "count", required: true

    # Information about the unique identifiers of the resources involved in
    # the signal.
    member resource_uids : ::Array(::String), "resourceUids"

    # Information about the IDs of the threat actors involved in the signal.
    member actor_ids : ::Array(::String), "actorIds"

    # Information about the endpoint IDs associated with this signal.
    member endpoint_ids : ::Array(::String), "endpointIds"

    # Contains information about the indicators associated with the signals.
    member signal_indicators : ::Array(AWS::GuardDuty::Indicator), "signalIndicators"

    # Contains information about the activities, such as API calls, that
    # were observed for this signal.
    member activities : ::Array(AWS::GuardDuty::Activity), "activities"

    define_shape_methods
  end

  # Contains information about a group of runtime signals that have the same
  # finding type.
  class SignalGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type of the group.
    member finding_type : ::String, "findingType"

    # The severity score of the signals in the group, from 0 to 10.
    member severity : ::Float64, "severity", converter: AWS::JSON::Float64Converter

    # The number of signals in the group.
    member count : ::Int64, "count"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::SignalType, SignalType,
    {Finding, "FINDING", ""},
    {CloudTrail, "CLOUD_TRAIL", ""},
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {FlowLogs, "FLOW_LOGS", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {RuntimeMonitoring, "RUNTIME_MONITORING", ""},
  )

  # Contains information about the criteria used for sorting findings.
  class SortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the finding attribute, such as `accountId`, that sorts the
    # findings.
    member attribute_name : ::String, "attributeName"

    # The order by which the sorted findings are to be displayed.
    member order_by : (AWS::GuardDuty::OrderBy | ::String), "orderBy", converter: AWS::GuardDuty::Converters::OrderBy

    define_shape_methods
  end

  # Contains information about the configuration to be used for the malware
  # scan.
  class StartMalwareScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the IAM role that is used for scanning
    # the resource.
    member role : ::String, "role", required: true

    # Contains information about the incremental scan configuration. When
    # specified, the scan will only process changes since the baseline
    # resource.
    member incremental_scan_details : AWS::GuardDuty::IncrementalScanDetails, "incrementalScanDetails"

    # Contains information about the recovery point configuration for the
    # requested scan.
    member recovery_point : AWS::GuardDuty::RecoveryPoint, "recoveryPoint"

    define_shape_methods
  end

  class StartMalwareScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource for which you invoked the
    # API.
    member resource_arn : ::String, "resourceArn", required: true

    # The idempotency token for the create request.
    member client_token : ::String, "clientToken"

    # Contains information about the configuration to be used for the
    # malware scan.
    member scan_configuration : AWS::GuardDuty::StartMalwareScanConfiguration, "scanConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMalwareScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier that gets generated when you invoke the API
    # without any error. Each malware scan has a corresponding scan ID.
    # Using this scan ID, you can monitor the status of your malware scan.
    member scan_id : ::String, "scanId"

    define_shape_methods
  end

  class StartMonitoringMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector of the GuardDuty administrator account
    # associated with the member accounts to monitor.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs of the GuardDuty member accounts to start
    # monitoring.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class StartMonitoringMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain the unprocessed account and a result
    # string that explains why it was unprocessed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  class StopMonitoringMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector associated with the GuardDuty
    # administrator account that is monitoring member accounts.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of account IDs for the member accounts to stop monitoring.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class StopMonitoringMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain an accountId for each account that
    # could not be processed, and a result string that indicates why the
    # account was not processed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::SummaryFormat, SummaryFormat,
    {String, "STRING", ""},
    {Structured, "STRUCTURED", ""},
  )

  # Contains the structured details for an investigation record. Only the
  # member that matches the record type is set.
  module SupportingData
    module Readers
      define_variant_readers(
        {as_fetch, Variants::Fetch, AWS::GuardDuty::FetchRecord},
        {as_analysis, Variants::Analysis, AWS::GuardDuty::AnalysisRecord},
        {as_observation, Variants::Observation, AWS::GuardDuty::ObservationRecord},
        {as_metadata, Variants::Metadata, AWS::GuardDuty::MetadataRecord},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about data that GuardDuty retrieved. Set for `FETCH` records.
      class Fetch
        getter value : AWS::GuardDuty::FetchRecord

        def initialize(@value : AWS::GuardDuty::FetchRecord)
        end

        include Readers
        override_variant_reader(as_fetch, AWS::GuardDuty::FetchRecord)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GuardDuty::FetchRecord.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an assessment that GuardDuty derived from the data. Set
      # for `ANALYSIS` records.
      class Analysis
        getter value : AWS::GuardDuty::AnalysisRecord

        def initialize(@value : AWS::GuardDuty::AnalysisRecord)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::GuardDuty::AnalysisRecord)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GuardDuty::AnalysisRecord.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a fact that GuardDuty noted about your environment. Set
      # for `OBSERVATION` records.
      class Observation
        getter value : AWS::GuardDuty::ObservationRecord

        def initialize(@value : AWS::GuardDuty::ObservationRecord)
        end

        include Readers
        override_variant_reader(as_observation, AWS::GuardDuty::ObservationRecord)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GuardDuty::ObservationRecord.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Operational details about the investigation. Set for `METADATA`
      # records.
      class Metadata
        getter value : AWS::GuardDuty::MetadataRecord

        def initialize(@value : AWS::GuardDuty::MetadataRecord)
        end

        include Readers
        override_variant_reader(as_metadata, AWS::GuardDuty::MetadataRecord)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GuardDuty::MetadataRecord.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Fetch | Variants::Analysis | Variants::Observation | Variants::Metadata | Unknown

    define_variant_factories(
      {fetch, Fetch, AWS::GuardDuty::FetchRecord},
      {analysis, Analysis, AWS::GuardDuty::AnalysisRecord},
      {observation, Observation, AWS::GuardDuty::ObservationRecord},
      {metadata, Metadata, AWS::GuardDuty::MetadataRecord},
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
                 when "fetch"       then Variants::Fetch.new(pull)
                 when "analysis"    then Variants::Analysis.new(pull)
                 when "observation" then Variants::Observation.new(pull)
                 when "metadata"    then Variants::Metadata.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SupportingData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SupportingData",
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
              in Variants::Fetch       then "fetch"
              in Variants::Analysis    then "analysis"
              in Variants::Observation then "observation"
              in Variants::Metadata    then "metadata"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GuardDuty::SupportingData::Unknown"))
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
        pull.read_array { arr << ::AWS::GuardDuty::SupportingData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GuardDuty::SupportingData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GuardDuty::SupportingData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GuardDuty::SupportingData.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the findings associated with a MITRE ATT&CK
  # tactic.
  class TacticCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tactic. Possible values are `Reconnaissance`,
    # `Resource Development`, `Initial Access`, `Execution`, `Persistence`,
    # `Privilege Escalation`, `Defense Evasion`, `Credential Access`,
    # `Discovery`, `Lateral Movement`, `Collection`, `Command and Control`,
    # `Exfiltration`, and `Impact`.
    member phase : (AWS::GuardDuty::AttackPhaseName | ::String), "phase", converter: AWS::GuardDuty::Converters::AttackPhaseName

    # The number of findings associated with the tactic.
    member finding_count : ::Int32, "findingCount"

    # The finding types associated with the tactic.
    member finding_types : ::Array(::String), "findingTypes"

    # The MITRE ATT&CK techniques within the tactic that are associated with
    # findings.
    member techniques : ::Array(AWS::GuardDuty::TechniqueCoverage), "techniques"

    define_shape_methods
  end

  # Contains information about a tag key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the key associated with the tag.
    member key : ::String, "key"

    # Describes the value associated with the tag key.
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the GuardDuty resource to apply a
    # tag to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to be added to a resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about the findings associated with a MITRE ATT&CK
  # technique.
  class TechniqueCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The technique.
    member technique : AWS::GuardDuty::ThreatReference, "technique"

    # The number of findings associated with the technique.
    member finding_count : ::Int32, "findingCount"

    # The finding types associated with the technique.
    member finding_types : ::Array(::String), "findingTypes"

    define_shape_methods
  end

  # Information about the detected threats associated with the generated
  # finding.
  class Threat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the detected threat that caused GuardDuty to generate this
    # finding.
    member name : ::String, "name"

    # Source of the threat that generated this finding.
    member source : ::String, "source"

    # Information about the nested item path and hash of the protected
    # resource.
    member item_paths : ::Array(AWS::GuardDuty::ItemPath), "itemPaths"

    # The number of occurrences of this specific threat detected during the
    # scan.
    member count : ::Int64, "count"

    # The hash identifier of the detected malware threat.
    member hash : ::String, "hash", accessor: hash_v

    # Detailed information about the detected malware threat.
    member item_details : ::Array(AWS::GuardDuty::ItemDetails), "itemDetails"

    define_shape_methods
  end

  # Contains an assessment of the threat that a `FINDING` investigation
  # identified.
  class ThreatAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phases of the attack, in terms of MITRE ATT&CK tactics.
    member attack_progression : ::Array(AWS::GuardDuty::AttackPhase), "attackProgression"

    # A description of the likely threat actor.
    member threat_actor_profile : ::String, "threatActorProfile"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ThreatConfidence, ThreatConfidence,
    {VeryHigh, "VERY_HIGH", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # Contains details about identified threats organized by threat name.
  class ThreatDetectedByName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total number of infected files identified.
    member item_count : ::Int32, "itemCount"

    # Total number of unique threats by name identified, as part of the
    # malware scan.
    member unique_threat_name_count : ::Int32, "uniqueThreatNameCount"

    # Flag to determine if the finding contains every single infected
    # file-path and/or every threat.
    member shortened : ::Bool, "shortened"

    # List of identified threats with details, organized by threat name.
    member threat_names : ::Array(AWS::GuardDuty::ScanThreatName), "threatNames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ThreatEntitySetFormat, ThreatEntitySetFormat,
    {Txt, "TXT", ""},
    {Stix, "STIX", ""},
    {OtxCsv, "OTX_CSV", ""},
    {AlienVault, "ALIEN_VAULT", ""},
    {ProofPoint, "PROOF_POINT", ""},
    {FireEye, "FIRE_EYE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ThreatEntitySetStatus, ThreatEntitySetStatus,
    {Inactive, "INACTIVE", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Error, "ERROR", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ThreatIntelSetFormat, ThreatIntelSetFormat,
    {Txt, "TXT", ""},
    {Stix, "STIX", ""},
    {OtxCsv, "OTX_CSV", ""},
    {AlienVault, "ALIEN_VAULT", ""},
    {ProofPoint, "PROOF_POINT", ""},
    {FireEye, "FIRE_EYE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::ThreatIntelSetStatus, ThreatIntelSetStatus,
    {Inactive, "INACTIVE", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Error, "ERROR", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {Deleted, "DELETED", ""},
  )

  # An instance of a threat intelligence detail that constitutes evidence
  # for the finding.
  class ThreatIntelligenceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the threat intelligence list that triggered the finding.
    member threat_list_name : ::String, "threatListName"

    # A list of names of the threats in the threat intelligence list that
    # triggered the finding.
    member threat_names : ::Array(::String), "threatNames"

    # SHA256 of the file that generated the finding.
    member threat_file_sha256 : ::String, "threatFileSha256"

    define_shape_methods
  end

  # Contains a reference to a MITRE ATT&CK tactic or technique.
  class ThreatReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tactic or technique.
    member name : ::String, "name"

    # The MITRE ATT&CK identifier of the tactic or technique, such as
    # `TA0002` or `T1059.004`.
    member uid : ::String, "uid"

    define_shape_methods
  end

  # Contains total number of infected files.
  class ThreatsDetectedItemCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total number of infected files.
    member files : ::Int32, "files"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::TimeGranularity, TimeGranularity,
    {Day, "DAY", ""},
    {Week, "WEEK", ""},
    {Month, "MONTH", ""},
  )

  # Contains the number of findings in a time window.
  class TimeWindowGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp at which the time window starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the time window ends.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of findings in the time window.
    member finding_count : ::Int32, "findingCount"

    define_shape_methods
  end

  # Contains the total usage with the corresponding currency unit for that
  # value.
  class Total
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total usage.
    member amount : ::String, "amount"

    # The currency unit that the amount is given in.
    member unit : ::String, "unit"

    define_shape_methods
  end

  # Contains information about the number of findings over time.
  class Trend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The length of each time window in the trend. Possible values are
    # `DAY`, `WEEK`, and `MONTH`.
    member granularity : (AWS::GuardDuty::TimeGranularity | ::String), "granularity", converter: AWS::GuardDuty::Converters::TimeGranularity

    # The timestamp at which the period of the trend starts.
    member started_at : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the period of the trend ends.
    member ended_at : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The total number of findings in the period.
    member total_findings : ::Int64, "totalFindings"

    # The number of findings in each time window.
    member by_time_window : ::Array(AWS::GuardDuty::TimeWindowGroup), "byTimeWindow"

    define_shape_methods
  end

  # Represents the reason the scan was triggered.
  class TriggerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the GuardDuty finding that triggered the malware scan.
    member guard_duty_finding_id : ::String, "guardDutyFindingId"

    # The description of the scan trigger.
    member description : ::String, "description"

    # Specifies the trigger type that started the malware scan.
    member trigger_type : (AWS::GuardDuty::TriggerType | ::String), "triggerType", converter: AWS::GuardDuty::Converters::TriggerType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::TriggerType, TriggerType,
    {Backup, "BACKUP", ""},
    {Guardduty, "GUARDDUTY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::TrustedEntitySetFormat, TrustedEntitySetFormat,
    {Txt, "TXT", ""},
    {Stix, "STIX", ""},
    {OtxCsv, "OTX_CSV", ""},
    {AlienVault, "ALIEN_VAULT", ""},
    {ProofPoint, "PROOF_POINT", ""},
    {FireEye, "FIRE_EYE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::TrustedEntitySetStatus, TrustedEntitySetStatus,
    {Inactive, "INACTIVE", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Error, "ERROR", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains the number and percentage of findings of a finding type.
  class TypeDistribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding type.
    member finding_type : ::String, "findingType"

    # The number of findings of this type.
    member count : ::Int64, "count"

    # The percentage of findings that are of this type, from 0 to 100.
    member percentage : ::Float64, "percentage", converter: AWS::JSON::Float64Converter

    # The most common severity among findings of this type.
    member dominant_severity : ::String, "dominantSeverity"

    define_shape_methods
  end

  class UnarchiveFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector associated with the findings to unarchive.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The IDs of the findings to unarchive.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  class UnarchiveFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about the accounts that weren't processed.
  class UnprocessedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # A reason why the account hasn't been processed.
    member result : ::String, "result", required: true

    define_shape_methods
  end

  # Specifies the names of the data sources that couldn't be enabled.
  class UnprocessedDataSourcesResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member malware_protection : AWS::GuardDuty::MalwareProtectionConfigurationResult, "malwareProtection"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCustomDetectionRuleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The unique identifier for the association to update.
    member association_id : ::String, "AssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssociationId"}

    # **Required.**
    # The rule execution mode. Valid values: `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    define_shape_methods
  end

  class UpdateCustomDetectionRuleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCustomDetectionRuleOrgConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the custom detection rule.
    member rule_id : ::String, "RuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RuleId"}

    # **Required.**
    # The execution mode of the organization configuration. Valid values:
    # `LIVE` | `DRY_RUN`.
    member mode : (AWS::GuardDuty::AssociationMode | ::String), "mode", converter: AWS::GuardDuty::Converters::AssociationMode, required: true

    # The account IDs to include in the organization configuration. Mutually
    # exclusive with `ExcludeAccountIds`.
    member include_account_ids : ::Array(::String), "includeAccountIds"

    # The account IDs to exclude from the organization configuration.
    # Mutually exclusive with `IncludeAccountIds`.
    member exclude_account_ids : ::Array(::String), "excludeAccountIds"

    define_shape_methods
  end

  class UpdateCustomDetectionRuleOrgConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector to update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # Specifies whether the detector is enabled or not enabled.
    member enable : ::Bool, "enable"

    # An enum value that specifies how frequently findings are exported,
    # such as to CloudWatch Events.
    member finding_publishing_frequency : (AWS::GuardDuty::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::GuardDuty::Converters::FindingPublishingFrequency

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources will be updated.
    #
    # There might be regional differences because some data sources might
    # not be available in all the Amazon Web Services Regions where
    # GuardDuty is presently supported. For more information, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html).
    member data_sources : AWS::GuardDuty::DataSourceConfigurations, "dataSources"

    # Provides the features that will be updated for the detector.
    member features : ::Array(AWS::GuardDuty::DetectorFeatureConfiguration), "features"

    define_shape_methods
  end

  class UpdateDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that specifies the GuardDuty service
    # where you want to update a filter.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The name of the filter.
    member filter_name : ::String, "FilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "FilterName"}

    # The description of the filter. Valid characters include alphanumeric
    # characters, and special characters such as hyphen, period, colon,
    # underscore, parentheses (`{ }`, `[ ]`, and `( )`), forward slash,
    # horizontal tab, vertical tab, newline, form feed, return, and
    # whitespace.
    member description : ::String, "description"

    # Specifies the action that is to be applied to the findings that match
    # the filter.
    #
    # Default: NOOP
    member action : (AWS::GuardDuty::FilterAction | ::String), "action", converter: AWS::GuardDuty::Converters::FilterAction

    # Specifies the position of the filter in the list of current filters.
    # Also specifies the order in which this filter is applied to the
    # findings.
    member rank : ::Int32, "rank"

    # Represents the criteria to be used in the filter for querying
    # findings. The following fields are available for filtering:
    #
    # - accountId
    # - arn
    # - associatedAttackSequenceArn
    # - confidence
    # - createdAt Type: Timestamp in Unix Epoch millisecond format. Ex:
    #   1486685375000
    # - id
    # - partition
    # - region
    # - resource.accessKeyDetails.accessKeyId
    # - resource.accessKeyDetails.principalId
    # - resource.accessKeyDetails.userIdentity.accessKeyId
    # - resource.accessKeyDetails.userIdentity.accountId
    # - resource.accessKeyDetails.userIdentity.arn
    # - resource.accessKeyDetails.userIdentity.principalId
    # - resource.accessKeyDetails.userIdentity.sessionContext.attributes.mfaAuthenticated
    # - resource.accessKeyDetails.userIdentity.sessionContext.ec2RoleDelivery
    # - resource.accessKeyDetails.userIdentity.sessionContext.invokedBy
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.accountId
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.arn
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.principalId
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.type
    # - resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.userName
    # - resource.accessKeyDetails.userIdentity.sessionContext.sourceIdentity
    # - resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.attributes
    # - resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.federatedProvider
    # - resource.accessKeyDetails.userIdentity.type
    # - resource.accessKeyDetails.userIdentity.userName
    # - resource.accessKeyDetails.userName
    # - resource.accessKeyDetails.userType
    # - resource.bedrockGuardrailDetails.guardrailArn
    # - resource.bedrockGuardrailDetails.guardrailVersion
    # - resource.containerDetails.containerRuntime
    # - resource.containerDetails.id
    # - resource.containerDetails.image
    # - resource.containerDetails.imagePrefix
    # - resource.containerDetails.name
    # - resource.containerDetails.securityContext.allowPrivilegeEscalation
    # - resource.containerDetails.securityContext.privileged
    # - resource.containerDetails.volumeMounts.mountPath
    # - resource.containerDetails.volumeMounts.name
    # - resource.ebsSnapshotDetails.snapshotArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.deviceName
    # - resource.ebsVolumeDetails.scannedVolumeDetails.encryptionType
    # - resource.ebsVolumeDetails.scannedVolumeDetails.kmsKeyArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.snapshotArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeArn
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeSizeInGB
    # - resource.ebsVolumeDetails.scannedVolumeDetails.volumeType
    # - resource.ebsVolumeDetails.skippedVolumeDetails.deviceName
    # - resource.ebsVolumeDetails.skippedVolumeDetails.encryptionType
    # - resource.ebsVolumeDetails.skippedVolumeDetails.kmsKeyArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.snapshotArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeArn
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeSizeInGB
    # - resource.ebsVolumeDetails.skippedVolumeDetails.volumeType
    # - resource.ec2ImageDetails.imageArn
    # - resource.ecsClusterDetails.activeServicesCount
    # - resource.ecsClusterDetails.arn
    # - resource.ecsClusterDetails.name
    # - resource.ecsClusterDetails.registeredContainerInstancesCount
    # - resource.ecsClusterDetails.runningTasksCount
    # - resource.ecsClusterDetails.status
    # - resource.ecsClusterDetails.tags.key
    # - resource.ecsClusterDetails.tags.value
    # - resource.ecsClusterDetails.taskDetails.arn
    # - resource.ecsClusterDetails.taskDetails.containers.containerRuntime
    # - resource.ecsClusterDetails.taskDetails.containers.id
    # - resource.ecsClusterDetails.taskDetails.containers.image
    # - resource.ecsClusterDetails.taskDetails.containers.imagePrefix
    # - resource.ecsClusterDetails.taskDetails.containers.name
    # - resource.ecsClusterDetails.taskDetails.containers.securityContext.allowPrivilegeEscalation
    # - resource.ecsClusterDetails.taskDetails.containers.securityContext.privileged
    # - resource.ecsClusterDetails.taskDetails.containers.volumeMounts.mountPath
    # - resource.ecsClusterDetails.taskDetails.containers.volumeMounts.name
    # - resource.ecsClusterDetails.taskDetails.createdAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - resource.ecsClusterDetails.taskDetails.definitionArn
    # - resource.ecsClusterDetails.taskDetails.group
    # - resource.ecsClusterDetails.taskDetails.launchType
    # - resource.ecsClusterDetails.taskDetails.startedAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - resource.ecsClusterDetails.taskDetails.startedBy
    # - resource.ecsClusterDetails.taskDetails.tags.key
    # - resource.ecsClusterDetails.taskDetails.tags.value
    # - resource.ecsClusterDetails.taskDetails.version
    # - resource.ecsClusterDetails.taskDetails.volumes.hostPath.path
    # - resource.ecsClusterDetails.taskDetails.volumes.name
    # - resource.eksClusterDetails.arn
    # - resource.eksClusterDetails.createdAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.eksClusterDetails.name
    # - resource.eksClusterDetails.status
    # - resource.eksClusterDetails.tags.key
    # - resource.eksClusterDetails.tags.value
    # - resource.eksClusterDetails.vpcId
    # - resource.instanceDetails.availabilityZone
    # - resource.instanceDetails.iamInstanceProfile.arn
    # - resource.instanceDetails.iamInstanceProfile.id
    # - resource.instanceDetails.imageDescription
    # - resource.instanceDetails.imageId
    # - resource.instanceDetails.instanceId
    # - resource.instanceDetails.instanceState
    # - resource.instanceDetails.instanceType
    # - resource.instanceDetails.launchTime Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.instanceDetails.networkInterfaces.ipv6Addresses
    # - resource.instanceDetails.networkInterfaces.networkInterfaceId
    # - resource.instanceDetails.networkInterfaces.privateDnsName
    # - resource.instanceDetails.networkInterfaces.privateIpAddress
    # - resource.instanceDetails.networkInterfaces.privateIpAddresses.privateDnsName
    # - resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
    # - resource.instanceDetails.networkInterfaces.publicDnsName
    # - resource.instanceDetails.networkInterfaces.publicIp
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupId
    # - resource.instanceDetails.networkInterfaces.securityGroups.groupName
    # - resource.instanceDetails.networkInterfaces.subnetId
    # - resource.instanceDetails.networkInterfaces.vpcId
    # - resource.instanceDetails.outpostArn
    # - resource.instanceDetails.platform
    # - resource.instanceDetails.productCodes.productCodeId
    # - resource.instanceDetails.productCodes.productCodeType
    # - resource.instanceDetails.tags.key
    # - resource.instanceDetails.tags.value
    # - resource.kubernetesDetails.kubernetesUserDetails.groups
    # - resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.groups
    # - resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.username
    # - resource.kubernetesDetails.kubernetesUserDetails.sessionName
    # - resource.kubernetesDetails.kubernetesUserDetails.uid
    # - resource.kubernetesDetails.kubernetesUserDetails.username
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.containerRuntime
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.id
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.image
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.imagePrefix
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.allowPrivilegeEscalation
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.privileged
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.mountPath
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostIpc
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostNetwork
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.hostPid
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.name
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.namespace
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.serviceAccountName
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.type
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.uid
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.hostPath.path
    # - resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.name
    # - resource.lambdaDetails.description
    # - resource.lambdaDetails.functionArn
    # - resource.lambdaDetails.functionName
    # - resource.lambdaDetails.functionVersion
    # - resource.lambdaDetails.lastModifiedAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.lambdaDetails.revisionId
    # - resource.lambdaDetails.role
    # - resource.lambdaDetails.tags.key
    # - resource.lambdaDetails.tags.value
    # - resource.lambdaDetails.vpcConfig.securityGroups.groupId
    # - resource.lambdaDetails.vpcConfig.securityGroups.groupName
    # - resource.lambdaDetails.vpcConfig.subnetIds
    # - resource.lambdaDetails.vpcConfig.vpcId
    # - resource.rdsDbInstanceDetails.dbClusterIdentifier
    # - resource.rdsDbInstanceDetails.dbInstanceArn
    # - resource.rdsDbInstanceDetails.dbInstanceIdentifier
    # - resource.rdsDbInstanceDetails.dbSecurityGroups.name
    # - resource.rdsDbInstanceDetails.dbSecurityGroups.status
    # - resource.rdsDbInstanceDetails.dbiResourceId
    # - resource.rdsDbInstanceDetails.engine
    # - resource.rdsDbInstanceDetails.engineVersion
    # - resource.rdsDbInstanceDetails.iamDatabaseAuthenticationEnabled
    # - resource.rdsDbInstanceDetails.publiclyAccessible
    # - resource.rdsDbInstanceDetails.vpcId
    # - resource.rdsDbInstanceDetails.vpcSecurityGroups.status
    # - resource.rdsDbInstanceDetails.vpcSecurityGroups.vpcSecurityGroupId
    # - resource.rdsDbUserDetails.application
    # - resource.rdsDbUserDetails.authMethod
    # - resource.rdsDbUserDetails.database
    # - resource.rdsDbUserDetails.ssl
    # - resource.rdsDbUserDetails.user
    # - resource.rdsLimitlessDbDetails.dbClusterIdentifier
    # - resource.rdsLimitlessDbDetails.dbShardGroupArn
    # - resource.rdsLimitlessDbDetails.dbShardGroupIdentifier
    # - resource.rdsLimitlessDbDetails.dbShardGroupResourceId
    # - resource.rdsLimitlessDbDetails.engine
    # - resource.rdsLimitlessDbDetails.engineVersion
    # - resource.rdsLimitlessDbDetails.tags.key
    # - resource.rdsLimitlessDbDetails.tags.value
    # - resource.recoveryPointDetails.backupVaultName
    # - resource.recoveryPointDetails.recoveryPointArn
    # - resource.resourceType
    # - resource.s3BucketDetails.arn
    # - resource.s3BucketDetails.createdAt Type: Timestamp in Unix Epoch
    #   millisecond format. Ex: 1486685375000
    # - resource.s3BucketDetails.defaultServerSideEncryption.encryptionType
    # - resource.s3BucketDetails.defaultServerSideEncryption.kmsMasterKeyArn
    # - resource.s3BucketDetails.name
    # - resource.s3BucketDetails.owner.id
    # - resource.s3BucketDetails.publicAccess.effectivePermission
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicPolicy
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.ignorePublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.restrictPublicBuckets
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicReadAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicWriteAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicPolicy
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.ignorePublicAcls
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.restrictPublicBuckets
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicReadAccess
    # - resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicWriteAccess
    # - resource.s3BucketDetails.s3ObjectDetails.eTag
    # - resource.s3BucketDetails.s3ObjectDetails.hash
    # - resource.s3BucketDetails.s3ObjectDetails.key
    # - resource.s3BucketDetails.s3ObjectDetails.objectArn
    # - resource.s3BucketDetails.s3ObjectDetails.versionId
    # - resource.s3BucketDetails.tags.key
    # - resource.s3BucketDetails.tags.value
    # - resource.s3BucketDetails.type
    # - schemaVersion
    # - service.action.actionType
    # - service.action.awsApiCallAction.api
    # - service.action.awsApiCallAction.callerType
    # - service.action.awsApiCallAction.domainDetails.domain
    # - service.action.awsApiCallAction.errorCode
    # - service.action.awsApiCallAction.remoteAccountDetails.accountId
    # - service.action.awsApiCallAction.remoteAccountDetails.affiliated
    # - service.action.awsApiCallAction.remoteAccountDetails.awsServiceName
    # - service.action.awsApiCallAction.remoteIpDetails.city.cityName
    # - service.action.awsApiCallAction.remoteIpDetails.country.countryCode
    # - service.action.awsApiCallAction.remoteIpDetails.country.countryName
    # - service.action.awsApiCallAction.remoteIpDetails.geoLocation.lat
    # - service.action.awsApiCallAction.remoteIpDetails.geoLocation.lon
    # - service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
    # - service.action.awsApiCallAction.remoteIpDetails.ipAddressV6
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asn
    # - service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
    # - service.action.awsApiCallAction.remoteIpDetails.organization.isp
    # - service.action.awsApiCallAction.remoteIpDetails.organization.org
    # - service.action.awsApiCallAction.serviceName
    # - service.action.awsApiCallAction.userAgent
    # - service.action.dnsRequestAction.blocked
    # - service.action.dnsRequestAction.domain
    # - service.action.dnsRequestAction.domainWithSuffix
    # - service.action.dnsRequestAction.protocol
    # - service.action.dnsRequestAction.vpcOwnerAccountId
    # - service.action.kubernetesApiCallAction.namespace
    # - service.action.kubernetesApiCallAction.parameters
    # - service.action.kubernetesApiCallAction.remoteIpDetails.city.cityName
    # - service.action.kubernetesApiCallAction.remoteIpDetails.country.countryCode
    # - service.action.kubernetesApiCallAction.remoteIpDetails.country.countryName
    # - service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lat
    # - service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lon
    # - service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV4
    # - service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV6
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.asn
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.asnOrg
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.isp
    # - service.action.kubernetesApiCallAction.remoteIpDetails.organization.org
    # - service.action.kubernetesApiCallAction.requestUri
    # - service.action.kubernetesApiCallAction.resource
    # - service.action.kubernetesApiCallAction.resourceName
    # - service.action.kubernetesApiCallAction.sourceIPs
    # - service.action.kubernetesApiCallAction.statusCode
    # - service.action.kubernetesApiCallAction.subresource
    # - service.action.kubernetesApiCallAction.userAgent
    # - service.action.kubernetesApiCallAction.verb
    # - service.action.kubernetesPermissionCheckedDetails.allowed
    # - service.action.kubernetesPermissionCheckedDetails.namespace
    # - service.action.kubernetesPermissionCheckedDetails.resource
    # - service.action.kubernetesPermissionCheckedDetails.verb
    # - service.action.kubernetesRoleBindingDetails.kind
    # - service.action.kubernetesRoleBindingDetails.name
    # - service.action.kubernetesRoleBindingDetails.roleRefKind
    # - service.action.kubernetesRoleBindingDetails.roleRefName
    # - service.action.kubernetesRoleBindingDetails.uid
    # - service.action.kubernetesRoleDetails.kind
    # - service.action.kubernetesRoleDetails.name
    # - service.action.kubernetesRoleDetails.uid
    # - service.action.networkConnectionAction.blocked
    # - service.action.networkConnectionAction.connectionDirection
    # - service.action.networkConnectionAction.localIpDetails.ipAddressV4
    # - service.action.networkConnectionAction.localIpDetails.ipAddressV6
    # - service.action.networkConnectionAction.localNetworkInterface
    # - service.action.networkConnectionAction.localPortDetails.port
    # - service.action.networkConnectionAction.localPortDetails.portName
    # - service.action.networkConnectionAction.protocol
    # - service.action.networkConnectionAction.remoteIpDetails.city.cityName
    # - service.action.networkConnectionAction.remoteIpDetails.country.countryCode
    # - service.action.networkConnectionAction.remoteIpDetails.country.countryName
    # - service.action.networkConnectionAction.remoteIpDetails.geoLocation.lat
    # - service.action.networkConnectionAction.remoteIpDetails.geoLocation.lon
    # - service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
    # - service.action.networkConnectionAction.remoteIpDetails.ipAddressV6
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asn
    # - service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
    # - service.action.networkConnectionAction.remoteIpDetails.organization.isp
    # - service.action.networkConnectionAction.remoteIpDetails.organization.org
    # - service.action.networkConnectionAction.remotePortDetails.port
    # - service.action.networkConnectionAction.remotePortDetails.portName
    # - service.action.portProbeAction.blocked
    # - service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV4
    # - service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV6
    # - service.action.portProbeAction.portProbeDetails.localPortDetails.port
    # - service.action.portProbeAction.portProbeDetails.localPortDetails.portName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.city.cityName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryCode
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryName
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lat
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lon
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV4
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV6
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asn
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asnOrg
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.isp
    # - service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.org
    # - service.action.rdsLoginAttemptAction.loginAttributes.application
    # - service.action.rdsLoginAttemptAction.loginAttributes.failedLoginAttempts
    # - service.action.rdsLoginAttemptAction.loginAttributes.successfulLoginAttempts
    # - service.action.rdsLoginAttemptAction.loginAttributes.user
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.city.cityName
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryCode
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryName
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lat
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lon
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV4
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV6
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asn
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asnOrg
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.isp
    # - service.action.rdsLoginAttemptAction.remoteIpDetails.organization.org
    # - service.additionalInfo.agentDetails.agentId
    # - service.additionalInfo.agentDetails.agentVersion
    # - service.additionalInfo.anomalies.anomalousAPIs
    # - service.additionalInfo.authenticationMethod
    # - service.additionalInfo.averagePacketSizeIn
    # - service.additionalInfo.averagePacketSizeOut
    # - service.additionalInfo.context
    # - service.additionalInfo.domain
    # - service.additionalInfo.inBytes
    # - service.additionalInfo.localNetworkInterfaceOwner
    # - service.additionalInfo.localPort
    # - service.additionalInfo.outBytes
    # - service.additionalInfo.packetsIn
    # - service.additionalInfo.packetsOut
    # - service.additionalInfo.policyArn
    # - service.additionalInfo.policyName
    # - service.additionalInfo.remotePort
    # - service.additionalInfo.sample
    # - service.additionalInfo.scannedPort
    # - service.additionalInfo.threatFileSha256
    # - service.additionalInfo.threatListName
    # - service.additionalInfo.threatName
    # - service.additionalInfo.totalBytesIn
    # - service.additionalInfo.totalBytesOut
    # - service.additionalInfo.type
    # - service.additionalInfo.unusual.asnOrg
    # - service.additionalInfo.unusual.port
    # - service.additionalInfo.unusualProtocol
    # - service.additionalInfo.userAgent.fullUserAgent
    # - service.additionalInfo.userAgent.userAgentCategory
    # - service.additionalInfo.value
    # - service.additionalInfo.vpcOwnerAccountId
    # - service.archived
    # - service.count
    # - service.detection.sequence.actors.id
    # - service.detection.sequence.actors.process.name
    # - service.detection.sequence.actors.process.path
    # - service.detection.sequence.actors.process.sha256
    # - service.detection.sequence.actors.session.createdTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.actors.session.issuer
    # - service.detection.sequence.actors.session.mfaStatus
    # - service.detection.sequence.actors.session.uid
    # - service.detection.sequence.actors.user.account.account
    # - service.detection.sequence.actors.user.account.uid
    # - service.detection.sequence.actors.user.credentialUid
    # - service.detection.sequence.actors.user.name
    # - service.detection.sequence.actors.user.type
    # - service.detection.sequence.actors.user.uid
    # - service.detection.sequence.additionalSequenceTypes
    # - service.detection.sequence.description
    # - service.detection.sequence.endpoints.autonomousSystem.name
    # - service.detection.sequence.endpoints.autonomousSystem.number
    # - service.detection.sequence.endpoints.connection.direction
    # - service.detection.sequence.endpoints.domain
    # - service.detection.sequence.endpoints.id
    # - service.detection.sequence.endpoints.ip
    # - service.detection.sequence.endpoints.location.city
    # - service.detection.sequence.endpoints.location.country
    # - service.detection.sequence.endpoints.location.lat
    # - service.detection.sequence.endpoints.location.lon
    # - service.detection.sequence.endpoints.port
    # - service.detection.sequence.resources.accountId
    # - service.detection.sequence.resources.cloudPartition
    # - service.detection.sequence.resources.data.accessKey.principalId
    # - service.detection.sequence.resources.data.accessKey.userName
    # - service.detection.sequence.resources.data.accessKey.userType
    # - service.detection.sequence.resources.data.autoscalingAutoScalingGroup.ec2InstanceUids
    # - service.detection.sequence.resources.data.cloudformationStack.ec2InstanceUids
    # - service.detection.sequence.resources.data.container.image
    # - service.detection.sequence.resources.data.container.imageUid
    # - service.detection.sequence.resources.data.ec2Image.ec2InstanceUids
    # - service.detection.sequence.resources.data.ec2Instance.availabilityZone
    # - service.detection.sequence.resources.data.ec2Instance.ec2NetworkInterfaceUids
    # - service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.arn
    # - service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.id
    # - service.detection.sequence.resources.data.ec2Instance.imageDescription
    # - service.detection.sequence.resources.data.ec2Instance.instanceState
    # - service.detection.sequence.resources.data.ec2Instance.instanceType
    # - service.detection.sequence.resources.data.ec2Instance.outpostArn
    # - service.detection.sequence.resources.data.ec2Instance.platform
    # - service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeId
    # - service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeType
    # - service.detection.sequence.resources.data.ec2LaunchTemplate.ec2InstanceUids
    # - service.detection.sequence.resources.data.ec2LaunchTemplate.version
    # - service.detection.sequence.resources.data.ec2NetworkInterface.ipv6Addresses
    # - service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateDnsName
    # - service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateIpAddress
    # - service.detection.sequence.resources.data.ec2NetworkInterface.publicIp
    # - service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupId
    # - service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupName
    # - service.detection.sequence.resources.data.ec2NetworkInterface.subNetId
    # - service.detection.sequence.resources.data.ec2NetworkInterface.vpcId
    # - service.detection.sequence.resources.data.ec2Vpc.ec2InstanceUids
    # - service.detection.sequence.resources.data.ecsCluster.ec2InstanceUids
    # - service.detection.sequence.resources.data.ecsCluster.status
    # - service.detection.sequence.resources.data.ecsTask.containerUids
    # - service.detection.sequence.resources.data.ecsTask.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.ecsTask.launchType
    # - service.detection.sequence.resources.data.ecsTask.taskDefinitionArn
    # - service.detection.sequence.resources.data.eksCluster.arn
    # - service.detection.sequence.resources.data.eksCluster.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.eksCluster.ec2InstanceUids
    # - service.detection.sequence.resources.data.eksCluster.status
    # - service.detection.sequence.resources.data.eksCluster.vpcId
    # - service.detection.sequence.resources.data.iamInstanceProfile.ec2InstanceUids
    # - service.detection.sequence.resources.data.iamInstanceProfile.id
    # - service.detection.sequence.resources.data.kubernetesWorkload.containerUids
    # - service.detection.sequence.resources.data.kubernetesWorkload.namespace
    # - service.detection.sequence.resources.data.kubernetesWorkload.type
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclAccess
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclIgnoreBehavior
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicBucketRestrictBehavior
    # - service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicPolicyAccess
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclAccess
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclIgnoreBehavior
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicBucketRestrictBehavior
    # - service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicPolicyAccess
    # - service.detection.sequence.resources.data.s3Bucket.createdAt Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.resources.data.s3Bucket.effectivePermission
    # - service.detection.sequence.resources.data.s3Bucket.encryptionKeyArn
    # - service.detection.sequence.resources.data.s3Bucket.encryptionType
    # - service.detection.sequence.resources.data.s3Bucket.ownerId
    # - service.detection.sequence.resources.data.s3Bucket.publicReadAccess
    # - service.detection.sequence.resources.data.s3Bucket.publicWriteAccess
    # - service.detection.sequence.resources.data.s3Bucket.s3ObjectUids
    # - service.detection.sequence.resources.data.s3Object.eTag
    # - service.detection.sequence.resources.data.s3Object.key
    # - service.detection.sequence.resources.data.s3Object.versionId
    # - service.detection.sequence.resources.name
    # - service.detection.sequence.resources.region
    # - service.detection.sequence.resources.resourceType
    # - service.detection.sequence.resources.service
    # - service.detection.sequence.resources.tags.key
    # - service.detection.sequence.resources.tags.value
    # - service.detection.sequence.resources.uid
    # - service.detection.sequence.sequenceIndicators.key
    # - service.detection.sequence.sequenceIndicators.title
    # - service.detection.sequence.sequenceIndicators.values
    # - service.detection.sequence.signals.actorIds
    # - service.detection.sequence.signals.count
    # - service.detection.sequence.signals.createdAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.description
    # - service.detection.sequence.signals.endpointIds
    # - service.detection.sequence.signals.firstSeenAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.lastSeenAt Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.signals.name
    # - service.detection.sequence.signals.resourceUids
    # - service.detection.sequence.signals.severity
    # - service.detection.sequence.signals.signalIndicators.key
    # - service.detection.sequence.signals.signalIndicators.title
    # - service.detection.sequence.signals.signalIndicators.values
    # - service.detection.sequence.signals.type
    # - service.detection.sequence.signals.uid
    # - service.detection.sequence.signals.updatedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.detection.sequence.uid
    # - service.detectorId
    # - service.ebsVolumeScanDetails.scanCompletedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.count
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.severity
    # - service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.threatName
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.files
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.totalGb
    # - service.ebsVolumeScanDetails.scanDetections.scannedItemCount.volumes
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.itemCount
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.shortened
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.fileName
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.filePath
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.hash
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.volumeArn
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.itemCount
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.name
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.severity
    # - service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.uniqueThreatNameCount
    # - service.ebsVolumeScanDetails.scanDetections.threatsDetectedItemCount.files
    # - service.ebsVolumeScanDetails.scanId
    # - service.ebsVolumeScanDetails.scanStartedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.ebsVolumeScanDetails.scanType
    # - service.ebsVolumeScanDetails.sources
    # - service.ebsVolumeScanDetails.triggerFindingId
    # - service.eventFirstSeen Type: Timestamp in Unix Epoch millisecond
    #   format. Ex: 1486685375000
    # - service.eventLastSeen Type: Timestamp in Unix Epoch millisecond
    #   format. Ex: 1486685375000
    # - service.evidence.threatIntelligenceDetails.threatFileSha256
    # - service.evidence.threatIntelligenceDetails.threatListName
    # - service.evidence.threatIntelligenceDetails.threatNames
    # - service.featureName
    # - service.malwareScanDetails.scanCategory
    # - service.malwareScanDetails.scanConfiguration.incrementalScanDetails.baselineResourceArn
    # - service.malwareScanDetails.scanConfiguration.triggerType
    # - service.malwareScanDetails.scanId
    # - service.malwareScanDetails.scanType
    # - service.malwareScanDetails.threats.count
    # - service.malwareScanDetails.threats.hash
    # - service.malwareScanDetails.threats.itemDetails.additionalInfo.deviceName
    # - service.malwareScanDetails.threats.itemDetails.additionalInfo.versionId
    # - service.malwareScanDetails.threats.itemDetails.hash
    # - service.malwareScanDetails.threats.itemDetails.itemPath
    # - service.malwareScanDetails.threats.itemDetails.resourceArn
    # - service.malwareScanDetails.threats.itemPaths.hash
    # - service.malwareScanDetails.threats.itemPaths.nestedItemPath
    # - service.malwareScanDetails.threats.name
    # - service.malwareScanDetails.threats.source
    # - service.malwareScanDetails.uniqueThreatCount
    # - service.resourceRole
    # - service.runtimeDetails.context.addressFamily
    # - service.runtimeDetails.context.commandLineExample
    # - service.runtimeDetails.context.fileOperation
    # - service.runtimeDetails.context.filePath
    # - service.runtimeDetails.context.fileSystemType
    # - service.runtimeDetails.context.flags
    # - service.runtimeDetails.context.ianaProtocolNumber
    # - service.runtimeDetails.context.ldPreloadValue
    # - service.runtimeDetails.context.libraryPath
    # - service.runtimeDetails.context.memoryRegions
    # - service.runtimeDetails.context.modifiedAt Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.euid
    # - service.runtimeDetails.context.modifyingProcess.executablePath
    # - service.runtimeDetails.context.modifyingProcess.executableSha256
    # - service.runtimeDetails.context.modifyingProcess.lineage.euid
    # - service.runtimeDetails.context.modifyingProcess.lineage.executablePath
    # - service.runtimeDetails.context.modifyingProcess.lineage.name
    # - service.runtimeDetails.context.modifyingProcess.lineage.namespacePid
    # - service.runtimeDetails.context.modifyingProcess.lineage.parentUuid
    # - service.runtimeDetails.context.modifyingProcess.lineage.pid
    # - service.runtimeDetails.context.modifyingProcess.lineage.startTime
    #   Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.lineage.userId
    # - service.runtimeDetails.context.modifyingProcess.lineage.uuid
    # - service.runtimeDetails.context.modifyingProcess.name
    # - service.runtimeDetails.context.modifyingProcess.namespacePid
    # - service.runtimeDetails.context.modifyingProcess.parentUuid
    # - service.runtimeDetails.context.modifyingProcess.pid
    # - service.runtimeDetails.context.modifyingProcess.pwd
    # - service.runtimeDetails.context.modifyingProcess.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.modifyingProcess.user
    # - service.runtimeDetails.context.modifyingProcess.userId
    # - service.runtimeDetails.context.modifyingProcess.uuid
    # - service.runtimeDetails.context.moduleFilePath
    # - service.runtimeDetails.context.moduleName
    # - service.runtimeDetails.context.moduleSha256
    # - service.runtimeDetails.context.mountSource
    # - service.runtimeDetails.context.mountTarget
    # - service.runtimeDetails.context.relatedFilePaths
    # - service.runtimeDetails.context.releaseAgentPath
    # - service.runtimeDetails.context.runcBinaryPath
    # - service.runtimeDetails.context.scriptPath
    # - service.runtimeDetails.context.serviceName
    # - service.runtimeDetails.context.shellHistoryFilePath
    # - service.runtimeDetails.context.socketPath
    # - service.runtimeDetails.context.targetProcess.euid
    # - service.runtimeDetails.context.targetProcess.executablePath
    # - service.runtimeDetails.context.targetProcess.executableSha256
    # - service.runtimeDetails.context.targetProcess.lineage.euid
    # - service.runtimeDetails.context.targetProcess.lineage.executablePath
    # - service.runtimeDetails.context.targetProcess.lineage.name
    # - service.runtimeDetails.context.targetProcess.lineage.namespacePid
    # - service.runtimeDetails.context.targetProcess.lineage.parentUuid
    # - service.runtimeDetails.context.targetProcess.lineage.pid
    # - service.runtimeDetails.context.targetProcess.lineage.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.targetProcess.lineage.userId
    # - service.runtimeDetails.context.targetProcess.lineage.uuid
    # - service.runtimeDetails.context.targetProcess.name
    # - service.runtimeDetails.context.targetProcess.namespacePid
    # - service.runtimeDetails.context.targetProcess.parentUuid
    # - service.runtimeDetails.context.targetProcess.pid
    # - service.runtimeDetails.context.targetProcess.pwd
    # - service.runtimeDetails.context.targetProcess.startTime Type:
    #   Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.context.targetProcess.user
    # - service.runtimeDetails.context.targetProcess.userId
    # - service.runtimeDetails.context.targetProcess.uuid
    # - service.runtimeDetails.context.threatFilePath
    # - service.runtimeDetails.context.toolCategory
    # - service.runtimeDetails.context.toolName
    # - service.runtimeDetails.process.euid
    # - service.runtimeDetails.process.executablePath
    # - service.runtimeDetails.process.executableSha256
    # - service.runtimeDetails.process.lineage.euid
    # - service.runtimeDetails.process.lineage.executablePath
    # - service.runtimeDetails.process.lineage.name
    # - service.runtimeDetails.process.lineage.namespacePid
    # - service.runtimeDetails.process.lineage.parentUuid
    # - service.runtimeDetails.process.lineage.pid
    # - service.runtimeDetails.process.lineage.startTime Type: Timestamp in
    #   Unix Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.process.lineage.userId
    # - service.runtimeDetails.process.lineage.uuid
    # - service.runtimeDetails.process.name
    # - service.runtimeDetails.process.namespacePid
    # - service.runtimeDetails.process.parentUuid
    # - service.runtimeDetails.process.pid
    # - service.runtimeDetails.process.pwd
    # - service.runtimeDetails.process.startTime Type: Timestamp in Unix
    #   Epoch millisecond format. Ex: 1486685375000
    # - service.runtimeDetails.process.user
    # - service.runtimeDetails.process.userId
    # - service.runtimeDetails.process.uuid
    # - service.serviceName
    # - service.userFeedback
    # - severity To configure severity based filters, use the following for
    #   the
    #   [FindingCriteria](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_FindingCriteria.html)
    #   condition: **Low**: `["1", "2", "3"]`
    # - **Medium**: `["4", "5", "6"]`
    # - **High**: `["7", "8"]`
    # - **Critical**: `["9", "10"]`
    #
    # For more information, see [Findings severity
    # levels](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html)
    # in the *Amazon GuardDuty User Guide*.
    #
    # type
    #
    # updatedAt
    #
    # Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
    member finding_criteria : AWS::GuardDuty::FindingCriteria, "findingCriteria"

    define_shape_methods
  end

  class UpdateFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UpdateFindingsFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that is associated with the findings for which
    # you want to update the feedback.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The IDs of the findings that you want to mark as useful or not useful.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # **Required.**
    # The feedback for the finding.
    member feedback : (AWS::GuardDuty::Feedback | ::String), "feedback", converter: AWS::GuardDuty::Converters::Feedback, required: true

    # Additional feedback about the GuardDuty findings.
    member comments : ::String, "comments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " detector_id="
      @detector_id.inspect(io)
      io << ", finding_ids="
      @finding_ids.inspect(io)
      io << ", feedback="
      @feedback.inspect(io)
      io << ", comments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFindingsFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detectorID that specifies the GuardDuty service whose IPSet you
    # want to update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that specifies the IPSet that you want to update.
    member ip_set_id : ::String, "IpSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "IpSetId"}

    # The unique ID that specifies the IPSet that you want to update.
    member name : ::String, "name"

    # The updated URI of the file that contains the IPSet.
    member location : ::String, "location"

    # The updated Boolean value that specifies whether the IPSet is active
    # or not.
    member activate : ::Bool, "activate"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class UpdateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMalwareProtectionPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier associated with the Malware Protection plan.
    member malware_protection_plan_id : ::String, "MalwareProtectionPlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "MalwareProtectionPlanId"}

    # Amazon Resource Name (ARN) of the IAM role with permissions to scan
    # and add tags to the associated protected resource.
    member role : ::String, "role"

    # Information about whether the tags will be added to the S3 object
    # after scanning.
    member actions : AWS::GuardDuty::MalwareProtectionPlanActions, "actions"

    # Information about the protected resource that is associated with the
    # created Malware Protection plan. Presently, `S3Bucket` is the only
    # supported protected resource.
    member protected_resource : AWS::GuardDuty::UpdateProtectedResource, "protectedResource"

    define_shape_methods
  end

  class UpdateMalwareScanSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the detector that specifies the GuardDuty service
    # where you want to update scan settings.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # Represents the criteria to be used in the filter for selecting
    # resources to scan.
    member scan_resource_criteria : AWS::GuardDuty::ScanResourceCriteria, "scanResourceCriteria"

    # An enum value representing possible snapshot preservation settings.
    member ebs_snapshot_preservation : (AWS::GuardDuty::EbsSnapshotPreservation | ::String), "ebsSnapshotPreservation", converter: AWS::GuardDuty::Converters::EbsSnapshotPreservation

    define_shape_methods
  end

  class UpdateMalwareScanSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMemberDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detector ID of the administrator account.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # A list of member account IDs to be updated.
    member account_ids : ::Array(::String), "accountIds", required: true

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources will be updated.
    member data_sources : AWS::GuardDuty::DataSourceConfigurations, "dataSources"

    # A list of features that will be updated for the specified member
    # accounts.
    member features : ::Array(AWS::GuardDuty::MemberFeaturesConfiguration), "features"

    define_shape_methods
  end

  class UpdateMemberDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of member account IDs that were unable to be processed along
    # with an explanation for why they were not processed.
    member unprocessed_accounts : ::Array(AWS::GuardDuty::UnprocessedAccount), "unprocessedAccounts", required: true

    define_shape_methods
  end

  class UpdateOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector that configures the delegated administrator.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Deprecated.** This field is deprecated, use
    # AutoEnableOrganizationMembers instead
    #
    # Represents whether to automatically enable member accounts in the
    # organization. This applies to only new member accounts, not the
    # existing member accounts. When a new account joins the organization,
    # the chosen features will be enabled for them by default.
    #
    # Even though this is still supported, we recommend using
    # `AutoEnableOrganizationMembers` to achieve the similar results. You
    # must provide a value for either `autoEnableOrganizationMembers` or
    # `autoEnable`.
    member auto_enable : ::Bool, "autoEnable"

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # Describes which data sources will be updated.
    member data_sources : AWS::GuardDuty::OrganizationDataSourceConfigurations, "dataSources"

    # A list of features that will be configured for the organization.
    member features : ::Array(AWS::GuardDuty::OrganizationFeatureConfiguration), "features"

    # Indicates the auto-enablement configuration of GuardDuty for the
    # member accounts in the organization. You must provide a value for
    # either `autoEnableOrganizationMembers` or `autoEnable`.
    #
    # Use one of the following configuration values for
    # `autoEnableOrganizationMembers`:
    #
    # - `NEW`: Indicates that when a new account joins the organization,
    #   they will have GuardDuty enabled automatically.
    # - `ALL`: Indicates that all accounts in the organization have
    #   GuardDuty enabled automatically. This includes `NEW` accounts that
    #   join the organization and accounts that may have been suspended or
    #   removed from the organization in GuardDuty. It may take up to 24
    #   hours to update the configuration for all the member accounts.
    # - `NONE`: Indicates that GuardDuty will not be automatically enabled
    #   for any account in the organization. The administrator must manage
    #   GuardDuty for each account in the organization individually. When
    #   you update the auto-enable setting from `ALL` or `NEW` to `NONE`,
    #   this action doesn't disable the corresponding option for your
    #   existing accounts. This configuration will apply to the new accounts
    #   that join the organization. After you update the auto-enable
    #   settings, no new account will have the corresponding option as
    #   enabled.
    member auto_enable_organization_members : (AWS::GuardDuty::AutoEnableMembers | ::String), "autoEnableOrganizationMembers", converter: AWS::GuardDuty::Converters::AutoEnableMembers

    define_shape_methods
  end

  class UpdateOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about the protected resource that is associated with the
  # created Malware Protection plan. Presently, `S3Bucket` is the only
  # supported protected resource.
  class UpdateProtectedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about the protected S3 bucket resource.
    member s3_bucket : AWS::GuardDuty::UpdateS3BucketResource, "s3Bucket"

    define_shape_methods
  end

  class UpdatePublishingDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the detector associated with the publishing destinations to
    # update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The ID of the publishing destination to update.
    member destination_id : ::String, "DestinationId", ignore_serialize: true, required: true, http: {location: :label, wire: "DestinationId"}

    # A `DestinationProperties` object that includes the `DestinationArn`
    # and `KmsKeyArn` of the publishing destination.
    member destination_properties : AWS::GuardDuty::DestinationProperties, "destinationProperties"

    define_shape_methods
  end

  class UpdatePublishingDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about the protected S3 bucket resource.
  class UpdateS3BucketResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about the specified object prefixes. The S3 object will be
    # scanned only if it belongs to any of the specified object prefixes.
    member object_prefixes : ::Array(::String), "objectPrefixes"

    define_shape_methods
  end

  class UpdateThreatEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector associated with the threat
    # entity set that you want to update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The ID returned by GuardDuty after updating the threat entity set
    # resource.
    member threat_entity_set_id : ::String, "ThreatEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatEntitySetId"}

    # A user-friendly name to identify the trusted entity set.
    #
    # The name of your list can include lowercase letters, uppercase
    # letters, numbers, dash (-), and underscore (_).
    member name : ::String, "name"

    # The URI of the file that contains the trusted entity set.
    member location : ::String, "location"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # A boolean value that indicates whether GuardDuty is to start using
    # this updated threat entity set. After you update an entity set, you
    # will need to activate it again. It might take up to 15 minutes for the
    # updated entity set to be effective.
    member activate : ::Bool, "activate"

    define_shape_methods
  end

  class UpdateThreatEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateThreatIntelSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The detectorID that specifies the GuardDuty service whose
    # ThreatIntelSet you want to update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The unique ID that specifies the ThreatIntelSet that you want to
    # update.
    member threat_intel_set_id : ::String, "ThreatIntelSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "ThreatIntelSetId"}

    # The unique ID that specifies the ThreatIntelSet that you want to
    # update.
    member name : ::String, "name"

    # The updated URI of the file that contains the ThreateIntelSet.
    member location : ::String, "location"

    # The updated Boolean value that specifies whether the ThreateIntelSet
    # is active or not.
    member activate : ::Bool, "activate"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class UpdateThreatIntelSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTrustedEntitySetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the GuardDuty detector associated with the threat
    # entity set that you want to update.
    #
    # To find the `detectorId` in the current Region, see the Settings page
    # in the GuardDuty console, or run the
    # [ListDetectors](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html)
    # API.
    member detector_id : ::String, "DetectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "DetectorId"}

    # **Required.**
    # The ID returned by GuardDuty after updating the trusted entity set
    # resource.
    member trusted_entity_set_id : ::String, "TrustedEntitySetId", ignore_serialize: true, required: true, http: {location: :label, wire: "TrustedEntitySetId"}

    # A user-friendly name to identify the trusted entity set.
    #
    # The name of your list can include lowercase letters, uppercase
    # letters, numbers, dash (-), and underscore (_).
    member name : ::String, "name"

    # The URI of the file that contains the trusted entity set.
    member location : ::String, "location"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket
    # specified in the **location** parameter.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # A boolean value that indicates whether GuardDuty is to start using
    # this updated trusted entity set. After you update an entity set, you
    # will need to activate it again. It might take up to 15 minutes for the
    # updated entity set to be effective.
    member activate : ::Bool, "activate"

    define_shape_methods
  end

  class UpdateTrustedEntitySetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information on the total of usage based on account IDs.
  class UsageAccountResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Account ID that generated usage.
    member account_id : ::String, "accountId"

    # Represents the total of usage for the Account ID.
    member total : AWS::GuardDuty::Total, "total"

    define_shape_methods
  end

  # Contains information about the criteria used to query usage statistics.
  class UsageCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account IDs to aggregate usage statistics from.
    member account_ids : ::Array(::String), "accountIds"

    # **Deprecated.** This parameter is deprecated, use Features instead
    #
    # The data sources to aggregate usage statistics from.
    member data_sources : ::Array((AWS::GuardDuty::DataSource | ::String)), "dataSources", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::DataSource)

    # The resources to aggregate usage statistics from. Only accepts exact
    # resource names.
    member resources : ::Array(::String), "resources"

    # The features to aggregate usage statistics from.
    member features : ::Array((AWS::GuardDuty::UsageFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::GuardDuty::Converters::UsageFeature)

    define_shape_methods
  end

  # Contains information on the result of usage based on data source type.
  class UsageDataSourceResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data source type that generated usage.
    member data_source : (AWS::GuardDuty::DataSource | ::String), "dataSource", converter: AWS::GuardDuty::Converters::DataSource

    # Represents the total of usage for the specified data source.
    member total : AWS::GuardDuty::Total, "total"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::UsageFeature, UsageFeature,
    {FlowLogs, "FLOW_LOGS", ""},
    {CloudTrail, "CLOUD_TRAIL", ""},
    {DnsLogs, "DNS_LOGS", ""},
    {S3DataEvents, "S3_DATA_EVENTS", ""},
    {EksAuditLogs, "EKS_AUDIT_LOGS", ""},
    {EbsMalwareProtection, "EBS_MALWARE_PROTECTION", ""},
    {RdsLoginEvents, "RDS_LOGIN_EVENTS", ""},
    {LambdaNetworkLogs, "LAMBDA_NETWORK_LOGS", ""},
    {EksRuntimeMonitoring, "EKS_RUNTIME_MONITORING", ""},
    {Ec2RuntimeMonitoring, "EC2_RUNTIME_MONITORING", ""},
    {FargateRuntimeMonitoring, "FARGATE_RUNTIME_MONITORING", ""},
    {RdsDbiProtectionProvisioned, "RDS_DBI_PROTECTION_PROVISIONED", ""},
    {RdsDbiProtectionServerless, "RDS_DBI_PROTECTION_SERVERLESS", ""},
    {RdsDbiProtectionLimitless, "RDS_DBI_PROTECTION_LIMITLESS", "Usage attributed to RDS Protection database infrastructure monitoring for\nAmazon Aurora DSQL Limitless databases."},
    {RdsDataActivityDbiProtectionProvisioned, "RDS_DATA_ACTIVITY_DBI_PROTECTION_PROVISIONED", "Usage attributed to RDS Data Activity Monitoring for provisioned Amazon\nRDS databases."},
    {RdsDataActivityDbiProtectionServerless, "RDS_DATA_ACTIVITY_DBI_PROTECTION_SERVERLESS", "Usage attributed to RDS Data Activity Monitoring for Amazon Aurora\nServerless databases."},
    {RdsDataActivityDbiProtectionLimitless, "RDS_DATA_ACTIVITY_DBI_PROTECTION_LIMITLESS", "Usage attributed to RDS Data Activity Monitoring for Amazon Aurora DSQL\nLimitless databases."},
    {AiProtection, "AI_PROTECTION", ""},
  )

  # Contains information about the result of the total usage based on the
  # feature.
  class UsageFeatureResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The feature that generated the usage cost.
    member feature : (AWS::GuardDuty::UsageFeature | ::String), "feature", converter: AWS::GuardDuty::Converters::UsageFeature

    member total : AWS::GuardDuty::Total, "total"

    define_shape_methods
  end

  # Contains information on the sum of usage based on an Amazon Web Services
  # resource.
  class UsageResourceResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services resource that generated usage.
    member resource : ::String, "resource"

    # Represents the sum total of usage for the specified resource type.
    member total : AWS::GuardDuty::Total, "total"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GuardDuty::UsageStatisticType, UsageStatisticType,
    {SumByAccount, "SUM_BY_ACCOUNT", ""},
    {SumByDataSource, "SUM_BY_DATA_SOURCE", ""},
    {SumByResource, "SUM_BY_RESOURCE", ""},
    {TopResources, "TOP_RESOURCES", ""},
    {SumByFeatures, "SUM_BY_FEATURES", ""},
    {TopAccountsByFeature, "TOP_ACCOUNTS_BY_FEATURE", ""},
  )

  # Contains the result of GuardDuty usage. If a UsageStatisticType is
  # provided the result for other types will be null.
  class UsageStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The usage statistic sum organized by account ID.
    member sum_by_account : ::Array(AWS::GuardDuty::UsageAccountResult), "sumByAccount"

    # Lists the top 50 accounts by feature that have generated the most
    # GuardDuty usage, in the order from most to least expensive.
    #
    # Currently, this doesn't support `RDS_LOGIN_EVENTS`.
    member top_accounts_by_feature : ::Array(AWS::GuardDuty::UsageTopAccountsResult), "topAccountsByFeature"

    # The usage statistic sum organized by on data source.
    member sum_by_data_source : ::Array(AWS::GuardDuty::UsageDataSourceResult), "sumByDataSource"

    # The usage statistic sum organized by resource.
    member sum_by_resource : ::Array(AWS::GuardDuty::UsageResourceResult), "sumByResource"

    # Lists the top 50 resources that have generated the most GuardDuty
    # usage, in order from most to least expensive.
    member top_resources : ::Array(AWS::GuardDuty::UsageResourceResult), "topResources"

    # The usage statistic sum organized by feature.
    member sum_by_feature : ::Array(AWS::GuardDuty::UsageFeatureResult), "sumByFeature"

    define_shape_methods
  end

  # Contains information on the total of usage based on the topmost 50
  # account IDs.
  class UsageTopAccountResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique account ID.
    member account_id : ::String, "accountId"

    member total : AWS::GuardDuty::Total, "total"

    define_shape_methods
  end

  # Information about the usage statistics, calculated by top accounts by
  # feature.
  class UsageTopAccountsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Features by which you can generate the usage statistics.
    #
    # `RDS_LOGIN_EVENTS` is currently not supported with
    # `topAccountsByFeature`.
    member feature : (AWS::GuardDuty::UsageFeature | ::String), "feature", converter: AWS::GuardDuty::Converters::UsageFeature

    # The accounts that contributed to the total usage cost.
    member accounts : ::Array(AWS::GuardDuty::UsageTopAccountResult), "accounts"

    define_shape_methods
  end

  # Contains information about the user involved in the attack sequence.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the user.
    member uid : ::String, "uid", required: true

    # **Required.**
    # The type of the user.
    member type_ : ::String, "type", required: true

    # The credentials of the user ID.
    member credential_uid : ::String, "credentialUid"

    # Contains information about the Amazon Web Services account within
    # which the activity took place. This is not necessarily the account
    # that owns the user identity.
    member account : AWS::GuardDuty::Account, "account"

    define_shape_methods
  end

  # Volume used by the Kubernetes workload.
  class Volume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Volume name.
    member name : ::String, "name"

    # Represents a pre-existing file or directory on the host machine that
    # the volume maps to.
    member host_path : AWS::GuardDuty::HostPath, "hostPath"

    define_shape_methods
  end

  # Contains EBS volume details.
  class VolumeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # EBS volume ARN information.
    member volume_arn : ::String, "volumeArn"

    # The EBS volume type.
    member volume_type : ::String, "volumeType"

    # The device name for the EBS volume.
    member device_name : ::String, "deviceName"

    # EBS volume size in GB.
    member volume_size_in_gb : ::Int32, "volumeSizeInGB"

    # EBS volume encryption type.
    member encryption_type : ::String, "encryptionType"

    # Snapshot ARN of the EBS volume.
    member snapshot_arn : ::String, "snapshotArn"

    # KMS key ARN used to encrypt the EBS volume.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Container volume mount.
  class VolumeMount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Volume mount name.
    member name : ::String, "name"

    # Volume mount path.
    member mount_path : ::String, "mountPath"

    define_shape_methods
  end

  # Amazon Virtual Private Cloud configuration details associated with your
  # Lambda function.
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of the subnets that are associated with your Lambda
    # function.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The identifier of the Amazon Virtual Private Cloud.
    member vpc_id : ::String, "vpcId"

    # The identifier of the security group attached to the Lambda function.
    member security_groups : ::Array(AWS::GuardDuty::SecurityGroup), "securityGroups"

    define_shape_methods
  end
end
