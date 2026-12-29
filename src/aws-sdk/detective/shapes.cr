require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Detective
  class AcceptInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph that the member account is accepting the
    # invitation for.
    #
    # The member account status in the behavior graph must be `INVITED`.
    member graph_arn : ::String, "GraphArn", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The SDK default error code associated with the access denied
    # exception.
    member error_code : (AWS::Detective::ErrorCode | ::String), "ErrorCode", converter: AWS::Detective::Converters::ErrorCode

    # The SDK default explanation of why access was denied.
    member error_code_reason : ::String, "ErrorCodeReason"

    # The error code associated with the access denied exception.
    member sub_error_code : (AWS::Detective::ErrorCode | ::String), "SubErrorCode", converter: AWS::Detective::Converters::ErrorCode

    # An explanation of why access was denied.
    member sub_error_code_reason : ::String, "SubErrorCodeReason"

    define_shape_methods
  end

  # The request issuer does not have permission to access this resource or
  # perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # An Amazon Web Services account that is the administrator account of or a
  # member of a behavior graph.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account identifier of the Amazon Web Services account.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The Amazon Web Services account root user email address for the Amazon
    # Web Services account.
    member email_address : ::String, "EmailAddress", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the Detective administrator account for an
  # organization.
  class Administrator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account identifier of the Detective
    # administrator account for the organization.
    member account_id : ::String, "AccountId"

    # The ARN of the organization behavior graph.
    member graph_arn : ::String, "GraphArn"

    # The date and time when the Detective administrator account was
    # enabled. The value is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member delegation_time : ::Time, "DelegationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class BatchGetGraphMemberDatasourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The list of Amazon Web Services accounts to get data source package
    # information on.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class BatchGetGraphMemberDatasourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details on the status of data source packages for members of the
    # behavior graph.
    member member_datasources : ::Array(AWS::Detective::MembershipDatasources), "MemberDatasources"

    # Accounts that data source package information could not be retrieved
    # for.
    member unprocessed_accounts : ::Array(AWS::Detective::UnprocessedAccount), "UnprocessedAccounts"

    define_shape_methods
  end

  class BatchGetMembershipDatasourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arns : ::Array(::String), "GraphArns", required: true

    define_shape_methods
  end

  class BatchGetMembershipDatasourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details on the data source package history for an member of the
    # behavior graph.
    member membership_datasources : ::Array(AWS::Detective::MembershipDatasources), "MembershipDatasources"

    # Graphs that data source package information could not be retrieved
    # for.
    member unprocessed_graphs : ::Array(AWS::Detective::UnprocessedGraph), "UnprocessedGraphs"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request attempted an invalid action.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tags to assign to the new behavior graph. You can add up to 50
    # tags. For each tag, you provide the tag key and the tag value. Each
    # tag key can contain up to 128 characters. Each tag value can contain
    # up to 256 characters.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the new behavior graph.
    member graph_arn : ::String, "GraphArn"

    define_shape_methods
  end

  class CreateMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # Customized message text to include in the invitation email message to
    # the invited member accounts.
    member message : ::String, "Message"

    # if set to `true`, then the invited accounts do not receive email
    # notifications. By default, this is set to `false`, and the invited
    # accounts receive email notifications.
    #
    # Organization accounts in the organization behavior graph do not
    # receive email notifications.
    member disable_email_notification : ::Bool, "DisableEmailNotification"

    # **Required.**
    # The list of Amazon Web Services accounts to invite or to enable. You
    # can invite or enable up to 50 accounts at a time. For each invited
    # account, the account list contains the account identifier and the
    # Amazon Web Services account root user email address. For organization
    # accounts in the organization behavior graph, the email address is not
    # required.
    member accounts : ::Array(AWS::Detective::Account), "Accounts", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " graph_arn="
      @graph_arn.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", disable_email_notification="
      @disable_email_notification.inspect(io)
      io << ", accounts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The set of member account invitation or enablement requests that
    # Detective was able to process. This includes accounts that are being
    # verified, that failed verification, and that passed verification and
    # are being sent an invitation or are being enabled.
    member members : ::Array(AWS::Detective::MemberDetail), "Members"

    # The list of accounts for which Detective was unable to process the
    # invitation or enablement request. For each account, the list provides
    # the reason why the request could not be processed. The list includes
    # accounts that are already member accounts in the behavior graph.
    member unprocessed_accounts : ::Array(AWS::Detective::UnprocessedAccount), "UnprocessedAccounts"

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

  ::AWS::Core.define_aws_enum(::AWS::Detective::DatasourcePackage, DatasourcePackage,
    {DetectiveCore, "DETECTIVE_CORE", ""},
    {EksAudit, "EKS_AUDIT", ""},
    {AsffSecurityhubFinding, "ASFF_SECURITYHUB_FINDING", ""},
  )

  # Details about the data source packages ingested by your behavior graph.
  class DatasourcePackageIngestDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details on which data source packages are ingested for a member
    # account.
    member datasource_package_ingest_state : (AWS::Detective::DatasourcePackageIngestState | ::String), "DatasourcePackageIngestState", converter: AWS::Detective::Converters::DatasourcePackageIngestState

    # The date a data source package was enabled for this account
    member last_ingest_state_change : ::Hash((AWS::Detective::DatasourcePackageIngestState | ::String), AWS::Detective::TimestampForCollection), "LastIngestStateChange", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackageIngestState, AWS::JSON::IdentityConverter(AWS::Detective::TimestampForCollection))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::DatasourcePackageIngestState, DatasourcePackageIngestState,
    {Started, "STARTED", ""},
    {Stopped, "STOPPED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information on the usage of a data source package in the behavior graph.
  class DatasourcePackageUsageInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total volume of data in bytes per day ingested for a given data source
    # package.
    member volume_usage_in_bytes : ::Int64, "VolumeUsageInBytes"

    # The data and time when the member account data volume was last
    # updated. The value is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member volume_usage_update_time : ::Time, "VolumeUsageUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains details on the time range used to filter data.
  class DateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A timestamp representing the start of the time period from when data
    # is filtered, including the start date.
    member start_inclusive : ::Time, "StartInclusive", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A timestamp representing the end date of the time period until when
    # data is filtered, including the end date.
    member end_inclusive : ::Time, "EndInclusive", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class DeleteGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to disable.
    member graph_arn : ::String, "GraphArn", required: true

    define_shape_methods
  end

  class DeleteMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to remove members from.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The list of Amazon Web Services account identifiers for the member
    # accounts to remove from the behavior graph. You can remove up to 50
    # member accounts at a time.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class DeleteMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Amazon Web Services account identifiers for the member
    # accounts that Detective successfully removed from the behavior graph.
    member account_ids : ::Array(::String), "AccountIds"

    # The list of member accounts that Detective was not able to remove from
    # the behavior graph. For each member account, provides the reason that
    # the deletion could not be processed.
    member unprocessed_accounts : ::Array(AWS::Detective::UnprocessedAccount), "UnprocessedAccounts"

    define_shape_methods
  end

  class DescribeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the organization behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    define_shape_methods
  end

  class DescribeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether to automatically enable new organization accounts as
    # member accounts in the organization behavior graph.
    member auto_enable : ::Bool, "AutoEnable", default: false

    define_shape_methods
  end

  class DisassociateMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to remove the member account from.
    #
    # The member account's member status in the behavior graph must be
    # `ENABLED`.
    member graph_arn : ::String, "GraphArn", required: true

    define_shape_methods
  end

  class EnableOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account identifier of the account to designate
    # as the Detective administrator account for the organization.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::EntityType, EntityType,
    {IamRole, "IAM_ROLE", ""},
    {IamUser, "IAM_USER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Detective::ErrorCode, ErrorCode,
    {InvalidGraphArn, "INVALID_GRAPH_ARN", ""},
    {InvalidRequestBody, "INVALID_REQUEST_BODY", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Detective::Field, Field,
    {Severity, "SEVERITY", ""},
    {Status, "STATUS", ""},
    {CreatedTime, "CREATED_TIME", ""},
  )

  # Details on the criteria used to define the filter for investigation
  # results.
  class FilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter the investigation results based on the severity.
    member severity : AWS::Detective::StringFilter, "Severity"

    # Filter the investigation results based on the status.
    member status : AWS::Detective::StringFilter, "Status"

    # Filter the investigation results based on the state.
    member state : AWS::Detective::StringFilter, "State"

    # Filter the investigation results based on the Amazon Resource Name
    # (ARN) of the entity.
    member entity_arn : AWS::Detective::StringFilter, "EntityArn"

    # Filter the investigation results based on when the investigation was
    # created.
    member created_time : AWS::Detective::DateFilter, "CreatedTime"

    define_shape_methods
  end

  # Contains information on suspicious IP addresses identified as indicators
  # of compromise. This indicator is derived from Amazon Web Services threat
  # intelligence.
  class FlaggedIpAddressDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # IP address of the suspicious entity.
    member ip_address : ::String, "IpAddress"

    # Details the reason the IP address was flagged as suspicious.
    member reason : (AWS::Detective::Reason | ::String), "Reason", converter: AWS::Detective::Converters::Reason

    define_shape_methods
  end

  class GetInvestigationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId", required: true

    define_shape_methods
  end

  class GetInvestigationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn"

    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId"

    # The unique Amazon Resource Name (ARN). Detective supports IAM user
    # ARNs and IAM role ARNs.
    member entity_arn : ::String, "EntityArn"

    # Type of entity. For example, Amazon Web Services accounts, such as an
    # IAM user and/or IAM role.
    member entity_type : (AWS::Detective::EntityType | ::String), "EntityType", converter: AWS::Detective::Converters::EntityType

    # The creation time of the investigation report in UTC time stamp
    # format.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The start date and time used to set the scope time within which you
    # want to generate the investigation report. The value is an UTC ISO8601
    # formatted string. For example, `2021-08-18T16:35:56.284Z`.
    member scope_start_time : ::Time, "ScopeStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The data and time when the investigation began. The value is an UTC
    # ISO8601 formatted string. For example, `2021-08-18T16:35:56.284Z`.
    member scope_end_time : ::Time, "ScopeEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The status based on the completion status of the investigation.
    member status : (AWS::Detective::Status | ::String), "Status", converter: AWS::Detective::Converters::Status

    # The severity assigned is based on the likelihood and impact of the
    # indicators of compromise discovered in the investigation.
    member severity : (AWS::Detective::Severity | ::String), "Severity", converter: AWS::Detective::Converters::Severity

    # The current state of the investigation. An archived investigation
    # indicates that you have completed reviewing the investigation.
    member state : (AWS::Detective::State | ::String), "State", converter: AWS::Detective::Converters::State

    define_shape_methods
  end

  class GetMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph for which to request the member details.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The list of Amazon Web Services account identifiers for the member
    # account for which to return member details. You can request details
    # for up to 50 member accounts at a time.
    #
    # You cannot use `GetMembers` to retrieve information about member
    # accounts that were removed from the behavior graph.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods
  end

  class GetMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member account details that Detective is returning in response to
    # the request.
    member member_details : ::Array(AWS::Detective::MemberDetail), "MemberDetails"

    # The requested member accounts for which Detective was unable to return
    # member details.
    #
    # For each account, provides the reason why the request could not be
    # processed.
    member unprocessed_accounts : ::Array(AWS::Detective::UnprocessedAccount), "UnprocessedAccounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member_details="
      io << "[REDACTED]"
      io << ", unprocessed_accounts="
      @unprocessed_accounts.inspect(io)
      io << ">"
    end
  end

  # A behavior graph in Detective.
  class Graph
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the behavior graph.
    member arn : ::String, "Arn"

    # The date and time that the behavior graph was created. The value is an
    # ISO8601 formatted string. For example, `2021-08-18T16:35:56.284Z`.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains information on unusual and impossible travel in an account.
  class ImpossibleTravelDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # IP address where the resource was first used in the impossible travel.
    member starting_ip_address : ::String, "StartingIpAddress"

    # IP address where the resource was last used in the impossible travel.
    member ending_ip_address : ::String, "EndingIpAddress"

    # Location where the resource was first used in the impossible travel.
    member starting_location : ::String, "StartingLocation"

    # Location where the resource was last used in the impossible travel.
    member ending_location : ::String, "EndingLocation"

    # Returns the time difference between the first and last timestamp the
    # resource was used.
    member hourly_time_delta : ::Int32, "HourlyTimeDelta"

    define_shape_methods
  end

  # Detective investigations triages indicators of compromises such as a
  # finding and surfaces only the most critical and suspicious issues, so
  # you can focus on high-level investigations. An `Indicator` lets you
  # determine if an Amazon Web Services resource is involved in unusual
  # activity that could indicate malicious behavior and its impact.
  class Indicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of indicator.
    member indicator_type : (AWS::Detective::IndicatorType | ::String), "IndicatorType", converter: AWS::Detective::Converters::IndicatorType

    # Details about the indicators of compromise that are used to determine
    # if a resource is involved in a security incident. An indicator of
    # compromise (IOC) is an artifact observed in or on a network, system,
    # or environment that can (with a high level of confidence) identify
    # malicious activity or a security incident.
    member indicator_detail : AWS::Detective::IndicatorDetail, "IndicatorDetail"

    define_shape_methods
  end

  # Details about the indicators of compromise which are used to determine
  # if a resource is involved in a security incident. An indicator of
  # compromise (IOC) is an artifact observed in or on a network, system, or
  # environment that can (with a high level of confidence) identify
  # malicious activity or a security incident. For the list of indicators of
  # compromise that are generated by Detective investigations, see
  # [Detective
  # investigations](https://docs.aws.amazon.com/detective/latest/userguide/detective-investigation-about.html).
  class IndicatorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the indicator of compromise.
    member tt_ps_observed_detail : AWS::Detective::TTPsObservedDetail, "TTPsObservedDetail"

    # Identifies unusual and impossible user activity for an account.
    member impossible_travel_detail : AWS::Detective::ImpossibleTravelDetail, "ImpossibleTravelDetail"

    # Suspicious IP addresses that are flagged, which indicates critical or
    # severe threats based on threat intelligence by Detective. This
    # indicator is derived from Amazon Web Services threat intelligence.
    member flagged_ip_address_detail : AWS::Detective::FlaggedIpAddressDetail, "FlaggedIpAddressDetail"

    # Contains details about the new geographic location.
    member new_geolocation_detail : AWS::Detective::NewGeolocationDetail, "NewGeolocationDetail"

    # Contains details about the new Autonomous System Organization (ASO).
    member new_aso_detail : AWS::Detective::NewAsoDetail, "NewAsoDetail"

    # Contains details about the new user agent.
    member new_user_agent_detail : AWS::Detective::NewUserAgentDetail, "NewUserAgentDetail"

    # Contains details about related findings.
    member related_finding_detail : AWS::Detective::RelatedFindingDetail, "RelatedFindingDetail"

    # Contains details about related finding groups.
    member related_finding_group_detail : AWS::Detective::RelatedFindingGroupDetail, "RelatedFindingGroupDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::IndicatorType, IndicatorType,
    {TtpObserved, "TTP_OBSERVED", ""},
    {ImpossibleTravel, "IMPOSSIBLE_TRAVEL", ""},
    {FlaggedIpAddress, "FLAGGED_IP_ADDRESS", ""},
    {NewGeolocation, "NEW_GEOLOCATION", ""},
    {NewAso, "NEW_ASO", ""},
    {NewUserAgent, "NEW_USER_AGENT", ""},
    {RelatedFinding, "RELATED_FINDING", ""},
    {RelatedFindingGroup, "RELATED_FINDING_GROUP", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was valid but failed because of a problem with the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Details about the investigation related to a potential security event
  # identified by Detective.
  class InvestigationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId"

    # Severity based on the likelihood and impact of the indicators of
    # compromise discovered in the investigation.
    member severity : (AWS::Detective::Severity | ::String), "Severity", converter: AWS::Detective::Converters::Severity

    # Status based on the completion status of the investigation.
    member status : (AWS::Detective::Status | ::String), "Status", converter: AWS::Detective::Converters::Status

    # The current state of the investigation. An archived investigation
    # indicates you have completed reviewing the investigation.
    member state : (AWS::Detective::State | ::String), "State", converter: AWS::Detective::Converters::State

    # The time stamp of the creation time of the investigation report. The
    # value is an UTC ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The unique Amazon Resource Name (ARN) of the IAM user and IAM role.
    member entity_arn : ::String, "EntityArn"

    # Type of entity. For example, Amazon Web Services accounts, such as IAM
    # user and role.
    member entity_type : (AWS::Detective::EntityType | ::String), "EntityType", converter: AWS::Detective::Converters::EntityType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::InvitationType, InvitationType,
    {Invitation, "INVITATION", ""},
    {Organization, "ORGANIZATION", ""},
  )

  class ListDatasourcePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # For requests to get the next page of results, the pagination token
    # that was returned with the previous set of results. The initial
    # request does not include a pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasourcePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details on the data source packages active in the behavior graph.
    member datasource_packages : ::Hash((AWS::Detective::DatasourcePackage | ::String), AWS::Detective::DatasourcePackageIngestDetail), "DatasourcePackages", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackage, AWS::JSON::IdentityConverter(AWS::Detective::DatasourcePackageIngestDetail))

    # For requests to get the next page of results, the pagination token
    # that was returned with the previous set of results. The initial
    # request does not include a pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGraphsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For requests to get the next page of results, the pagination token
    # that was returned with the previous set of results. The initial
    # request does not include a pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of graphs to return at a time. The total must be
    # less than the overall limit on the number of results to return, which
    # is currently 200.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGraphsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of behavior graphs that the account is an administrator account
    # for.
    member graph_list : ::Array(AWS::Detective::Graph), "GraphList"

    # If there are more behavior graphs remaining in the results, then this
    # is the pagination token to use to request the next page of behavior
    # graphs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndicatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId", required: true

    # For the list of indicators of compromise that are generated by
    # Detective investigations, see [Detective
    # investigations](https://docs.aws.amazon.com/detective/latest/userguide/detective-investigation-about.html).
    member indicator_type : (AWS::Detective::IndicatorType | ::String), "IndicatorType", converter: AWS::Detective::Converters::IndicatorType

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return a Validation Exception error.
    member next_token : ::String, "NextToken"

    # Lists the maximum number of indicators in a page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListIndicatorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn"

    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return a Validation Exception error.
    member next_token : ::String, "NextToken"

    # Lists the indicators of compromise.
    member indicators : ::Array(AWS::Detective::Indicator), "Indicators"

    define_shape_methods
  end

  class ListInvestigationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return a Validation Exception error.
    member next_token : ::String, "NextToken"

    # Lists the maximum number of investigations in a page.
    member max_results : ::Int32, "MaxResults"

    # Filters the investigation results based on a criteria.
    member filter_criteria : AWS::Detective::FilterCriteria, "FilterCriteria"

    # Sorts the investigation results based on a criteria.
    member sort_criteria : AWS::Detective::SortCriteria, "SortCriteria"

    define_shape_methods
  end

  class ListInvestigationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the summary of uncommon behavior or malicious activity which
    # indicates a compromise.
    member investigation_details : ::Array(AWS::Detective::InvestigationDetail), "InvestigationDetails"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For requests to retrieve the next page of results, the pagination
    # token that was returned with the previous page of results. The initial
    # request does not include a pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of behavior graph invitations to return in the
    # response. The total must be less than the overall limit on the number
    # of results to return, which is currently 200.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of behavior graphs for which the member account has open or
    # accepted invitations.
    member invitations : ::Array(AWS::Detective::MemberDetail), "Invitations"

    # If there are more behavior graphs remaining in the results, then this
    # is the pagination token to use to request the next page of behavior
    # graphs.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invitations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph for which to retrieve the list of member
    # accounts.
    member graph_arn : ::String, "GraphArn", required: true

    # For requests to retrieve the next page of member account results, the
    # pagination token that was returned with the previous page of results.
    # The initial request does not include a pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of member accounts to include in the response. The
    # total must be less than the overall limit on the number of results to
    # return, which is currently 200.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of member accounts in the behavior graph.
    #
    # For invited accounts, the results include member accounts that did not
    # pass verification and member accounts that have not yet accepted the
    # invitation to the behavior graph. The results do not include member
    # accounts that were removed from the behavior graph.
    #
    # For the organization behavior graph, the results do not include
    # organization accounts that the Detective administrator account has not
    # enabled as member accounts.
    member member_details : ::Array(AWS::Detective::MemberDetail), "MemberDetails"

    # If there are more member accounts remaining in the results, then use
    # this pagination token to request the next page of member accounts.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member_details="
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

    # For requests to get the next page of results, the pagination token
    # that was returned with the previous set of results. The initial
    # request does not include a pagination token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListOrganizationAdminAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Detective administrator accounts.
    member administrators : ::Array(AWS::Detective::Administrator), "Administrators"

    # If there are more accounts remaining in the results, then this is the
    # pagination token to use to request the next page of accounts.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph for which to retrieve the tag values.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag values that are assigned to the behavior graph. The request
    # returns up to 50 tag values.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Details about a member account in a behavior graph.
  class MemberDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account identifier for the member account.
    member account_id : ::String, "AccountId"

    # The Amazon Web Services account root user email address for the member
    # account.
    member email_address : ::String, "EmailAddress"

    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn"

    # **Deprecated.** This property is deprecated. Use AdministratorId
    # instead.
    #
    # The Amazon Web Services account identifier of the administrator
    # account for the behavior graph.
    member master_id : ::String, "MasterId"

    # The Amazon Web Services account identifier of the administrator
    # account for the behavior graph.
    member administrator_id : ::String, "AdministratorId"

    # The current membership status of the member account. The status can
    # have one of the following values:
    #
    # - `INVITED` - For invited accounts only. Indicates that the member was
    #   sent an invitation but has not yet responded.
    # - `VERIFICATION_IN_PROGRESS` - For invited accounts only, indicates
    #   that Detective is verifying that the account identifier and email
    #   address provided for the member account match. If they do match,
    #   then Detective sends the invitation. If the email address and
    #   account identifier don't match, then the member cannot be added to
    #   the behavior graph. For organization accounts in the organization
    #   behavior graph, indicates that Detective is verifying that the
    #   account belongs to the organization.
    # - `VERIFICATION_FAILED` - For invited accounts only. Indicates that
    #   the account and email address provided for the member account do not
    #   match, and Detective did not send an invitation to the account.
    # - `ENABLED` - Indicates that the member account currently contributes
    #   data to the behavior graph. For invited accounts, the member account
    #   accepted the invitation. For organization accounts in the
    #   organization behavior graph, the Detective administrator account
    #   enabled the organization account as a member account.
    # - `ACCEPTED_BUT_DISABLED` - The account accepted the invitation, or
    #   was enabled by the Detective administrator account, but is prevented
    #   from contributing data to the behavior graph. `DisabledReason`
    #   provides the reason why the member account is not enabled.
    #
    # Invited accounts that declined an invitation or that were removed from
    # the behavior graph are not included. In the organization behavior
    # graph, organization accounts that the Detective administrator account
    # did not enable are not included.
    member status : (AWS::Detective::MemberStatus | ::String), "Status", converter: AWS::Detective::Converters::MemberStatus

    # For member accounts with a status of `ACCEPTED_BUT_DISABLED`, the
    # reason that the member account is not enabled.
    #
    # The reason can have one of the following values:
    #
    # - `VOLUME_TOO_HIGH` - Indicates that adding the member account would
    #   cause the data volume for the behavior graph to be too high.
    # - `VOLUME_UNKNOWN` - Indicates that Detective is unable to verify the
    #   data volume for the member account. This is usually because the
    #   member account is not enrolled in Amazon GuardDuty.
    member disabled_reason : (AWS::Detective::MemberDisabledReason | ::String), "DisabledReason", converter: AWS::Detective::Converters::MemberDisabledReason

    # For invited accounts, the date and time that Detective sent the
    # invitation to the account. The value is an ISO8601 formatted string.
    # For example, `2021-08-18T16:35:56.284Z`.
    member invited_time : ::Time, "InvitedTime", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the member account was last updated. The value
    # is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member updated_time : ::Time, "UpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** This property is deprecated. Use
    # VolumeUsageByDatasourcePackage instead.
    #
    # The data volume in bytes per day for the member account.
    member volume_usage_in_bytes : ::Int64, "VolumeUsageInBytes"

    # **Deprecated.** This property is deprecated. Use
    # VolumeUsageByDatasourcePackage instead.
    #
    # The data and time when the member account data volume was last
    # updated. The value is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member volume_usage_updated_time : ::Time, "VolumeUsageUpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** This property is deprecated. Use
    # VolumeUsageByDatasourcePackage instead.
    #
    # The member account data volume as a percentage of the maximum allowed
    # data volume. 0 indicates 0 percent, and 100 indicates 100 percent.
    #
    # Note that this is not the percentage of the behavior graph data
    # volume.
    #
    # For example, the data volume for the behavior graph is 80 GB per day.
    # The maximum data volume is 160 GB per day. If the data volume for the
    # member account is 40 GB per day, then `PercentOfGraphUtilization` is
    # 25. It represents 25% of the maximum allowed data volume.
    member percent_of_graph_utilization : ::Float64, "PercentOfGraphUtilization", converter: AWS::JSON::Float64Converter

    # **Deprecated.** This property is deprecated. Use
    # VolumeUsageByDatasourcePackage instead.
    #
    # The date and time when the graph utilization percentage was last
    # updated. The value is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member percent_of_graph_utilization_updated_time : ::Time, "PercentOfGraphUtilizationUpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    # The type of behavior graph membership.
    #
    # For an organization account in the organization behavior graph, the
    # type is `ORGANIZATION`.
    #
    # For an account that was invited to a behavior graph, the type is
    # `INVITATION`.
    member invitation_type : (AWS::Detective::InvitationType | ::String), "InvitationType", converter: AWS::Detective::Converters::InvitationType

    # Details on the volume of usage for each data source package in a
    # behavior graph.
    member volume_usage_by_datasource_package : ::Hash((AWS::Detective::DatasourcePackage | ::String), AWS::Detective::DatasourcePackageUsageInfo), "VolumeUsageByDatasourcePackage", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackage, AWS::JSON::IdentityConverter(AWS::Detective::DatasourcePackageUsageInfo))

    # The state of a data source package for the behavior graph.
    member datasource_package_ingest_states : ::Hash((AWS::Detective::DatasourcePackage | ::String), (AWS::Detective::DatasourcePackageIngestState | ::String)), "DatasourcePackageIngestStates", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackage, AWS::Detective::Converters::DatasourcePackageIngestState)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", graph_arn="
      @graph_arn.inspect(io)
      io << ", master_id="
      @master_id.inspect(io)
      io << ", administrator_id="
      @administrator_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", disabled_reason="
      @disabled_reason.inspect(io)
      io << ", invited_time="
      @invited_time.inspect(io)
      io << ", updated_time="
      @updated_time.inspect(io)
      io << ", volume_usage_in_bytes="
      @volume_usage_in_bytes.inspect(io)
      io << ", volume_usage_updated_time="
      @volume_usage_updated_time.inspect(io)
      io << ", percent_of_graph_utilization="
      @percent_of_graph_utilization.inspect(io)
      io << ", percent_of_graph_utilization_updated_time="
      @percent_of_graph_utilization_updated_time.inspect(io)
      io << ", invitation_type="
      @invitation_type.inspect(io)
      io << ", volume_usage_by_datasource_package="
      @volume_usage_by_datasource_package.inspect(io)
      io << ", datasource_package_ingest_states="
      @datasource_package_ingest_states.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::MemberDisabledReason, MemberDisabledReason,
    {VolumeTooHigh, "VOLUME_TOO_HIGH", ""},
    {VolumeUnknown, "VOLUME_UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Detective::MemberStatus, MemberStatus,
    {Invited, "INVITED", ""},
    {VerificationInProgress, "VERIFICATION_IN_PROGRESS", ""},
    {VerificationFailed, "VERIFICATION_FAILED", ""},
    {Enabled, "ENABLED", ""},
    {AcceptedButDisabled, "ACCEPTED_BUT_DISABLED", ""},
  )

  # Details on data source packages for members of the behavior graph.
  class MembershipDatasources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account identifier of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # The ARN of the organization behavior graph.
    member graph_arn : ::String, "GraphArn"

    # Details on when a data source package was added to a behavior graph.
    member datasource_package_ingest_history : ::Hash((AWS::Detective::DatasourcePackage | ::String), ::Hash((AWS::Detective::DatasourcePackageIngestState | ::String), AWS::Detective::TimestampForCollection)), "DatasourcePackageIngestHistory", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackage, AWS::JSON::EnumKeyedHashConverter(::AWS::Detective::DatasourcePackageIngestState, AWS::JSON::IdentityConverter(AWS::Detective::TimestampForCollection)))

    define_shape_methods
  end

  # Details new Autonomous System Organizations (ASOs) used either at the
  # resource or account level.
  class NewAsoDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the new Autonomous System Organization (ASO).
    member aso : ::String, "Aso"

    # Checks if the Autonomous System Organization (ASO) is new for the
    # entire account.
    member is_new_for_entire_account : ::Bool, "IsNewForEntireAccount", default: false

    define_shape_methods
  end

  # Details new geolocations used either at the resource or account level.
  # For example, lists an observed geolocation that is an infrequent or
  # unused location based on previous user activity.
  class NewGeolocationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Location where the resource was accessed.
    member location : ::String, "Location"

    # IP address using which the resource was accessed.
    member ip_address : ::String, "IpAddress"

    # Checks if the geolocation is new for the entire account.
    member is_new_for_entire_account : ::Bool, "IsNewForEntireAccount", default: false

    define_shape_methods
  end

  # Details new user agents used either at the resource or account level.
  class NewUserAgentDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # New user agent which accessed the resource.
    member user_agent : ::String, "UserAgent"

    # Checks if the user agent is new for the entire account.
    member is_new_for_entire_account : ::Bool, "IsNewForEntireAccount", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::Reason, Reason,
    {AwsThreatIntelligence, "AWS_THREAT_INTELLIGENCE", ""},
  )

  class RejectInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to reject the invitation to.
    #
    # The member account's current member status in the behavior graph must
    # be `INVITED`.
    member graph_arn : ::String, "GraphArn", required: true

    define_shape_methods
  end

  # Details related activities associated with a potential security event.
  # Lists all distinct categories of evidence that are connected to the
  # resource or the finding group.
  class RelatedFindingDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the related finding.
    member arn : ::String, "Arn"

    # The type of finding.
    member type_ : ::String, "Type"

    # The IP address of the finding.
    member ip_address : ::String, "IpAddress"

    define_shape_methods
  end

  # Details multiple activities as they related to a potential security
  # event. Detective uses graph analysis technique that infers relationships
  # between findings and entities, and groups them together as a finding
  # group.
  class RelatedFindingGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the finding group.
    member id : ::String, "Id"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request refers to a nonexistent resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of resource that has exceeded the service quota.
    member resources : ::Array(::String), "Resources"

    define_shape_methods
  end

  # This request cannot be completed for one of the following reasons.
  #
  # - This request cannot be completed if it would cause the number of
  #   member accounts in the behavior graph to exceed the maximum allowed. A
  #   behavior graph cannot have more than 1,200 member accounts.
  # - This request cannot be completed if the current volume ingested is
  #   above the limit of 10 TB per day. Detective will not allow you to add
  #   additional member accounts.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::Severity, Severity,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
  )

  # Details about the criteria used for sorting investigations.
  class SortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the `Field` attribute to sort investigations.
    member field : (AWS::Detective::Field | ::String), "Field", converter: AWS::Detective::Converters::Field

    # The order by which the sorted findings are displayed.
    member sort_order : (AWS::Detective::SortOrder | ::String), "SortOrder", converter: AWS::Detective::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  class StartInvestigationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The unique Amazon Resource Name (ARN) of the IAM user and IAM role.
    member entity_arn : ::String, "EntityArn", required: true

    # **Required.**
    # The data and time when the investigation began. The value is an UTC
    # ISO8601 formatted string. For example, `2021-08-18T16:35:56.284Z`.
    member scope_start_time : ::Time, "ScopeStartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The data and time when the investigation ended. The value is an UTC
    # ISO8601 formatted string. For example, `2021-08-18T16:35:56.284Z`.
    member scope_end_time : ::Time, "ScopeEndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartInvestigationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId"

    define_shape_methods
  end

  class StartMonitoringMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The account ID of the member account to try to enable.
    #
    # The account must be an invited member account with a status of
    # `ACCEPTED_BUT_DISABLED`.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Detective::State, State,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Detective::Status, Status,
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Successful, "SUCCESSFUL", ""},
  )

  # A string for filtering Detective investigations.
  class StringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string filter value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Details tactics, techniques, and procedures (TTPs) used in a potential
  # security event. Tactics are based on [MITRE ATT&CK Matrix for
  # Enterprise](https://attack.mitre.org/matrices/enterprise/).
  class TTPsObservedDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tactic used, identified by the investigation.
    member tactic : ::String, "Tactic"

    # The technique used, identified by the investigation.
    member technique : ::String, "Technique"

    # The procedure used, identified by the investigation.
    member procedure : ::String, "Procedure"

    # The IP address where the tactics, techniques, and procedure (TTP) was
    # observed.
    member ip_address : ::String, "IpAddress"

    # The name of the API where the tactics, techniques, and procedure (TTP)
    # was observed.
    member api_name : ::String, "APIName"

    # The total number of successful API requests.
    member api_success_count : ::Int64, "APISuccessCount", default: 0_i64

    # The total number of failed API requests.
    member api_failure_count : ::Int64, "APIFailureCount", default: 0_i64

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to assign the tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to assign to the behavior graph. You can add up to 50 tags.
    # For each tag, you provide the tag key and the tag value. Each tag key
    # can contain up to 128 characters. Each tag value can contain up to 256
    # characters.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details on when data collection began for a source package.
  class TimestampForCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data and time when data collection began for a source package. The
    # value is an ISO8601 formatted string. For example,
    # `2021-08-18T16:35:56.284Z`.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request cannot be completed because too many other requests are
  # occurring at the same time.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  # A member account that was included in a request but for which the
  # request could not be processed.
  class UnprocessedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account identifier of the member account that
    # was not processed.
    member account_id : ::String, "AccountId"

    # The reason that the member account request could not be processed.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  # Behavior graphs that could not be processed in the request.
  class UnprocessedGraph
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the organization behavior graph.
    member graph_arn : ::String, "GraphArn"

    # The reason data source package information could not be processed for
    # a behavior graph.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph to remove the tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys of the tags to remove from the behavior graph. You can
    # remove up to 50 tags at a time.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDatasourcePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The data source package to start for the behavior graph.
    member datasource_packages : ::Array((AWS::Detective::DatasourcePackage | ::String)), "DatasourcePackages", converter: ::JSON::ArrayConverter(AWS::Detective::Converters::DatasourcePackage), required: true

    define_shape_methods
  end

  class UpdateInvestigationStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # **Required.**
    # The investigation ID of the investigation report.
    member investigation_id : ::String, "InvestigationId", required: true

    # **Required.**
    # The current state of the investigation. An archived investigation
    # indicates you have completed reviewing the investigation.
    member state : (AWS::Detective::State | ::String), "State", converter: AWS::Detective::Converters::State, required: true

    define_shape_methods
  end

  class UpdateOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the organization behavior graph.
    member graph_arn : ::String, "GraphArn", required: true

    # Indicates whether to automatically enable new organization accounts as
    # member accounts in the organization behavior graph.
    member auto_enable : ::Bool, "AutoEnable"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The error code associated with the validation failure.
    member error_code : (AWS::Detective::ErrorCode | ::String), "ErrorCode", converter: AWS::Detective::Converters::ErrorCode

    # An explanation of why validation failed.
    member error_code_reason : ::String, "ErrorCodeReason"

    define_shape_methods
  end

  # The request parameters are invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
