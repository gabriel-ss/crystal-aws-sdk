require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudWatchOmni
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The error code associated with the access denial. Not always present.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # The caller is not authorized to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Full AccessGrant structure returned by API operations.
  class AccessGrant
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access grant.
    member grant_id : ::String, "grantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access grant.
    member grant_arn : ::String, "grantArn", required: true

    # **Required.**
    # The AWS account ID that owns the grant.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ID of the domain the grant belongs to.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::AccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission granted.
    member permission : (AWS::CloudWatchOmni::AccessGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::AccessGrantPermission, required: true

    # **Required.**
    # Who manages the grant.
    member grant_type : (AWS::CloudWatchOmni::AccessGrantType | ::String), "grantType", converter: AWS::CloudWatchOmni::Converters::AccessGrantType, required: true

    # **Required.**
    # The principal that created the grant.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the grant was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the grant was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The space this grant applies to. Domain-scoped grants are returned by
    # ListDomainAccessGrantsForOrganization instead.
    member space_id : ::String, "spaceId", required: true

    # A name that identifies the access grant.
    member name : ::String, "name"

    # Groups of actions allowed by the grant, each with the resource scopes
    # and conditions that limit those actions.
    member scoped_actions : ::Array(AWS::CloudWatchOmni::ScopedActions), "scopedActions"

    define_shape_methods
  end

  # Permission levels for AccessGrants. SPACE_ADMIN can manage grants within
  # a space but cannot create spaces.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AccessGrantPermission, AccessGrantPermission,
    {SpaceAdmin, "SPACE_ADMIN", "Can manage grants within the space but cannot create spaces."},
    {Read, "READ", "Read access."},
    {ReadWriteDelete, "READ_WRITE_DELETE", "Read, write, and delete access."},
    {Custom, "CUSTOM", "Access limited to an explicit list of actions, specified in scopedActions."},
  )

  # The principal receiving the grant. Specify principalId,
  # principalAttributes, or both.
  class AccessGrantPrincipal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of principal receiving the grant.
    member principal_type : (AWS::CloudWatchOmni::AccessGrantPrincipalType | ::String), "principalType", converter: AWS::CloudWatchOmni::Converters::AccessGrantPrincipalType, required: true

    # The ID of the principal receiving the grant.
    member principal_id : ::String, "principalId"

    # Attribute conditions for attribute-based access. When provided, the
    # grant targets any principal matching all specified conditions.
    # Supported only for IDC_USER principals.
    member principal_attributes : ::Array(AWS::CloudWatchOmni::AccessGrantPrincipalAttribute), "principalAttributes"

    define_shape_methods
  end

  # A single attribute condition used to match principals for
  # attribute-based access.
  class AccessGrantPrincipalAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Identity Center user attribute to match on. One of userName,
    # active, userStatus, displayName, email, name.givenName,
    # name.familyName, enterprise.department, enterprise.division,
    # enterprise.organization, enterprise.costCenter, or
    # enterprise.employeeNumber. Each key may appear only once per grant.
    member key : ::String, "key", required: true

    # **Required.**
    # The attribute value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Type of principal receiving the grant.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AccessGrantPrincipalType, AccessGrantPrincipalType,
    {IdcUser, "IDC_USER", "An Identity Center user."},
    {IdcGroup, "IDC_GROUP", "An Identity Center group."},
    {IamUser, "IAM_USER", "An IAM user."},
    {IamRole, "IAM_ROLE", "An IAM role."},
    {IamRoot, "IAM_ROOT", "An AWS account root principal."},
    {AccessProfile, "ACCESS_PROFILE", "An access profile."},
    {Alert, "ALERT", "An alert."},
    {Agent, "AGENT", "An agent workload principal."},
    {Slo, "SLO", "A service level objective (SLO)."},
  )

  # Summary of an AccessGrant. Call GetAccessGrant for the full grant.
  class AccessGrantSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access grant.
    member grant_id : ::String, "grantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access grant.
    member grant_arn : ::String, "grantArn", required: true

    # **Required.**
    # The ID of the domain the grant belongs to.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::AccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission granted.
    member permission : (AWS::CloudWatchOmni::AccessGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::AccessGrantPermission, required: true

    # **Required.**
    # Who manages the grant.
    member grant_type : (AWS::CloudWatchOmni::AccessGrantType | ::String), "grantType", converter: AWS::CloudWatchOmni::Converters::AccessGrantType, required: true

    # **Required.**
    # The space this grant applies to. Domain-scoped grants are returned by
    # ListDomainAccessGrantsForOrganization instead.
    member space_id : ::String, "spaceId", required: true

    # A name that identifies the access grant.
    member name : ::String, "name"

    define_shape_methods
  end

  # Who manages an access grant.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AccessGrantType, AccessGrantType,
    {ServiceManaged, "SERVICE_MANAGED", "Provisioned and owned by the service. Cannot be deleted by customers."},
    {CustomerManaged, "CUSTOMER_MANAGED", "Created and owned by a customer."},
  )

  # An Access Profile.
  class AccessProfile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The ID of the space the profile belongs to.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ARN of this access profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A name that identifies the access profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the access profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the access profile was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An optional description of the access profile.
    member description : ::String, "description"

    # The calling principal's authorization to assume this access profile.
    member assume_status : (AWS::CloudWatchOmni::AssumeStatus | ::String), "assumeStatus", converter: AWS::CloudWatchOmni::Converters::AssumeStatus

    # Who manages the access profile.
    member profile_type : (AWS::CloudWatchOmni::AccessProfileType | ::String), "profileType", converter: AWS::CloudWatchOmni::Converters::AccessProfileType

    define_shape_methods
  end

  # Summary of an access profile. Call GetAccessProfile for the full
  # profile.
  class AccessProfileSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # The ARN of this access profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A name that identifies the access profile.
    member name : ::String, "name", required: true

    # An optional description of the access profile.
    member description : ::String, "description"

    # Who manages the access profile.
    member profile_type : (AWS::CloudWatchOmni::AccessProfileType | ::String), "profileType", converter: AWS::CloudWatchOmni::Converters::AccessProfileType

    define_shape_methods
  end

  # Who manages an access profile.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AccessProfileType, AccessProfileType,
    {ServiceManaged, "SERVICE_MANAGED", "Provisioned and owned by the service. Cannot be deleted by customers."},
    {CustomerManaged, "CUSTOMER_MANAGED", "Created and owned by a customer."},
  )

  # The AgentCore evaluation role in an organization member account.
  class AgentCoreEvaluationRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the AgentCore evaluation role in the target account.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Settings for the AgentCore evaluation role to create in an organization
  # member account. Setting this structure requests an AgentCore evaluation
  # role; omit it to create none.
  class AgentCoreEvaluationRoleConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # An AgentCore Runtime target.
  class AgentCoreRuntimeDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the AgentCore Runtime. Each run specifies one of its
    # endpoints.
    member runtime_arn : ::String, "runtimeArn", required: true

    define_shape_methods
  end

  # An endpoint of the experiment's AgentCore Runtime.
  class AgentCoreRuntimeTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the runtime endpoint. Must belong to the experiment's
    # runtimeArn.
    member endpoint_arn : ::String, "endpointArn", required: true

    # The request sent to the agent for each turn, in the AgentCore
    # datasetExecutionConfig format: a JSON object containing exactly one
    # {{turn.input}} as a complete string value. The AgentCore default is
    # {"prompt":"{{turn.input}}"}. An invalid template fails with a
    # ValidationException.
    member request_template : ::String, "requestTemplate"

    # The runtime version the endpoint pointed to. For hosted runs, output
    # only and resolved when the run starts. Optional for reported runs.
    member version : ::String, "version"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_arn="
      @endpoint_arn.inspect(io)
      io << ", request_template="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ">"
    end
  end

  # Full alert entity, returned by both CreateAlert and GetAlert. A create
  # and a read of the same alert describe it identically except for {@code
  # state}, which only the read paths populate. UpdateAlert returns an empty
  # response.
  class Alert
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alert.
    member name : ::String, "name", required: true

    # **Required.**
    # The AWS account ID that owns the alert.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The rule that defines how the alert is evaluated.
    member rule : AWS::CloudWatchOmni::Rule::Type, "rule", converter: AWS::CloudWatchOmni::Rule, required: true

    # **Required.**
    # The timestamp when the alert was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the alert was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alert.
    member alert_arn : ::String, "alertArn", required: true

    # The stable alert identifier (see {@link AlertId}), minted on create
    # and immutable across updates. Use it (not {@code name}) to address the
    # alert on GetAlert/UpdateAlert/DeleteAlert; it is also the ARN's
    # resource id.
    member alert_id : ::String, "alertId"

    # An optional description of the alert.
    member description : ::String, "description"

    # The ID of the space the alert belongs to.
    member space_id : ::String, "spaceId"

    # The ID of the access profile associated with the alert.
    member profile_id : ::String, "profileId"

    # Whether notifications are enabled.
    member notification_status : (AWS::CloudWatchOmni::NotificationStatus | ::String), "notificationStatus", converter: AWS::CloudWatchOmni::Converters::NotificationStatus

    # Live evaluation state (read-only, system-managed). Populated by
    # GetAlert. ListAlerts reports state on `AlertSummary` instead, where it
    # stays required.
    #
    # Absent on CreateAlert: a newly created alert has never been evaluated,
    # so any state reported there would be a default rather than an
    # observation. Call GetAlert for live state. Not @required for that
    # reason — GetAlert always populates it.
    #
    # `contributorSummary` is nested inside this member, so it too is absent
    # on CreateAlert.
    member state : AWS::CloudWatchOmni::AlertStateInfo, "state"

    # The notification rules for the alert.
    member notification_rules : ::Array(AWS::CloudWatchOmni::NotificationRule), "notificationRules"

    define_shape_methods
  end

  # The condition that determines when the alert fires.
  #
  # On UpdateAlert a supplied condition is replaced whole, not merged: an
  # omitted {@code warningThreshold} or {@code criticalThreshold} removes
  # that tier, and an omitted {@code thresholdField} clears it. A condition
  # must keep at least one tier. {@code thresholdMode} and {@code
  # comparator} are optional at the Smithy level (so a single-tier condition
  # is expressible) but are required whenever a threshold is present;
  # enforced by the service-side validator.
  class AlertCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # How the threshold is applied to query results.
    member threshold_mode : (AWS::CloudWatchOmni::ThresholdMode | ::String), "thresholdMode", converter: AWS::CloudWatchOmni::Converters::ThresholdMode

    # The field the threshold is evaluated against.
    member threshold_field : ::String, "thresholdField"

    # The comparison operator applied to the threshold.
    member comparator : (AWS::CloudWatchOmni::Comparator | ::String), "comparator", converter: AWS::CloudWatchOmni::Converters::Comparator

    # The value at which the alert enters the WARNING state.
    member warning_threshold : ::Float64, "warningThreshold", converter: AWS::JSON::Float64Converter

    # The value at which the alert enters the CRITICAL state.
    member critical_threshold : ::Float64, "criticalThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Evaluation cadence. {@code intervalSeconds} must be one of {30, 60, 120,
  # 300, 600, 900, 1800, 3600}; {@code pendingDurationSeconds} and {@code
  # recoveryDurationSeconds} must be multiples of {@code intervalSeconds}. A
  # duration of 0 means fire/clear immediately with no delay.
  #
  # On UpdateAlert a supplied evaluation block is replaced whole, not
  # merged: an omitted {@code pendingDurationSeconds} or {@code
  # recoveryDurationSeconds} is cleared to unset (no such duration), not
  # preserved and not defaulted to 0. {@code intervalSeconds} is required
  # whenever the block is present. All enforced server-side / by the
  # front-door validator.
  class AlertEvaluation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The interval between evaluations, in seconds.
    member interval_seconds : ::Int32, "intervalSeconds", required: true

    # The duration a breach must persist before the alert fires, in seconds.
    member pending_duration_seconds : ::Int32, "pendingDurationSeconds"

    # The duration a recovery must persist before the alert clears, in
    # seconds.
    member recovery_duration_seconds : ::Int32, "recoveryDurationSeconds"

    define_shape_methods
  end

  # Filter criteria for ListAlerts. All members are optional; each omitted
  # member is unconstrained. At most one of {@code names}, {@code
  # namePrefix}, {@code ids} may be provided (mutually exclusive; the
  # service rejects more than one). The remaining members combine with AND.
  class AlertFilterCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter to alerts whose name exactly matches any entry (OR semantics).
    # Mutually exclusive with {@code namePrefix} and {@code ids}.
    member names : ::Array(::String), "names"

    # Filter to alerts whose name starts with this prefix. Mutually
    # exclusive with {@code names} and {@code ids}.
    member name_prefix : ::String, "namePrefix"

    # Filter to alerts whose {@link AlertId} exactly matches any entry (OR
    # semantics). Mutually exclusive with {@code names} and {@code
    # namePrefix}.
    member ids : ::Array(::String), "ids"

    # Filter to alerts currently in any of these states (OR semantics).
    member state_value : ::Array((AWS::CloudWatchOmni::AlertState | ::String)), "stateValue", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::AlertState)

    # Filter to alerts by whether notifications are enabled.
    member notifications_enabled : ::Bool, "notificationsEnabled"

    # Filter to alerts whose {@code rule.sloRule.sloId} matches any entry
    # (OR semantics). Alerts with a telemetryRule never match, and an
    # unknown id matches nothing. Combines with the other filters using AND;
    # it is not part of the {@code names}, {@code namePrefix}, {@code ids}
    # exclusion.
    member slo_ids : ::Array(::String), "sloIds"

    define_shape_methods
  end

  # Query expression and the language it's written in.
  class AlertRuleQuery
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The query language of the expression.
    member language : (AWS::CloudWatchOmni::QueryLanguage | ::String), "language", converter: AWS::CloudWatchOmni::Converters::QueryLanguage, required: true

    # **Required.**
    # The query expression to evaluate.
    member expression : ::String, "expression", required: true

    define_shape_methods
  end

  # Field by which alerts can be sorted.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AlertSortField, AlertSortField,
    {Name, "NAME", "Sort by alert name."},
    {State, "STATE", "Sort by alert state."},
  )

  # Sort order for list results.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AlertSortOrder, AlertSortOrder,
    {Asc, "ASC", "Ascending order."},
    {Desc, "DESC", "Descending order."},
  )

  # Flat alert state. Severity is folded in: a WARNING/CRITICAL alert
  # reports that state directly. {@code NODATA} indicates the evaluation
  # produced no data (subject to the rule's noData.treatAs handling).
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AlertState, AlertState,
    {Ok, "OK", "The alert is within its normal threshold."},
    {Warning, "WARNING", "The alert is breaching its warning threshold."},
    {Critical, "CRITICAL", "The alert is breaching its critical threshold."},
    {Nodata, "NODATA", "The evaluation produced no data. For a telemetry alert, reported only when\n{@code rule.telemetryRule.noData.treatAs} resolves to {@code NODATA},\nwhich is also the behaviour when {@code noData} is omitted. An SLO alert\nreports NODATA while the SLO has no published measurement for the window."},
  )

  # Structured detail about the current evaluation.
  class AlertStateData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # For COUNT_OF_RESULTS alerts, the row count that breached; null for
    # FIELD_VALUE (multi-contributor) alerts.
    member threshold_breached : ::Float64, "thresholdBreached", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Live evaluation state for an alert. Read-only, system-managed.
  class AlertStateInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Current flat state.
    member value : (AWS::CloudWatchOmni::AlertState | ::String), "value", converter: AWS::CloudWatchOmni::Converters::AlertState, required: true

    # When the alert transitioned to its current state.
    member transitioned_at : ::Time, "transitionedAt", converter: AWS::JSON::EpochSecondsConverter

    # Counts of contributors currently breaching each severity threshold.
    # Present only when contributor-level tracking is active; absent until
    # the first contributor breaches a {@code WARNING} or {@code CRITICAL}
    # threshold.
    member contributor_summary : AWS::CloudWatchOmni::ContributorSummary, "contributorSummary"

    # Structured detail about why the alert is in its current state.
    member data : AWS::CloudWatchOmni::AlertStateData, "data"

    define_shape_methods
  end

  # Summary representation of an alert used in list responses.
  class AlertSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the alert.
    member name : ::String, "name", required: true

    # **Required.**
    # Live evaluation state (read-only, system-managed).
    member state : AWS::CloudWatchOmni::AlertStateInfo, "state", required: true

    # **Required.**
    # The timestamp when the alert was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the alert was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alert.
    member alert_arn : ::String, "alertArn", required: true

    # The stable alert identifier (see {@link Alert#alertId}). Use it to
    # address the alert; it is also the ARN's resource id.
    member alert_id : ::String, "alertId"

    # The ID of the space the alert belongs to.
    member space_id : ::String, "spaceId"

    # The SLO the alert is built on. Present only for alerts with an
    # sloRule; absent for telemetry alerts.
    member slo_id : ::String, "sloId"

    # The ID of the access profile associated with the alert.
    member profile_id : ::String, "profileId"

    # Whether notifications are enabled.
    member notification_status : (AWS::CloudWatchOmni::NotificationStatus | ::String), "notificationStatus", converter: AWS::CloudWatchOmni::Converters::NotificationStatus

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # An anomaly detected for a monitored service.
  class Anomaly
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the anomaly episode.
    member anomaly_id : ::String, "anomalyId", required: true

    # **Required.**
    # The monitored service the anomaly was detected on.
    member service : ::String, "service", required: true

    # **Required.**
    # The kind of telemetry signal the anomaly was detected in.
    member signal_type : (AWS::CloudWatchOmni::AnomalySignalType | ::String), "signalType", converter: AWS::CloudWatchOmni::Converters::AnomalySignalType, required: true

    # The analyzer-specific classification of what kind of anomaly this is.
    member anomaly_type : ::String, "anomalyType"

    # The severity of the anomaly as most recently evaluated.
    member severity : (AWS::CloudWatchOmni::Severity | ::String), "severity", converter: AWS::CloudWatchOmni::Converters::Severity

    # A human-readable description of the detected behavior. Sensitive
    # customer content.
    member description : ::String, "description"

    # Timestamp of the most recent occurrence in this episode, serialized as
    # epoch seconds.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp of the first occurrence in this episode, serialized as epoch
    # seconds.
    member first_seen_at : ::Time, "firstSeenAt", converter: AWS::JSON::EpochSecondsConverter

    # Arbitrary key-value details. Nested values are flattened to strings.
    # Sensitive customer content.
    member details : ::Hash(::String, ::String), "details"

    # Short human-readable label assigned by the analyzer. Sensitive
    # customer content.
    member title : ::String, "title"

    # Total occurrences merged into this anomaly episode.
    member occurrence_count : ::Int32, "occurrenceCount"

    # Account that produced the signal (may differ from owner for
    # centralized monitoring).
    member source_account_id : ::String, "sourceAccountId"

    # Region where the source signal was produced.
    member source_region : ::String, "sourceRegion"

    # Topology graph node ID resolved at write time. Absent when the
    # topology resolver could not match the service to a graph node.
    member node_id : ::String, "nodeId"

    # Whether the node is a service, a resource, or a remote service.
    member node_type : (AWS::CloudWatchOmni::NodeType | ::String), "nodeType", converter: AWS::CloudWatchOmni::Converters::NodeType

    # Cloud provider from the topology node identity (e.g. "aws", "azure").
    member cloud_provider : ::String, "cloudProvider"

    # Up to 100 timestamped per-occurrence samples.
    member evidence_samples : ::Array(AWS::CloudWatchOmni::Evidence), "evidenceSamples"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " anomaly_id="
      @anomaly_id.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", signal_type="
      @signal_type.inspect(io)
      io << ", anomaly_type="
      @anomaly_type.inspect(io)
      io << ", severity="
      @severity.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", last_seen_at="
      @last_seen_at.inspect(io)
      io << ", first_seen_at="
      @first_seen_at.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", occurrence_count="
      @occurrence_count.inspect(io)
      io << ", source_account_id="
      @source_account_id.inspect(io)
      io << ", source_region="
      @source_region.inspect(io)
      io << ", node_id="
      @node_id.inspect(io)
      io << ", node_type="
      @node_type.inspect(io)
      io << ", cloud_provider="
      @cloud_provider.inspect(io)
      io << ", evidence_samples="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The telemetry signal type in which an anomaly was detected. These values
  # are lowercase, and the context graph signal types are uppercase.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AnomalySignalType, AnomalySignalType,
    {Logs, "logs", ""},
    {Metrics, "metrics", ""},
    {Traces, "traces", ""},
  )

  # An API key used to authenticate an integration with its external system.
  class ApiKeyCredential
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The API key value used to authenticate with the external system.
    member api_key_value : ::String, "apiKeyValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The calling principal's authorization to assume an access profile.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AssumeStatus, AssumeStatus,
    {Allowed, "ALLOWED", "The calling principal is authorized to assume the access profile."},
    {Denied, "DENIED", "The calling principal is not authorized to assume the access profile."},
  )

  # The authentication method that an integration uses to connect to its
  # external system.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::AuthType, AuthType,
    {None, "NONE", ""},
    {Oauth2, "OAUTH2", ""},
    {ApiKey, "API_KEY", ""},
  )

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # One automatic-investigation entry: the integration that investigates
  # observations, and the lowest severity it investigates. An entry covers
  # the entire account.
  class AutoInvestigationEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of an active AWS DevOps Agent integration in the account and
    # Region of the configuration. At most 1011 characters, the AWS-wide ARN
    # limit.
    member integration_arn : ::String, "integrationArn", required: true

    # The lowest observation severity that starts an investigation. An
    # investigation starts only for an observation whose severity, ranked
    # LOW below MEDIUM below HIGH, is at or above this value. In a
    # PutIntelligenceConfiguration request, an entry for the stored entry's
    # integration sent without this member keeps the stored value. A new
    # entry, or an entry for another integration, sent without it gets HIGH,
    # so only HIGH observations start an investigation.
    # GetIntelligenceConfiguration and the PutIntelligenceConfiguration
    # output always show the value in effect, HIGH for an entry stored
    # without one.
    member minimum_severity : (AWS::CloudWatchOmni::ObservationSeverity | ::String), "minimumSeverity", converter: AWS::CloudWatchOmni::Converters::ObservationSeverity

    define_shape_methods
  end

  # A set of temporary AWS credentials.
  class AwsCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS access key ID.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The AWS secret access key.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The AWS session token.
    member session_token : ::String, "sessionToken", required: true

    # **Required.**
    # The timestamp when the credentials expire.
    member expiration : ::Time, "expiration", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expiration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Progress of the AgentCore batch evaluation for a hosted run.
  class BatchEvaluationProgress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the AgentCore batch evaluation that runs the hosted run.
    # Absent until AgentCore accepts the start of the hosted run.
    member batch_evaluation_arn : ::String, "batchEvaluationArn"

    # The total number of sessions in the batch evaluation.
    member total_sessions : ::Int32, "totalSessions"

    # The number of sessions that have completed.
    member sessions_completed : ::Int32, "sessionsCompleted"

    # The number of sessions in progress.
    member sessions_in_progress : ::Int32, "sessionsInProgress"

    # The number of sessions that failed.
    member sessions_failed : ::Int32, "sessionsFailed"

    # The number of sessions the batch evaluation ignored.
    member sessions_ignored : ::Int32, "sessionsIgnored"

    define_shape_methods
  end

  class BatchGetOmniSloReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space that owns the SLOs.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The SLOs to report on: 1 to 50 identifiers, each at most once.
    member slo_ids : ::Array(::String), "sloIds", required: true

    # The burn-rate window. Omitted means a 60-minute window.
    member burn_rate : AWS::CloudWatchOmni::SloReportBurnRateInput, "burnRate"

    define_shape_methods
  end

  class BatchGetOmniSloReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One report for each requested SLO that exists in the space.
    member reports : ::Array(AWS::CloudWatchOmni::SloReport), "reports", required: true

    # **Required.**
    # One entry for each requested SLO that could not be reported on.
    member errors : ::Array(AWS::CloudWatchOmni::SloReportError), "errors", required: true

    define_shape_methods
  end

  # A condition a case must meet to pass.
  module CaseCriterion
    module Readers
      define_variant_readers(
        {as_evaluator, Variants::Evaluator, AWS::CloudWatchOmni::EvaluatorCriterion},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A condition on the case's result for one of the run's evaluators.
      class Evaluator
        getter value : AWS::CloudWatchOmni::EvaluatorCriterion

        def initialize(@value : AWS::CloudWatchOmni::EvaluatorCriterion)
        end

        include Readers
        override_variant_reader(as_evaluator, AWS::CloudWatchOmni::EvaluatorCriterion)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("evaluator")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Evaluator | Unknown

    define_variant_factories(
      {evaluator, Evaluator, AWS::CloudWatchOmni::EvaluatorCriterion},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "evaluator" then Variants::Evaluator.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::EvaluatorCriterion))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("CaseCriterion", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("CaseCriterion", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # One evaluator's result for a case: a score or label, or an error.
  class CaseEvaluatorResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator that produced this result. Must be one of the
    # run's evaluators.
    member evaluator_id : ::String, "evaluatorId", required: true

    # The numeric score, a finite number from -1e9 to 1e9. The service keeps
    # up to 12 decimal places.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The categorical label the evaluator assigned to the case.
    member label : ::String, "label"

    # The evaluator's explanation of the result. Truncated above 4 KB, in
    # which case explanationTruncated is true.
    member explanation : ::String, "explanation"

    # Whether explanation was truncated.
    member explanation_truncated : ::Bool, "explanationTruncated"

    # The error, when the evaluator produced no result for the case. Cannot
    # be set together with score or label.
    member error : AWS::CloudWatchOmni::ScoringError, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluator_id="
      @evaluator_id.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", label="
      io << "[REDACTED]"
      io << ", explanation="
      io << "[REDACTED]"
      io << ", explanation_truncated="
      @explanation_truncated.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  # The outcome of running a case or turn against the target, before
  # scoring.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::CaseExecutionStatus, CaseExecutionStatus,
    {Completed, "COMPLETED", "The case or turn ran to completion."},
    {TargetError, "TARGET_ERROR", "The target could not be invoked or returned an invalid response."},
    {TimedOut, "TIMED_OUT", "The case or turn exceeded its time limit."},
    {NotRun, "NOT_RUN", "The case or turn was not run, for example because the run was stopped\nfirst."},
  )

  # The status of a case after the run's scores and rule are applied.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::CaseStatus, CaseStatus,
    {Passed, "PASSED", "The case met every case criterion of the run's rule."},
    {Failed, "FAILED", "The case did not meet at least one case criterion of the run's rule."},
    {Completed, "COMPLETED", "The case ran and was scored, and the run has no rule to pass or fail it\nagainst."},
    {TargetError, "TARGET_ERROR", "The target could not be invoked or returned an invalid response."},
    {TimedOut, "TIMED_OUT", "The case exceeded its time limit."},
    {NotScored, "NOT_SCORED", "The case ran but could not be scored. The status reason gives the cause."},
    {NotRun, "NOT_RUN", "The case was not run."},
  )

  # The reason a case has its status.
  #
  # The caller reports TARGET_INVOKE_ERROR or TARGET_RESPONSE_INVALID with
  # TARGET_ERROR, TURN_TIME_LIMIT with TIMED_OUT, and RUN_STOPPED with
  # NOT_RUN, TARGET_ERROR, or TIMED_OUT. The service sets the other reasons
  # with NOT_SCORED.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::CaseStatusReason, CaseStatusReason,
    {TargetInvokeError, "TARGET_INVOKE_ERROR", "The target could not be invoked, so no trace exists for the turn."},
    {TargetResponseInvalid, "TARGET_RESPONSE_INVALID", "The target responded, but its response could not be used."},
    {TurnTimeLimit, "TURN_TIME_LIMIT", "A turn took longer than the turn time limit."},
    {RunStopped, "RUN_STOPPED", "The run was stopped before the case finished."},
    {ScoringThrottled, "SCORING_THROTTLED", "Scoring the case was throttled."},
    {ScoringError, "SCORING_ERROR", "Scoring the case failed."},
    {EvaluatorError, "EVALUATOR_ERROR", "An evaluator returned an error for the case."},
    {SpansMissing, "SPANS_MISSING", "No spans were found for the case, so it could not be scored."},
  )

  # One turn of a case: an input sent to the target and the target's
  # response. Turns are ordered by their position in the list.
  class CaseTurn
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The trace ID of the turn. Required on every turn of a COMPLETED case.
    # A case that didn't complete may end in turns without a trace ID, such
    # as turns that weren't run; every turn before them must have one.
    member trace_id : ::String, "traceId"

    # The input sent to the target for the turn. Truncated above 16 KB
    # (UTF-8) in the case record, and then listed in truncated.
    member input : ::String, "input"

    # The target's response to the turn. Truncated above 16 KB (UTF-8) in
    # the case record.
    member output : ::String, "output"

    # The fields that were truncated. List the fields shortened before
    # sending; the service adds the fields it truncates.
    member truncated : ::Array((AWS::CloudWatchOmni::TruncatedField | ::String)), "truncated", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::TruncatedField)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      @trace_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", output="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # The result of writing one case with PutExperimentRunResults.
  class CaseWriteResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the case that was written.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # The status of the case, derived from its scores and the run's rule, if
    # the run has one.
    member status : (AWS::CloudWatchOmni::CaseStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::CaseStatus, required: true

    # The reason for the status. Present only for statuses that have a
    # reason.
    member status_reason : (AWS::CloudWatchOmni::CaseStatusReason | ::String), "statusReason", converter: AWS::CloudWatchOmni::Converters::CaseStatusReason

    define_shape_methods
  end

  # Comparison operator for a threshold.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Comparator, Comparator,
    {Gt, "GT", "Greater than."},
    {Lt, "LT", "Less than."},
    {Gte, "GTE", "Greater than or equal to."},
    {Lte, "LTE", "Less than or equal to."},
  )

  class CompleteExperimentRunRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run to complete.
    member run_id : ::String, "runId", required: true

    define_shape_methods
  end

  class CompleteExperimentRunResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the completed run, with its summary, evaluator metrics,
    # and its verdict when it has a rule.
    member run : AWS::CloudWatchOmni::ExperimentRunDetails, "run", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable description of the conflict.
    member message : ::String, "message"

    # The type of conflict that caused the request to fail. Not always
    # present.
    member conflict_type : ::String, "conflictType"

    # The identifier of the resource that is in conflict. Not always
    # present.
    member resource_id : ::String, "resourceId"

    # The type of the resource that is in conflict. Not always present.
    member resource_type : ::String, "resourceType"

    # The error code associated with the conflict. Not always present.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # The operation could not be completed because of a conflict with the
  # current state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Counts of contributors currently breaching each severity threshold.
  class ContributorSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Number of contributors currently breaching the warning threshold.
    member warning_count : ::Int32, "warningCount"

    # Number of contributors currently breaching the critical threshold.
    member critical_count : ::Int32, "criticalCount"

    define_shape_methods
  end

  # How much worse than the control a metric may be, or how much better it
  # must be.
  class ControlBound
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The least acceptable change, where positive is always better. For
    # example, -0.02 allows at most 0.02 worse, 0 requires no worse, and
    # 0.01 requires at least 0.01 better.
    member min_delta : ::Float64, "minDelta", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Whether minDelta is an absolute change or a change relative to the
    # control's value.
    member mode : (AWS::CloudWatchOmni::DeltaMode | ::String), "mode", converter: AWS::CloudWatchOmni::Converters::DeltaMode, required: true

    define_shape_methods
  end

  # What a run is compared against. Specify exactly one.
  module ControlSource
    module Readers
      define_variant_readers(
        {as_target, Variants::Target, AWS::CloudWatchOmni::TargetConfig::Type},
        {as_run_id, Variants::RunId, ::String},
        {as_latest_passed, Variants::LatestPassed, AWS::CloudWatchOmni::LatestPassedFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A version of the experiment's target to run alongside the run as a
      # live control. Hosted runs only. Must be the same kind as the
      # experiment's target (TARGET_MISMATCH); not supported on reported runs
      # (CONTROL_TARGET_UNSUPPORTED).
      class Target
        getter value : AWS::CloudWatchOmni::TargetConfig::Type

        def initialize(@value : AWS::CloudWatchOmni::TargetConfig::Type)
        end

        include Readers
        override_variant_reader(as_target, AWS::CloudWatchOmni::TargetConfig::Type)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("target")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The ID of an earlier run of this experiment. The run must be
      # COMPLETED, must not be a CONTROL run, and must match this run: the
      # same dataset at the same dataset version (a run with no version
      # matches only a run with no version), and the same set of evaluator
      # IDs, in any order. Fails with CONTROL_RUN_INVALID otherwise, naming
      # what differs: the dataset version expected and found, or the
      # evaluators the control is missing or has in extra.
      class RunId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_run_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("runId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Uses the newest earlier run of this experiment with verdict PASSED
      # that matches this run: the same dataset at the same dataset version (a
      # run with no version matches only a run with no version), and the same
      # set of evaluator IDs, in any order. Resolved when the run starts, with
      # the endpointArn filter when given. Fails with CONTROL_RUN_NOT_FOUND if
      # there is none.
      class LatestPassed
        getter value : AWS::CloudWatchOmni::LatestPassedFilter

        def initialize(@value : AWS::CloudWatchOmni::LatestPassedFilter)
        end

        include Readers
        override_variant_reader(as_latest_passed, AWS::CloudWatchOmni::LatestPassedFilter)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("latestPassed")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Target | Variants::RunId | Variants::LatestPassed | Unknown

    define_variant_factories(
      {target, Target, AWS::CloudWatchOmni::TargetConfig::Type},
      {run_id, RunId, ::String},
      {latest_passed, LatestPassed, AWS::CloudWatchOmni::LatestPassedFilter},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "target"       then Variants::Target.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::TargetConfig::Type))
                 when "runId"        then Variants::RunId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "latestPassed" then Variants::LatestPassed.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::LatestPassedFilter))
                 else                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ControlSource", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ControlSource", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class CreateAccessGrantRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the domain that contains the space.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The ID of the space to scope the grant to.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # A name that identifies the access grant.
    member name : ::String, "name", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::AccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission to grant. Exactly one permission is granted per
    # request.
    member permission : (AWS::CloudWatchOmni::AccessGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::AccessGrantPermission, required: true

    # Groups of actions to allow, each with the resource scopes and
    # conditions that limit those actions.
    member scoped_actions : ::Array(AWS::CloudWatchOmni::ScopedActions), "scopedActions"

    # The tags to associate with the access grant.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessGrantResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created access grant.
    member access_grant : AWS::CloudWatchOmni::AccessGrant, "accessGrant", required: true

    define_shape_methods
  end

  class CreateAccessProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to create the profile in.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # A name that identifies the access profile.
    member name : ::String, "name", required: true

    # An optional description of the access profile.
    member description : ::String, "description"

    # The tags to associate with the access profile.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The access profile.
    member access_profile : AWS::CloudWatchOmni::AccessProfile, "accessProfile", required: true

    define_shape_methods
  end

  class CreateAlertRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to create the alert in.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The ID of the access profile the alert uses to evaluate its query and
    # execute notifications. The caller supplies it: there is no managed
    # alert profile, and the service does not pick one on the caller's
    # behalf.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Alert name, for display. Max 256 (the AlarmName budget). Not the
    # alert's identity: the backend mints a separate uuid as the {@link
    # AlertId}, so the name need not be unique within a space and addressing
    # an alert never depends on it. UpdateAlert accepts a new name to rename
    # the alert.
    member name : ::String, "name", required: true

    # An optional description of the alert.
    member description : ::String, "description"

    # **Required.**
    # The rule that defines how the alert is evaluated.
    member rule : AWS::CloudWatchOmni::Rule::Type, "rule", converter: AWS::CloudWatchOmni::Rule, required: true

    # Whether actions (notifications) are enabled for this alert. Defaults
    # to true when omitted.
    member notifications_enabled : ::Bool, "notificationsEnabled"

    # The tags to associate with the alert.
    member tags : ::Hash(::String, ::String), "tags"

    # The notification rules that determine when and where notifications are
    # sent.
    member notification_rules : ::Array(AWS::CloudWatchOmni::NotificationRule), "notificationRules"

    # Idempotency token for safe retries. Retrying with the same token
    # within the idempotency window returns the original alert instead of
    # creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAlertResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The alert that was created. The same `Alert` shape GetAlert returns,
    # so a caller need not read the alert back to learn its timestamps or
    # its minted alert id.
    #
    # {@code alert.state} is absent here — see the `state` member of
    # `Alert`. Every other member is populated exactly as GetAlert populates
    # it.
    member alert : AWS::CloudWatchOmni::Alert, "alert", required: true

    # Deprecated. Use `alert.alertArn`, which carries the same value. Kept
    # so an existing caller keeps working while it moves to `alert`.
    member alert_arn : ::String, "alertArn"

    define_shape_methods
  end

  class CreateDomainAccessGrantForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organization domain to create the grant on.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # A name that identifies the access grant.
    member name : ::String, "name", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::OrganizationAccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission to grant.
    member permission : (AWS::CloudWatchOmni::OrganizationGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPermission, required: true

    # The tags to associate with the access grant.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDomainAccessGrantForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created organization access grant.
    member access_grant : AWS::CloudWatchOmni::OrganizationAccessGrant, "accessGrant", required: true

    define_shape_methods
  end

  class CreateDomainForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A name that identifies the organization domain. Must be 3-63
    # characters: lowercase letters, numbers, and hyphens. It must begin and
    # end with a letter or number and cannot contain consecutive hyphens.
    member name : ::String, "name", required: true

    # **Required.**
    # The identity providers to configure for the domain.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider), required: true

    # Identity provider configuration for the domain.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    # **Required.**
    # The ARN of an IAM role in the management account used for domain
    # access. You must create this role, and its trust policy must allow the
    # service principal to assume it.
    member domain_access_role_arn : ::String, "domainAccessRoleArn", required: true

    # The tags to associate with the domain.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDomainForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created organization domain.
    member organization_domain : AWS::CloudWatchOmni::OrganizationDomain, "organizationDomain", required: true

    define_shape_methods
  end

  class CreateDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A name that identifies the domain. Must be 3-63 characters: lowercase
    # letters, numbers, and hyphens. It must begin and end with a letter or
    # number and cannot contain consecutive hyphens.
    member name : ::String, "name", required: true

    # **Required.**
    # The identity providers to configure for the domain.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider), required: true

    # Identity provider configuration for the domain.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    # The tags to associate with the domain.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created domain.
    member domain : AWS::CloudWatchOmni::Domain, "domain", required: true

    define_shape_methods
  end

  class CreateExperimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a second
    # experiment.
    member client_token : ::String, "clientToken"

    # The name of the experiment.
    member name : ::String, "name"

    # An optional description of the experiment. Up to 1,024 characters,
    # with no control characters.
    member description : ::String, "description"

    # **Required.**
    # The target that the experiment tests, including its service name,
    # environment, and definition. Cannot be changed after the experiment is
    # created.
    member target : AWS::CloudWatchOmni::ExperimentTarget, "target", required: true

    # **Required.**
    # The type of the experiment. Cannot be changed after the experiment is
    # created.
    member experiment_type : (AWS::CloudWatchOmni::ExperimentType | ::String), "experimentType", converter: AWS::CloudWatchOmni::Converters::ExperimentType, required: true

    # **Required.**
    # The configuration for the experiment's type. Its member must match
    # experimentType: a DATASET experiment takes experimentConfig.dataset.
    # The caller must have iam:PassRole on the execution role, the role must
    # be assumable, and the results log group must exist and use the
    # Standard log class.
    member experiment_config : AWS::CloudWatchOmni::ExperimentConfig::Type, "experimentConfig", converter: AWS::CloudWatchOmni::ExperimentConfig, required: true

    # The tags to associate with the experiment. Tag keys that begin with
    # the reserved `aws:` prefix are rejected with a ValidationException.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", experiment_type="
      @experiment_type.inspect(io)
      io << ", experiment_config="
      @experiment_config.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateExperimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created experiment.
    member experiment : AWS::CloudWatchOmni::ExperimentDetails, "experiment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request for creating an integration with a third-party provider.
  class CreateIntegrationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of third-party provider to integrate with.
    member integration_type : (AWS::CloudWatchOmni::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchOmni::Converters::IntegrationType, required: true

    # **Required.**
    # The name for the new integration; unique within the account.
    member name : ::String, "name", required: true

    # The credential used to authenticate with the third-party provider.
    member credential : AWS::CloudWatchOmni::IntegrationCredential::Type, "credential", converter: AWS::CloudWatchOmni::IntegrationCredential

    # Provider-specific attributes to associate with the integration.
    member integration_attributes : ::Hash(::String, ::String), "integrationAttributes"

    # The Amazon Resource Name of the IAM role assumed to access the
    # integration.
    member role_arn : ::String, "roleArn"

    # Tags to apply to the integration at creation time (Tagris
    # tag-on-create).
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Retrying with the same token
    # returns the original integration instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_type="
      @integration_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", credential="
      io << "[REDACTED]"
      io << ", integration_attributes="
      @integration_attributes.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The response from creating an integration.
  class CreateIntegrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created integration. This is the same object
    # returned by GetIntegration and UpdateIntegration.
    member integration : AWS::CloudWatchOmni::Integration, "integration", required: true

    define_shape_methods
  end

  class CreateLookupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the lookup table. Lookup table names must be unique within
    # the account and Region.
    member name : ::String, "name", required: true

    # A description of the lookup table. An empty string is equivalent to
    # omitting this field: the table is created with no description.
    member description : ::String, "description"

    # The CSV content of the lookup table. Exactly one of body and queryId
    # must be specified.
    member body : ::String, "body"

    # The identifier of a query whose results become the lookup table's
    # content.
    member query_id : ::String, "queryId"

    # The ARN of a customer managed KMS key used to encrypt the lookup
    # table's content.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Resource tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Retrying with the same token
    # returns the original lookup table instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ", query_id="
      @query_id.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateLookupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the lookup table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The timestamp when the lookup table was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateOmniDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to create the dashboard in.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # A name that identifies the dashboard.
    member name : ::String, "name", required: true

    # **Required.**
    # The dashboard definition, as a JSON document. Maximum 1 MiB.
    member body : ::String, "body", required: true

    # An optional description of the dashboard.
    member description : ::String, "description"

    # The tags to associate with the dashboard.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOmniDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dashboard.
    member omni_dashboard : AWS::CloudWatchOmni::OmniDashboard, "omniDashboard", required: true

    define_shape_methods
  end

  class CreateOmniSloRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to create the SLO in.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The display name of the SLO. Not unique within a space; the sloId
    # returned in the response identifies the SLO.
    member name : ::String, "name", required: true

    # An optional description of the SLO.
    member description : ::String, "description"

    # **Required.**
    # The service the SLO is about. Descriptive only: it is not checked
    # against the SLI and never used for authorization.
    member service_attributes : AWS::CloudWatchOmni::SloServiceAttributes, "serviceAttributes", required: true

    # **Required.**
    # What the SLO measures.
    member sli : AWS::CloudWatchOmni::Sli::Type, "sli", converter: AWS::CloudWatchOmni::Sli, required: true

    # **Required.**
    # The reliability target, the warning threshold and the window the
    # target is measured over.
    member objective : AWS::CloudWatchOmni::SloObjective, "objective", required: true

    # The tags to associate with the SLO.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Retrying with the same token
    # returns the original SLO instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOmniSloResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The SLO that was created, in the same shape GetOmniSlo returns. The
    # state is absent, because a new SLO has not been evaluated yet.
    member slo : AWS::CloudWatchOmni::OmniSlo, "slo", required: true

    define_shape_methods
  end

  class CreateOneTimeDeepLinkCodeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the domain to generate the code for.
    member domain_id : ::String, "domainId", required: true

    # How long the code remains valid, in seconds. Defaults to 300.
    member ttl_seconds : ::Int32, "ttlSeconds"

    # The URL to redirect to after the deep-link code is used. Must be an
    # HTTPS URL in the domain with a path of /auth/callback, and cannot
    # include a query string or fragment. If omitted, no redirect is
    # applied.
    member redirect_url : ::String, "redirectUrl"

    define_shape_methods
  end

  class CreateOneTimeDeepLinkCodeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The one-time deep-link code.
    member code : ::String, "code", required: true

    # **Required.**
    # The deep-link URL containing the one-time code.
    member deep_link_url : ::String, "deepLinkUrl", required: true

    # **Required.**
    # The timestamp when the code expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", deep_link_url="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class CreateProvisioningRolesForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organization domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The ID of the member account to create the roles in.
    member target_account_id : ::String, "targetAccountId", required: true

    # Settings for the space data access role, which is always created. Omit
    # for the default: only CloudWatchOmniSpaceAccessPolicy is attached.
    member space_data_access_role_configuration : AWS::CloudWatchOmni::SpaceDataAccessRoleConfiguration, "spaceDataAccessRoleConfiguration"

    # Settings for the AgentCore evaluation role. Omit this to create none.
    member agent_core_evaluation_role_configuration : AWS::CloudWatchOmni::AgentCoreEvaluationRoleConfiguration, "agentCoreEvaluationRoleConfiguration"

    # A unique token that makes retries create a single set of roles.
    # Reusing a token with different input is an error. A concurrent request
    # with the same token returns a ConflictException and can be retried.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProvisioningRolesForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The provisioning role in the target account.
    member provisioning_role : AWS::CloudWatchOmni::ProvisioningRole, "provisioningRole", required: true

    # **Required.**
    # The space data access role in the target account.
    member space_data_access_role : AWS::CloudWatchOmni::SpaceDataAccessRole, "spaceDataAccessRole", required: true

    # **Required.**
    # The dataset integration role in the target account.
    member dataset_integration_role : AWS::CloudWatchOmni::DatasetIntegrationRole, "datasetIntegrationRole", required: true

    # The AgentCore evaluation role in the target account, for the service's
    # Region. Present only when `agentCoreEvaluationRoleConfiguration` is
    # set.
    member agent_core_evaluation_role : AWS::CloudWatchOmni::AgentCoreEvaluationRole, "agentCoreEvaluationRole"

    define_shape_methods
  end

  class CreateSpaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A name that identifies the space. Must be 3-64 characters: lowercase
    # letters, numbers, and hyphens. It must begin and end with a letter or
    # number and cannot contain consecutive hyphens.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the domain to create the space in.
    member domain_id : ::String, "domainId", required: true

    # Identity Center settings for this space. Omit to use the space's
    # Region.
    member identity_center_configuration : AWS::CloudWatchOmni::SpaceIdentityCenterConfiguration, "identityCenterConfiguration"

    # **Required.**
    # The ARN of the IAM role used for data access. The role must be in the
    # caller's account.
    member data_access_role_arn : ::String, "dataAccessRoleArn", required: true

    # The ARN of the IAM role used by AgentCore online evaluation. Must be
    # in the caller's account. Omit if the space does not use AgentCore
    # online evaluation.
    member agent_core_evaluation_role_arn : ::String, "agentCoreEvaluationRoleArn"

    # How to encrypt the space's data at rest. Omit for service owned
    # encryption, which is equivalent to passing `encryptionStrategy`
    # AWS_OWNED.
    member encryption_configuration : AWS::CloudWatchOmni::EncryptionConfiguration, "encryptionConfiguration"

    # The tags to associate with the space.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original result instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSpaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the created space.
    member space : AWS::CloudWatchOmni::Space, "space", required: true

    define_shape_methods
  end

  class CreateViewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view. Must begin with the "view." prefix. View names
    # must be unique within the account and region.
    member name : ::String, "name", required: true

    # **Required.**
    # The SQL query that defines the view.
    member definition : ::String, "definition", required: true

    # A description of the view.
    member description : ::String, "description"

    # Resource tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token for safe retries. Retrying with the same token
    # returns the original view instead of creating a duplicate.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateViewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ownership category of the view.
    member type_ : (AWS::CloudWatchOmni::ViewType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::ViewType, required: true

    # **Required.**
    # The SQL query that defines the view.
    member definition : ::String, "definition", required: true

    # **Required.**
    # The timestamp when the view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the view.
    member arn : ::String, "arn", required: true

    # The description of the view.
    member description : ::String, "description"

    define_shape_methods
  end

  # A label for what was tried, for a custom target.
  class CustomTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A label for the version that was tried, for example "sonnet-5.5 +
    # prompt-v3".
    member version : ::String, "version"

    # A free-form description of where or how the custom target was invoked,
    # for example a URL or a prompt name.
    member endpoint : ::String, "endpoint"

    define_shape_methods
  end

  # One requested scope: an explicit list of actions for one service. All
  # actions in an entry share one service prefix. The same service may
  # appear in more than one entry.
  class DataAccessTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The actions of one service, each with its service prefix, for example
    # "logs:StartQuery".
    member actions : ::Array(::String), "actions", required: true

    define_shape_methods
  end

  # Configuration for a DATASET experiment, whose runs test the target
  # against a dataset's cases. Each run specifies the dataset it tests.
  class DatasetExperimentConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the IAM role that the service assumes to perform hosted
    # runs and write run records.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The name of a Standard-class log group in the caller's account for run
    # results. Each run writes to its own log stream in it.
    member results_log_group : ::String, "resultsLogGroup", required: true

    # The log groups that contain the target's spans, if they are not in
    # aws/spans. 1 to 10 log groups.
    member trace_log_groups : ::Array(::String), "traceLogGroups"

    # Whether to collect statistics from the agent's spans after each run
    # ends. When true, the service collects them for the run's cases
    # (models, tools, calls, tokens, latency, and failures) and includes
    # them on the run as traceStats. When absent or false, runs have no
    # trace stats.
    #
    # When true, the execution role needs telemetry query permissions, and
    # the queries are billed to the caller's account. The service verifies
    # the role's access when this is set: the call fails with
    # TRACE_STATS_ACCESS_DENIED if access is denied, with
    # TRACE_STATS_CHECK_FAILED if the check fails for another reason, and
    # with TRACE_STATS_UNAVAILABLE where trace stats are not yet available.
    member collect_trace_stats : ::Bool, "collectTraceStats"

    define_shape_methods
  end

  # The dataset integration role in an organization member account.
  class DatasetIntegrationRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the dataset integration role in the target account.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Where a run's dataset comes from.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::DatasetSourceType, DatasetSourceType,
    {Agentcore, "AGENTCORE", "An AgentCore dataset, identified by its ID."},
    {File, "FILE", "A dataset file, identified by an ID or a name."},
    {Other, "OTHER", "Any other source, identified by an ID or a name."},
  )

  class DeleteAccessGrantRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the access grant to delete.
    member grant_id : ::String, "grantId", required: true

    define_shape_methods
  end

  class DeleteAccessGrantResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAccessProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the access profile to delete.
    member profile_id : ::String, "profileId", required: true

    define_shape_methods
  end

  class DeleteAccessProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAlertRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The alert to delete.
    member alert_id : ::String, "alertId", required: true

    define_shape_methods
  end

  class DeleteAlertResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteDomainAccessGrantForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the access grant to delete.
    member grant_id : ::String, "grantId", required: true

    define_shape_methods
  end

  class DeleteDomainAccessGrantForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteDomainForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organization domain to delete.
    member domain_id : ::String, "domainId", required: true

    define_shape_methods
  end

  class DeleteDomainForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the domain to delete.
    member domain_id : ::String, "domainId", required: true

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteExperimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment to delete.
    member experiment_id : ::String, "experimentId", required: true

    define_shape_methods
  end

  class DeleteExperimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteExperimentRunRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to. The experiment must
    # exist.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run to delete.
    member run_id : ::String, "runId", required: true

    define_shape_methods
  end

  class DeleteExperimentRunResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request for deleting an integration.
  class DeleteIntegrationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifies the integration to delete — exactly one of integrationId,
    # integrationArn, or integrationName.
    member identifier : AWS::CloudWatchOmni::IntegrationIdentifier::Type, "identifier", converter: AWS::CloudWatchOmni::IntegrationIdentifier, required: true

    define_shape_methods
  end

  # The response from deleting an integration. Empty by contract — a
  # successful call indicates the deletion was accepted (DeleteIntegration
  # is idempotent).
  class DeleteIntegrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteLookupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The id of the lookup table to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteLookupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteOmniDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    define_shape_methods
  end

  class DeleteOmniDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteOmniSloRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space that owns the SLO.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The SLO to delete.
    member slo_id : ::String, "sloId", required: true

    # Delete the SLO even when alerts reference it. Those alerts go to their
    # noData state. Defaults to false.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteOmniSloResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteSpaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to delete.
    member space_id : ::String, "spaceId", required: true

    define_shape_methods
  end

  class DeleteSpaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteViewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteViewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # How the change in a ControlBound is measured.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::DeltaMode, DeltaMode,
    {Absolute, "ABSOLUTE", "A change in the metric's own units. A pass rate change of 0.02 is 2\npoints."},
    {Ratio, "RATIO", "A change relative to the control's value. 0.10 is 10%."},
  )

  # Detailed information about a domain.
  class Domain
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The identity providers configured for the domain.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider), required: true

    # **Required.**
    # The HTTPS endpoint URL for accessing the domain.
    member domain_endpoint_url : ::String, "domainEndpointUrl", required: true

    # **Required.**
    # The Region where this domain was created.
    member region : ::String, "region", required: true

    # **Required.**
    # The timestamp when the domain was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the domain was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Current status of the domain.
    member status : (AWS::CloudWatchOmni::DomainStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::DomainStatus, required: true

    # A name that identifies the domain.
    member name : ::String, "name"

    # Identity provider configuration for the domain.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    # Additional endpoint URLs derived from the domain name.
    member custom_endpoint_urls : ::Array(::String), "customEndpointUrls"

    # The ARN of the Identity Center application. Absent for IAM-only
    # domains.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    define_shape_methods
  end

  # Current status of a domain.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::DomainStatus, DomainStatus,
    {Active, "ACTIVE", "The domain is active."},
  )

  # Summary of a domain. Call GetDomain for the full domain.
  class DomainSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The timestamp when the domain was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the domain was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Current status of the domain.
    member status : (AWS::CloudWatchOmni::DomainStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::DomainStatus, required: true

    # The Amazon Resource Name (ARN) of the domain.
    member domain_arn : ::String, "domainArn"

    # A name that identifies the domain.
    member name : ::String, "name"

    # Identity Center instance ARN configured for the domain. Absent for
    # IAM-only domains.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # The Region where this domain was created.
    member region : ::String, "region"

    define_shape_methods
  end

  # A directed edge in the context graph connecting two nodes.
  class Edge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the edge within the context graph.
    member edge_id : ::String, "edgeId"

    # The node identifier the edge originates from.
    member from : ::String, "from"

    # The node identifier the edge points to.
    member to : ::String, "to"

    # The kind of relationship the edge represents.
    member edge_type : (AWS::CloudWatchOmni::EdgeType | ::String), "edgeType", converter: AWS::CloudWatchOmni::Converters::EdgeType

    # The operations observed on this edge.
    member operations : ::Array(::String), "operations"

    # Attributes promoted out of the flat attribute map onto typed members.
    # Which members are present depends on what produced the edge.
    member edge_properties : AWS::CloudWatchOmni::EdgeProperties, "edgeProperties"

    # The edge's OpenTelemetry (OTel) attributes, as emitted by telemetry. A
    # key promoted onto an `edgeProperties` member is removed here, so no
    # value appears twice.
    member telemetry_attributes : ::Hash(::String, ::String), "telemetryAttributes"

    # The kinds of telemetry signal observed on this edge.
    member signal_types : ::Array((AWS::CloudWatchOmni::Signal | ::String)), "signalTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Signal)

    # The discovery sources that contributed this edge.
    member sources : ::Array((AWS::CloudWatchOmni::Source | ::String)), "sources", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Source)

    # Descriptive metadata about the edge. Present only when the request
    # sets includeMetadata.
    member metadata : AWS::CloudWatchOmni::Metadata, "metadata"

    # When this edge was first observed (UTC), at minute granularity. For an
    # edge that merged across sources, this is the earliest value any source
    # reported.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # When this edge was most recently observed (UTC), at minute
    # granularity. For an edge that merged across sources, this is the
    # latest value any source reported.
    member last_observed_at : ::Time, "lastObservedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Criteria for filtering edges in a context graph query.
  class EdgeFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Match only the edge with this identifier.
    member edge_id : ::String, "edgeId"

    # Match only edges originating from this node identifier.
    member from : ::String, "from"

    # Match only edges pointing to this node identifier.
    member to : ::String, "to"

    # Match only edges of this relationship kind.
    member edge_type : (AWS::CloudWatchOmni::EdgeType | ::String), "edgeType", converter: AWS::CloudWatchOmni::Converters::EdgeType

    # Match edges carrying any of these operations.
    member operations : ::Array(::String), "operations"

    # Match edges by their OpenTelemetry (OTel) telemetry attributes. Not
    # yet enforced: currently accepted but ignored (does not filter),
    # matching nodeFilters.telemetryAttributes.
    member telemetry_attributes : ::Array(AWS::CloudWatchOmni::KeyFilter), "telemetryAttributes"

    # Match edges contributed by any of these discovery sources.
    member sources : ::Array((AWS::CloudWatchOmni::Source | ::String)), "sources", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Source)

    define_shape_methods
  end

  # Edge attributes promoted out of the flat attribute map onto typed
  # members. Which members are present depends entirely on what produced the
  # edge, so most edges carry only a few of them.
  class EdgeProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IANA protocol name for the observed network traffic, such as
    # "tcp".
    member protocol : ::String, "protocol"

    # The source port of the observed traffic. May be a placeholder when the
    # port is unknown.
    member source_port : ::String, "sourcePort"

    # The destination port of the observed traffic. May be a placeholder
    # when the port is unknown.
    member destination_port : ::String, "destinationPort"

    # Whether the observed network flow was denied. Absent means the edge
    # was not derived from network flow data, which is not the same as
    # allowed.
    member blocked : ::Bool, "blocked"

    # The error code returned when the call was attempted and refused. Its
    # presence means the edge exists but the dependency is failing.
    member error_code : ::String, "errorCode"

    # The HTTP status code observed on the request. Distinct from errorCode.
    member http_status_code : ::String, "httpStatusCode"

    # The HTTP method observed on the request.
    member http_method : ::String, "httpMethod"

    # Whether the caller was an AWS service principal rather than a user or
    # role. Absent means the edge was not derived from a source that reports
    # it.
    member service_initiated : ::Bool, "serviceInitiated"

    # Traffic counters accumulated over the edge's observation window.
    member traffic_stats : AWS::CloudWatchOmni::EdgeTrafficStats, "trafficStats"

    define_shape_methods
  end

  # Additive traffic counters accumulated over an edge's observation window.
  # Which counters are populated depends on what produced the edge.
  class EdgeTrafficStats
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Total bytes observed across the edge.
    member bytes : ::Int64, "bytes"

    # Total packets observed across the edge.
    member packets : ::Int64, "packets"

    # Total network flows observed across the edge.
    member flows : ::Int64, "flows"

    # Total bytes sent to the destination.
    member sent_bytes : ::Int64, "sentBytes"

    # Total bytes received from the destination.
    member received_bytes : ::Int64, "receivedBytes"

    define_shape_methods
  end

  # Context graph edge types.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::EdgeType, EdgeType,
    {Calls, "CALLS", ""},
    {Accesses, "ACCESSES", ""},
    {RunsOn, "RUNS_ON", ""},
  )

  # How a resource's data at rest is encrypted.
  #
  # `kmsKeyArn` is required when `encryptionStrategy` is CUSTOMER_MANAGED
  # and must be absent when it is AWS_OWNED; a mismatch is a
  # ValidationException rather than a silently ignored field, so a caller
  # that selects AWS_OWNED while still passing a key learns that the key was
  # not applied.
  class EncryptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Which kind of key to use. Required.
    member encryption_strategy : (AWS::CloudWatchOmni::EncryptionStrategy | ::String), "encryptionStrategy", converter: AWS::CloudWatchOmni::Converters::EncryptionStrategy, required: true

    # Customer managed KMS key ARN. Required when `encryptionStrategy` is
    # CUSTOMER_MANAGED, and must be omitted when it is AWS_OWNED. Must be a
    # symmetric ENCRYPT_DECRYPT key in the caller's account and region.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Which kind of KMS key protects a resource's data at rest.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::EncryptionStrategy, EncryptionStrategy,
    {AwsOwned, "AWS_OWNED", "Data is encrypted with a service owned key. No customer configuration or\nKMS permissions are required. This is the behavior when no encryption is\nspecified."},
    {CustomerManaged, "CUSTOMER_MANAGED", "Data is encrypted with a customer managed KMS key that you supply."},
  )

  # A check's count for one evaluator.
  class EvaluatorCount
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator.
    member evaluator_id : ::String, "evaluatorId", required: true

    # **Required.**
    # For regressedScores, the number of cases the target scored worse than
    # the control on this evaluator.
    member count : ::Int32, "count", required: true

    define_shape_methods
  end

  # A condition that a case meets when its score for the evaluator is at
  # least minScore, at most maxScore, or its label is one of passLabels.
  class EvaluatorCriterion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator to check. Must be one of the run's evaluators.
    member evaluator_id : ::String, "evaluatorId", required: true

    # **Required.**
    # The minimum score, the maximum score or the passing labels for the
    # evaluator.
    member threshold : AWS::CloudWatchOmni::RuleThreshold::Type, "threshold", converter: AWS::CloudWatchOmni::RuleThreshold, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluator_id="
      @evaluator_id.inspect(io)
      io << ", threshold="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Statistics for one of the run's evaluators across the run's cases.
  class EvaluatorMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator.
    member evaluator_id : ::String, "evaluatorId", required: true

    # The average score across the scored cases, for a numeric evaluator.
    member average : ::Float64, "average", converter: AWS::JSON::Float64Converter

    # The lowest score across the scored cases, for a numeric evaluator.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The highest score across the scored cases, for a numeric evaluator.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # The number of cases with each label, for a categorical evaluator.
    member label_counts : ::Hash(::String, ::Int32), "labelCounts"

    # The number of cases the evaluator scored.
    member scored_count : ::Int32, "scoredCount"

    # The number of cases that met the rule's criterion for this evaluator.
    # Runs with a rule only.
    member passed_count : ::Int32, "passedCount"

    define_shape_methods
  end

  # A reference to one of the run's evaluators.
  class EvaluatorRef
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator. Must be one of the run's evaluators.
    member evaluator_id : ::String, "evaluatorId", required: true

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A single per-occurrence evidence sample retained for an anomaly episode.
  # Sensitive customer content.
  class Evidence
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Start of the window these figures cover.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # End of the window these figures cover.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # What was measured in this window and how it compared to expectation.
    member measurement : AWS::CloudWatchOmni::EvidenceMeasurement, "measurement"

    # The rule that raised this occurrence. May differ between occurrences
    # in the same episode.
    member detector : ::String, "detector"

    # What the figures were computed from.
    member source : ::String, "source"

    # The trace sampling rate: the share of the service's calls that its raw
    # spans kept, measured over the last hour against a view that counts
    # every call. When `source` is "raw", this is the lowest share measured
    # against any of the service's views. When `source` names a view, it is
    # the share measured against that view. Absent when the view it is
    # measured against (for raw evidence, every view of the service) counted
    # too few calls in the last hour. Present only on trace evidence.
    member sampled_fraction : ::Float64, "sampledFraction", converter: AWS::JSON::Float64Converter

    # What accounted for the anomalous excess, by dimension.
    member top_contributors : ::Array(AWS::CloudWatchOmni::TopContributor), "topContributors"

    # Contributors with excess beyond those listed in topContributors.
    member omitted_contributors : ::Int32, "omittedContributors"

    # Telemetry recorded in this window. May be absent on older occurrences
    # even when the signal type produces samples, because the total retained
    # per anomaly is bounded and the most recent occurrences are kept.
    member telemetry_samples : ::Array(AWS::CloudWatchOmni::TelemetrySample), "telemetrySamples"

    # Fields specific to the signal type.
    member signal_details : AWS::CloudWatchOmni::EvidenceDetails::Type, "signalDetails", converter: AWS::CloudWatchOmni::EvidenceDetails

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " started_at="
      io << "[REDACTED]"
      io << ", ended_at="
      io << "[REDACTED]"
      io << ", measurement="
      io << "[REDACTED]"
      io << ", detector="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ", sampled_fraction="
      io << "[REDACTED]"
      io << ", top_contributors="
      io << "[REDACTED]"
      io << ", omitted_contributors="
      io << "[REDACTED]"
      io << ", telemetry_samples="
      io << "[REDACTED]"
      io << ", signal_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Fields specific to the signal type an evidence window was recorded for.
  module EvidenceDetails
    module Readers
      define_variant_readers(
        {as_log, Variants::Log, AWS::CloudWatchOmni::LogEvidenceDetails},
        {as_metric, Variants::Metric, AWS::CloudWatchOmni::MetricEvidenceDetails},
        {as_trace, Variants::Trace, AWS::CloudWatchOmni::TraceEvidenceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class Log
        getter value : AWS::CloudWatchOmni::LogEvidenceDetails

        def initialize(@value : AWS::CloudWatchOmni::LogEvidenceDetails)
        end

        include Readers
        override_variant_reader(as_log, AWS::CloudWatchOmni::LogEvidenceDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("log")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class Metric
        getter value : AWS::CloudWatchOmni::MetricEvidenceDetails

        def initialize(@value : AWS::CloudWatchOmni::MetricEvidenceDetails)
        end

        include Readers
        override_variant_reader(as_metric, AWS::CloudWatchOmni::MetricEvidenceDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("metric")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class Trace
        getter value : AWS::CloudWatchOmni::TraceEvidenceDetails

        def initialize(@value : AWS::CloudWatchOmni::TraceEvidenceDetails)
        end

        include Readers
        override_variant_reader(as_trace, AWS::CloudWatchOmni::TraceEvidenceDetails)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("trace")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Log | Variants::Metric | Variants::Trace | Unknown

    define_variant_factories(
      {log, Log, AWS::CloudWatchOmni::LogEvidenceDetails},
      {metric, Metric, AWS::CloudWatchOmni::MetricEvidenceDetails},
      {trace, Trace, AWS::CloudWatchOmni::TraceEvidenceDetails},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "log"    then Variants::Log.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::LogEvidenceDetails))
                 when "metric" then Variants::Metric.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::MetricEvidenceDetails))
                 when "trace"  then Variants::Trace.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::TraceEvidenceDetails))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvidenceDetails", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EvidenceDetails", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # What was measured in an evidence window, and how it compared to the
  # expectation learned for it.
  class EvidenceMeasurement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # What was measured. Absent on a metric anomaly, where the anomaly
    # itself already names the metric.
    member quantity : ::String, "quantity"

    # How the quantity was aggregated, as a CloudWatch statistic name —
    # "Sum", "Average", "Maximum", "Minimum", "SampleCount" or a percentile.
    # Absent when nothing aggregated the figure in CloudWatch's sense, as on
    # a derived error rate or request rate.
    member statistic : ::String, "statistic"

    # Unit of currentValue, expectedValue, expectedLower and expectedUpper.
    # On a metric anomaly this is the unit CloudWatch published the metric
    # as, so it is absent when the metric was published without one, and on
    # a counted statistic, which has no unit.
    member unit : ::String, "unit"

    # Transform applied before comparison. Absent when the raw value was
    # compared.
    member transform : ::String, "transform"

    # The value observed in this window.
    member current_value : ::Float64, "currentValue", converter: AWS::JSON::Float64Converter

    # The point prediction. Absent when the detector produces a band
    # instead.
    member expected_value : ::Float64, "expectedValue", converter: AWS::JSON::Float64Converter

    # Lower bound of the expected range. Absent when the detector produces a
    # point prediction instead, or bounds only the other side.
    member expected_lower : ::Float64, "expectedLower", converter: AWS::JSON::Float64Converter

    # Upper bound of the expected range. Absent when the detector produces a
    # point prediction instead, or bounds only the other side.
    member expected_upper : ::Float64, "expectedUpper", converter: AWS::JSON::Float64Converter

    # The value the comparison had to cross for this detector to fire, in
    # the same unit as currentValue. Distinct from expectedLower and
    # expectedUpper, which describe the learned normal range: a detector can
    # fire on a boundary it chose rather than on the edge of that range.
    # Absent whenever the band itself was the boundary, which is every
    # anomaly but a trace one today.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    # How many units the figures were computed over — calls for an error
    # rate, turns for a per-turn quantity, events for a log count, buckets
    # for a volume drop. A rate alone cannot distinguish 5 failures in 20
    # calls from 5 in 20,000.
    member sample_count : ::Int32, "sampleCount"

    # Minutes the figures cover: the aggregation bucket width on most
    # detectors, and the elapsed span of the episode so far on detectors
    # that report running totals.
    member period_minutes : ::Int32, "periodMinutes"

    # True when the expectation came from a newly learned, still-thin
    # baseline, so the comparison is less reliable than usual.
    member baseline_is_new : ::Bool, "baselineIsNew"

    define_shape_methods
  end

  # The result of running and scoring one dataset case in a run, as reported
  # with PutExperimentRunResults.
  class ExperimentCaseResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the dataset case. Each case can appear at most once in a
    # request.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # The outcome of running the case against the target, before scoring.
    member execution_status : (AWS::CloudWatchOmni::CaseExecutionStatus | ::String), "executionStatus", converter: AWS::CloudWatchOmni::Converters::CaseExecutionStatus, required: true

    # The ID of the session in which the target ran the case.
    member session_id : ::String, "sessionId"

    # The reason for the execution status. Required when executionStatus is
    # TARGET_ERROR or TIMED_OUT, optional for NOT_RUN, and absent for
    # COMPLETED.
    member status_reason : (AWS::CloudWatchOmni::CaseStatusReason | ::String), "statusReason", converter: AWS::CloudWatchOmni::Converters::CaseStatusReason

    # The turns of the case, up to 50, in the order they ran.
    member turns : ::Array(AWS::CloudWatchOmni::CaseTurn), "turns"

    # The evaluator results for the case, up to 20. Each entry refers to one
    # of the run's evaluators.
    member evaluators : ::Array(AWS::CloudWatchOmni::CaseEvaluatorResult), "evaluators"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " case_id="
      @case_id.inspect(io)
      io << ", execution_status="
      @execution_status.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", turns="
      io << "[REDACTED]"
      io << ", evaluators="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Case counts and rates for a run.
  #
  # Rates use casesTotal as the denominator once the run is COMPLETED, and
  # casesDone while it is RUNNING or STOPPING or when it is DID_NOT_FINISH.
  # A rate is absent when its denominator is 0.
  class ExperimentCaseSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The total number of cases in the run.
    member cases_total : ::Int32, "casesTotal"

    # The number of cases reported so far.
    member cases_reported : ::Int32, "casesReported"

    # The number of cases that have reached a final status.
    member cases_done : ::Int32, "casesDone"

    # The number of cases with status PASSED.
    member passed : ::Int32, "passed"

    # The number of cases with status FAILED.
    member failed : ::Int32, "failed"

    # The number of cases with status COMPLETED.
    member completed : ::Int32, "completed"

    # The number of cases with status TARGET_ERROR.
    member target_error : ::Int32, "targetError"

    # The number of cases with status TIMED_OUT.
    member timed_out : ::Int32, "timedOut"

    # The number of cases with status NOT_SCORED.
    member not_scored : ::Int32, "notScored"

    # The number of cases with status NOT_RUN, including cases that were
    # never reported.
    member not_run : ::Int32, "notRun"

    # The share of cases that passed, from 0 to 1. Present only for runs
    # with a rule.
    member pass_rate : ::Float64, "passRate", converter: AWS::JSON::Float64Converter

    # The share of cases with no score, from 0 to 1.
    member not_scored_rate : ::Float64, "notScoredRate", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration for an experiment's type. Set exactly one member,
  # matching experimentType.
  module ExperimentConfig
    module Readers
      define_variant_readers(
        {as_dataset, Variants::Dataset, AWS::CloudWatchOmni::DatasetExperimentConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The configuration of a DATASET experiment.
      class Dataset
        getter value : AWS::CloudWatchOmni::DatasetExperimentConfig

        def initialize(@value : AWS::CloudWatchOmni::DatasetExperimentConfig)
        end

        include Readers
        override_variant_reader(as_dataset, AWS::CloudWatchOmni::DatasetExperimentConfig)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("dataset")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Dataset | Unknown

    define_variant_factories(
      {dataset, Dataset, AWS::CloudWatchOmni::DatasetExperimentConfig},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "dataset" then Variants::Dataset.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::DatasetExperimentConfig))
                 else                (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExperimentConfig", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExperimentConfig", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Detailed information about an experiment.
  class ExperimentDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ARN of the experiment.
    member experiment_arn : ::String, "experimentArn", required: true

    # **Required.**
    # What the experiment tests.
    member target : AWS::CloudWatchOmni::ExperimentTarget, "target", required: true

    # **Required.**
    # The type of the experiment.
    member experiment_type : (AWS::CloudWatchOmni::ExperimentType | ::String), "experimentType", converter: AWS::CloudWatchOmni::Converters::ExperimentType, required: true

    # **Required.**
    # The configuration for the experiment's type.
    member experiment_config : AWS::CloudWatchOmni::ExperimentConfig::Type, "experimentConfig", converter: AWS::CloudWatchOmni::ExperimentConfig, required: true

    # **Required.**
    # The number of runs of the experiment, including live control runs.
    member run_count : ::Int32, "runCount", required: true

    # **Required.**
    # The number of runs of the experiment, excluding live control runs,
    # which share the number of their target run.
    member target_run_count : ::Int32, "targetRunCount", required: true

    # **Required.**
    # The time when the experiment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the experiment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the experiment.
    member name : ::String, "name"

    # The description of the experiment.
    member description : ::String, "description"

    # The most recently started run, including its verdict when it has a
    # rule.
    member latest_run : AWS::CloudWatchOmni::ExperimentRunSummary, "latestRun"

    # The ID of the run chosen as the experiment's baseline with
    # UpdateExperiment. Always a COMPLETED target run, never a live control
    # run. Absent when no baseline is set; deleting that run clears it.
    member baseline_run_id : ::String, "baselineRunId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", experiment_arn="
      @experiment_arn.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", experiment_type="
      @experiment_type.inspect(io)
      io << ", experiment_config="
      @experiment_config.inspect(io)
      io << ", run_count="
      @run_count.inspect(io)
      io << ", target_run_count="
      @target_run_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", latest_run="
      io << "[REDACTED]"
      io << ", baseline_run_id="
      @baseline_run_id.inspect(io)
      io << ">"
    end
  end

  # An evaluator that a run is scored with.
  class ExperimentEvaluator
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the evaluator, unique among the run's evaluators. The run's
    # rule and case results refer to the evaluator by this ID.
    member evaluator_id : ::String, "evaluatorId", required: true

    # The kind of result the evaluator produces. Must be NUMERIC when the
    # run's rule has an evaluatorAverage gate on this evaluator. When set, a
    # case criterion's threshold must match it: minScore or maxScore for
    # NUMERIC, passLabels for CATEGORICAL.
    member rating_scale : (AWS::CloudWatchOmni::RatingScale | ::String), "ratingScale", converter: AWS::CloudWatchOmni::Converters::RatingScale

    # Whether a higher or a lower score is better for the evaluator. The
    # default is HIGHER_IS_BETTER. A case criterion and an evaluatorAverage
    # gate on this evaluator must follow it: minScore and min for
    # HIGHER_IS_BETTER, maxScore and max for LOWER_IS_BETTER. When the run
    # is compared with a control, a score that moves the other way counts as
    # a regression. Not valid when ratingScale is CATEGORICAL.
    member score_direction : (AWS::CloudWatchOmni::ScoreDirection | ::String), "scoreDirection", converter: AWS::CloudWatchOmni::Converters::ScoreDirection

    define_shape_methods
  end

  # The tool or system that runs a reported run's cases and reports their
  # results.
  class ExperimentProducer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The kind of producer.
    member kind : (AWS::CloudWatchOmni::ProducerKind | ::String), "kind", converter: AWS::CloudWatchOmni::Converters::ProducerKind, required: true

    # **Required.**
    # The name of the producer, from 1 to 128 characters.
    member name : ::String, "name", required: true

    # The version of the producer, from 1 to 64 characters.
    member version : ::String, "version"

    # The ID of the job in the producing system, such as a CI run ID.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # The pass criteria for a run, set on StartExperimentRun or on the
  # PutExperimentRunResults call that creates the run.
  #
  # A case passes when every case criterion holds; the run passes when every
  # gate holds.
  class ExperimentRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The origin of the rule. Informational only; it does not change how the
    # rule is applied.
    member source : (AWS::CloudWatchOmni::RuleSource | ::String), "source", converter: AWS::CloudWatchOmni::Converters::RuleSource, required: true

    # **Required.**
    # The run-level checks the run must meet to pass, from 1 to 20.
    member gates : ::Array(AWS::CloudWatchOmni::RunGate), "gates", required: true

    # The name of the rule, from 1 to 256 characters.
    member name : ::String, "name"

    # The conditions each case must meet to pass, up to 20. May be empty
    # when the rule gates only on run-level metrics.
    member case_criteria : ::Array(AWS::CloudWatchOmni::CaseCriterion::Type), "caseCriteria", converter: AWS::CloudWatchOmni::CaseCriterion::JSONArrayConverter

    # A SHA-256 hash of the rule's caseCriteria and gates, in the form
    # sha256:. Output only; ignored on input. Member order and explicit
    # default values do not affect the hash; list order does.
    member content_hash : ::String, "contentHash"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      @source.inspect(io)
      io << ", gates="
      @gates.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", case_criteria="
      io << "[REDACTED]"
      io << ", content_hash="
      @content_hash.inspect(io)
      io << ">"
    end
  end

  # The dataset a run tested. Runs of one experiment can test different
  # datasets.
  class ExperimentRunDataset
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Where the dataset comes from.
    member source : (AWS::CloudWatchOmni::DatasetSourceType | ::String), "source", converter: AWS::CloudWatchOmni::Converters::DatasetSourceType, required: true

    # The ID of the dataset, from 1 to 256 characters. Required for
    # AGENTCORE datasets. FILE and OTHER datasets require an id or a name
    # (DATASET_ID_REQUIRED).
    member id : ::String, "id"

    # The name of the dataset, from 1 to 256 characters. FILE and OTHER
    # datasets require an id or a name.
    member name : ::String, "name"

    # The version of the dataset. For AGENTCORE datasets, a published
    # version number. Required for hosted runs (FIELD_REQUIRED without it),
    # and DRAFT is rejected. Optional and informational for reported runs.
    member version : ::String, "version"

    # The number of cases the run will report. Cases that are never reported
    # count as not run. Output only for hosted runs.
    member case_count : ::Int32, "caseCount"

    # A SHA-256 hash of the dataset's content, in the form sha256:. Output
    # only for hosted runs.
    member content_hash : ::String, "contentHash"

    define_shape_methods
  end

  # Detailed information about a run of an experiment.
  class ExperimentRunDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run.
    member run_id : ::String, "runId", required: true

    # **Required.**
    # Whether the run is reported by the caller's code or hosted by the
    # service.
    member source : (AWS::CloudWatchOmni::ExperimentRunSource | ::String), "source", converter: AWS::CloudWatchOmni::Converters::ExperimentRunSource, required: true

    # **Required.**
    # The status of the run.
    member status : (AWS::CloudWatchOmni::ExperimentRunStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::ExperimentRunStatus, required: true

    # **Required.**
    # The IAM principal that started the run, without the session name.
    member producer_principal : ::String, "producerPrincipal", required: true

    # **Required.**
    # The version of the experiment's target that the run tested, as given
    # when the run was started or created.
    member target : AWS::CloudWatchOmni::TargetConfig::Type, "target", converter: AWS::CloudWatchOmni::TargetConfig, required: true

    # **Required.**
    # The role of the run: TARGET, or CONTROL for a live control run.
    member role : (AWS::CloudWatchOmni::RunRole | ::String), "role", converter: AWS::CloudWatchOmni::Converters::RunRole, required: true

    # **Required.**
    # The time when the run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the run was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Why the run did not finish. Present when status is DID_NOT_FINISH.
    member status_reason : (AWS::CloudWatchOmni::ExperimentRunStatusReason | ::String), "statusReason", converter: AWS::CloudWatchOmni::Converters::ExperimentRunStatusReason

    # Additional detail about the status: the StopExperimentRun detail, or
    # for RUNNER_FAILED, the AgentCore error details as one string of up to
    # 1,000 characters.
    member status_detail : ::String, "statusDetail"

    # The producer that reports the run. Reported runs only.
    member producer : AWS::CloudWatchOmni::ExperimentProducer, "producer"

    # What the run is compared against, as given.
    member control : AWS::CloudWatchOmni::ControlSource::Type, "control", converter: AWS::CloudWatchOmni::ControlSource

    # The ID of the run this run is compared with, resolved when the run
    # starts: either the live control run or the earlier run.
    member control_run_id : ::String, "controlRunId"

    # For a CONTROL run, the ID of the run it is the control for.
    member target_run_id : ::String, "targetRunId"

    # The dataset the run tested.
    member dataset : AWS::CloudWatchOmni::ExperimentRunDataset, "dataset"

    # The evaluators the run is scored with, as given to StartExperimentRun
    # for hosted runs or to the creating PutExperimentRunResults call for
    # reported runs.
    member evaluators : ::Array(AWS::CloudWatchOmni::ExperimentEvaluator), "evaluators"

    # The rule the run is checked against, as given to StartExperimentRun
    # for hosted runs or to the creating PutExperimentRunResults call for
    # reported runs. Absent when the run has no rule, in which case the run
    # has no verdict.
    member rule : AWS::CloudWatchOmni::ExperimentRule, "rule"

    # Key-value facts about what the run tested, as given when the run was
    # created.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The description of the run, as given to StartExperimentRun for hosted
    # runs or to the creating PutExperimentRunResults call for reported
    # runs. Absent when none was given.
    member description : ::String, "description"

    # Statistics from the agent's spans for the run, read after the run
    # ended. Present once collection has started, which happens for a run
    # that ends while its experiment has collectTraceStats enabled. Absent
    # otherwise, including while the run is open.
    member trace_stats : AWS::CloudWatchOmni::RunTraceStats, "traceStats"

    # The progress of the hosted run's batch evaluation. Hosted runs only.
    member batch_evaluation : AWS::CloudWatchOmni::BatchEvaluationProgress, "batchEvaluation"

    # Case counts and rates for the run. Updated live for reported runs; for
    # hosted runs, filled in when the AgentCore batch evaluation finishes.
    member summary : AWS::CloudWatchOmni::ExperimentCaseSummary, "summary"

    # Statistics for each of the run's evaluators.
    member metrics : ::Array(AWS::CloudWatchOmni::EvaluatorMetric), "metrics"

    # The number of case records written, across every attempt and revision.
    member case_records_written : ::Int32, "caseRecordsWritten"

    # The verdict of the run. Present only for runs with a rule, once the
    # run has ended.
    member verdict : (AWS::CloudWatchOmni::Verdict | ::String), "verdict", converter: AWS::CloudWatchOmni::Converters::Verdict

    # The reason for the run's verdict.
    member verdict_reason_code : (AWS::CloudWatchOmni::VerdictReasonCode | ::String), "verdictReasonCode", converter: AWS::CloudWatchOmni::Converters::VerdictReasonCode

    # A readable explanation of verdictReasonCode, such as "pass rate 82%
    # (required 90%)".
    member verdict_reason : ::String, "verdictReason"

    # The result of checking each of the rule's gates.
    member checks : ::Array(AWS::CloudWatchOmni::VerdictCheck), "checks"

    # The time when the run started. For reported runs, the declared
    # run.startedAt, or createdAt if none was declared. For hosted runs, the
    # time when the batch evaluation was created.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the run ended.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", run_id="
      @run_id.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", producer_principal="
      @producer_principal.inspect(io)
      io << ", target="
      io << "[REDACTED]"
      io << ", role="
      @role.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", status_detail="
      io << "[REDACTED]"
      io << ", producer="
      @producer.inspect(io)
      io << ", control="
      io << "[REDACTED]"
      io << ", control_run_id="
      @control_run_id.inspect(io)
      io << ", target_run_id="
      @target_run_id.inspect(io)
      io << ", dataset="
      @dataset.inspect(io)
      io << ", evaluators="
      @evaluators.inspect(io)
      io << ", rule="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", trace_stats="
      @trace_stats.inspect(io)
      io << ", batch_evaluation="
      @batch_evaluation.inspect(io)
      io << ", summary="
      @summary.inspect(io)
      io << ", metrics="
      @metrics.inspect(io)
      io << ", case_records_written="
      @case_records_written.inspect(io)
      io << ", verdict="
      @verdict.inspect(io)
      io << ", verdict_reason_code="
      @verdict_reason_code.inspect(io)
      io << ", verdict_reason="
      @verdict_reason.inspect(io)
      io << ", checks="
      @checks.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ">"
    end
  end

  # How a run's cases are executed.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ExperimentRunSource, ExperimentRunSource,
    {Reported, "REPORTED", "The caller's code runs the cases and reports them with\nPutExperimentRunResults. The first PutExperimentRunResults call with a new\nrunId creates the run."},
    {Hosted, "HOSTED", "The service runs the dataset against the target with AgentCore batch\nevaluation. Started with StartExperimentRun."},
  )

  # The status of a run. COMPLETED and DID_NOT_FINISH are terminal; STOPPING
  # occurs only for hosted runs.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ExperimentRunStatus, ExperimentRunStatus,
    {Running, "RUNNING", "The run has started and has not ended."},
    {Stopping, "STOPPING", "A stop was requested and the hosted run is ending."},
    {Completed, "COMPLETED", "The run ended normally."},
    {DidNotFinish, "DID_NOT_FINISH", "The run ended without finishing. See statusReason."},
  )

  # The reason a run ended as DID_NOT_FINISH. Present on every such run.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ExperimentRunStatusReason, ExperimentRunStatusReason,
    {Stopped, "STOPPED", "The run was stopped with StopExperimentRun."},
    {RunnerFailed, "RUNNER_FAILED", "The AgentCore batch evaluation for the hosted run failed. statusDetail\ncontains its error details."},
    {ResultsWriteDenied, "RESULTS_WRITE_DENIED", "Access was denied when writing the run's records to the results log group."},
    {InternalError, "INTERNAL_ERROR", "The run ended because of an internal error."},
    {ResultsWriteFailed, "RESULTS_WRITE_FAILED", "Writing to the results log group failed for a reason other than access and\ncould not be retried. No run record is written."},
  )

  # Summary of a run, as returned by ListExperimentRuns. Call
  # GetExperimentRun for the full run.
  class ExperimentRunSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the run.
    member run_id : ::String, "runId", required: true

    # **Required.**
    # Whether the run is reported by the caller's code or hosted by the
    # service.
    member source : (AWS::CloudWatchOmni::ExperimentRunSource | ::String), "source", converter: AWS::CloudWatchOmni::Converters::ExperimentRunSource, required: true

    # **Required.**
    # The status of the run.
    member status : (AWS::CloudWatchOmni::ExperimentRunStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::ExperimentRunStatus, required: true

    # **Required.**
    # The role of the run: TARGET, or CONTROL for a live control run.
    member role : (AWS::CloudWatchOmni::RunRole | ::String), "role", converter: AWS::CloudWatchOmni::Converters::RunRole, required: true

    # **Required.**
    # The time when the run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Why the run did not finish. Present when status is DID_NOT_FINISH.
    member status_reason : (AWS::CloudWatchOmni::ExperimentRunStatusReason | ::String), "statusReason", converter: AWS::CloudWatchOmni::Converters::ExperimentRunStatusReason

    # The kind of producer that reports the run. Reported runs only.
    member producer_kind : (AWS::CloudWatchOmni::ProducerKind | ::String), "producerKind", converter: AWS::CloudWatchOmni::Converters::ProducerKind

    # The version of the run's target.
    member target_version : ::String, "targetVersion"

    # The source of the run's dataset. FILE and OTHER datasets might have
    # only a name, without an ID.
    member dataset_source : (AWS::CloudWatchOmni::DatasetSourceType | ::String), "datasetSource", converter: AWS::CloudWatchOmni::Converters::DatasetSourceType

    # The ID of the run's dataset.
    member dataset_id : ::String, "datasetId"

    # The name of the run's dataset.
    member dataset_name : ::String, "datasetName"

    # The version of the run's dataset.
    member dataset_version : ::String, "datasetVersion"

    # The name of the run's rule.
    member rule_name : ::String, "ruleName"

    # The contentHash of the run's rule. Runs with equal hashes have the
    # same case criteria and gates.
    member rule_content_hash : ::String, "ruleContentHash"

    # Key-value facts about what the run tested.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The description of the run.
    member description : ::String, "description"

    # The trace stats of the run. Absent on an experiment's latestRun.
    member trace_stats : AWS::CloudWatchOmni::RunTraceStats, "traceStats"

    # The verdict of the run. Present only for runs with a rule, once the
    # run has ended.
    member verdict : (AWS::CloudWatchOmni::Verdict | ::String), "verdict", converter: AWS::CloudWatchOmni::Converters::Verdict

    # The reason for the run's verdict.
    member verdict_reason_code : (AWS::CloudWatchOmni::VerdictReasonCode | ::String), "verdictReasonCode", converter: AWS::CloudWatchOmni::Converters::VerdictReasonCode

    # A readable explanation of verdictReasonCode, such as "pass rate 82%
    # (required 90%)".
    member verdict_reason : ::String, "verdictReason"

    # The share of the run's cases that passed, from 0 to 1. Runs with a
    # rule only.
    member pass_rate : ::Float64, "passRate", converter: AWS::JSON::Float64Converter

    # The control's pass rate under this run's caseCriteria, set when the
    # run ends.
    member control_pass_rate : ::Float64, "controlPassRate", converter: AWS::JSON::Float64Converter

    # The ID of the run this run is compared with.
    member control_run_id : ::String, "controlRunId"

    # The total number of cases in the run.
    member cases_total : ::Int32, "casesTotal"

    # The number of cases that passed.
    member passed : ::Int32, "passed"

    # The time when the run ended.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run_id="
      @run_id.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", producer_kind="
      @producer_kind.inspect(io)
      io << ", target_version="
      @target_version.inspect(io)
      io << ", dataset_source="
      @dataset_source.inspect(io)
      io << ", dataset_id="
      @dataset_id.inspect(io)
      io << ", dataset_name="
      @dataset_name.inspect(io)
      io << ", dataset_version="
      @dataset_version.inspect(io)
      io << ", rule_name="
      @rule_name.inspect(io)
      io << ", rule_content_hash="
      @rule_content_hash.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", trace_stats="
      @trace_stats.inspect(io)
      io << ", verdict="
      @verdict.inspect(io)
      io << ", verdict_reason_code="
      @verdict_reason_code.inspect(io)
      io << ", verdict_reason="
      @verdict_reason.inspect(io)
      io << ", pass_rate="
      @pass_rate.inspect(io)
      io << ", control_pass_rate="
      @control_pass_rate.inspect(io)
      io << ", control_run_id="
      @control_run_id.inspect(io)
      io << ", cases_total="
      @cases_total.inspect(io)
      io << ", passed="
      @passed.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ">"
    end
  end

  # Summary of an experiment, as returned by ListExperiments. Call
  # GetExperiment for the full experiment.
  class ExperimentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ARN of the experiment.
    member experiment_arn : ::String, "experimentArn", required: true

    # **Required.**
    # What the experiment tests.
    member target : AWS::CloudWatchOmni::ExperimentTarget, "target", required: true

    # **Required.**
    # The type of the experiment.
    member experiment_type : (AWS::CloudWatchOmni::ExperimentType | ::String), "experimentType", converter: AWS::CloudWatchOmni::Converters::ExperimentType, required: true

    # **Required.**
    # The configuration for the experiment's type.
    member experiment_config : AWS::CloudWatchOmni::ExperimentConfig::Type, "experimentConfig", converter: AWS::CloudWatchOmni::ExperimentConfig, required: true

    # **Required.**
    # The number of runs of the experiment, including live control runs.
    member run_count : ::Int32, "runCount", required: true

    # **Required.**
    # The number of runs of the experiment, excluding live control runs,
    # which share the number of their target run.
    member target_run_count : ::Int32, "targetRunCount", required: true

    # **Required.**
    # The time when the experiment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the experiment.
    member name : ::String, "name"

    # The most recently started run, including its verdict when it has a
    # rule.
    member latest_run : AWS::CloudWatchOmni::ExperimentRunSummary, "latestRun"

    # The ID of the run chosen as the experiment's baseline with
    # UpdateExperiment. Always a COMPLETED target run, never a live control
    # run. Absent when no baseline is set; deleting that run clears it.
    member baseline_run_id : ::String, "baselineRunId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", experiment_arn="
      @experiment_arn.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", experiment_type="
      @experiment_type.inspect(io)
      io << ", experiment_config="
      @experiment_config.inspect(io)
      io << ", run_count="
      @run_count.inspect(io)
      io << ", target_run_count="
      @target_run_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", latest_run="
      io << "[REDACTED]"
      io << ", baseline_run_id="
      @baseline_run_id.inspect(io)
      io << ">"
    end
  end

  # The target that an experiment tests. Each run specifies the version of
  # the target it tests.
  class ExperimentTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The service.name of the target's spans. Copied, with environment, into
    # every case and run record. Control characters, apostrophes and
    # backslashes are not allowed, because this value and environment are
    # matched against span attributes and interpolated into telemetry query
    # filters.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The environment the target runs in, for example beta or prod. Copied,
    # with serviceName, into every case and run record.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The kind of target and its identity. Cannot be changed after the
    # experiment is created.
    member definition : AWS::CloudWatchOmni::TargetDefinition::Type, "definition", converter: AWS::CloudWatchOmni::TargetDefinition, required: true

    # A display name for the target.
    member name : ::String, "name"

    define_shape_methods
  end

  # The type of an experiment, which determines what its runs test the
  # target against. More types may be added in the future.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ExperimentType, ExperimentType,
    {Dataset, "DATASET", "Runs test the target against the cases of a dataset."},
  )

  # A telemetry field available for use in query expressions.
  class Field
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the field. Field names are case-sensitive and must be used
    # exactly as returned when referencing them in query expressions.
    member name : ::String, "name", required: true

    # Child fields nested under this field.
    member children : ::Array(AWS::CloudWatchOmni::Field), "children"

    define_shape_methods
  end

  # The bound a gate's metric must meet. Specify exactly one.
  module GateBound
    module Readers
      define_variant_readers(
        {as_min, Variants::Min, ::Float64},
        {as_max, Variants::Max, ::Float64},
        {as_vs_control, Variants::VsControl, AWS::CloudWatchOmni::ControlBound},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The minimum value of the metric. A finite number from 0 to 1 for a
      # rate, or from -1e9 to 1e9 for an evaluator average.
      class Min
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_min, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("min")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The maximum value of the metric. A finite number from 0 to 1.
      class Max
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_max, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("max")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A bound relative to the control's value of the same metric, both over
      # the cases both runs have: passRate and notScoredRate judged by the
      # rule's criteria on the evaluators both runs have, evaluatorAverage
      # over the cases both runs scored on it. A check with nothing to compare
      # (an evaluator the control doesn't have, or no such cases) is skipped
      # and left out of the checks. Not valid on regressedCases, fixedCases,
      # regressedScores or unpairedCaseRate, which already compare with the
      # control (RULE_BOUND_INVALID). Requires a control
      # (RULE_CONTROL_REQUIRED).
      class VsControl
        getter value : AWS::CloudWatchOmni::ControlBound

        def initialize(@value : AWS::CloudWatchOmni::ControlBound)
        end

        include Readers
        override_variant_reader(as_vs_control, AWS::CloudWatchOmni::ControlBound)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("vsControl")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Min | Variants::Max | Variants::VsControl | Unknown

    define_variant_factories(
      {min, Min, ::Float64},
      {max, Max, ::Float64},
      {vs_control, VsControl, AWS::CloudWatchOmni::ControlBound},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "min"       then Variants::Min.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "max"       then Variants::Max.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "vsControl" then Variants::VsControl.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::ControlBound))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("GateBound", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("GateBound", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class GetAccessGrantRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the access grant to retrieve.
    member grant_id : ::String, "grantId", required: true

    define_shape_methods
  end

  class GetAccessGrantResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The full details of the access grant.
    member access_grant : AWS::CloudWatchOmni::AccessGrant, "accessGrant", required: true

    define_shape_methods
  end

  class GetAccessProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the access profile.
    member profile_id : ::String, "profileId", required: true

    define_shape_methods
  end

  class GetAccessProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The access profile.
    member access_profile : AWS::CloudWatchOmni::AccessProfile, "accessProfile", required: true

    define_shape_methods
  end

  class GetAlertRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The alert to retrieve.
    member alert_id : ::String, "alertId", required: true

    define_shape_methods
  end

  class GetAlertResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The full alert entity.
    member alert : AWS::CloudWatchOmni::Alert, "alert", required: true

    define_shape_methods
  end

  # The request for retrieving a slice of the context graph.
  class GetContextGraphRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Criteria restricting which nodes are returned.
    member node_filters : AWS::CloudWatchOmni::NodeFilters, "nodeFilters"

    # Criteria restricting which edges are returned.
    member edge_filters : AWS::CloudWatchOmni::EdgeFilters, "edgeFilters"

    # **Required.**
    # Start of the time range (UTC), inclusive.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the time range (UTC), inclusive.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # How many hops to traverse out from the nodes matched by nodeFilters. 0
    # returns only the matched nodes themselves.
    member depth : ::Int32, "depth"

    # The maximum number of nodes to return in a single page.
    member max_results : ::Int32, "maxResults"

    # The maximum number of edges to return per node, bounding the fan-out
    # of a densely connected node.
    member max_edges_per_node : ::Int32, "maxEdgesPerNode"

    # Whether to return the metadata block, semantics included, on each node
    # and edge. Off by default because it costs an extra lookup per returned
    # node.
    member include_metadata : ::Bool, "includeMetadata"

    # Pagination token from a previous response, to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The response containing the requested slice of the context graph.
  class GetContextGraphResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The page of nodes matching the request. This is the paginated
    # collection.
    member nodes : ::Array(AWS::CloudWatchOmni::Node), "nodes", required: true

    # Pagination token for the next page; absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDomainAccessGrantForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the access grant to retrieve.
    member grant_id : ::String, "grantId", required: true

    define_shape_methods
  end

  class GetDomainAccessGrantForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The retrieved organization access grant.
    member access_grant : AWS::CloudWatchOmni::OrganizationAccessGrant, "accessGrant", required: true

    define_shape_methods
  end

  class GetDomainForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organization domain.
    member domain_id : ::String, "domainId", required: true

    define_shape_methods
  end

  class GetDomainForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the organization domain.
    member organization_domain : AWS::CloudWatchOmni::OrganizationDomain, "organizationDomain", required: true

    define_shape_methods
  end

  class GetDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the domain.
    member domain_id : ::String, "domainId", required: true

    define_shape_methods
  end

  class GetDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the domain.
    member domain : AWS::CloudWatchOmni::Domain, "domain", required: true

    define_shape_methods
  end

  class GetExperimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", required: true

    define_shape_methods
  end

  class GetExperimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the experiment, including its run count and latest run.
    member experiment : AWS::CloudWatchOmni::ExperimentDetails, "experiment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetExperimentRunRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run to retrieve.
    member run_id : ::String, "runId", required: true

    define_shape_methods
  end

  class GetExperimentRunResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the run in its current state.
    member run : AWS::CloudWatchOmni::ExperimentRunDetails, "run", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request for retrieving a single integration.
  class GetIntegrationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifies the integration to return — exactly one of integrationId,
    # integrationArn, or integrationName.
    member identifier : AWS::CloudWatchOmni::IntegrationIdentifier::Type, "identifier", converter: AWS::CloudWatchOmni::IntegrationIdentifier, required: true

    define_shape_methods
  end

  # The response containing the requested integration.
  class GetIntegrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the requested integration.
    member integration : AWS::CloudWatchOmni::Integration, "integration", required: true

    define_shape_methods
  end

  # The request for retrieving the intelligence configuration of the calling
  # account.
  class GetIntelligenceConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The intelligence configuration for the calling account.
  class GetIntelligenceConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS account ID this configuration applies to.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # ISO-8601 timestamp of the last update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # ISO-8601 timestamp of initial creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Whether Observations, which detects anomalies and correlates them into
    # observations, is enabled for the account. It is false when the account
    # has not enabled it.
    #
    # Observations is in preview release and is subject to change.
    member intelligence_enabled : ::Bool, "intelligenceEnabled"

    # The currently active KMS key ARN for customer-managed encryption, if
    # configured.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The destinations Intelligence notifications are sent to. Every entry
    # carries its service-assigned targetId.
    #
    # Observations is in preview release and is subject to change.
    member notification_targets : ::Array(AWS::CloudWatchOmni::IntelligenceNotificationTargetEntry), "notificationTargets"

    # The automatic-investigation entries for the account in this Region.
    # Absent or empty means automatic investigations are off.
    #
    # Observations is in preview release and is subject to change.
    member auto_investigations : ::Array(AWS::CloudWatchOmni::AutoInvestigationEntry), "autoInvestigations"

    define_shape_methods
  end

  class GetLookupDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The id of the lookup table whose content to return.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetLookupDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The content of the lookup table in CSV: a header record of the column
    # names, then one record per row.
    member rows : ::String, "rows", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rows="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetLookupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The id of the lookup table to return.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetLookupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the lookup table.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the lookup table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The column names, in header order.
    member columns : ::Array(::String), "columns", required: true

    # **Required.**
    # The number of data rows, excluding the CSV header record.
    member row_count : ::Int64, "rowCount", required: true

    # **Required.**
    # The size in bytes of the CSV content the table was last written from.
    member size_bytes : ::Int64, "sizeBytes", required: true

    # **Required.**
    # The timestamp when the lookup table was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the lookup table's content was last written.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the lookup table.
    member description : ::String, "description"

    # The ARN of the customer managed KMS key the lookup table's content is
    # encrypted with, if one was supplied when the table was created.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class GetOmniDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    define_shape_methods
  end

  class GetOmniDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dashboard.
    member omni_dashboard : AWS::CloudWatchOmni::OmniDashboard, "omniDashboard", required: true

    define_shape_methods
  end

  class GetOmniSloRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space that owns the SLO.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The identifier of the SLO to retrieve.
    member slo_id : ::String, "sloId", required: true

    define_shape_methods
  end

  class GetOmniSloResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The full SLO entity, including its current state.
    member slo : AWS::CloudWatchOmni::OmniSlo, "slo", required: true

    define_shape_methods
  end

  class GetSpaceCredentialsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Context for credential resolution.
    member context : AWS::CloudWatchOmni::SpaceCredentialRequestContext, "context", required: true

    # **Required.**
    # Selects which member-account credential to return.
    member credential_type : (AWS::CloudWatchOmni::OrganizationCredentialType | ::String), "credentialType", converter: AWS::CloudWatchOmni::Converters::OrganizationCredentialType, required: true

    define_shape_methods
  end

  class GetSpaceCredentialsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The temporary AWS credentials for the space.
    member credentials : AWS::CloudWatchOmni::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSpaceDataAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to return credentials for.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The actions to include in the credentials, grouped by service.
    member target_scopes : ::Array(AWS::CloudWatchOmni::DataAccessTarget), "targetScopes", required: true

    # The lifetime of the credentials, in seconds. Defaults to 3600.
    member duration_seconds : ::Int32, "durationSeconds"

    # Caller-supplied key-value pairs that are recorded for auditing. They
    # do not affect authorization or the permissions of the credentials.
    member audit_context : ::Hash(::String, ::String), "auditContext"

    define_shape_methods
  end

  class GetSpaceDataAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The temporary AWS credentials for the space.
    member credentials : AWS::CloudWatchOmni::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSpaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    define_shape_methods
  end

  class GetSpaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the space.
    member space : AWS::CloudWatchOmni::Space, "space", required: true

    define_shape_methods
  end

  class GetTelemetryQueryResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the query.
    member query_id : ::String, "queryId", required: true

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of result rows to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetTelemetryQueryResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current execution status of the query.
    member status : (AWS::CloudWatchOmni::QueryStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::QueryStatus, required: true

    # The result rows returned by the query.
    member rows : ::Array(::Hash(::String, ::String)), "rows"

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    # Statistics about the query execution.
    member statistics : AWS::CloudWatchOmni::QueryStatistics, "statistics"

    define_shape_methods
  end

  class GetViewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetViewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ownership category of the view.
    member type_ : (AWS::CloudWatchOmni::ViewType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::ViewType, required: true

    # **Required.**
    # The SQL query that defines the view.
    member definition : ::String, "definition", required: true

    # **Required.**
    # The timestamp when the view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the view.
    member arn : ::String, "arn", required: true

    # The description of the view.
    member description : ::String, "description"

    define_shape_methods
  end

  # A service target reached over HTTPS.
  class HttpsEndpointDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The base URL of the service. Must use https:// and cannot include
    # userinfo, a query, or a fragment.
    member base_url : ::String, "baseUrl", required: true

    define_shape_methods
  end

  # A URL of the experiment's HTTPS service.
  class HttpsEndpointTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL of the service that the run tests. Userinfo and the query
    # string are removed when it is stored.
    member url : ::String, "url"

    # The build or release deployed at url.
    member version : ::String, "version"

    define_shape_methods
  end

  # Identity Center specific configuration.
  class IdentityCenterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identity Center instance ARN
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # Cross-Region Identity Center access for Spaces in this domain.
    member cross_region_configuration : AWS::CloudWatchOmni::IdentityCenterCrossRegionConfiguration, "crossRegionConfiguration"

    define_shape_methods
  end

  # Cross-Region Identity Center settings for Spaces in a domain.
  class IdentityCenterCrossRegionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether Spaces in this domain may use Identity Center in a different
    # Region.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  # Identity provider type for a domain. Determines which identity
  # mechanisms are active for authentication.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::IdentityProvider, IdentityProvider,
    {Iam, "IAM", "IAM-based identity provider."},
    {Idc, "IDC", "AWS Identity Center identity provider."},
  )

  # Identity provider configuration for domain authentication. Contains
  # provider-specific configuration blocks.
  class IdentityProviderConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identity Center configuration. Required when identityProviders
    # includes IDC.
    member identity_center_configuration : AWS::CloudWatchOmni::IdentityCenterConfiguration, "identityCenterConfiguration"

    define_shape_methods
  end

  # A connection between CloudWatch and an external system — such as a
  # source of telemetry or configuration data, a messaging destination, or a
  # model provider.
  class Integration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    member integration_type : (AWS::CloudWatchOmni::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchOmni::Converters::IntegrationType, required: true

    # **Required.**
    # The customer-provided name of the integration.
    member name : ::String, "name", required: true

    # **Required.**
    member status : (AWS::CloudWatchOmni::IntegrationStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::IntegrationStatus, required: true

    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "integrationArn"

    member auth_type : (AWS::CloudWatchOmni::AuthType | ::String), "authType", converter: AWS::CloudWatchOmni::Converters::AuthType

    # The Amazon Resource Name (ARN) of the secret that stores the
    # integration's credentials.
    member credential_arn : ::String, "credentialArn"

    # The Amazon Resource Name (ARN) of the IAM role that CloudWatch assumes
    # to access the external system.
    member role_arn : ::String, "roleArn"

    # Provider-specific key/value attributes that configure the integration.
    member integration_attributes : ::Hash(::String, ::String), "integrationAttributes"

    # The URL the customer visits to authorize the integration. Present
    # while an OAuth authorization is pending.
    member authorization_url : ::String, "authorizationUrl"

    # A human-readable description of why the integration is in an ERROR or
    # FAILED state. Present only when the integration has failed.
    member error_message : ::String, "errorMessage"

    # The time at which the integration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the integration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Whether this integration is account-scoped (ACCOUNT, customer-created)
    # or organization-scoped (ORGANIZATION, created by an org-enablement
    # rule). Absent on legacy records is treated as ACCOUNT.
    member scope : (AWS::CloudWatchOmni::Scope | ::String), "scope", converter: AWS::CloudWatchOmni::Converters::Scope

    define_shape_methods
  end

  # The credential that an integration uses to authenticate with its external
  # system. Exactly one member is set, matching the integration's
  # authentication type.
  module IntegrationCredential
    module Readers
      define_variant_readers(
        {as_oauth_code_credential, Variants::OauthCodeCredential, AWS::CloudWatchOmni::OAuthCodeCredential},
        {as_oauth_client_credential, Variants::OauthClientCredential, AWS::CloudWatchOmni::OAuthClientCredential},
        {as_api_key_credential, Variants::ApiKeyCredential, AWS::CloudWatchOmni::ApiKeyCredential},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Credentials for an OAuth 2.0 authorization-code grant.
      class OauthCodeCredential
        getter value : AWS::CloudWatchOmni::OAuthCodeCredential

        def initialize(@value : AWS::CloudWatchOmni::OAuthCodeCredential)
        end

        include Readers
        override_variant_reader(as_oauth_code_credential, AWS::CloudWatchOmni::OAuthCodeCredential)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("oauthCodeCredential")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Credentials for an OAuth 2.0 client-credentials grant.
      class OauthClientCredential
        getter value : AWS::CloudWatchOmni::OAuthClientCredential

        def initialize(@value : AWS::CloudWatchOmni::OAuthClientCredential)
        end

        include Readers
        override_variant_reader(as_oauth_client_credential, AWS::CloudWatchOmni::OAuthClientCredential)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("oauthClientCredential")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An API key credential.
      class ApiKeyCredential
        getter value : AWS::CloudWatchOmni::ApiKeyCredential

        def initialize(@value : AWS::CloudWatchOmni::ApiKeyCredential)
        end

        include Readers
        override_variant_reader(as_api_key_credential, AWS::CloudWatchOmni::ApiKeyCredential)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("apiKeyCredential")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::OauthCodeCredential | Variants::OauthClientCredential | Variants::ApiKeyCredential | Unknown

    define_variant_factories(
      {oauth_code_credential, OauthCodeCredential, AWS::CloudWatchOmni::OAuthCodeCredential},
      {oauth_client_credential, OauthClientCredential, AWS::CloudWatchOmni::OAuthClientCredential},
      {api_key_credential, ApiKeyCredential, AWS::CloudWatchOmni::ApiKeyCredential},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "oauthCodeCredential"   then Variants::OauthCodeCredential.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::OAuthCodeCredential))
                 when "oauthClientCredential" then Variants::OauthClientCredential.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::OAuthClientCredential))
                 when "apiKeyCredential"      then Variants::ApiKeyCredential.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::ApiKeyCredential))
                 else                              (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IntegrationCredential", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IntegrationCredential", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Identifies a single integration by exactly one of its unique keys: the
  # integration id, the integration ARN, or the integration name.
  module IntegrationIdentifier
    module Readers
      define_variant_readers(
        {as_integration_id, Variants::IntegrationId, ::String},
        {as_integration_arn, Variants::IntegrationArn, ::String},
        {as_integration_name, Variants::IntegrationName, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The unique identifier of the integration.
      class IntegrationId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_integration_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("integrationId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Amazon Resource Name of the integration.
      class IntegrationArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_integration_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("integrationArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The name of the integration; unique within the account.
      class IntegrationName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_integration_name, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("integrationName")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::IntegrationId | Variants::IntegrationArn | Variants::IntegrationName | Unknown

    define_variant_factories(
      {integration_id, IntegrationId, ::String},
      {integration_arn, IntegrationArn, ::String},
      {integration_name, IntegrationName, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "integrationId"   then Variants::IntegrationId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "integrationArn"  then Variants::IntegrationArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "integrationName" then Variants::IntegrationName.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IntegrationIdentifier", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IntegrationIdentifier", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The current lifecycle state of an integration.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::IntegrationStatus, IntegrationStatus,
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
    {Pending, "PENDING", ""},
    {PendingOauth, "PENDING_OAUTH", ""},
    {Error, "ERROR", ""},
    {Failed, "FAILED", ""},
  )

  # The type of external system that an integration connects to, such as a
  # source of configuration data, a messaging destination, or a model
  # provider.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::IntegrationType, IntegrationType,
    {AwsConfigSlrec, "AWS_CONFIG_SLREC", ""},
    {AwsConfigAzureSlrec, "AWS_CONFIG_AZURE_SLREC", ""},
    {Github, "GITHUB", ""},
    {Slack, "SLACK", ""},
    {ExternalAgent, "EXTERNAL_AGENT", ""},
    {AwsIntegration, "AWS_INTEGRATION", ""},
    {Pagerduty, "PAGERDUTY", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
  )

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # The routing filter of a notification target, a list of services and a
  # minimum severity. An observation reaches the target only when the
  # service list is empty or absent or the observation names a listed
  # service, and the minimum is absent or the observation's severity is at
  # or above it. An absent filter, or a filter with neither member set,
  # places no restriction on the target. Any other member is rejected.
  class IntelligenceNotificationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The services whose observations reach this target. The observation
    # reaches the target when any of its affected service names equals a
    # listed name, ignoring case. An observation can name several services,
    # and one match is enough. An observation with no affected services
    # matches no list. Empty or absent means all services. Each name is 1 to
    # 256 characters with no leading or trailing whitespace, and two names
    # that differ only in case are rejected as duplicates. Names are stored
    # as given and are not checked against the account's services.
    member services : ::Array(::String), "services"

    # The lowest severity that reaches this target. The observation reaches
    # the target when its severity, ranked LOW below MEDIUM below HIGH, is
    # at or above this value. Absent means all severities. LOW has the same
    # effect as absent.
    member minimum_severity : (AWS::CloudWatchOmni::ObservationSeverity | ::String), "minimumSeverity", converter: AWS::CloudWatchOmni::Converters::ObservationSeverity

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A destination for Intelligence notifications.
  class IntelligenceNotificationTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The kind of destination.
    member type_ : (AWS::CloudWatchOmni::IntelligenceNotificationTargetType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::IntelligenceNotificationTargetType, required: true

    # **Required.**
    # For slack and pagerduty, the ARN of the connected integration, as
    # returned by ListIntegrations, in the account and Region of the
    # configuration. This is the integration ARN, not a channel or service
    # ARN. For sns, the ARN of a standard SNS topic in the same partition
    # and Region, in any account. At most 1011 characters, the AWS-wide ARN
    # limit.
    member arn : ::String, "arn", required: true

    # Target-specific metadata. The accepted keys depend on type, and any
    # other key is rejected with ValidationException.
    #
    # - slack: channel (required), the Slack channel name, and channelId
    #   (optional), the
    #   Slack channel identifier. When a target is added, the service resolves the channel
    #   name to its identifier and stores it as channelId, and notifications are posted to
    #   that identifier, so renaming the channel does not break the target. A channel the
    #   integration's app cannot see is rejected. A channelId sent with a new target must
    #   identify the named channel. No other key is accepted.
    # - pagerduty: service_name (required), the exact, case-sensitive name
    #   of the
    #   PagerDuty service or event orchestration to page, and the optional keys
    #   serviceId (the PagerDuty service identifier), class, group, and component. No
    #   other key is accepted.
    # - sns: absent or empty. No key is accepted.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # One notification target stored on the Intelligence configuration, with
  # its service-assigned identifier.
  class IntelligenceNotificationTargetEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The destination.
    member target : AWS::CloudWatchOmni::IntelligenceNotificationTarget, "target", required: true

    # The identifier the service assigns to the entry when it is first
    # saved. Omit it on a new entry. To keep an existing entry, echo its
    # targetId and its target unchanged; its filter may change. An entry
    # whose targetId is not stored on the configuration, or whose target
    # differs from the stored target for that targetId, is rejected.
    member target_id : ::String, "targetId"

    # The routing filter that selects which notifications reach this target.
    # Optional. The filter sent with an entry replaces the stored one, and
    # an entry sent without filter has no filter, so to keep an existing
    # entry's filter, send it back with the entry. Unlike target, the filter
    # of an existing entry may change, and a change to it is a change to
    # notificationTargets.
    member filter : AWS::CloudWatchOmni::IntelligenceNotificationFilter, "filter"

    define_shape_methods
  end

  # The kind of destination an Intelligence notification target sends to.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::IntelligenceNotificationTargetType, IntelligenceNotificationTargetType,
    {Sns, "sns", "Amazon SNS topic target: a standard (not FIFO) topic in the partition and\nRegion of the configuration, in any account. arn is the topic ARN. It has\nno integration and no metadata. When the target is added, the caller needs\nsns:GetTopicAttributes on the topic, and the topic's access policy must\nallow the CloudWatch service principal (cloudwatch.amazonaws.com) to call\nsns:Publish with an aws:SourceAccount condition set to the caller's\naccount. An aws:SourceArn condition is optional, and when the policy sets\none it must admit every intelligence-notification-target ARN of the\naccount, because the service assigns the target identifier at save time. A\ntopic encrypted with the AWS managed key alias/aws/sns is rejected; a\ncustomer managed key must allow CloudWatch to use it."},
    {Slack, "slack", "Slack target."},
    {Pagerduty, "pagerduty", "PagerDuty target."},
  )

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Time range used to scope anomaly and observation queries. The server
  # validates that end is not before start; a ValidationException is
  # returned if both are provided and end < start.
  class IntelligenceTimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The inclusive start of the range.
    member start : ::Time, "start", converter: AWS::JSON::EpochSecondsConverter

    # The inclusive end of the range.
    member end_ : ::Time, "end", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The error code associated with the internal error.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # Key-value filter used for tags and attributes filtering. Multiple
  # KeyFilters are AND'ed. Multiple values within a single KeyFilter are
  # OR'ed. Values support pattern syntax: exact, negation (!value), wildcard
  # (*value*, value*, *value).
  class KeyFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag or attribute key to filter on.
    member key : ::String, "key", required: true

    # The values to match for this key, OR'ed together. Each supports exact,
    # negation (!value), and wildcard (*value*, value*, *value) syntax.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # A filter for the run that latestPassed selects. When empty, selects the
  # newest PASSED target run of the experiment on any endpoint.
  class LatestPassedFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of an endpoint of the experiment's AgentCore runtime. Selects
    # only runs whose target is this endpoint (TARGET_MISMATCH otherwise).
    member endpoint_arn : ::String, "endpointArn"

    define_shape_methods
  end

  class ListAccessGrantsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter by domain ID.
    member domain_id : ::String, "domainId"

    # Filter by space ID.
    member space_id : ::String, "spaceId"

    # Filter by principal ID.
    member principal_id : ::String, "principalId"

    # Filter by principal type.
    member principal_type : (AWS::CloudWatchOmni::AccessGrantPrincipalType | ::String), "principalType", converter: AWS::CloudWatchOmni::Converters::AccessGrantPrincipalType

    # Filter by permission level.
    member permission : (AWS::CloudWatchOmni::AccessGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::AccessGrantPermission

    # A token to retrieve the next page of results. Supply the same filters
    # used on the request that returned it. Tokens expire after 24 hours.
    member next_token : ::String, "nextToken"

    # The maximum number of access grants to return per page. Defaults to
    # 100. A page can contain fewer results than this value even when more
    # results remain; continue while nextToken is present.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAccessGrantsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of access grant summaries.
    member items : ::Array(AWS::CloudWatchOmni::AccessGrantSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccessProfilesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of access profiles to return per page. Defaults to
    # 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAccessProfilesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of access profile summaries.
    member items : ::Array(AWS::CloudWatchOmni::AccessProfileSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAlertsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # Filter criteria narrowing which alerts are returned. All members are
    # optional; the three name/id filters are mutually exclusive.
    member filter_criteria : AWS::CloudWatchOmni::AlertFilterCriteria, "filterCriteria"

    # The field to sort results by.
    member sort_by : (AWS::CloudWatchOmni::AlertSortField | ::String), "sortBy", converter: AWS::CloudWatchOmni::Converters::AlertSortField

    # The order in which to sort results.
    member sort_order : (AWS::CloudWatchOmni::AlertSortOrder | ::String), "sortOrder", converter: AWS::CloudWatchOmni::Converters::AlertSortOrder

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of alerts to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAlertsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of alert summaries.
    member items : ::Array(AWS::CloudWatchOmni::AlertSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input filters for the ListAnomalies operation.
  class ListAnomaliesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Time window to scope the anomaly search.
    member time_range : AWS::CloudWatchOmni::IntelligenceTimeRange, "timeRange"

    # Filter by service names.
    member services : ::Array(::String), "services"

    # Filter by signal types (e.g. logs, metrics, traces).
    member signal_types : ::Array((AWS::CloudWatchOmni::AnomalySignalType | ::String)), "signalTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::AnomalySignalType)

    # Maximum number of anomalies to return per page.
    member max_results : ::Int32, "maxResults"

    # Pagination token from a previous response.
    member next_token : ::String, "nextToken"

    # Filter by severity level. Anomaly severities are lowercase, so send
    # "high", not "HIGH". One level only; there is no severity list and no
    # minimum-severity filter.
    member severity : (AWS::CloudWatchOmni::Severity | ::String), "severity", converter: AWS::CloudWatchOmni::Converters::Severity

    # Filter by the accounts that produced the signal.
    member source_account_id : ::Array(::String), "sourceAccountId"

    # Optional batch-get filter. When set, anomalies are fetched by ID under
    # the caller's account. Pagination still applies: maxResults bounds the
    # returned anomalies per page; nextToken cursors through the input ID
    # list. An ID that does not exist, or that the caller is not permitted
    # to read, is omitted from items; compare the IDs you requested against
    # the IDs returned across all pages to find them.
    #
    # anomalyIds is mutually exclusive with the other filters (timeRange,
    # services, signalTypes, severity, sourceAccountId) — passing any of
    # them alongside anomalyIds returns a ValidationException. Use a
    # follow-up ListAnomalies call without anomalyIds for filtered queries.
    member anomaly_ids : ::Array(::String), "anomalyIds"

    define_shape_methods
  end

  # Output of the ListAnomalies operation.
  class ListAnomaliesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The anomalies matching the request, up to maxResults.
    member items : ::Array(AWS::CloudWatchOmni::Anomaly), "items", required: true

    # Opaque cursor for fetching the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDomainAccessGrantsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter by domain ID.
    member domain_id : ::String, "domainId"

    # Filter by principal ID.
    member principal_id : ::String, "principalId"

    # Filter by principal type.
    member principal_type : (AWS::CloudWatchOmni::OrganizationGrantPrincipalType | ::String), "principalType", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPrincipalType

    # Filter by permission level.
    member permission : (AWS::CloudWatchOmni::OrganizationGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPermission

    # A token to retrieve the next page of results. Supply the same filters
    # used on the request that returned it. Tokens expire after 24 hours.
    member next_token : ::String, "nextToken"

    # The maximum number of access grants to return per page. Defaults to
    # 100. A page can contain fewer results than this value even when more
    # results remain; continue while nextToken is present.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDomainAccessGrantsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of organization access grant summaries.
    member items : ::Array(AWS::CloudWatchOmni::OrganizationAccessGrantSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to retrieve the next page of results. Tokens expire after 24
    # hours.
    member next_token : ::String, "nextToken"

    # The maximum number of domains to return per page. Defaults to 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDomainsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of domain summaries.
    member items : ::Array(AWS::CloudWatchOmni::DomainSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentRunsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment to list runs for.
    member experiment_id : ::String, "experimentId", required: true

    # The maximum number of runs to return in one page, from 1 to 100.
    # Defaults to 50.
    member max_results : ::Int32, "maxResults"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentRunsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The summaries of the experiment's runs on this page, newest first.
    member items : ::Array(AWS::CloudWatchOmni::ExperimentRunSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListExperimentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of experiments to return in one page, from 1 to
    # 100. Defaults to 50.
    member max_results : ::Int32, "maxResults"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # Filter by experiment type.
    member experiment_type : (AWS::CloudWatchOmni::ExperimentType | ::String), "experimentType", converter: AWS::CloudWatchOmni::Converters::ExperimentType

    # Filter by target service name.
    member target_service_name : ::String, "targetServiceName"

    # Returns only experiments created after this time.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::EpochSecondsConverter

    # Returns only experiments created before this time.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListExperimentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of experiment summaries on this page, newest first.
    member items : ::Array(AWS::CloudWatchOmni::ExperimentSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The request for listing the integrations in an account.
  class ListIntegrationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only integrations of this provider type.
    member integration_type : (AWS::CloudWatchOmni::IntegrationType | ::String), "integrationType", converter: AWS::CloudWatchOmni::Converters::IntegrationType

    # Returns only integrations in this status.
    member status : (AWS::CloudWatchOmni::IntegrationStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::IntegrationStatus

    # Returns only the integration with this exact name.
    member name : ::String, "name"

    # Pagination token from a previous response; omit for the first page.
    member next_token : ::String, "nextToken"

    # Maximum number of integrations to return in one page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # The response containing a page of integrations.
  class ListIntegrationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The page of integrations.
    member items : ::Array(AWS::CloudWatchOmni::Integration), "items", required: true

    # Pagination token for the next page; absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLookupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of lookup tables to return per page.
    member max_results : ::Int32, "maxResults"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLookupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of lookup table summaries.
    member items : ::Array(AWS::CloudWatchOmni::LookupSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request for listing observations.
  class ListObservationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Criteria restricting which observations are returned.
    member filters : AWS::CloudWatchOmni::ObservationFilters, "filters"

    # The maximum number of observations to return in a single page. Valid
    # range is 1 to 100. When omitted, the service defaults to 50.
    member max_results : ::Int32, "maxResults"

    # Pagination token from a previous response, to retrieve the next page.
    member next_token : ::String, "nextToken"

    # Optional batch-get filter. When set, observations are fetched by ID
    # under the caller's account. Pagination still applies: maxResults
    # bounds the returned observations per page; nextToken cursors through
    # the input ID list. An ID that does not exist, or that the caller is
    # not permitted to read, is omitted from items; compare the IDs you
    # requested against the IDs returned across all pages to find them.
    #
    # observationIds is mutually exclusive with filters: passing filters
    # alongside observationIds returns a ValidationException. Use a
    # follow-up ListObservations call without observationIds for filtered
    # queries.
    member observation_ids : ::Array(::String), "observationIds"

    define_shape_methods
  end

  # The response containing the matching observations.
  class ListObservationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The observations matching the request, most recently updated first.
    member items : ::Array(AWS::CloudWatchOmni::Observation), "items", required: true

    # Pagination token for the next page; absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListOmniDashboardsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # Filter to dashboards whose name starts with this prefix.
    member name_prefix : ::String, "namePrefix"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of dashboards to return per page. Defaults to 100.
    # A page can contain fewer results than this value even when more
    # results remain; continue while nextToken is present.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListOmniDashboardsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of dashboard summaries.
    member items : ::Array(AWS::CloudWatchOmni::OmniDashboardSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOmniSlosRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # Filters that narrow which SLOs are returned. All members are optional;
    # the names, namePrefix and ids filters are mutually exclusive.
    member filter_criteria : AWS::CloudWatchOmni::SloFilterCriteria, "filterCriteria"

    # The field to sort results by. Defaults to NAME.
    member sort_by : (AWS::CloudWatchOmni::SloSortField | ::String), "sortBy", converter: AWS::CloudWatchOmni::Converters::SloSortField

    # The order in which to sort results.
    member sort_order : (AWS::CloudWatchOmni::SloSortOrder | ::String), "sortOrder", converter: AWS::CloudWatchOmni::Converters::SloSortOrder

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of SLOs to return per page. Defaults to 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListOmniSlosResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The SLO summaries on this page.
    member items : ::Array(AWS::CloudWatchOmni::OmniSloSummary), "items", required: true

    # A token to retrieve the next page of results, or absent if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to retrieve the next page of results. Tokens expire after 24
    # hours.
    member next_token : ::String, "nextToken"

    # The maximum number of spaces to return per page. Defaults to 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSpacesForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of space summaries.
    member items : ::Array(AWS::CloudWatchOmni::SpaceSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSpacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter by domain ID.
    member domain_id : ::String, "domainId"

    # A token to retrieve the next page of results. Supply the same filters
    # used on the request that returned it. Tokens expire after 24 hours.
    member next_token : ::String, "nextToken"

    # The maximum number of spaces to return per page. Defaults to 100. A
    # page can contain fewer results than this value even when more results
    # remain; continue while nextToken is present.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSpacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of space summaries.
    member items : ::Array(AWS::CloudWatchOmni::SpaceSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTelemetryFieldsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the dataset to list fields for.
    member data_set_name : ::String, "dataSetName", required: true

    # The type of telemetry to filter fields by.
    member telemetry_type : (AWS::CloudWatchOmni::TelemetryType | ::String), "telemetryType", converter: AWS::CloudWatchOmni::Converters::TelemetryType

    # Inclusive start of the lookback window. When omitted, the service
    # defaults to the configured lookback before endTime.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # Inclusive end of the lookback window. When omitted, the service
    # defaults to the current time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # A token to retrieve the next page of results. Reserved for future
    # pagination; the service does not paginate at this time and returns
    # null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTelemetryFieldsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of fields available for queries.
    member fields : ::Array(AWS::CloudWatchOmni::Field), "fields", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTelemetryQuerySessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of sessions to return per page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTelemetryQuerySessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of session summaries.
    member sessions : ::Array(AWS::CloudWatchOmni::SessionSummary), "sessions", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListViewsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Return only views of this ownership category.
    member type_ : (AWS::CloudWatchOmni::ViewType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::ViewType

    # The maximum number of views to return per page.
    member max_results : ::Int32, "maxResults"

    # A token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListViewsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of view summaries.
    member items : ::Array(AWS::CloudWatchOmni::ViewSummary), "items", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Fields specific to a log anomaly's evidence window.
  class LogEvidenceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The class of HTTP status code a status-code anomaly counted: "1xx"
    # through "5xx". Open-ended — treat an unrecognized value as opaque
    # rather than failing.
    member status_class : ::String, "statusClass"

    # The name of the log field the status codes were read from.
    member status_code_field : ::String, "statusCodeField"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_class="
      io << "[REDACTED]"
      io << ", status_code_field="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One LOGS query selector block on a node. The `attributes` map's keys are
  # AND'd; each selects with `col = value`. Deliberately RAW/un-normalized
  # so the selector matches the store, not the node's merged identity.
  class LogMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # Summary information about a lookup table. Does not include the table's
  # content.
  class LookupSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the lookup table.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the lookup table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The column names, in header order.
    member columns : ::Array(::String), "columns", required: true

    # **Required.**
    # The number of data rows, excluding the CSV header record.
    member row_count : ::Int64, "rowCount", required: true

    # **Required.**
    # The size in bytes of the CSV content the table was last written from.
    member size_bytes : ::Int64, "sizeBytes", required: true

    # **Required.**
    # The timestamp when the lookup table was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the lookup table's content was last written.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the lookup table.
    member description : ::String, "description"

    define_shape_methods
  end

  # Descriptive information about a context graph node or edge, as opposed
  # to its identity and structure. Returned only when the request sets
  # includeMetadata.
  class Metadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metrics observed on the element.
    member metrics : ::Array(AWS::CloudWatchOmni::MetricMetadata), "metrics"

    # Semantic description of the node. Absent on an edge, because semantics
    # describe a service rather than a relationship.
    member semantics : AWS::CloudWatchOmni::NodeSemantics, "semantics"

    # LOGS query selectors: a list of blocks to OR together, each block an
    # AND of exact store column to raw value. Present on node metadata only
    # — edges carry trace selectors. Returned when the request sets
    # includeMetadata.
    member logs : ::Array(AWS::CloudWatchOmni::LogMetadata), "logs"

    # TRACES query selectors, same block shape as the logs selectors.
    # Present on both node and edge metadata. Returned when the request sets
    # includeMetadata.
    member traces : ::Array(AWS::CloudWatchOmni::TraceMetadata), "traces"

    # Profile query selectors. Attributes within one block are ANDed, and
    # blocks are ORed. Present on nodes only. Label names and values match
    # the Profile query API exactly. Returned when the request sets
    # includeMetadata.
    member profiles : ::Array(AWS::CloudWatchOmni::ProfileMetadata), "profiles"

    define_shape_methods
  end

  # Describes how an aggregating metric reports values over time. A delta
  # value covers the preceding reporting interval. A cumulative value covers
  # a fixed start time through the current reporting time, restarting when
  # the stream resets.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::MetricAggregationTemporality, MetricAggregationTemporality,
    {Delta, "delta", "Each data point contains values accumulated since the preceding reporting\ninterval."},
    {Cumulative, "cumulative", "Each data point contains values accumulated since a fixed start time or\nstream reset."},
  )

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A metric whose event volume fell away. The observed and expected volume
  # are in `measurement`; these are the fields specific to how the drop was
  # judged.
  class MetricCountDrop
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Buckets in the examined window that reported exactly zero, out of
    # `measurement.sampleCount`.
    member zero_count : ::Int32, "zeroCount"

    # Probability of seeing this many zero buckets under the learned zero
    # rate.
    member tail_probability : ::Float64, "tailProbability", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Fields specific to a metric anomaly's evidence window. At most one
  # member is present, matching the family of detector that raised the
  # occurrence; a plain deviation carries none of them and relies on
  # `measurement` alone.
  class MetricEvidenceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Present when the metric stopped reporting.
    member signal_loss : AWS::CloudWatchOmni::MetricSignalLoss, "signalLoss"

    # Present when the metric resumed reporting after an absence.
    member signal_onset : AWS::CloudWatchOmni::MetricSignalOnset, "signalOnset"

    # Present when the metric's event volume fell away.
    member count_drop : AWS::CloudWatchOmni::MetricCountDrop, "countDrop"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " signal_loss="
      io << "[REDACTED]"
      io << ", signal_onset="
      io << "[REDACTED]"
      io << ", count_drop="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A single metric observed on a context graph node or edge.
  class MetricMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The metric name as emitted, such as "Duration".
    member name : ::String, "name"

    # The statistic to chart or alarm on, such as "p99" or "Sum". Free-form
    # and frequently absent.
    member preferred_stat : ::String, "preferredStat"

    # OTel metric kind: "gauge", "sum", "histogram",
    # "exponential_histogram", or "summary" (CloudWatch-vended metrics carry
    # the same kinds). Absent when the producer did not report one.
    member metric_type : ::String, "metricType"

    # Per-metric qualifying attributes used to query this metric's
    # telemetry. Keys are the metric store's own label names, not bare OTel
    # attribute names: service identity arrives as "@resource.service.name"
    # and "@resource.service.namespace", and the instrumentation scope as
    # "@instrumentation.@name". Span-derived metrics can additionally carry
    # the service as a bare data point "service.name" label. Cloud provider,
    # account and region are not repeated per metric — read those from the
    # node. Values are RAW, deliberately NOT the node's merged identity, so
    # a selector built from them matches the emitted series. A merged node
    # can carry different values per metric, which is why these live here
    # rather than on the node.
    member attributes : ::Hash(::String, ::String), "attributes"

    # What the metric means and the unit it is reported in.
    member semantics : AWS::CloudWatchOmni::MetricSemantics, "semantics"

    # Aggregation temporality for the selected metric stream represented by
    # this metadata entry. Present when known, including cumulative for OTel
    # Summary metrics. Absent for Gauge metrics or when the information is
    # unavailable.
    member aggregation_temporality : (AWS::CloudWatchOmni::MetricAggregationTemporality | ::String), "aggregationTemporality", converter: AWS::CloudWatchOmni::Converters::MetricAggregationTemporality

    # Whether the selected Sum metric stream represented by this metadata
    # entry is a non-negative accumulation. Absent for metrics other than
    # Sum or when the information is unavailable.
    member monotonicity : (AWS::CloudWatchOmni::MetricMonotonicity | ::String), "monotonicity", converter: AWS::CloudWatchOmni::Converters::MetricMonotonicity

    # Names of the operations this metric measures. Each is a key in the
    # node's `operationDetails`, whose identifier sets select that operation
    # on this metric. Absent when the metric measures no operation or when
    # the association is unknown.
    member operations : ::Array(::String), "operations"

    define_shape_methods
  end

  # Describes whether a Sum is a non-negative accumulation. For a monotonic
  # Sum, delta values are non-negative and cumulative values do not decrease
  # except when the stream resets. A non-monotonic Sum can report positive
  # or negative changes.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::MetricMonotonicity, MetricMonotonicity,
    {Monotonic, "monotonic", "Delta values are non-negative; cumulative values do not decrease except at\na stream reset."},
    {NonMonotonic, "non_monotonic", "Delta values can be negative; cumulative values can increase or decrease."},
  )

  # The meaning and unit of a single metric.
  class MetricSemantics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Human-readable description of what the metric measures.
    member description : ::String, "description"

    # The unit the metric is reported in.
    member unit : ::String, "unit"

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A metric that stopped reporting.
  class MetricSignalLoss
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the metric last reported a value.
    member last_reported_at : ::Time, "lastReportedAt", converter: AWS::JSON::EpochSecondsConverter

    # Minutes with no data as of this occurrence.
    member missing_minutes : ::Int32, "missingMinutes"

    # The last value reported before the gap.
    member last_value : ::Float64, "lastValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A metric that started reporting after a period of absence.
  class MetricSignalOnset
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The first value reported after the gap.
    member first_value : ::Float64, "firstValue", converter: AWS::JSON::Float64Converter

    # Minutes the metric was absent before it returned.
    member absent_minutes : ::Int32, "absentMinutes"

    define_shape_methods
  end

  # Configures how the alert reacts when an evaluation produces no data.
  # {@code treatAs} carries the resulting state; defaults to {@code NODATA}
  # when omitted.
  class NoData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The state to report when an evaluation produces no data.
    member treat_as : (AWS::CloudWatchOmni::AlertState | ::String), "treatAs", converter: AWS::CloudWatchOmni::Converters::AlertState, required: true

    define_shape_methods
  end

  # A node in the context graph representing a service, resource, or remote
  # service.
  class Node
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the node within the context graph.
    member node_id : ::String, "nodeId"

    # Whether the node is a service, a resource, or a remote service.
    member node_type : (AWS::CloudWatchOmni::NodeType | ::String), "nodeType", converter: AWS::CloudWatchOmni::Converters::NodeType

    # The primary display name of the node.
    member name : ::String, "name"

    # Other names this node was observed under. A node that merged across
    # sources reports one resolved name, and the names it was merged away
    # from appear here.
    member alternate_names : ::Array(::String), "alternateNames"

    # The tags observed on the underlying resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Identity attributes promoted out of the flat attribute map onto typed
    # members.
    member node_properties : AWS::CloudWatchOmni::NodeProperties, "nodeProperties"

    # The node's OpenTelemetry (OTel) attributes, as emitted by telemetry
    # — the raw values, as opposed to the normalized `nodeProperties`. A
    # key promoted onto a `nodeProperties` member is removed here, so no
    # value appears twice.
    member telemetry_attributes : ::Hash(::String, ::String), "telemetryAttributes"

    # The operations observed on this node, keyed by operation name. Each
    # value lists the dimension sets that identify the metric series for
    # that operation.
    member operation_details : ::Hash(::String, ::Array(::Hash(::String, ::String))), "operationDetails"

    # The kinds of telemetry signal observed on this node.
    member signal_types : ::Array((AWS::CloudWatchOmni::Signal | ::String)), "signalTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Signal)

    # The discovery sources that contributed this node.
    member sources : ::Array((AWS::CloudWatchOmni::Source | ::String)), "sources", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Source)

    # Descriptive metadata about the node. Present only when the request
    # sets includeMetadata.
    member metadata : AWS::CloudWatchOmni::Metadata, "metadata"

    # When this node was first observed (UTC), at minute granularity. For a
    # node that merged across sources, this is the earliest value any source
    # reported.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # When this node was most recently observed (UTC), at minute
    # granularity. For a node that merged across sources, this is the latest
    # value any source reported.
    member last_observed_at : ::Time, "lastObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # Outbound edges originating from this node. Each edge carries its
    # `from`.
    member edges : ::Array(AWS::CloudWatchOmni::Edge), "edges"

    define_shape_methods
  end

  # Coarse classification of what a node is. Orthogonal to NodeType, which
  # says whether the node is a service, a resource, or a remote service.
  # Absent on most nodes today because few producers emit the source
  # attribute.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::NodeCategory, NodeCategory,
    {GenAiAgent, "GEN_AI_AGENT", ""},
    {GenAiModel, "GEN_AI_MODEL", ""},
    {Database, "DATABASE", ""},
    {MessagingQueue, "MESSAGING_QUEUE", ""},
    {Compute, "COMPUTE", ""},
    {Storage, "STORAGE", ""},
    {Network, "NETWORK", ""},
  )

  # Criteria for selecting nodes in a context graph query.
  class NodeFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Match only the node with this identifier.
    member node_id : ::String, "nodeId"

    # Match only nodes of this type.
    member node_type : (AWS::CloudWatchOmni::NodeType | ::String), "nodeType", converter: AWS::CloudWatchOmni::Converters::NodeType

    # Match only nodes with this name.
    member name : ::String, "name"

    # Match nodes by the tags on the underlying resource.
    member tags : ::Array(AWS::CloudWatchOmni::KeyFilter), "tags"

    # Match nodes by their OpenTelemetry (OTel) telemetry attributes.
    member telemetry_attributes : ::Array(AWS::CloudWatchOmni::KeyFilter), "telemetryAttributes"

    # Match nodes in any of these regions.
    member region : ::Array(::String), "region"

    # Match nodes on any of these cloud providers.
    member cloud_provider : ::Array(::String), "cloudProvider"

    # Match nodes discovered from telemetry produced by any of these
    # accounts.
    member source_account_id : ::Array(::String), "sourceAccountId"

    # Match nodes in any of these logical service groupings.
    member namespace : ::Array(::String), "namespace"

    # Match nodes of any of these categories.
    member category : ::Array((AWS::CloudWatchOmni::NodeCategory | ::String)), "category", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::NodeCategory)

    # Match nodes observed in any of these deployment environments.
    member stage : ::Array(::String), "stage"

    # Match nodes contributed by any of these discovery sources.
    member sources : ::Array((AWS::CloudWatchOmni::Source | ::String)), "sources", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::Source)

    define_shape_methods
  end

  # Node identity attributes promoted out of the flat attribute map onto
  # typed members. The first four are part of the node's merge key, so a
  # node that merged across sources reports one resolved value for each.
  class NodeProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The region the node runs in. Falls back to the region the telemetry
    # was ingested from when the node does not report one.
    member region : ::String, "region"

    # The cloud provider hosting the node, resolved from the reported
    # provider, platform, or vendor namespace, and defaulting to "aws".
    member cloud_provider : ::String, "cloudProvider"

    # The account that produced the telemetry this node was discovered from.
    member source_account_id : ::String, "sourceAccountId"

    # The logical service grouping the node belongs to. This is not a metric
    # namespace.
    member namespace : ::String, "namespace"

    # What kind of thing the node is, coarser than nodeType.
    member category : (AWS::CloudWatchOmni::NodeCategory | ::String), "category", converter: AWS::CloudWatchOmni::Converters::NodeCategory

    # The node's deployment environment. A node may be observed in several;
    # this is the highest-precedence one. Match any of them with
    # NodeFilters.stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  # Semantic description of the service a context graph node represents.
  class NodeSemantics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # What the service does.
    member purpose : ::String, "purpose"

    # The primary programming language the service is written in.
    member language : ::String, "language"

    # The application framework the service is built on.
    member framework : ::String, "framework"

    # The kind of workload the service is.
    member kind : ::String, "kind"

    # The source repository the service is built from.
    member repository : ::String, "repository"

    define_shape_methods
  end

  # Context graph node types.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::NodeType, NodeType,
    {Service, "SERVICE", ""},
    {Resource, "RESOURCE", ""},
    {RemoteService, "REMOTE_SERVICE", ""},
  )

  # Single notification rule: which transitions trigger this rule and where
  # the resulting notification should be sent.
  class NotificationRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The conditions that trigger this notification rule.
    member trigger : AWS::CloudWatchOmni::NotificationTrigger, "trigger", required: true

    # **Required.**
    # The destination for notifications from this rule.
    member target : AWS::CloudWatchOmni::NotificationTarget, "target", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::NotificationStatus, NotificationStatus,
    {Enabled, "ENABLED", "Notifications are sent when the alert triggers."},
    {Disabled, "DISABLED", "Notifications are suppressed."},
  )

  # The destination for a notification.
  class NotificationTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of notification target.
    member type_ : (AWS::CloudWatchOmni::NotificationTargetType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::NotificationTargetType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification target. For {@code
    # slack} and {@code pagerduty}, an integration ARN as returned by {@code
    # ListIntegrations}.
    member arn : ::String, "arn", required: true

    # Additional target-specific metadata.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  # Supported notification target type.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::NotificationTargetType, NotificationTargetType,
    {Sns, "sns", "Amazon SNS topic target."},
    {Slack, "slack", "Slack target."},
    {Pagerduty, "pagerduty", "PagerDuty target."},
    {Investigation, "investigation", "Investigation target. When the alert enters one of the rule's trigger\nstates, CloudWatch requests an investigation of the alert. While an\ninvestigation of the alert is open, later requests for the alert join it\ninstead of starting another. The target's {@code arn} is the ARN of an\nexternal agent integration, as returned by {@code ListIntegrations}. When\nthe alert is saved, the integration must be an active external agent\nintegration in the caller's account and this endpoint's Region. {@code\ntrigger.stateValues} must name the states that request an investigation,\nfrom {@code WARNING}, {@code CRITICAL} and {@code NODATA}. An omitted or\nempty list, which means any state, is rejected, as is {@code OK}: a\nrecovery has nothing to investigate. Any metadata key is rejected."},
  )

  # Trigger conditions for a notification rule. {@code stateValues} entries
  # combine with OR semantics; empty / omitted = any state.
  class NotificationTrigger
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Alert state(s) that trigger this rule. Empty / omitted = any state.
    member state_values : ::Array((AWS::CloudWatchOmni::AlertState | ::String)), "stateValues", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::AlertState)

    define_shape_methods
  end

  # Credentials for an OAuth 2.0 client-credentials grant used to
  # authenticate an integration with its external system.
  class OAuthClientCredential
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The OAuth 2.0 client identifier registered with the external system.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The OAuth 2.0 client secret that pairs with the client identifier.
    member client_secret : ::String, "clientSecret", required: true

    # The identifier of the OAuth provider that issued the client
    # credentials.
    member provider_id : ::String, "providerId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", provider_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Credentials for an OAuth 2.0 authorization-code grant, supplied when
  # completing the authorization of an integration.
  class OAuthCodeCredential
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The OAuth 2.0 authorization code returned by the external system's
    # authorization endpoint.
    member auth_code : ::String, "authCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # An issue that Observations raises from correlated anomalies.
  class Observation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the observation.
    member observation_id : ::String, "observationId", required: true

    # **Required.**
    # The account the observation belongs to.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # A short human-readable headline for the observation.
    member title : ::String, "title", required: true

    # **Required.**
    # A human-readable summary of what was found.
    member summary : ::String, "summary", required: true

    # **Required.**
    # The severity assigned to the observation.
    member severity : (AWS::CloudWatchOmni::ObservationSeverity | ::String), "severity", converter: AWS::CloudWatchOmni::Converters::ObservationSeverity, required: true

    # **Required.**
    # The current status of the observation.
    member status : (AWS::CloudWatchOmni::ObservationStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::ObservationStatus, required: true

    # **Required.**
    # The explanation of how the correlated anomalies led to this
    # observation. It is either plain text, or a JSON array written as a
    # string, where each element is an object with a statement and the
    # anomalyIds that statement is based on, in the order of the
    # explanation. It is the array form only if it parses as a JSON array of
    # objects, each with a statement; any other value is plain text. The
    # value can be empty.
    member reasoning : ::String, "reasoning", required: true

    # **Required.**
    # The identifiers of the anomalies this observation correlates. At most
    # 100 are listed: when it correlates more, the 100 most recent.
    member anomalies : ::Array(::String), "anomalies", required: true

    # **Required.**
    # When the observation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the observation was last modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The nodes this observation affects.
    member affected_nodes : ::Array(AWS::CloudWatchOmni::ObservationNode), "affectedNodes"

    # The changes that the observation cites as related, oldest first. A
    # change tied to more than one node appears once for each node, with the
    # same changeId. At most 50 are listed: when the observation cites more,
    # the 50 oldest. Absent when it cites none.
    member related_changes : ::Array(AWS::CloudWatchOmni::RelatedChange), "relatedChanges"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " observation_id="
      @observation_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ", severity="
      @severity.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", reasoning="
      io << "[REDACTED]"
      io << ", anomalies="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", affected_nodes="
      io << "[REDACTED]"
      io << ", related_changes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Filters for listing observations.
  class ObservationFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Match observations in any of these statuses.
    member status : ::Array((AWS::CloudWatchOmni::ObservationStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::ObservationStatus)

    # Match observations at any of these severities.
    member severity : ::Array((AWS::CloudWatchOmni::ObservationSeverity | ::String)), "severity", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::ObservationSeverity)

    # Match observations affecting any of these services.
    member services : ::Array(::String), "services"

    # Match observations whose lifetime overlaps this range — those
    # created at or before end and last updated at or after start.
    member time_range : AWS::CloudWatchOmni::IntelligenceTimeRange, "timeRange"

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A node affected by an observation.
  class ObservationNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The display name of the affected node.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the affected node is a service, a resource, or a remote
    # service.
    member node_type : (AWS::CloudWatchOmni::NodeType | ::String), "nodeType", converter: AWS::CloudWatchOmni::Converters::NodeType, required: true

    # **Required.**
    # The account that owns the affected node.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The region the affected node is in.
    member region : ::String, "region", required: true

    # **Required.**
    # The cloud provider hosting the affected node.
    member cloud_provider : ::String, "cloudProvider", required: true

    # Account where the signal was detected (may differ for centralized
    # monitoring).
    member source_account_id : ::String, "sourceAccountId"

    # The context graph identifier of the affected node, when the
    # observation resolved to a node already in the graph.
    member node_id : ::String, "nodeId"

    define_shape_methods
  end

  # The severity level assigned to an observation. These values are
  # uppercase, and anomaly severities (Severity) are lowercase.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ObservationSeverity, ObservationSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # The lifecycle status of an observation. ACTIVE and INACTIVE are
  # reversible — an observation transitions between the two states in both
  # directions.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ObservationStatus, ObservationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # A dashboard within a space, including its body.
  class OmniDashboard
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the dashboard.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A name that identifies the dashboard.
    member name : ::String, "name", required: true

    # **Required.**
    # The dashboard definition.
    member body : ::String, "body", required: true

    # **Required.**
    # The principal that created the dashboard.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the dashboard was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dashboard was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An optional description of the dashboard.
    member description : ::String, "description"

    # The tags associated with the dashboard.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary of a dashboard. Call GetOmniDashboard for the full dashboard.
  class OmniDashboardSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the dashboard.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A name that identifies the dashboard.
    member name : ::String, "name", required: true

    # **Required.**
    # The principal that created the dashboard.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the dashboard was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dashboard was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An optional description of the dashboard.
    member description : ::String, "description"

    # The tags associated with the dashboard.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A service level objective: a reliability target for a service, measured
  # over a time window, for example 99.9 percent of checkout requests
  # succeed over a rolling 30 days.
  class OmniSlo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The display name of the SLO.
    member name : ::String, "name", required: true

    # **Required.**
    # The stable identifier of the SLO, used to address it in every
    # operation.
    member slo_id : ::String, "sloId", required: true

    # **Required.**
    # The AWS account ID that owns the SLO.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ID of the space that owns the SLO.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # What the SLO measures.
    member sli : AWS::CloudWatchOmni::Sli::Type, "sli", converter: AWS::CloudWatchOmni::Sli, required: true

    # **Required.**
    # The reliability target, the warning threshold and the window the
    # target is measured over.
    member objective : AWS::CloudWatchOmni::SloObjective, "objective", required: true

    # **Required.**
    # Increments when the SLI changes, including its period length. Marks
    # the point at which the window totals restarted.
    member revision : ::Int32, "revision", required: true

    # **Required.**
    # The timestamp when the SLO was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the SLO.
    member slo_arn : ::String, "sloArn", required: true

    # An optional description of the SLO.
    member description : ::String, "description"

    # The service the SLO is about. Absent when the SLO has none.
    # Descriptive only: never used for authorization.
    member service_attributes : AWS::CloudWatchOmni::SloServiceAttributes, "serviceAttributes"

    # The current state of the SLO. Read-only and system-managed. Absent
    # when the SLO has not been evaluated yet.
    member state : AWS::CloudWatchOmni::SloStateInfo, "state"

    define_shape_methods
  end

  # A summary of an SLO, returned by ListOmniSlos. It omits the definition;
  # use GetOmniSlo for it.
  class OmniSloSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The display name of the SLO.
    member name : ::String, "name", required: true

    # **Required.**
    # The stable identifier of the SLO.
    member slo_id : ::String, "sloId", required: true

    # **Required.**
    # The ID of the space that owns the SLO.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The timestamp when the SLO was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the SLO.
    member slo_arn : ::String, "sloArn", required: true

    # The service the SLO is about. Absent when the SLO has none.
    member service_attributes : AWS::CloudWatchOmni::SloServiceAttributes, "serviceAttributes"

    # The target, warning ratio and time window of the SLO, so a list page
    # can show them without a GetOmniSlo per item.
    member objective : AWS::CloudWatchOmni::SloObjective, "objective"

    # The current state of the SLO. Absent when the SLO has not been
    # evaluated yet.
    member state : AWS::CloudWatchOmni::SloStateInfo, "state"

    define_shape_methods
  end

  # An organization-scoped access grant.
  class OrganizationAccessGrant
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access grant.
    member grant_id : ::String, "grantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access grant.
    member grant_arn : ::String, "grantArn", required: true

    # **Required.**
    # The ID of the organization domain the grant belongs to.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::OrganizationAccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission granted.
    member permission : (AWS::CloudWatchOmni::OrganizationGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPermission, required: true

    # **Required.**
    # Who manages the grant.
    member grant_type : (AWS::CloudWatchOmni::AccessGrantType | ::String), "grantType", converter: AWS::CloudWatchOmni::Converters::AccessGrantType, required: true

    # **Required.**
    # The principal that created the grant.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the grant was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the grant was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A name that identifies the access grant.
    member name : ::String, "name"

    define_shape_methods
  end

  # The principal receiving an organization-level domain access grant.
  # Specify principalId, principalAttributes, or both.
  class OrganizationAccessGrantPrincipal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of principal receiving the grant.
    member principal_type : (AWS::CloudWatchOmni::OrganizationGrantPrincipalType | ::String), "principalType", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPrincipalType, required: true

    # The ID of the principal receiving the grant.
    member principal_id : ::String, "principalId"

    # Attribute conditions for attribute-based access. When provided, the
    # grant targets any principal matching all specified conditions.
    # Supported only for IDC_USER principals.
    member principal_attributes : ::Array(AWS::CloudWatchOmni::AccessGrantPrincipalAttribute), "principalAttributes"

    define_shape_methods
  end

  # Summary of an organization access grant. Call
  # GetDomainAccessGrantForOrganization for the full grant.
  class OrganizationAccessGrantSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the access grant.
    member grant_id : ::String, "grantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access grant.
    member grant_arn : ::String, "grantArn", required: true

    # **Required.**
    # The ID of the organization domain the grant belongs to.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The principal receiving the grant.
    member principal : AWS::CloudWatchOmni::OrganizationAccessGrantPrincipal, "principal", required: true

    # **Required.**
    # The permission granted.
    member permission : (AWS::CloudWatchOmni::OrganizationGrantPermission | ::String), "permission", converter: AWS::CloudWatchOmni::Converters::OrganizationGrantPermission, required: true

    # **Required.**
    # Who manages the grant.
    member grant_type : (AWS::CloudWatchOmni::AccessGrantType | ::String), "grantType", converter: AWS::CloudWatchOmni::Converters::AccessGrantType, required: true

    # **Required.**
    # The timestamp when the access grant was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the access grant was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A name that identifies the access grant.
    member name : ::String, "name"

    define_shape_methods
  end

  # Selects which member-account credential
  # GetSpaceCredentialsForOrganization returns.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::OrganizationCredentialType, OrganizationCredentialType,
    {SpaceOperation, "SPACE_OPERATION", "Credentials for operating on the space."},
    {Provisioning, "PROVISIONING", "Credentials for setting up the service in the target member account."},
  )

  # Detailed information about an organization domain.
  class OrganizationDomain
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the organization domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the organization domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The HTTPS endpoint URL for accessing the organization domain.
    member domain_endpoint_url : ::String, "domainEndpointUrl", required: true

    # **Required.**
    # The ID of the AWS Organization that owns the domain.
    member organization_id : ::String, "organizationId", required: true

    # **Required.**
    # The AWS account ID that owns the organization domain.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The identity providers configured for the organization domain.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider), required: true

    # **Required.**
    # The Region where this organization domain was created.
    member region : ::String, "region", required: true

    # **Required.**
    # Current status of the organization domain.
    member status : (AWS::CloudWatchOmni::DomainStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::DomainStatus, required: true

    # **Required.**
    # The timestamp when the organization domain was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the organization domain was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A name that identifies the organization domain.
    member name : ::String, "name"

    # Additional endpoint URLs derived from the domain name.
    member custom_endpoint_urls : ::Array(::String), "customEndpointUrls"

    # Identity provider configuration for the organization domain.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    # The ARN of the Identity Center application. Absent for IAM-only
    # domains.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # The ARN of the customer-provided IAM role in the management account
    # used for domain access.
    member domain_access_role_arn : ::String, "domainAccessRoleArn"

    define_shape_methods
  end

  # Permission level for an organization-scoped grant.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::OrganizationGrantPermission, OrganizationGrantPermission,
    {Admin, "ADMIN", "Administrative access at domain scope."},
  )

  # Principal types valid for organization-level domain access grants.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::OrganizationGrantPrincipalType, OrganizationGrantPrincipalType,
    {IdcUser, "IDC_USER", "An Identity Center user."},
    {IdcGroup, "IDC_GROUP", "An Identity Center group."},
    {IamUser, "IAM_USER", "An IAM user."},
    {IamRole, "IAM_ROLE", "An IAM role."},
    {IamRoot, "IAM_ROOT", "An AWS account root principal."},
  )

  # Indicates whether a query returned partial results.
  class PartialResults
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # True when the query returned partial results (some data could not be
    # read).
    member partial_results_detected : ::Bool, "partialResultsDetected"

    define_shape_methods
  end

  struct PolicyTooLargeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested actions produce a credential that exceeds the maximum
  # size. Request fewer actions.
  class PolicyTooLargeException < ServiceError
    cbor_error PolicyTooLargeExceptionPayload, message: message
  end

  # A user or group matched by SearchPrincipals.
  class PrincipalSearchResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the principal.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # Whether the principal is a user or a group.
    member principal_type : (AWS::CloudWatchOmni::PrincipalType | ::String), "principalType", converter: AWS::CloudWatchOmni::Converters::PrincipalType, required: true

    # **Required.**
    # The display name of the principal.
    member display_name : ::String, "displayName", required: true

    # The user name of the principal. Present for users only.
    member user_name : ::String, "userName"

    # An optional description of the principal.
    member description : ::String, "description"

    define_shape_methods
  end

  # Whether a principal is a user or a group.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::PrincipalType, PrincipalType,
    {User, "USER", "An Identity Center user."},
    {Group, "GROUP", "An Identity Center group."},
  )

  # The kind of producer that reported a run. Reported runs only.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ProducerKind, ProducerKind,
    {Sdk, "SDK", "The run's results are reported through an SDK."},
    {Custom, "CUSTOM", "The run's results are reported by a custom producer, such as the caller's\nown tool or script."},
  )

  # One exact Profile query selector on a context graph node.
  class ProfileMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # The provisioning role in an organization member account.
  class ProvisioningRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the provisioning role in the target account.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class PutExperimentRunResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run, chosen by the caller. A runId that is new to the
    # experiment creates a run. A call that fails validation does not create
    # the run.
    member run_id : ::String, "runId", required: true

    # Idempotency token for safe retries. Repeated requests with the same
    # token and identical input return the recorded response. A call that
    # fails validation frees the token, so the corrected batch can be resent
    # with the same token.
    member client_token : ::String, "clientToken"

    # The details of the run. Required on the call that creates the run;
    # optional afterwards, and must match the run when present.
    member run : AWS::CloudWatchOmni::ReportedRunInfo, "run"

    # **Required.**
    # The cases to report: up to 25 distinct cases, written atomically so
    # that all are accepted or none are. Each item is at most 256 KB as
    # canonical JSON.
    member results : ::Array(AWS::CloudWatchOmni::ExperimentCaseResult), "results", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", run_id="
      @run_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", run="
      io << "[REDACTED]"
      io << ", results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutExperimentRunResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run the cases were reported for.
    member run_id : ::String, "runId", required: true

    # **Required.**
    # One entry for each reported case, with the status the service derived
    # from its scores and the run's rule.
    member case_writes : ::Array(AWS::CloudWatchOmni::CaseWriteResult), "caseWrites", required: true

    # **Required.**
    # Whether this call created the run.
    member run_created : ::Bool, "runCreated", required: true

    define_shape_methods
  end

  # The request for updating the intelligence configuration of the calling
  # account.
  class PutIntelligenceConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether to enable Observations, which detects anomalies and correlates
    # them into observations, for the calling account. Set it to true to
    # enable and to false to disable.
    #
    # Observations is in preview release and is subject to change.
    member intelligence_enabled : ::Bool, "intelligenceEnabled"

    # Optional KMS key ARN to configure customer-managed encryption for
    # anomaly data. The key must be in the calling account and in the
    # current Region. A key in another account or another Region fails with
    # ValidationException and nothing is saved.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Set to true to disassociate the configured KMS key. Mutually exclusive
    # with kmsKeyArn; the service returns ValidationException if both are
    # provided.
    member remove_kms_key : ::Bool, "removeKmsKey"

    # A token that identifies the request: 1 to 64 printable ASCII
    # characters, with no spaces. For this operation, the token does not
    # make a retry safe: the service checks only its format, and does not
    # store the token or compare it with earlier requests, so a request sent
    # again with the same token is processed again as a new request, not
    # answered with the first result. Sending the same settings again saves
    # them again, and a notification target sent without a targetId is added
    # again with a new targetId. A retry fails with ConflictException only
    # if another update of the configuration is saved while the retry is
    # being processed. To find out whether an earlier attempt was saved,
    # call GetIntelligenceConfiguration.
    member client_token : ::String, "clientToken"

    # The destinations Intelligence notifications are sent to. Omit it to
    # leave the stored targets unchanged, send an empty list to remove all
    # targets, and send any other list to replace the stored list in full.
    #
    # Send a new entry without a targetId; the service assigns one. For an
    # existing entry, echo its targetId and its target, including metadata,
    # unchanged; its filter may change. Every write that changes the list
    # re-validates all of its targets, and if any target fails, the request
    # fails with ValidationException and nothing is stored.
    #
    # A save that adds a target, or changes the filter of a stored target,
    # needs Intelligence already enabled on the account and not turned off
    # by the same request, permission to view observations
    # (cloudwatch:ListObservations), and kms:Decrypt on the configuration's
    # customer managed key when one is set. A save that adds a slack or
    # pagerduty target, or changes its filter, also needs
    # cloudwatch:InvokeIntegration on its integration. A save that adds an
    # sns target also needs sns:GetTopicAttributes on its topic. Removing
    # targets and sending an empty list need none of these.
    #
    # The list replaces the targets stored when the service reads the
    # configuration for this request, so of two requests that change the
    # targets one after the other, the later one replaces the list the
    # earlier one saved. If the stored targets change while the request is
    # being saved, the request fails with ConflictException and nothing is
    # stored, so the caller reads the configuration again and retries. There
    # is no version member to send for the targets: the service compares
    # against the targets it read for this request.
    #
    # Observations is in preview release and is subject to change.
    member notification_targets : ::Array(AWS::CloudWatchOmni::IntelligenceNotificationTargetEntry), "notificationTargets"

    # The automatic-investigation entries for the account in this Region.
    # Omit it to leave the stored entries unchanged, send an empty list to
    # turn automatic investigations off, and send any other list to replace
    # the stored entries in full. An entry for the stored integration sent
    # without minimumSeverity keeps the stored minimumSeverity.
    #
    # Each entry names the ARN of an active AWS DevOps Agent integration in
    # the account and Region. For each entry that the request adds, or whose
    # integration or effective minimumSeverity it changes, the caller needs
    # permission to view and to invoke that integration. At most one entry
    # is accepted, and it covers the entire account. If any check fails, the
    # request fails and nothing is stored. If the stored entries change
    # while the request is being saved, the request fails with
    # ConflictException and nothing is stored, so the caller reads the
    # configuration again and retries. There is no version member to send
    # for these entries: the service compares against the entries it read
    # for this request.
    #
    # Observations is in preview release and is subject to change.
    member auto_investigations : ::Array(AWS::CloudWatchOmni::AutoInvestigationEntry), "autoInvestigations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The intelligence configuration for the calling account after the update.
  class PutIntelligenceConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS account ID this configuration applies to.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # ISO-8601 timestamp of the last update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # ISO-8601 timestamp of initial creation.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Whether Observations, which detects anomalies and correlates them into
    # observations, is enabled for the account. It is false when the account
    # has not enabled it.
    #
    # Observations is in preview release and is subject to change.
    member intelligence_enabled : ::Bool, "intelligenceEnabled"

    # The currently active KMS key ARN for customer-managed encryption, if
    # configured.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The destinations Intelligence notifications are sent to. Every entry
    # carries its service-assigned targetId.
    #
    # Observations is in preview release and is subject to change.
    member notification_targets : ::Array(AWS::CloudWatchOmni::IntelligenceNotificationTargetEntry), "notificationTargets"

    # The automatic-investigation entries for the account in this Region.
    # Absent or empty means automatic investigations are off.
    #
    # Observations is in preview release and is subject to change.
    member auto_investigations : ::Array(AWS::CloudWatchOmni::AutoInvestigationEntry), "autoInvestigations"

    define_shape_methods
  end

  # Query language for an alert rule expression.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::QueryLanguage, QueryLanguage,
    {Sql, "SQL", "SQL query language."},
    {Promql, "PROMQL", "PromQL query language."},
  )

  # Statistics about a telemetry query execution.
  class QueryStatistics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of bytes scanned by the query.
    member bytes_scanned : ::Float64, "bytesScanned", converter: AWS::JSON::Float64Converter

    # The percentage of the query that has completed.
    member percent_complete : ::Int32, "percentComplete"

    # The total number of records scanned.
    member records_scanned : ::Int64, "recordsScanned"

    # The number of records that matched the query criteria.
    member records_matched : ::Int64, "recordsMatched"

    # Information about whether the query returned partial results.
    member partial_results : AWS::CloudWatchOmni::PartialResults, "partialResults"

    define_shape_methods
  end

  # The current status of a telemetry query.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::QueryStatus, QueryStatus,
    {Running, "Running", ""},
    {Failed, "Failed", ""},
    {Complete, "Complete", ""},
    {Cancelled, "Cancelled", ""},
  )

  # The kind of result an evaluator produces.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::RatingScale, RatingScale,
    {Numeric, "NUMERIC", "The evaluator produces a numeric score."},
    {Categorical, "CATEGORICAL", "The evaluator produces a label."},
  )

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # A change that an observation cites as related.
  class RelatedChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the change.
    member change_id : ::String, "changeId", required: true

    # **Required.**
    # When the change happened at its source.
    member changed_at : ::Time, "changedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The kind of change.
    member type_ : (AWS::CloudWatchOmni::RelatedChangeType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::RelatedChangeType, required: true

    # **Required.**
    # The system that reported the change.
    member source : ::String, "source", required: true

    # **Required.**
    # One line on what the change did.
    member summary : ::String, "summary", required: true

    # **Required.**
    # The node where the change happened, in the same shape as an affected
    # node.
    member node : AWS::CloudWatchOmni::ObservationNode, "node", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " change_id="
      @change_id.inspect(io)
      io << ", changed_at="
      @changed_at.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", summary="
      io << "[REDACTED]"
      io << ", node="
      @node.inspect(io)
      io << ">"
    end
  end

  # The kind of a related change.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::RelatedChangeType, RelatedChangeType,
    {Deploy, "DEPLOY", ""},
    {ConfigChange, "CONFIG_CHANGE", ""},
  )

  # The definition of a reported run. Required on the
  # PutExperimentRunResults call that creates the run; optional on later
  # calls, where it must match (RUN_DEFINITION_MISMATCH).
  class ReportedRunInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tool or system that runs the cases and reports their results.
    member producer : AWS::CloudWatchOmni::ExperimentProducer, "producer", required: true

    # **Required.**
    # The dataset the run tested. Required on the creating call, with its
    # identity and caseCount. Later calls must repeat it exactly or omit the
    # run block (RUN_DEFINITION_MISMATCH).
    member dataset : AWS::CloudWatchOmni::ExperimentRunDataset, "dataset", required: true

    # The rule to check the run against. Optional; with a rule, the run gets
    # a verdict when it completes.
    member rule : AWS::CloudWatchOmni::ExperimentRule, "rule"

    # An earlier run to compare this run with. Only runId or latestPassed is
    # supported (CONTROL_TARGET_UNSUPPORTED for target). Required by rules
    # that use vsControl bounds or paired metrics.
    member control : AWS::CloudWatchOmni::ControlSource::Type, "control", converter: AWS::CloudWatchOmni::ControlSource

    # The evaluators the run is scored with, from 1 to 20. Required on the
    # creating call. The rule and every reported case can name only these
    # evaluators. Later calls must repeat it exactly or omit the run block
    # (RUN_DEFINITION_MISMATCH).
    member evaluators : ::Array(AWS::CloudWatchOmni::ExperimentEvaluator), "evaluators"

    # The version of the experiment's target that the run tested. Must be
    # the same kind as the experiment's target.
    member target : AWS::CloudWatchOmni::TargetConfig::Type, "target", converter: AWS::CloudWatchOmni::TargetConfig

    # Key-value facts about what the run tested, beyond the target and
    # dataset versions.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A description of what the run is for, up to 1024 characters with no
    # control characters. Later calls must repeat it exactly or omit the run
    # block (RUN_DEFINITION_MISMATCH).
    member description : ::String, "description"

    # The time when the producer started the run, if it began before the
    # first PutExperimentRunResults call.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " producer="
      @producer.inspect(io)
      io << ", dataset="
      @dataset.inspect(io)
      io << ", rule="
      io << "[REDACTED]"
      io << ", control="
      io << "[REDACTED]"
      io << ", evaluators="
      @evaluators.inspect(io)
      io << ", target="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The type of the resource that could not be found. Not always present.
    member resource_type : ::String, "resourceType"

    # The identifier of the resource that could not be found. Not always
    # present.
    member resource_id : ::String, "resourceId"

    # The error code associated with the failure.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # A single resource scope entry within an AccessGrant. Associates a
  # resource type with optional ARN patterns, tag conditions, and row-level
  # filters.
  class ResourceScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Resource type name (e.g., "DataSet", "OmniDashboard").
    member resource_type : ::String, "resourceType", required: true

    # Specific resource ARNs or ARN patterns. When set, actions are limited
    # to these resources. When absent, defaults to "*".
    member resource_arns : ::Array(::String), "resourceArns"

    # Tag-based conditions for dynamic resource scoping. Access applies only
    # to resources carrying all of the specified tag key/value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # Signal types this scope's row filtering applies to. Required when
    # rowScopeGroups is set.
    member signal_types : ::Array((AWS::CloudWatchOmni::SignalType | ::String)), "signalTypes", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::SignalType)

    # Row-level filters for this scope, as an OR of AND-groups: a row is
    # visible when it matches every filter in any one group. Requires
    # signalTypes.
    #
    # Row filters are additive across a principal's matching grants. A
    # signal type with no matching group is unrestricted, and when
    # rowScopeGroups is omitted all rows are visible for all signal types.
    member row_scope_groups : ::Array(::Array(AWS::CloudWatchOmni::RowScope)), "rowScopeGroups"

    define_shape_methods
  end

  # A single additive row-level filter on an AccessGrant. A row is visible
  # when its value for the given field matches the filter's values. Row
  # filters are additive: the visible rows are the union of all row filters
  # across a principal's matching grants.
  class RowScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The field (column) the allowlist applies to (e.g., "serviceName",
    # "accountId").
    member field : ::String, "field", required: true

    # **Required.**
    # Match operator applied to this filter's values.
    member operator : (AWS::CloudWatchOmni::RowScopeOperator | ::String), "operator", converter: AWS::CloudWatchOmni::Converters::RowScopeOperator, required: true

    # **Required.**
    # The values the field is matched against.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # Match operator for a row-scope filter. Only IN is supported.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::RowScopeOperator, RowScopeOperator,
    {In, "IN", "The field value must be one of the listed values."},
  )

  # Top-level rule definition. Exactly one member is set.
  #
  # Rule members are optional at the Smithy level to support PATCH semantics
  # on UpdateAlert. Both rule kinds apply only the sub-blocks supplied; a
  # present block replaces that block whole. CreateAlert requires a complete
  # rule through service-side validation.
  module Rule
    module Readers
      define_variant_readers(
        {as_telemetry_rule, Variants::TelemetryRule, AWS::CloudWatchOmni::TelemetryRule},
        {as_slo_rule, Variants::SloRule, AWS::CloudWatchOmni::SloRule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The telemetry-based rule definition.
      class TelemetryRule
        getter value : AWS::CloudWatchOmni::TelemetryRule

        def initialize(@value : AWS::CloudWatchOmni::TelemetryRule)
        end

        include Readers
        override_variant_reader(as_telemetry_rule, AWS::CloudWatchOmni::TelemetryRule)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("telemetryRule")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An alert on the burn rate or the error budget of a service level
      # objective (SLO) in the same space. On UpdateAlert, omitted members
      # stay unchanged and a supplied block replaces that block whole. An
      # alert cannot switch between telemetryRule and sloRule.
      class SloRule
        getter value : AWS::CloudWatchOmni::SloRule

        def initialize(@value : AWS::CloudWatchOmni::SloRule)
        end

        include Readers
        override_variant_reader(as_slo_rule, AWS::CloudWatchOmni::SloRule)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("sloRule")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::TelemetryRule | Variants::SloRule | Unknown

    define_variant_factories(
      {telemetry_rule, TelemetryRule, AWS::CloudWatchOmni::TelemetryRule},
      {slo_rule, SloRule, AWS::CloudWatchOmni::SloRule},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "telemetryRule" then Variants::TelemetryRule.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::TelemetryRule))
                 when "sloRule"       then Variants::SloRule.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SloRule))
                 else                      (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Rule", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Rule", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The origin of a rule. Informational only; the rule's caseCriteria and
  # gates apply regardless of source.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::RuleSource, RuleSource,
    {File, "FILE", "The rule was read from a rule file in the code repository."},
    {Inline, "INLINE", "The rule was defined in the request or in the console."},
  )

  # The pass threshold for an evaluator. Specify exactly one of minScore, for
  # a numeric evaluator whose scoreDirection is HIGHER_IS_BETTER, maxScore,
  # for a numeric evaluator whose scoreDirection is LOWER_IS_BETTER, or
  # passLabels, for a categorical evaluator.
  module RuleThreshold
    module Readers
      define_variant_readers(
        {as_min_score, Variants::MinScore, ::Float64},
        {as_max_score, Variants::MaxScore, ::Float64},
        {as_pass_labels, Variants::PassLabels, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The minimum passing score, for a numeric evaluator. A finite number
      # from -1e9 to 1e9.
      class MinScore
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_min_score, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("minScore")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The maximum passing score, for a numeric evaluator whose
      # scoreDirection is LOWER_IS_BETTER. A finite number from -1e9 to 1e9.
      class MaxScore
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_max_score, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("maxScore")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The labels that pass, for a categorical evaluator. From 1 to 16
      # labels, each up to 256 characters.
      class PassLabels
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_pass_labels, ::Array(::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("passLabels")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::MinScore | Variants::MaxScore | Variants::PassLabels | Unknown

    define_variant_factories(
      {min_score, MinScore, ::Float64},
      {max_score, MaxScore, ::Float64},
      {pass_labels, PassLabels, ::Array(::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "minScore"   then Variants::MinScore.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "maxScore"   then Variants::MaxScore.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "passLabels" then Variants::PassLabels.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::String)))
                 else                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleThreshold", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleThreshold", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A run-level check, made of a metric and the bound it must meet.
  class RunGate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The metric the gate measures over the run's cases.
    member metric : AWS::CloudWatchOmni::RunMetric::Type, "metric", converter: AWS::CloudWatchOmni::RunMetric, required: true

    # The bound the metric must meet for the gate to hold. Required for
    # every metric except regressedScores, which takes no bound
    # (RULE_BOUND_INVALID if it has one, FIELD_REQUIRED if another metric
    # has none).
    member bound : AWS::CloudWatchOmni::GateBound::Type, "bound", converter: AWS::CloudWatchOmni::GateBound

    define_shape_methods
  end

  # A metric that a gate measures over the run's cases.
  module RunMetric
    module Readers
      define_variant_readers(
        {as_evaluator_average, Variants::EvaluatorAverage, AWS::CloudWatchOmni::EvaluatorRef},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The share of cases that pass. Higher is better.
      class PassRate
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("passRate")
          encoder.write_map_start(0)
        end
      end

      # The share of cases with no score. Lower is better. When no min or max
      # gate names this metric, a max of 0.05 applies; a vsControl gate on it
      # does not replace that default.
      class NotScoredRate
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("notScoredRate")
          encoder.write_map_start(0)
        end
      end

      # The average score of a numeric evaluator. Higher is better, so the
      # gate takes min, unless the evaluator's scoreDirection is
      # LOWER_IS_BETTER, when it takes max.
      class EvaluatorAverage
        getter value : AWS::CloudWatchOmni::EvaluatorRef

        def initialize(@value : AWS::CloudWatchOmni::EvaluatorRef)
        end

        include Readers
        override_variant_reader(as_evaluator_average, AWS::CloudWatchOmni::EvaluatorRef)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("evaluatorAverage")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The cases that pass on the control and fail on the target, of the
      # cases both runs have, each judged on both sides by the rule's criteria
      # on the evaluators both runs have. Lower is better. Requires a control
      # (RULE_CONTROL_REQUIRED).
      class RegressedCases
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("regressedCases")
          encoder.write_map_start(0)
        end
      end

      # The cases that fail on the control and pass on the target, of the
      # cases both runs have, each judged on both sides by the rule's criteria
      # on the evaluators both runs have. Higher is better. Requires a control
      # (RULE_CONTROL_REQUIRED).
      class FixedCases
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("fixedCases")
          encoder.write_map_start(0)
        end
      end

      # Fails the run when, for any case that both runs scored, on any
      # evaluator that both runs have, the target scored worse than the
      # control: lower, or higher for an evaluator whose scoreDirection is
      # LOWER_IS_BETTER on the target run. Requires a control
      # (RULE_CONTROL_REQUIRED). Takes no bound.
      class RegressedScores
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("regressedScores")
          encoder.write_map_start(0)
        end
      end

      # The share of cases that are not judged on both the target and the
      # control. Lower is better. Requires a control (RULE_CONTROL_REQUIRED).
      # Checked only when the rule has a gate on it: comparing with a control
      # adds no gate.
      class UnpairedCaseRate
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("unpairedCaseRate")
          encoder.write_map_start(0)
        end
      end
    end

    alias Type = Variants::PassRate | Variants::NotScoredRate | Variants::EvaluatorAverage | Variants::RegressedCases | Variants::FixedCases | Variants::RegressedScores | Variants::UnpairedCaseRate | Unknown

    define_variant_factories(
      {pass_rate, PassRate, ::Nil},
      {not_scored_rate, NotScoredRate, ::Nil},
      {evaluator_average, EvaluatorAverage, AWS::CloudWatchOmni::EvaluatorRef},
      {regressed_cases, RegressedCases, ::Nil},
      {fixed_cases, FixedCases, ::Nil},
      {regressed_scores, RegressedScores, ::Nil},
      {unpaired_case_rate, UnpairedCaseRate, ::Nil},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "passRate"         then (decoder.skip; Variants::PassRate.new(nil))
                 when "notScoredRate"    then (decoder.skip; Variants::NotScoredRate.new(nil))
                 when "evaluatorAverage" then Variants::EvaluatorAverage.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::EvaluatorRef))
                 when "regressedCases"   then (decoder.skip; Variants::RegressedCases.new(nil))
                 when "fixedCases"       then (decoder.skip; Variants::FixedCases.new(nil))
                 when "regressedScores"  then (decoder.skip; Variants::RegressedScores.new(nil))
                 when "unpairedCaseRate" then (decoder.skip; Variants::UnpairedCaseRate.new(nil))
                 else                         (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RunMetric", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RunMetric", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Whether a run is the run under test or a live control run started for
  # it.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::RunRole, RunRole,
    {Target, "TARGET", "The run under test."},
    {Control, "CONTROL", "A live control run. It keeps the target's full rule but never has a\nverdict or checks."},
  )

  # Statistics from the agent's spans for a run's cases, read after the run
  # ended.
  #
  # Informational only; it is never used for the verdict or for access
  # control. Only spans from the service of the experiment's target are
  # read, and for reported runs, only from its environment.
  class RunTraceStats
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the stats. PENDING from the end of the run until they
    # are computed, usually a minute or two and up to about 15 minutes while
    # the run's spans are still arriving.
    member status : (AWS::CloudWatchOmni::TraceStatsStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::TraceStatsStatus, required: true

    # Why the stats are UNAVAILABLE. Absent otherwise.
    member status_reason : (AWS::CloudWatchOmni::TraceStatsStatusReason | ::String), "statusReason", converter: AWS::CloudWatchOmni::Converters::TraceStatsStatusReason

    # The number of cases with a traced turn that were read. All such cases,
    # up to 1,000; beyond that, the 1,000 whose caseId has the smallest
    # SHA-256 hash, or fewer when their turns exceed 10,000 traces.
    member cases_read : ::Int32, "casesRead"

    # Whether the run had more cases with a traced turn than casesRead.
    member sampled : ::Bool, "sampled"

    # The number of cases read that had at least one of the agent's spans.
    # Every value in attributes and metrics is computed over these cases.
    member cases_with_spans : ::Int32, "casesWithSpans"

    # The values each span attribute took across the cases with spans, up to
    # 20 attributes.
    member attributes : ::Array(AWS::CloudWatchOmni::TraceAttributeStats), "attributes"

    # Per-case metrics, with their statistics across the cases with spans,
    # up to 20 metrics.
    member metrics : ::Array(AWS::CloudWatchOmni::TraceMetricStats), "metrics"

    # The time when the stats were computed.
    member computed_at : ::Time, "computedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Whether an integration is account-scoped (customer-created) or
  # organization-scoped (created by an org-enablement rule on behalf of the
  # destination account). Mirrors the {@code Scope} discriminator used by
  # CloudWatch Centralization / Observability Admin.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Scope, Scope,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
  )

  # A group of actions within an access grant, together with the resource
  # scopes and context conditions that apply to exactly those actions.
  class ScopedActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The actions this group applies to.
    member actions : ::Array(::String), "actions", required: true

    # Optional resource scopes constraining these actions to specific
    # resources.
    member resources : ::Array(AWS::CloudWatchOmni::ResourceScope), "resources"

    # Optional context conditions for fine-grained access control on these
    # actions.
    member context_conditions : ::Hash(::String, ::Array(::String)), "contextConditions"

    define_shape_methods
  end

  # Whether a higher or a lower score is better for an evaluator.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ScoreDirection, ScoreDirection,
    {HigherIsBetter, "HIGHER_IS_BETTER", "A higher score is a better result."},
    {LowerIsBetter, "LOWER_IS_BETTER", "A lower score is a better result."},
  )

  # Why an evaluator produced no result for a case.
  class ScoringError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The reason the evaluator produced no result.
    member code : (AWS::CloudWatchOmni::ScoringErrorCode | ::String), "code", converter: AWS::CloudWatchOmni::Converters::ScoringErrorCode, required: true

    define_shape_methods
  end

  # Why an evaluator produced no result for a case.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ScoringErrorCode, ScoringErrorCode,
    {ScoringThrottled, "SCORING_THROTTLED", "Scoring was throttled."},
    {ScoringError, "SCORING_ERROR", "Scoring failed."},
    {EvaluatorError, "EVALUATOR_ERROR", "The evaluator returned an error."},
    {SpansMissing, "SPANS_MISSING", "No spans were found for the case."},
  )

  class SearchPrincipalsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the domain to search within.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # A search term to match against user names, display names, and IDs.
    # Pass * to list all principals. Maximum 128 characters.
    member search_query : ::String, "searchQuery", required: true

    # The maximum number of results to return. Defaults to 100.
    member max_results : ::Int32, "maxResults"

    # A token to retrieve the next page of results. Supply the same
    # searchQuery used on the request that returned it. Tokens expire after
    # 24 hours.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchPrincipalsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of matching principals.
    member results : ::Array(AWS::CloudWatchOmni::PrincipalSearchResult), "results", required: true

    # A token to retrieve the next page of results, or null if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # A service quota was exceeded.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # Summary information about a query session, including its identifier,
  # name, and activity timestamps.
  class SessionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the session.
    member session_id : ::String, "sessionId", required: true

    # The timestamp when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the most recent activity in the session.
    member last_activity_at : ::Time, "lastActivityAt", converter: AWS::JSON::EpochSecondsConverter

    # The human-readable name of the session. Names under `/aws/` are
    # reserved for service integrations.
    member session_name : ::String, "sessionName"

    define_shape_methods
  end

  # Severity levels for detected anomalies. These values are lowercase, and
  # observation severities (ObservationSeverity) are uppercase. Anomalies
  # also carry an info level, which observations do not.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Severity, Severity,
    {Info, "info", ""},
    {Low, "low", ""},
    {Medium, "medium", ""},
    {High, "high", ""},
    {Critical, "critical", ""},
  )

  # Signal enum for context graph queries.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Signal, Signal,
    {Logs, "LOGS", ""},
    {Metrics, "METRICS", ""},
    {Traces, "TRACES", ""},
    {Config, "CONFIG", ""},
    {Unknown, "UNKNOWN", ""},
    {Profiles, "PROFILES", "The element has observed profiling data. Recently ingested profiles may\nnot be queryable yet."},
  )

  # Telemetry signal type that row-scoped access control applies to.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SignalType, SignalType,
    {Logs, "LOGS", "Log signal type."},
    {Traces, "TRACES", "Trace signal type."},
  )

  # What an SLO measures. Exactly one member is set.
  module Sli
    module Readers
      define_variant_readers(
        {as_events, Variants::Events, AWS::CloudWatchOmni::SliEvents},
        {as_periods, Variants::Periods, AWS::CloudWatchOmni::SliPeriods},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Request-based: the share of events that were good, out of all events.
      class Events
        getter value : AWS::CloudWatchOmni::SliEvents

        def initialize(@value : AWS::CloudWatchOmni::SliEvents)
        end

        include Readers
        override_variant_reader(as_events, AWS::CloudWatchOmni::SliEvents)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("events")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Time-slice: the share of periods that were good.
      class Periods
        getter value : AWS::CloudWatchOmni::SliPeriods

        def initialize(@value : AWS::CloudWatchOmni::SliPeriods)
        end

        include Readers
        override_variant_reader(as_periods, AWS::CloudWatchOmni::SliPeriods)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("periods")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Events | Variants::Periods | Unknown

    define_variant_factories(
      {events, Events, AWS::CloudWatchOmni::SliEvents},
      {periods, Periods, AWS::CloudWatchOmni::SliPeriods},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "events"  then Variants::Events.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SliEvents))
                 when "periods" then Variants::Periods.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SliPeriods))
                 else                (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Sli", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Sli", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A request-based SLI. Provide total and exactly one of bad or good. When
  # good is provided, bad is derived as total minus good. Each query must
  # aggregate to a single series and count events over whatever range it is
  # given, because the service chooses the range it substitutes for the
  # interval placeholder.
  class SliEvents
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Query counting all events over the given range.
    member total : AWS::CloudWatchOmni::AlertRuleQuery, "total", required: true

    # Query counting bad events over the given range.
    member bad : AWS::CloudWatchOmni::AlertRuleQuery, "bad"

    # Query counting good events over the given range.
    member good : AWS::CloudWatchOmni::AlertRuleQuery, "good"

    define_shape_methods
  end

  # The comparison that judges one period of a time-slice SLI.
  class SliPeriodCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The comparison applied to the period's value.
    member comparator : (AWS::CloudWatchOmni::Comparator | ::String), "comparator", converter: AWS::CloudWatchOmni::Converters::Comparator, required: true

    # **Required.**
    # The value the period's result is compared against.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A time-slice SLI. The query produces one value per period, and each
  # period is judged good or bad against a threshold. Provide exactly one of
  # good or bad. A period whose query returns no data is held for up to an
  # hour in case its data arrives late. If it is still empty after that, it
  # counts as good and is added to the total. Periods that are never
  # evaluated, because evaluation stopped for longer than the catch-up
  # limit, count as neither good nor bad.
  class SliPeriods
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Query for the per-period value, such as a p99 latency or a success
    # ratio, evaluated once per period over that period's data only.
    member query : AWS::CloudWatchOmni::AlertRuleQuery, "query", required: true

    # The length of each period in minutes, aligned to the clock: 1 or 5.
    # Defaults to 1. The error budget is counted in periods.
    member period_minutes : ::Int32, "periodMinutes"

    # A period is good when its value meets this condition.
    member good : AWS::CloudWatchOmni::SliPeriodCondition, "good"

    # A period is bad when its value meets this condition.
    member bad : AWS::CloudWatchOmni::SliPeriodCondition, "bad"

    define_shape_methods
  end

  # The condition of an SLO alert. Exactly one member is set.
  module SloAlertCondition
    module Readers
      define_variant_readers(
        {as_burn_rate, Variants::BurnRate, AWS::CloudWatchOmni::SloBurnRateCondition},
        {as_error_budget, Variants::ErrorBudget, AWS::CloudWatchOmni::SloErrorBudgetCondition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Fire on how fast the error budget is being spent.
      class BurnRate
        getter value : AWS::CloudWatchOmni::SloBurnRateCondition

        def initialize(@value : AWS::CloudWatchOmni::SloBurnRateCondition)
        end

        include Readers
        override_variant_reader(as_burn_rate, AWS::CloudWatchOmni::SloBurnRateCondition)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("burnRate")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Fire on how much of the error budget has been spent.
      class ErrorBudget
        getter value : AWS::CloudWatchOmni::SloErrorBudgetCondition

        def initialize(@value : AWS::CloudWatchOmni::SloErrorBudgetCondition)
        end

        include Readers
        override_variant_reader(as_error_budget, AWS::CloudWatchOmni::SloErrorBudgetCondition)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("errorBudget")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::BurnRate | Variants::ErrorBudget | Unknown

    define_variant_factories(
      {burn_rate, BurnRate, AWS::CloudWatchOmni::SloBurnRateCondition},
      {error_budget, ErrorBudget, AWS::CloudWatchOmni::SloErrorBudgetCondition},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "burnRate"    then Variants::BurnRate.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SloBurnRateCondition))
                 when "errorBudget" then Variants::ErrorBudget.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SloErrorBudgetCondition))
                 else                    (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SloAlertCondition", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SloAlertCondition", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The unit an error budget is counted in.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloBudgetUnit, SloBudgetUnit,
    {Events, "EVENTS", "Counted in events, for request-based SLIs."},
    {Periods, "PERIODS", "Counted in periods, for time-slice SLIs."},
  )

  # A burn-rate condition. With a single window, the burn rate over
  # windowMinutes is compared with the thresholds. With a short window as
  # well, the lower of the two burn rates is compared, so the alert fires
  # only when both windows breach. At least one threshold is required; each
  # is breached at or above its value. CRITICAL takes precedence over
  # WARNING.
  class SloBurnRateCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The burn-rate window in multiples of 5 minutes, from 5 through 10080
    # (7 days).
    member window_minutes : ::Int32, "windowMinutes", required: true

    # The short window of a pair, in multiples of 5 minutes from 5 through
    # 10080 and shorter than windowMinutes. Omit for a single window.
    # Recommended pairs are 60/5, 360/30, 1440/60 and 4320/360.
    member short_window_minutes : ::Int32, "shortWindowMinutes"

    # The alert is WARNING when the burn rate reaches or exceeds this
    # multiple of the sustainable rate. Greater than 0.
    member warning_threshold : ::Float64, "warningThreshold", converter: AWS::JSON::Float64Converter

    # The alert is CRITICAL when the burn rate reaches or exceeds this
    # multiple of the sustainable rate. Greater than 0, and greater than
    # warningThreshold when both are set.
    member critical_threshold : ::Float64, "criticalThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The calendar unit of an SLO window.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloCalendarUnit, SloCalendarUnit,
    {Week, "WEEK", "A calendar week."},
    {Month, "MONTH", "A calendar month."},
  )

  # A calendar window that restarts at each week or month boundary.
  class SloCalendarWindow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The calendar unit of the window.
    member unit : (AWS::CloudWatchOmni::SloCalendarUnit | ::String), "unit", converter: AWS::CloudWatchOmni::Converters::SloCalendarUnit, required: true

    # The day a week starts on. Allowed only when the unit is WEEK. Defaults
    # to MONDAY.
    member week_start_day : (AWS::CloudWatchOmni::SloWeekDay | ::String), "weekStartDay", converter: AWS::CloudWatchOmni::Converters::SloWeekDay

    # The IANA time zone that defines the period boundaries, such as
    # Europe/London. Defaults to UTC.
    member time_zone : ::String, "timeZone"

    define_shape_methods
  end

  # The error budget of an SLO over its window so far.
  class SloErrorBudget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Whether the budget is counted in events or in periods.
    member unit : (AWS::CloudWatchOmni::SloBudgetUnit | ::String), "unit", converter: AWS::CloudWatchOmni::Converters::SloBudgetUnit, required: true

    # The budget allowed in the window so far.
    member total : ::Float64, "total", converter: AWS::JSON::Float64Converter

    # The budget spent in the window so far.
    member consumed : ::Float64, "consumed", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An error-budget condition on the share of the error budget consumed over
  # the SLO's window, from 0 to 1. At least one threshold is required; each
  # is breached at or above its value. A criticalThreshold of 1 fires when
  # the SLO itself misses its target.
  class SloErrorBudgetCondition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The alert is WARNING when the consumed ratio reaches or exceeds this
    # value. Greater than 0 and at most 1.
    member warning_threshold : ::Float64, "warningThreshold", converter: AWS::JSON::Float64Converter

    # The alert is CRITICAL when the consumed ratio reaches or exceeds this
    # value. Greater than 0 and at most 1, and greater than warningThreshold
    # when both are set.
    member critical_threshold : ::Float64, "criticalThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Filters for ListOmniSlos. All members are optional, and each omitted
  # member is unconstrained. At most one of names, namePrefix and ids may be
  # provided. The remaining members combine with AND.
  class SloFilterCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # SLOs whose name starts with this prefix. Mutually exclusive with names
    # and ids.
    member name_prefix : ::String, "namePrefix"

    # SLOs whose name exactly matches any entry. Mutually exclusive with
    # namePrefix and ids.
    member names : ::Array(::String), "names"

    # SLOs whose sloId exactly matches any entry. Mutually exclusive with
    # names and namePrefix.
    member ids : ::Array(::String), "ids"

    # SLOs currently in any of these states.
    member state_value : ::Array((AWS::CloudWatchOmni::SloState | ::String)), "stateValue", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::SloState)

    define_shape_methods
  end

  # The reliability target of an SLO.
  class SloObjective
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The target attainment as a percentage, greater than 0 and less than
    # 100, with at most three decimal places. For example, 99.9.
    member target : ::Float64, "target", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The window the target is measured over. Together with the target it
    # defines the error budget.
    member time_window : AWS::CloudWatchOmni::SloTimeWindow::Type, "timeWindow", converter: AWS::CloudWatchOmni::SloTimeWindow, required: true

    # The share of the error budget consumed at which the SLO enters the
    # WARNING state, greater than 0 and less than 1. There is no default:
    # when absent, the SLO is never WARNING.
    member warning_budget_consumed_ratio : ::Float64, "warningBudgetConsumedRatio", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The current measurements of one SLO. The figures are absent when the SLO
  # is in the NODATA state, when nothing was counted in its window, or when
  # its figures are not fresh; the state and measuredAt are always present.
  class SloReport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the SLO, as requested.
    member slo_id : ::String, "sloId", required: true

    # **Required.**
    # The current state of the SLO.
    member state : AWS::CloudWatchOmni::SloReportState, "state", required: true

    # **Required.**
    # The time the report was computed. The same for every report in a
    # response. The figures reflect readings published shortly before this
    # time; a reading too old to use leaves the figures absent rather than
    # reporting a stale value.
    member measured_at : ::Time, "measuredAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The percentage of good events or good periods over the SLO's own
    # window, from 0 to 100.
    member attainment : ::Float64, "attainment", converter: AWS::JSON::Float64Converter

    # The share of the error budget consumed over the window: 0 means
    # untouched, 1 means used up, and above 1 means overspent.
    member error_budget_consumed_ratio : ::Float64, "errorBudgetConsumedRatio", converter: AWS::JSON::Float64Converter

    # The burn rate over the requested window.
    member burn_rate : AWS::CloudWatchOmni::SloReportBurnRate, "burnRate"

    define_shape_methods
  end

  # The rate at which an SLO is spending its error budget over a recent
  # window.
  class SloReportBurnRate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The window actually used, in minutes: the requested window, shortened
    # to the time the SLO's current SLI took effect when it reaches back
    # before it.
    member window_minutes : ::Int32, "windowMinutes", required: true

    # The rate of budget spend over the window. 1 means on pace to use
    # exactly the budget over the SLO's window. Absent when there was no
    # traffic in it.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    # When the error budget runs out if this burn rate continues. A
    # projection, not a guarantee. Absent when the budget is used up or the
    # rate does not exhaust it before the window ends.
    member estimated_exhaustion_time : ::Time, "estimatedExhaustionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The burn-rate window a BatchGetOmniSloReport request asks for.
  class SloReportBurnRateInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The window in minutes: 10 to 10080 (7 days), a multiple of 5. Defaults
    # to 60.
    member window_minutes : ::Int32, "windowMinutes", default: 60

    define_shape_methods
  end

  # An SLO a BatchGetOmniSloReport request could not report on.
  class SloReportError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the SLO, as requested.
    member slo_id : ::String, "sloId", required: true

    # **Required.**
    # Why the SLO could not be reported on.
    member error_code : (AWS::CloudWatchOmni::SloReportErrorCode | ::String), "errorCode", converter: AWS::CloudWatchOmni::Converters::SloReportErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Why BatchGetOmniSloReport could not report on an SLO.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloReportErrorCode, SloReportErrorCode,
    {NotFound, "NOT_FOUND", "The SLO does not exist in the space: it never existed, was deleted, or\nbelongs to another space."},
  )

  # The current state of an SLO, without the measurement at its last change.
  class SloReportState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current state of the SLO.
    member value : (AWS::CloudWatchOmni::SloState | ::String), "value", converter: AWS::CloudWatchOmni::Converters::SloState, required: true

    # Why the SLO cannot be measured. Set only when the state is NODATA.
    member no_data_reason : ::String, "noDataReason"

    # When the state last changed. Absent when the SLO has not been
    # evaluated yet.
    member transitioned_at : ::Time, "transitionedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A rolling window covering the most recent days.
  class SloRollingWindow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The length of the window in days: 1, 7, 28 or 30.
    member days : ::Int32, "days", required: true

    define_shape_methods
  end

  # An alert built on a service level objective (SLO). The service evaluates
  # the SLO's published burn rates and error budget on the alert's behalf
  # and GetAlert returns the rule as written. CreateAlert requires sloId,
  # condition and evaluation. UpdateAlert applies each supplied member
  # independently and preserves omitted members.
  class SloRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The SLO the alert is built on. It must be in the same space as the
    # alert, and the caller must be allowed to read it. Required on create;
    # omit on update to keep the current SLO.
    member slo_id : ::String, "sloId"

    # What makes the alert fire. Exactly one member is set. Required on
    # create; omit on update to keep the current condition. When supplied on
    # update, the condition block is replaced whole.
    member condition : AWS::CloudWatchOmni::SloAlertCondition::Type, "condition", converter: AWS::CloudWatchOmni::SloAlertCondition

    # The evaluation cadence and durations. Required on create; omit on
    # update to keep the current evaluation settings. When supplied on
    # update, the evaluation block is replaced whole.
    member evaluation : AWS::CloudWatchOmni::AlertEvaluation, "evaluation"

    # How the alert behaves when no fresh SLO measurement is available. Omit
    # on create to use NODATA. Omit on update to keep the current behavior.
    # When supplied on update, the noData block is replaced whole.
    member no_data : AWS::CloudWatchOmni::NoData, "noData"

    define_shape_methods
  end

  # The service an SLO is about, as OpenTelemetry resource attributes. Only
  # serviceName is required; set the other members to tell apart services
  # that share a name.
  class SloServiceAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the service, the OpenTelemetry service.name attribute.
    member service_name : ::String, "serviceName", required: true

    # The namespace of the service, the OpenTelemetry service.namespace
    # attribute.
    member service_namespace : ::String, "serviceNamespace"

    # The cloud provider the service runs on, the OpenTelemetry
    # cloud.provider attribute, such as aws.
    member cloud_provider : ::String, "cloudProvider"

    # The cloud account the service runs in, the OpenTelemetry
    # cloud.account.id attribute.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud region the service runs in, the OpenTelemetry cloud.region
    # attribute, such as us-east-1.
    member cloud_region : ::String, "cloudRegion"

    # The deployment environment of the service, the OpenTelemetry
    # deployment.environment.name attribute, such as prod.
    member deployment_environment_name : ::String, "deploymentEnvironmentName"

    define_shape_methods
  end

  # The field ListOmniSlos sorts by.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloSortField, SloSortField,
    {Name, "NAME", "Sort by SLO name."},
    {State, "STATE", "Sort by state. Descending order is CRITICAL, WARNING, NODATA, OK."},
  )

  # The order ListOmniSlos sorts in.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloSortOrder, SloSortOrder,
    {Asc, "ASC", "Ascending order."},
    {Desc, "DESC", "Descending order."},
  )

  # The state of an SLO.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloState, SloState,
    {Ok, "OK", "The target is met and the error budget consumed is below the warning\nratio."},
    {Warning, "WARNING", "The target is met, but the error budget consumed has reached the warning\nratio."},
    {Critical, "CRITICAL", "The error budget is exhausted, so the target is missed."},
    {Nodata, "NODATA", "The SLO cannot be measured. The reason is reported separately."},
  )

  # The current state of an SLO, with the measurement taken when the state
  # last changed.
  class SloStateInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current state of the SLO.
    member value : (AWS::CloudWatchOmni::SloState | ::String), "value", converter: AWS::CloudWatchOmni::Converters::SloState, required: true

    # Why the SLO cannot be measured. Set only when the state is NODATA.
    member no_data_reason : ::String, "noDataReason"

    # When the state last changed.
    member transitioned_at : ::Time, "transitionedAt", converter: AWS::JSON::EpochSecondsConverter

    # The measurement at the time the state last changed. Not a live figure.
    member state_transition_measurement : AWS::CloudWatchOmni::SloStateTransitionMeasurement, "stateTransitionMeasurement"

    define_shape_methods
  end

  # The attainment and error budget of an SLO at the time its state last
  # changed.
  class SloStateTransitionMeasurement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage of good events or good periods over the window, from 0
    # to 100.
    member attainment : ::Float64, "attainment", converter: AWS::JSON::Float64Converter

    # The share of the error budget consumed. Greater than 1 when the state
    # is CRITICAL.
    member error_budget_consumed_ratio : ::Float64, "errorBudgetConsumedRatio", converter: AWS::JSON::Float64Converter

    # The error budget allowed and consumed over the window so far.
    member error_budget : AWS::CloudWatchOmni::SloErrorBudget, "errorBudget"

    define_shape_methods
  end

  # The window an SLO's objective is measured over. Exactly one member is set.
  module SloTimeWindow
    module Readers
      define_variant_readers(
        {as_rolling, Variants::Rolling, AWS::CloudWatchOmni::SloRollingWindow},
        {as_calendar, Variants::Calendar, AWS::CloudWatchOmni::SloCalendarWindow},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A window covering the most recent days, moving with every evaluation.
      class Rolling
        getter value : AWS::CloudWatchOmni::SloRollingWindow

        def initialize(@value : AWS::CloudWatchOmni::SloRollingWindow)
        end

        include Readers
        override_variant_reader(as_rolling, AWS::CloudWatchOmni::SloRollingWindow)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("rolling")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A calendar week or month. The totals restart at each boundary.
      class Calendar
        getter value : AWS::CloudWatchOmni::SloCalendarWindow

        def initialize(@value : AWS::CloudWatchOmni::SloCalendarWindow)
        end

        include Readers
        override_variant_reader(as_calendar, AWS::CloudWatchOmni::SloCalendarWindow)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("calendar")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Rolling | Variants::Calendar | Unknown

    define_variant_factories(
      {rolling, Rolling, AWS::CloudWatchOmni::SloRollingWindow},
      {calendar, Calendar, AWS::CloudWatchOmni::SloCalendarWindow},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "rolling"  then Variants::Rolling.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SloRollingWindow))
                 when "calendar" then Variants::Calendar.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::SloCalendarWindow))
                 else                 (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SloTimeWindow", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SloTimeWindow", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A day of the week.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SloWeekDay, SloWeekDay,
    {Monday, "MONDAY", "Weeks start on Monday."},
    {Tuesday, "TUESDAY", "Weeks start on Tuesday."},
    {Wednesday, "WEDNESDAY", "Weeks start on Wednesday."},
    {Thursday, "THURSDAY", "Weeks start on Thursday."},
    {Friday, "FRIDAY", "Weeks start on Friday."},
    {Saturday, "SATURDAY", "Weeks start on Saturday."},
    {Sunday, "SUNDAY", "Weeks start on Sunday."},
  )

  # Data source enum for context graph queries.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Source, Source,
    {VpcFlowLog, "VPC_FLOW_LOG", ""},
    {Cloudtrail, "CLOUDTRAIL", ""},
    {IamPolicy, "IAM_POLICY", ""},
    {CodeSemantics, "CODE_SEMANTICS", ""},
    {Telemetry, "TELEMETRY", ""},
    {AzureVnetFlowLog, "AZURE_VNET_FLOW_LOG", ""},
    {ElbAccessLog, "ELB_ACCESS_LOG", ""},
    {CloudfrontAccessLog, "CLOUDFRONT_ACCESS_LOG", ""},
    {S3AccessLog, "S3_ACCESS_LOG", ""},
    {WafAccessLog, "WAF_ACCESS_LOG", ""},
    {AwsIntegration, "AWS_INTEGRATION", ""},
    {Config, "CONFIG", ""},
  )

  # Detailed information about a space.
  class Space
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # A name that identifies the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member space_arn : ::String, "spaceArn", required: true

    # **Required.**
    # The region where this space was created.
    member region : ::String, "region", required: true

    # **Required.**
    # AWS account ID that owns this space.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The ARN of the IAM role used for data access.
    member data_access_role_arn : ::String, "dataAccessRoleArn", required: true

    # **Required.**
    # The timestamp when the space was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the space was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the space.
    member status : (AWS::CloudWatchOmni::SpaceStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::SpaceStatus, required: true

    # The Amazon Resource Name (ARN) of the domain the space belongs to.
    # Absent when the space is not associated with a domain, so callers must
    # tolerate its absence.
    member domain_arn : ::String, "domainArn"

    # Identity Center settings for this space. Absent for IAM-only spaces.
    member identity_center_configuration : AWS::CloudWatchOmni::SpaceIdentityCenterConfiguration, "identityCenterConfiguration"

    # The ARN of the IAM role used by AgentCore online evaluation. Absent
    # when the space was created without one.
    member agent_core_evaluation_role_arn : ::String, "agentCoreEvaluationRoleArn"

    # Reason for the current space status.
    member status_reason : ::String, "statusReason"

    # How the space's data at rest is encrypted. Always populated: a space
    # with no customer managed key reports `encryptionStrategy` AWS_OWNED
    # and no `kmsKeyArn`.
    member encryption_configuration : AWS::CloudWatchOmni::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  # Identifies what the credentials are for: either an existing space, or a
  # target account in a domain. Specify spaceId, or both domainId and
  # targetAccountId.
  class SpaceCredentialRequestContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of an existing space to return credentials for.
    member space_id : ::String, "spaceId"

    # The ID of the domain, when returning credentials for a target account
    # that does not yet have a space.
    member domain_id : ::String, "domainId"

    # The ID of the target member account. Required when domainId is set.
    member target_account_id : ::String, "targetAccountId"

    define_shape_methods
  end

  # The space data access role in an organization member account.
  class SpaceDataAccessRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the space data access role in the target account.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Settings for the space data access role created by
  # CreateProvisioningRolesForOrganization.
  class SpaceDataAccessRoleConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Optional AWS managed policies to attach to the space data access role.
    # Omit or leave empty for none.
    member include_policies : ::Array((AWS::CloudWatchOmni::SpaceDataAccessRoleManagedPolicy | ::String)), "includePolicies", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::SpaceDataAccessRoleManagedPolicy)

    define_shape_methods
  end

  # An optional AWS managed policy to attach to the space data access role.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SpaceDataAccessRoleManagedPolicy, SpaceDataAccessRoleManagedPolicy,
    {ModelInference, "MODEL_INFERENCE", "Attaches CloudWatchOmniModelInferencePolicy."},
    {DevopsAgent, "DEVOPS_AGENT", "Attaches AIDevOpsAgentFullAccess."},
    {AwsIntegration, "AWS_INTEGRATION", "Attaches CloudWatchOmniAWSIntegrationPolicy."},
  )

  # Identity Center settings for a space.
  class SpaceIdentityCenterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Region where this space sends Identity Center requests.
    member region : ::String, "region", required: true

    define_shape_methods
  end

  # Status of a space.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::SpaceStatus, SpaceStatus,
    {Active, "ACTIVE", "The space is active."},
    {Suspended, "SUSPENDED", "The space is suspended."},
    {Moving, "MOVING", "The space is being moved."},
  )

  # Summary of a space. Call GetSpace for the full space.
  class SpaceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # A name that identifies the space.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the space.
    member space_arn : ::String, "spaceArn", required: true

    # **Required.**
    # The region where this space was created.
    member region : ::String, "region", required: true

    # **Required.**
    # AWS account ID that owns this space.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The status of the space.
    member status : (AWS::CloudWatchOmni::SpaceStatus | ::String), "status", converter: AWS::CloudWatchOmni::Converters::SpaceStatus, required: true

    # **Required.**
    # The timestamp when the space was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the space was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the domain the space belongs to.
    # Absent when the space is not associated with a domain, so callers must
    # tolerate its absence.
    member domain_arn : ::String, "domainArn"

    # Reason for the current space status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class StartExperimentRunRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment to start the run in.
    member experiment_id : ::String, "experimentId", required: true

    # Idempotency token for safe retries. Repeated requests with the same
    # token return the original run instead of starting another.
    member client_token : ::String, "clientToken"

    # An optional rule. When present, the run gets a verdict when it ends.
    member rule : AWS::CloudWatchOmni::ExperimentRule, "rule"

    # **Required.**
    # The evaluators to score the run with, from 1 to 10 for a hosted run.
    # The run's rule can reference only these evaluators.
    member evaluators : ::Array(AWS::CloudWatchOmni::ExperimentEvaluator), "evaluators", required: true

    # **Required.**
    # The version of the experiment's target to run. Hosted runs support
    # only agentCoreRuntime.
    member target : AWS::CloudWatchOmni::TargetConfig::Type, "target", converter: AWS::CloudWatchOmni::TargetConfig, required: true

    # **Required.**
    # The dataset to run, with source AGENTCORE, an id and a published
    # version. Fails with FIELD_REQUIRED without a version, and the version
    # cannot be DRAFT. Omit caseCount and contentHash.
    member dataset : AWS::CloudWatchOmni::ExperimentRunDataset, "dataset", required: true

    # An optional control to compare the run with. A target control starts a
    # second run on the same dataset alongside this one, which uses a second
    # AgentCore batch evaluation and counts toward the experiment's run
    # quota. Required by rules that use vsControl or paired metrics
    # (RULE_CONTROL_REQUIRED).
    member control : AWS::CloudWatchOmni::ControlSource::Type, "control", converter: AWS::CloudWatchOmni::ControlSource

    # Additional details about what the run tested, beyond the target and
    # dataset versions.
    member metadata : ::Hash(::String, ::String), "metadata"

    # An optional description of the run, up to 1024 characters with no
    # control characters. Cannot be changed after the run starts.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", rule="
      io << "[REDACTED]"
      io << ", evaluators="
      @evaluators.inspect(io)
      io << ", target="
      io << "[REDACTED]"
      io << ", dataset="
      @dataset.inspect(io)
      io << ", control="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartExperimentRunResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the started run, including its service-generated runId.
    member run : AWS::CloudWatchOmni::ExperimentRunDetails, "run", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartTelemetryQueryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The query string to execute.
    member query_string : ::String, "queryString", required: true

    # **Required.**
    # The unique ID of the session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class StartTelemetryQueryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the query.
    member query_id : ::String, "queryId", required: true

    # **Required.**
    # The unique ID of the session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class StartTelemetryQuerySessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A human-readable name for the session. Names under `/aws/` are
    # reserved for service integrations.
    member session_name : ::String, "sessionName"

    define_shape_methods
  end

  class StartTelemetryQuerySessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class StopExperimentRunRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment the run belongs to.
    member experiment_id : ::String, "experimentId", required: true

    # **Required.**
    # The ID of the run to stop.
    member run_id : ::String, "runId", required: true

    # An optional reason for stopping the run, stored as the run's
    # statusDetail. For example, "agent unreachable after 5 consecutive
    # errors".
    member detail : ::String, "detail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", run_id="
      @run_id.inspect(io)
      io << ", detail="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopExperimentRunResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the run after the stop request.
    member run : AWS::CloudWatchOmni::ExperimentRunDetails, "run", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopTelemetryQueryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the query.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StopTelemetryQueryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopTelemetryQuerySessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class StopTelemetryQuerySessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class SubmitFeedbackRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The feedback to record, as free text — what was helpful, wrong, or
    # missing. A request that omits it, or whose value is only whitespace,
    # returns a ValidationException.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # SubmitFeedback returns no body: feedback is opaque to the caller once
  # sent (there is no retrieval path), so the server-minted id is not
  # surfaced.
  class SubmitFeedbackResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The version of the experiment's target that a run tests. The member must
  # match the experiment's target definition.
  module TargetConfig
    module Readers
      define_variant_readers(
        {as_agent_core_runtime, Variants::AgentCoreRuntime, AWS::CloudWatchOmni::AgentCoreRuntimeTarget},
        {as_https_endpoint, Variants::HttpsEndpoint, AWS::CloudWatchOmni::HttpsEndpointTarget},
        {as_custom, Variants::Custom, AWS::CloudWatchOmni::CustomTarget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An endpoint of the experiment's AgentCore Runtime.
      class AgentCoreRuntime
        getter value : AWS::CloudWatchOmni::AgentCoreRuntimeTarget

        def initialize(@value : AWS::CloudWatchOmni::AgentCoreRuntimeTarget)
        end

        include Readers
        override_variant_reader(as_agent_core_runtime, AWS::CloudWatchOmni::AgentCoreRuntimeTarget)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("agentCoreRuntime")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A URL of the experiment's HTTPS service.
      class HttpsEndpoint
        getter value : AWS::CloudWatchOmni::HttpsEndpointTarget

        def initialize(@value : AWS::CloudWatchOmni::HttpsEndpointTarget)
        end

        include Readers
        override_variant_reader(as_https_endpoint, AWS::CloudWatchOmni::HttpsEndpointTarget)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("httpsEndpoint")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A label for what was tried, for a custom target.
      class Custom
        getter value : AWS::CloudWatchOmni::CustomTarget

        def initialize(@value : AWS::CloudWatchOmni::CustomTarget)
        end

        include Readers
        override_variant_reader(as_custom, AWS::CloudWatchOmni::CustomTarget)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("custom")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::AgentCoreRuntime | Variants::HttpsEndpoint | Variants::Custom | Unknown

    define_variant_factories(
      {agent_core_runtime, AgentCoreRuntime, AWS::CloudWatchOmni::AgentCoreRuntimeTarget},
      {https_endpoint, HttpsEndpoint, AWS::CloudWatchOmni::HttpsEndpointTarget},
      {custom, Custom, AWS::CloudWatchOmni::CustomTarget},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "agentCoreRuntime" then Variants::AgentCoreRuntime.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::AgentCoreRuntimeTarget))
                 when "httpsEndpoint"    then Variants::HttpsEndpoint.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::HttpsEndpointTarget))
                 when "custom"           then Variants::Custom.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::CustomTarget))
                 else                         (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TargetConfig", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TargetConfig", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The kind of target, with its identity.
  module TargetDefinition
    module Readers
      define_variant_readers(
        {as_agent_core_runtime, Variants::AgentCoreRuntime, AWS::CloudWatchOmni::AgentCoreRuntimeDefinition},
        {as_https_endpoint, Variants::HttpsEndpoint, AWS::CloudWatchOmni::HttpsEndpointDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An AgentCore Runtime, identified by its ARN.
      class AgentCoreRuntime
        getter value : AWS::CloudWatchOmni::AgentCoreRuntimeDefinition

        def initialize(@value : AWS::CloudWatchOmni::AgentCoreRuntimeDefinition)
        end

        include Readers
        override_variant_reader(as_agent_core_runtime, AWS::CloudWatchOmni::AgentCoreRuntimeDefinition)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("agentCoreRuntime")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A service reached over HTTPS, identified by its base URL.
      class HttpsEndpoint
        getter value : AWS::CloudWatchOmni::HttpsEndpointDefinition

        def initialize(@value : AWS::CloudWatchOmni::HttpsEndpointDefinition)
        end

        include Readers
        override_variant_reader(as_https_endpoint, AWS::CloudWatchOmni::HttpsEndpointDefinition)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("httpsEndpoint")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Any other target, such as a prompt, a model, or a script. Reported
      # runs only.
      class Custom
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("custom")
          encoder.write_map_start(0)
        end
      end
    end

    alias Type = Variants::AgentCoreRuntime | Variants::HttpsEndpoint | Variants::Custom | Unknown

    define_variant_factories(
      {agent_core_runtime, AgentCoreRuntime, AWS::CloudWatchOmni::AgentCoreRuntimeDefinition},
      {https_endpoint, HttpsEndpoint, AWS::CloudWatchOmni::HttpsEndpointDefinition},
      {custom, Custom, ::Nil},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "agentCoreRuntime" then Variants::AgentCoreRuntime.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::AgentCoreRuntimeDefinition))
                 when "httpsEndpoint"    then Variants::HttpsEndpoint.new(::AWS::Core::CBOR.read_value(decoder, AWS::CloudWatchOmni::HttpsEndpointDefinition))
                 when "custom"           then (decoder.skip; Variants::Custom.new(nil))
                 else                         (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TargetDefinition", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TargetDefinition", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Telemetry-based rule: what to query, how to evaluate the result, what
  # condition makes it fire, and what to do on missing data.
  class TelemetryRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The query expression to evaluate.
    member query : AWS::CloudWatchOmni::AlertRuleQuery, "query"

    # The condition that determines when the alert fires.
    member condition : AWS::CloudWatchOmni::AlertCondition, "condition"

    # The evaluation cadence and durations.
    member evaluation : AWS::CloudWatchOmni::AlertEvaluation, "evaluation"

    # How the alert behaves when a query produces no data.
    member no_data : AWS::CloudWatchOmni::NoData, "noData"

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # One sample from a telemetry stream attached to an anomaly.
  #
  # For a log anomaly this is a real log line of the matched pattern. The
  # structure is reused for other anomaly sample types; when a sample type
  # records its own time it populates `recordedAt`, and when it does not
  # (log lines today) the member is absent.
  class TelemetrySample
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The sample text, as it was recorded.
    member message : ::String, "message", required: true

    # Time the sample was recorded. Absent for log samples — the service
    # does not store a per-line time, so the member is omitted. Present when
    # a sample type records one.
    member recorded_at : ::Time, "recordedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", recorded_at="
      @recorded_at.inspect(io)
      io << ">"
    end
  end

  # The type of telemetry data.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TelemetryType, TelemetryType,
    {Logs, "LOGS", "Log telemetry data."},
    {Traces, "TRACES", "Trace telemetry data."},
  )

  # How a threshold is applied to query results.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ThresholdMode, ThresholdMode,
    {CountOfResults, "COUNT_OF_RESULTS", "The threshold is compared against the number of result rows."},
    {FieldValue, "FIELD_VALUE", "The threshold is compared against a field value per contributor."},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request. Not always
    # present.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was throttled due to exceeding the allowed request rate.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # One contributor to the anomalous excess in an evidence window, and the
  # share of that excess it accounts for.
  class TopContributor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dimension this contributor is a value of.
    member dimension : ::String, "dimension"

    # The contributor's name.
    member name : ::String, "name"

    # Share attributed to this contributor, from 0.0 to 1.0. The basis
    # differs by dimension: a tool share is a share of the anomalous excess,
    # while an error-class or status-code share is a share of the total. The
    # total is not on the response, so the bases cannot be reconciled —
    # compare shares within a dimension, and do not sum across dimensions.
    member share : ::Float64, "share", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dimension="
      @dimension.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", share="
      @share.inspect(io)
      io << ">"
    end
  end

  # A span attribute that trace stats report.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TraceAttributeName, TraceAttributeName,
    {Model, "MODEL", "The model of each model call."},
    {ToolName, "TOOL_NAME", "The names of the tools the agent called."},
    {SystemInstructions, "SYSTEM_INSTRUCTIONS", "The system instructions, as SHA-256 hashes of their text rather than the\ntext itself. Present only when the instrumentation records them."},
  )

  # The values one span attribute took across the cases with spans.
  class TraceAttributeStats
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The span attribute these values are for.
    member name : (AWS::CloudWatchOmni::TraceAttributeName | ::String), "name", converter: AWS::CloudWatchOmni::Converters::TraceAttributeName, required: true

    # **Required.**
    # The version of the attribute's definition. Two runs' stats are
    # comparable only at equal versions.
    member version : ::Int32, "version", required: true

    # **Required.**
    # The number of distinct values across the cases.
    member distinct : ::Int32, "distinct", required: true

    # **Required.**
    # A SHA-256 hash of the sorted distinct values, one per line, in the
    # form sha256:. Equal sets of values have equal hashes, even when values
    # is truncated.
    member values_hash : ::String, "valuesHash", required: true

    # **Required.**
    # The most common values, up to 10, ordered by number of cases (most
    # first) and then by value.
    member values : ::Array(AWS::CloudWatchOmni::TraceAttributeValue), "values", required: true

    define_shape_methods
  end

  # One value of a span attribute and the number of cases it appeared in.
  class TraceAttributeValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The value, as the spans carry it.
    member value : ::String, "value", required: true

    # **Required.**
    # The number of cases with spans that had this value.
    member cases : ::Int32, "cases", required: true

    define_shape_methods
  end

  # This data type is part of Observations, which is in preview release for
  # Amazon CloudWatch Omni and is subject to change.
  #
  # Fields specific to a trace anomaly's evidence window.
  class TraceEvidenceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Failed calls in this window — the exact numerator behind an
    # error-rate measurement. Kept rather than derived because
    # reconstructing it from a rounded rate loses precision at high call
    # volumes.
    member error_count : ::Int32, "errorCount"

    # Tools that also crossed their own threshold in this window. See
    # topContributors for what accounted for the excess.
    member alarmed_tools : ::Array(::String), "alarmedTools"

    # Tools that also alarmed beyond those listed in alarmedTools.
    member alarmed_tools_omitted : ::Int32, "alarmedToolsOmitted"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_count="
      io << "[REDACTED]"
      io << ", alarmed_tools="
      io << "[REDACTED]"
      io << ", alarmed_tools_omitted="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One TRACES query selector block on a node/edge (see LogMetadata).
  class TraceMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # A per-case metric that trace stats report.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TraceMetricName, TraceMetricName,
    {ModelCalls, "MODEL_CALLS", "The number of model calls per case, with each call counted once."},
    {ToolCalls, "TOOL_CALLS", "The number of tool calls per case."},
    {InputTokens, "INPUT_TOKENS", "The number of input tokens per case."},
    {OutputTokens, "OUTPUT_TOKENS", "The number of output tokens per case."},
    {TurnLatencyMs, "TURN_LATENCY_MS", "The mean latency of a case's turns, in milliseconds."},
    {Failed, "FAILED", "1 for a case with a failed span, otherwise 0. The mean is the share of\ncases that failed."},
  )

  # A per-case metric, with its statistics across the cases with spans.
  class TraceMetricStats
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The metric these statistics are for.
    member name : (AWS::CloudWatchOmni::TraceMetricName | ::String), "name", converter: AWS::CloudWatchOmni::Converters::TraceMetricName, required: true

    # **Required.**
    # The version of the metric's definition. Two runs' stats are comparable
    # only at equal versions.
    member version : ::Int32, "version", required: true

    # **Required.**
    # The number of cases with spans that had a value. The statistics are
    # computed over these cases.
    member count : ::Int32, "count", required: true

    # The mean across the cases. Absent when count is 0.
    member mean : ::Float64, "mean", converter: AWS::JSON::Float64Converter

    # The median across the cases. Absent when count is 0.
    member p50 : ::Float64, "p50", converter: AWS::JSON::Float64Converter

    # The 90th percentile across the cases. Absent when count is 0.
    member p90 : ::Float64, "p90", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The status of a run's trace stats.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TraceStatsStatus, TraceStatsStatus,
    {Pending, "PENDING", "The run ended and the stats are being computed."},
    {Available, "AVAILABLE", "The stats are computed."},
    {Unavailable, "UNAVAILABLE", "No stats could be computed. See statusReason."},
  )

  # The reason a run's trace stats are UNAVAILABLE.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TraceStatsStatusReason, TraceStatsStatusReason,
    {NoTraces, "NO_TRACES", "No case of the run has a traced turn."},
    {SpansNotFound, "SPANS_NOT_FOUND", "No spans of the agent were found for the cases read."},
    {AccessDenied, "ACCESS_DENIED", "The execution role was denied a telemetry query."},
    {ScanLimit, "SCAN_LIMIT", "Reading the spans would scan more than the run's scan budget."},
    {QueryFailed, "QUERY_FAILED", "Telemetry queries kept failing or returned partial results."},
    {InternalError, "INTERNAL_ERROR", "The stats could not be computed because of an internal error."},
  )

  # A turn field that was truncated.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::TruncatedField, TruncatedField,
    {Input, "input", "The turn input."},
    {Output, "output", "The target's output."},
  )

  class UpdateAccessProfileRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the access profile to update.
    member profile_id : ::String, "profileId", required: true

    # A new name for the access profile. Omit to leave unchanged.
    member name : ::String, "name"

    # A new description of the access profile. Omit to leave unchanged.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateAccessProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The access profile.
    member access_profile : AWS::CloudWatchOmni::AccessProfile, "accessProfile", required: true

    define_shape_methods
  end

  class UpdateAlertRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The alert to update.
    member alert_id : ::String, "alertId", required: true

    # The ID of the access profile associated with the alert.
    member profile_id : ::String, "profileId"

    # A new display name for the alert. Omit to leave the name unchanged
    # (apply-if-present / PATCH). Same constraints as CreateAlert.name; the
    # name is not the alert's identity, so a rename never changes the
    # alertId.
    member name : ::String, "name"

    # A new description of the alert. Omit to leave unchanged.
    member description : ::String, "description"

    # The rule that defines how the alert is evaluated. Omit to leave
    # unchanged. For a telemetryRule, each of {@code query}, {@code
    # condition}, {@code evaluation} and {@code noData} is replaced whole
    # when present. For an sloRule, each of {@code sloId}, {@code
    # condition}, {@code evaluation} and {@code noData} is applied only when
    # supplied; omitted members keep their stored value, and a supplied
    # block is replaced whole. Within any supplied block, an omitted
    # optional member is cleared to unset (null/absent), not preserved from
    # the stored alert or defaulted. The rule kind cannot change: supplying
    # a sloRule for a telemetry alert, or a telemetryRule for an SLO alert,
    # is a validation error.
    member rule : AWS::CloudWatchOmni::Rule::Type, "rule", converter: AWS::CloudWatchOmni::Rule

    # Whether actions (notifications) are enabled for this alert. Omitted =
    # leave existing value unchanged.
    member notifications_enabled : ::Bool, "notificationsEnabled"

    # Replaces the entire notification rule list when present; full-replace,
    # not merge. Omitted = leave existing rules unchanged. An empty list
    # clears all rules (the alert keeps evaluating; only notifications
    # stop).
    member notification_rules : ::Array(AWS::CloudWatchOmni::NotificationRule), "notificationRules"

    define_shape_methods
  end

  class UpdateAlertResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateDomainForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the organization domain to update.
    member domain_id : ::String, "domainId", required: true

    # A new name for the organization domain. Omit to leave unchanged. Must
    # be 3-63 characters: lowercase letters, numbers, and hyphens. It must
    # begin and end with a letter or number and cannot contain consecutive
    # hyphens.
    member name : ::String, "name"

    # The identity providers to configure for the domain. Omit to leave
    # unchanged.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider)

    # Identity provider configuration for the domain. Omit to leave
    # unchanged.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    define_shape_methods
  end

  class UpdateDomainForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the updated organization domain.
    member organization_domain : AWS::CloudWatchOmni::OrganizationDomain, "organizationDomain", required: true

    define_shape_methods
  end

  class UpdateDomainRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the domain to update.
    member domain_id : ::String, "domainId", required: true

    # A new name for the domain. Omit to leave unchanged. Must be 3-63
    # characters: lowercase letters, numbers, and hyphens. It must begin and
    # end with a letter or number and cannot contain consecutive hyphens.
    member name : ::String, "name"

    # The identity providers to configure for the domain.
    member identity_providers : ::Array((AWS::CloudWatchOmni::IdentityProvider | ::String)), "identityProviders", converter: ::JSON::ArrayConverter(AWS::CloudWatchOmni::Converters::IdentityProvider)

    # Identity provider configuration for the domain.
    member identity_provider_configuration : AWS::CloudWatchOmni::IdentityProviderConfiguration, "identityProviderConfiguration"

    define_shape_methods
  end

  class UpdateDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details of the updated domain.
    member domain : AWS::CloudWatchOmni::Domain, "domain", required: true

    define_shape_methods
  end

  class UpdateExperimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the experiment to update.
    member experiment_id : ::String, "experimentId", required: true

    # A new name for the experiment. Omit to leave unchanged.
    member name : ::String, "name"

    # A new description of the experiment. Omit to leave unchanged; an empty
    # string clears it.
    member description : ::String, "description"

    # A new configuration for the experiment. Omit to leave unchanged.
    # Replaces the configuration in full, and its member must match the
    # experiment's type: a DATASET experiment takes only
    # experimentConfig.dataset. The configuration is validated as in
    # CreateExperiment: a new execution role requires iam:PassRole, the role
    # must be assumable, and the results log group must exist and use the
    # Standard log class. Applies to runs started after the update.
    member experiment_config : AWS::CloudWatchOmni::ExperimentConfig::Type, "experimentConfig", converter: AWS::CloudWatchOmni::ExperimentConfig

    # The ID of the run to make the experiment's baseline. Omit to leave
    # unchanged; an empty string clears it. The run must be a COMPLETED
    # target run of this experiment. A live control's run is rejected
    # whether or not it has ended, but a run used as another run's
    # historical control is a target run and is accepted. Otherwise fails
    # with a ValidationException. Deleting the baseline run clears the
    # baseline.
    member baseline_run_id : ::String, "baselineRunId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment_id="
      @experiment_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", experiment_config="
      @experiment_config.inspect(io)
      io << ", baseline_run_id="
      @baseline_run_id.inspect(io)
      io << ">"
    end
  end

  class UpdateExperimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The updated details of the experiment.
    member experiment : AWS::CloudWatchOmni::ExperimentDetails, "experiment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " experiment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request for updating an existing integration.
  class UpdateIntegrationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifies the integration to update — exactly one of integrationId,
    # integrationArn, or integrationName.
    member identifier : AWS::CloudWatchOmni::IntegrationIdentifier::Type, "identifier", converter: AWS::CloudWatchOmni::IntegrationIdentifier, required: true

    # The replacement credential used to authenticate with the provider.
    member credential : AWS::CloudWatchOmni::IntegrationCredential::Type, "credential", converter: AWS::CloudWatchOmni::IntegrationCredential

    # The provider-specific attributes to associate with the integration.
    member integration_attributes : ::Hash(::String, ::String), "integrationAttributes"

    # The Amazon Resource Name of the IAM role assumed to access the
    # integration.
    member role_arn : ::String, "roleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", credential="
      io << "[REDACTED]"
      io << ", integration_attributes="
      @integration_attributes.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ">"
    end
  end

  # The response from updating an integration.
  class UpdateIntegrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the updated integration. This is the same object
    # returned by GetIntegration and CreateIntegration. Populated on a
    # successful update; absent only if the post-update read-back of the
    # resource did not complete.
    member integration : AWS::CloudWatchOmni::Integration, "integration"

    define_shape_methods
  end

  class UpdateLookupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The id of the lookup table to update.
    member identifier : ::String, "identifier", required: true

    # The new description of the lookup table. Omit to leave the description
    # unchanged, or supply an empty string to remove it, leaving the table
    # with no description.
    member description : ::String, "description"

    # The replacement CSV content of the lookup table. Omit to leave the
    # content unchanged. At most one of body and queryId may be specified.
    member body : ::String, "body"

    # The identifier of a query whose results become the lookup table's
    # content.
    member query_id : ::String, "queryId"

    # The ARN of a customer managed KMS key used to encrypt the lookup
    # table's content.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ", query_id="
      @query_id.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateLookupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the lookup table.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The timestamp when the lookup table's content was last written.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateOmniDashboardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The unique ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    # The new dashboard definition, as a JSON document. Maximum 1 MiB. Omit
    # to leave unchanged.
    member body : ::String, "body"

    # A new name for the dashboard. Omit to leave unchanged.
    member name : ::String, "name"

    # A new description of the dashboard. Omit to leave unchanged.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateOmniDashboardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The dashboard.
    member omni_dashboard : AWS::CloudWatchOmni::OmniDashboard, "omniDashboard", required: true

    define_shape_methods
  end

  class UpdateOmniSloRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space that owns the SLO.
    member space_id : ::String, "spaceId", required: true

    # **Required.**
    # The SLO to update.
    member slo_id : ::String, "sloId", required: true

    # A new display name. Renaming never changes the sloId or the ARN.
    member name : ::String, "name"

    # A new description.
    member description : ::String, "description"

    # Replaces the whole service attributes block, so resend every member to
    # keep. Omit it to leave the stored attributes unchanged.
    member service_attributes : AWS::CloudWatchOmni::SloServiceAttributes, "serviceAttributes"

    # Replaces the whole SLI. Starts a new revision.
    member sli : AWS::CloudWatchOmni::Sli::Type, "sli", converter: AWS::CloudWatchOmni::Sli

    # Replaces the whole objective, including the time window, so resend
    # every member to keep. The error budget is recomputed from the stored
    # window totals; no new revision starts.
    member objective : AWS::CloudWatchOmni::SloObjective, "objective"

    define_shape_methods
  end

  class UpdateOmniSloResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateSpaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the space to update.
    member space_id : ::String, "spaceId", required: true

    # Identity Center settings for this space. Omit to leave the
    # configuration unchanged.
    member identity_center_configuration : AWS::CloudWatchOmni::SpaceIdentityCenterConfiguration, "identityCenterConfiguration"

    # A new name for the space. Omit to leave unchanged. Must be 3-64
    # characters: lowercase letters, numbers, and hyphens. It must begin and
    # end with a letter or number and cannot contain consecutive hyphens.
    member name : ::String, "name"

    # The ARN of the IAM role used by AgentCore online evaluation. Must be
    # in the caller's account. Omit if the space does not use AgentCore
    # online evaluation.
    member agent_core_evaluation_role_arn : ::String, "agentCoreEvaluationRoleArn"

    # How to encrypt the space's data at rest. Omit to leave encryption
    # unchanged. Pass `encryptionStrategy` AWS_OWNED to stop using a
    # customer managed key and revert to service owned encryption.
    member encryption_configuration : AWS::CloudWatchOmni::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  class UpdateSpaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The updated details of the space.
    member space : AWS::CloudWatchOmni::Space, "space", required: true

    define_shape_methods
  end

  class UpdateViewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view to update.
    member name : ::String, "name", required: true

    # The new SQL query that defines the view. Omit to leave unchanged.
    member definition : ::String, "definition"

    # The new description of the view. Omit to leave unchanged.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateViewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ownership category of the view.
    member type_ : (AWS::CloudWatchOmni::ViewType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::ViewType, required: true

    # **Required.**
    # The SQL query that defines the view.
    member definition : ::String, "definition", required: true

    # **Required.**
    # The timestamp when the view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the view.
    member arn : ::String, "arn", required: true

    # The description of the view.
    member description : ::String, "description"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # The error code associated with the validation failure.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # A parameter is specified incorrectly.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # The outcome of checking a run against its rule. Runs with a rule only.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::Verdict, Verdict,
    {Passed, "PASSED", "Every gate of the rule held."},
    {Failed, "FAILED", "At least one gate of the rule did not hold."},
    {DidNotFinish, "DID_NOT_FINISH", "No pass or fail was decided because the run did not finish. See\nverdictReasonCode."},
  )

  # The result of checking one of the rule's gates when the run ended.
  class VerdictCheck
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The gate's metric.
    member metric : AWS::CloudWatchOmni::RunMetric::Type, "metric", converter: AWS::CloudWatchOmni::RunMetric, required: true

    # **Required.**
    # Whether the gate held.
    member passed : ::Bool, "passed", required: true

    # **Required.**
    # Whether this check decided a FAILED verdict.
    member decisive : ::Bool, "decisive", required: true

    # The gate's bound. Absent for regressedScores, which takes none.
    member bound : AWS::CloudWatchOmni::GateBound::Type, "bound", converter: AWS::CloudWatchOmni::GateBound

    # The metric's value for this run.
    member observed : ::Float64, "observed", converter: AWS::JSON::Float64Converter

    # The control's value of the metric. Present for vsControl checks.
    member control_observed : ::Float64, "controlObserved", converter: AWS::JSON::Float64Converter

    # The change from the control, in the bound's mode, signed so that
    # positive is better. Absent when the change is not finite, such as in
    # RATIO mode against a control value of 0.
    member delta : ::Float64, "delta", converter: AWS::JSON::Float64Converter

    # The regressed scores for each evaluator: one entry for each evaluator
    # both runs have on which the target scored at least one case worse than
    # the control. Present only on a regressedScores check, where it's empty
    # when nothing regressed.
    member observed_by_evaluator : ::Array(AWS::CloudWatchOmni::EvaluatorCount), "observedByEvaluator"

    define_shape_methods
  end

  # The reason for a run's verdict.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::VerdictReasonCode, VerdictReasonCode,
    {Passed, "PASSED", "Every gate of the rule held."},
    {NotScoredRateAboveMax, "NOT_SCORED_RATE_ABOVE_MAX", "The share of cases with no score was above the gate's maximum."},
    {PassRateBelowMin, "PASS_RATE_BELOW_MIN", "The share of cases that passed was below the gate's minimum."},
    {AverageBelowMin, "AVERAGE_BELOW_MIN", "An evaluator's average score was below the gate's minimum."},
    {AverageAboveMax, "AVERAGE_ABOVE_MAX", "The average score of an evaluator whose scoreDirection is LOWER_IS_BETTER\nwas above the gate's maximum."},
    {Stopped, "STOPPED", "The run was stopped before it finished."},
    {RunnerFailed, "RUNNER_FAILED", "The AgentCore batch evaluation for the hosted run failed."},
    {ResultsWriteDenied, "RESULTS_WRITE_DENIED", "Access was denied when writing the run's records. Returned by the API\nonly, because no run record can be written."},
    {InternalError, "INTERNAL_ERROR", "The run ended because of an internal error."},
    {BelowControl, "BELOW_CONTROL", "A vsControl check failed."},
    {RegressedCasesAboveMax, "REGRESSED_CASES_ABOVE_MAX", "The number of regressed cases was above the gate's maximum."},
    {FixedCasesBelowMin, "FIXED_CASES_BELOW_MIN", "The number of fixed cases was below the gate's minimum."},
    {UnpairedCaseRateAboveMax, "UNPAIRED_CASE_RATE_ABOVE_MAX", "The share of unpaired cases was above the gate's maximum."},
    {ScoreRegressed, "SCORE_REGRESSED", "A regressedScores check failed: the target scored worse than the control\non at least one case and evaluator."},
    {ControlDidNotFinish, "CONTROL_DID_NOT_FINISH", "The control run ended as DID_NOT_FINISH, so there is nothing to compare\nwith."},
    {ResultsWriteFailed, "RESULTS_WRITE_FAILED", "Writing the run's records failed for a reason other than access and could\nnot be retried. Returned by the API only, because no run record can be\nwritten."},
  )

  # Summary information about a view. Does not include the view definition.
  class ViewSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ownership category of the view.
    member type_ : (AWS::CloudWatchOmni::ViewType | ::String), "type", converter: AWS::CloudWatchOmni::Converters::ViewType, required: true

    # **Required.**
    # The timestamp when the view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the view.
    member description : ::String, "description"

    define_shape_methods
  end

  # The ownership category of a view.
  ::AWS::Core.define_aws_enum(::AWS::CloudWatchOmni::ViewType, ViewType,
    {User, "USER", "A view created and owned by the customer."},
    {Managed, "MANAGED", "A view created and maintained by AWS. Managed views are read-only: they\ncannot be created, updated, or deleted by customers."},
  )
end
